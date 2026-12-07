-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq NordicDerivatives DepthOfBook Itch 2.22.4 Protocol
local omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4 = Proto("Omi.Nasdaq.NordicDerivatives.DepthOfBook.Itch.v2.22.4", "Nasdaq NordicDerivatives DepthOfBook Itch 2.22.4")

-- Protocol table
local nasdaq_nordicderivatives_depthofbook_itch_v2_22_4 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq NordicDerivatives DepthOfBook Itch 2.22.4 Fields
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.available_ask_quantity_at_equilibrium_price = ProtoField.new("Available Ask Quantity At Equilibrium Price", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.availableaskquantityatequilibriumprice", ftypes.UINT64, nil, nil, nil, "Quantity at equilibrium price on the ask side")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.available_bid_quantity_at_equilibrium_price = ProtoField.new("Available Bid Quantity At Equilibrium Price", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.availablebidquantityatequilibriumprice", ftypes.UINT64, nil, nil, nil, "Quantity at equilibrium price on the bid side")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.bait_implied_order = ProtoField.new("Bait Implied Order", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.baitimpliedorder", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000, "Bait/implied order (value 8192)")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.block_lot_size = ProtoField.new("Block Lot Size", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.blocklotsize", ftypes.UINT32, nil, nil, nil, "Indicates the number of securities that represents an odd lot for the order book (the document repeats the Odd Lot Size wording for this block lot field). NOTE: A value of 0 indicates that this lot type is undefined for the order book")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.convert_to_aggressive = ProtoField.new("Convert To Aggressive", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.converttoaggressive", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000, "Convert to aggressive, if locked market (value 4096)")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.equilibrium_price = ProtoField.new("Equilibrium Price", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.equilibriumprice", ftypes.INT32)
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.event_code = ProtoField.new("Event Code", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.eventcode", ftypes.STRING, nil, nil, nil, "The system supports the following event codes on a daily basis: O = Start of Messages. Outside of time stamp messages, the start of day message is the first message sent in any trading day. C = End of Messages. This is always the last message sent in any trading day")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.exceptional_market = ProtoField.new("Exceptional Market", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.exceptionalmarket", ftypes.STRING, nil, nil, nil, "Values: Y = Yes, exceptional market is active. N = No, exceptional market is not active")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.executed_quantity = ProtoField.new("Executed Quantity", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.executedquantity", ftypes.UINT64, nil, nil, nil, "The quantity being executed")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.fill_and_kill_immediately = ProtoField.new("Fill And Kill Immediately", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.fillandkillimmediately", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0400, "Fill-and-kill immediately (value 1024)")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.financial_product = ProtoField.new("Financial Product", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.financialproduct", ftypes.UINT8, nil, nil, nil, "Financial product of the order book")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.firm_color_disabled = ProtoField.new("Firm Color Disabled", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.firmcolordisabled", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0800, "Firm color disabled (value 2048)")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.force = ProtoField.new("Force", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.force", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "Force (value 1)")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.isin = ProtoField.new("Isin", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.isin", ftypes.STRING, nil, nil, nil, "ISIN code identifying security")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.leg_1_ratio = ProtoField.new("Leg 1 Ratio", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.leg1ratio", ftypes.UINT32, nil, nil, nil, "Leg ratio")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.leg_1_side = ProtoField.new("Leg 1 Side", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.leg1side", ftypes.STRING, nil, nil, nil, "Leg side. Values: B = As Defined, C = Opposite")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.leg_1_symbol = ProtoField.new("Leg 1 Symbol", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.leg1symbol", ftypes.STRING, nil, nil, nil, "Leg Symbol")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.leg_2_ratio = ProtoField.new("Leg 2 Ratio", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.leg2ratio", ftypes.UINT32, nil, nil, nil, "Leg ratio")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.leg_2_side = ProtoField.new("Leg 2 Side", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.leg2side", ftypes.STRING, nil, nil, nil, "Leg side. Values: B = As Defined, C = Opposite")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.leg_2_symbol = ProtoField.new("Leg 2 Symbol", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.leg2symbol", ftypes.STRING, nil, nil, nil, "Leg Symbol")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.leg_3_ratio = ProtoField.new("Leg 3 Ratio", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.leg3ratio", ftypes.UINT32, nil, nil, nil, "Leg ratio")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.leg_3_side = ProtoField.new("Leg 3 Side", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.leg3side", ftypes.STRING, nil, nil, nil, "Leg side. Values: B = As Defined, C = Opposite")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.leg_3_symbol = ProtoField.new("Leg 3 Symbol", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.leg3symbol", ftypes.STRING, nil, nil, nil, "Leg Symbol")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.leg_4_ratio = ProtoField.new("Leg 4 Ratio", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.leg4ratio", ftypes.UINT32, nil, nil, nil, "Leg ratio")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.leg_4_side = ProtoField.new("Leg 4 Side", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.leg4side", ftypes.STRING, nil, nil, nil, "Leg side. Values: B = As Defined, C = Opposite")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.leg_4_symbol = ProtoField.new("Leg 4 Symbol", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.leg4symbol", ftypes.STRING, nil, nil, nil, "Leg Symbol")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.long_name = ProtoField.new("Long Name", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.longname", ftypes.STRING, nil, nil, nil, "Human-readable long name of security")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.lot_type = ProtoField.new("Lot Type", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.lottype", ftypes.UINT8, nil, nil, nil, "Lot Type. Values: 0 = Undefined, 1 = Odd Lot, 2 = Round Lot, 3 = Block Lot, 4 = All or None Lot")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.market_bid = ProtoField.new("Market Bid", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.marketbid", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "Market Bid (value 4)")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.match_id = ProtoField.new("Match Id", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.matchid", ftypes.BYTES, nil, nil, nil, "Assigned by the system to each match executed")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.message_count = ProtoField.new("Message Count", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.message_length = ProtoField.new("Message Length", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.message_type = ProtoField.new("Message Type", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.nanoseconds = ProtoField.new("Nanoseconds", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.nanoseconds", ftypes.UINT32, nil, nil, nil, "Timestamp - Nanoseconds. Nanoseconds portion of the timestamp")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.new_order_book_position = ProtoField.new("New Order Book Position", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.neworderbookposition", ftypes.UINT32, nil, nil, nil, "New Rank within order book. See Appendix A, How to Build an Order Book View")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.nominal_value = ProtoField.new("Nominal Value", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.nominalvalue", ftypes.UINT64)
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.number_of_decimals_in_nominal_value = ProtoField.new("Number Of Decimals In Nominal Value", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.numberofdecimalsinnominalvalue", ftypes.UINT16)
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.number_of_decimals_in_price = ProtoField.new("Number Of Decimals In Price", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.numberofdecimalsinprice", ftypes.UINT16, nil, nil, nil, "Number of decimals used in price for this order book. NOTE: A value of 256 means that the instrument is traded in fractions (each fraction is 1/256)")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.occurred_at_cross = ProtoField.new("Occurred At Cross", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.occurredatcross", ftypes.STRING, nil, nil, nil, "Values: Y = Yes, trade occurred at the cross. N = No, trade occurred at continuous market")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.odd_lot_size = ProtoField.new("Odd Lot Size", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.oddlotsize", ftypes.UINT32, nil, nil, nil, "Indicates the number of securities that represent an odd lot for the order book. NOTE: A value of 0 indicates that this lot type is undefined for the order book")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.order_attributes = ProtoField.new("Order Attributes", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.orderattributes", ftypes.STRING, nil, nil, nil, "Additional order attributes. Applicable types may be defined by the marketplace. The field is a bit map, multiple values may be set simultaneously; 0 = Not applicable")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.order_book_id = ProtoField.new("Order Book Id", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.orderbookid", ftypes.UINT32, nil, nil, nil, "Denotes the primary identifier of an order book. NOTE: Expired Order book IDs may be reused for new instruments")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.order_book_position = ProtoField.new("Order Book Position", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.orderbookposition", ftypes.UINT32, nil, nil, nil, "Rank within order book. See Appendix A, How to Build an Order Book View")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.order_id = ProtoField.new("Order Id", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.orderid", ftypes.UINT64, nil, nil, nil, "The identifier assigned to the new order. NOTE: The number is only unique per Order book and side")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.override_crossing = ProtoField.new("Override Crossing", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.overridecrossing", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "Override Crossing (value 16)")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.participant_id = ProtoField.new("Participant Id", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.participantid", ftypes.STRING, nil, nil, nil, "Market participant identifier associated with the entered order")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.participant_id_counterparty = ProtoField.new("Participant Id Counterparty", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.participantidcounterparty", ftypes.STRING, nil, nil, nil, "Participant ID, counterparty. NOTE: Will be set to blank (space) for anonymous markets")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.participant_id_owner = ProtoField.new("Participant Id Owner", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.participantidowner", ftypes.STRING, nil, nil, nil, "Participant ID, owner. NOTE: Will be set to blank (space) for anonymous markets")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.price = ProtoField.new("Price", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.price", ftypes.INT32, nil, nil, nil, "The display price of the new order. See Data Types for field processing notes")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.price_from = ProtoField.new("Price From", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.pricefrom", ftypes.INT32, nil, nil, nil, "Start of price range for this entry")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.price_stabilization = ProtoField.new("Price Stabilization", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.pricestabilization", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "Price Stabilization (value 8)")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.price_to = ProtoField.new("Price To", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.priceto", ftypes.INT32, nil, nil, nil, "End of price range for this entry. Zero (0) means infinity")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.printable = ProtoField.new("Printable", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.printable", ftypes.STRING, nil, nil, nil, "Indicates if the trade should be included in trade tickers and volume calculations. Values: N = non-printable, Y = printable")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.quantity = ProtoField.new("Quantity", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.quantity", ftypes.UINT64, nil, nil, nil, "The visible quantity of the order. NOTE: Orders with an undisclosed quantity will have this field set to 0")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.reserved_1 = ProtoField.new("Reserved 1", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.reserved_4_a = ProtoField.new("Reserved 4 A", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.reserved4a", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.reserved_4_b = ProtoField.new("Reserved 4 B", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.reserved4b", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.reserved_5 = ProtoField.new("Reserved 5", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.reserved5", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.reserved_7 = ProtoField.new("Reserved 7", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.reserved7", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.reserved_8_a = ProtoField.new("Reserved 8 A", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.reserved8a", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.reserved_8_b = ProtoField.new("Reserved 8 B", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.reserved8b", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.reserved_bits_15_to_16 = ProtoField.new("Reserved Bits 15 To 16", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.reservedbits15to16", ftypes.UINT16, nil, base.DEC, 0xC000, "Reserved, values 16384 and above are not stated")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.reserved_bits_7_to_10 = ProtoField.new("Reserved Bits 7 To 10", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.reservedbits7to10", ftypes.UINT16, nil, base.DEC, 0x03C0, "Reserved, values 64 through 512 are not stated")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.round_lot_size = ProtoField.new("Round Lot Size", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.roundlotsize", ftypes.UINT32, nil, nil, nil, "Indicates the quantity that represents a round lot for the issue")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.second_utc = ProtoField.new("Second", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.second.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Unix time (number of seconds since 1970-01-01 00:00:00 UTC)")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.second = ProtoField.new("Second", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.second", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Unix time (number of seconds since 1970-01-01 00:00:00 UTC)")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.sequence_number = ProtoField.new("Sequence Number", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.session = ProtoField.new("Session", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.short_sell = ProtoField.new("Short Sell", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.shortsell", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "Short Sell (value 2)")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.side = ProtoField.new("Side", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.side", ftypes.STRING, nil, nil, nil, "The type of order. Values: B = buy order, S = sell order")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.state_name = ProtoField.new("State Name", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.statename", ftypes.STRING, nil, nil, nil, "Name of Order Book State")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.stressed_market = ProtoField.new("Stressed Market", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.stressedmarket", ftypes.STRING, nil, nil, nil, "Values: Y = Yes, stressed market is active. N = No, stressed market is not active")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.symbol = ProtoField.new("Symbol", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.symbol", ftypes.STRING, nil, nil, nil, "Security short name")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.tick_size = ProtoField.new("Tick Size", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.ticksize", ftypes.INT64, nil, nil, nil, "Tick Size for the given price range")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.trade_price = ProtoField.new("Trade Price", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.tradeprice", ftypes.INT32)
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.trading_currency = ProtoField.new("Trading Currency", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.tradingcurrency", ftypes.STRING)
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.undisclosed = ProtoField.new("Undisclosed", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.undisclosed", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "Undisclosed (value 32)")

-- Nasdaq NordicDerivatives DepthOfBook Itch 2.22.4 Framing
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.message = ProtoField.new("Message", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.message_header = ProtoField.new("Message Header", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.packet = ProtoField.new("Packet", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.packet_header = ProtoField.new("Packet Header", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")

-- Nasdaq NordicDerivatives DepthOfBook 2.22.4 Application Messages
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.add_order_no_mpid_attribution = ProtoField.new("Add Order No Mpid Attribution", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.addordernompidattribution", ftypes.STRING, nil, nil, nil, "Add Order Message. Indicates that a new order has been accepted by the Genium INET Trading system and was added to the displayable book. Generated for unattributed orders")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.add_order_with_mpid_attribution = ProtoField.new("Add Order With Mpid Attribution", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.addorderwithmpidattribution", ftypes.STRING, nil, nil, nil, "Add Order Message. Indicates that a new order has been accepted by the Genium INET Trading system and was added to the displayable book. Generated for attributed orders and quotations")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.combination_order_book_directory = ProtoField.new("Combination Order Book Directory", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.combinationorderbookdirectory", ftypes.STRING, nil, nil, nil, "Specialized directory message used when Combination order books are traded in the marketplace. It represents both standard combinations defined by the exchange and tailor-made combinations created by members. Intra-day transmissions may occur when new combination order books are added, typically for tailor-made combinations")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.equilibrium_price_update = ProtoField.new("Equilibrium Price Update", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.equilibriumpriceupdate", ftypes.STRING, nil, nil, nil, "Used when auctions occur. The message provides the changes in equilibrium price. If any Price field has bit 31 set (the highest bit, MIN_INT) while all other bits are zero (decimal -2147483648), this means that no price is available")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.exceptional_market_message = ProtoField.new("Exceptional Market Message", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.exceptionalmarketmessage", ftypes.STRING, nil, nil, nil, "The Exceptional Market Message is sent whenever the Exceptional Market state has changed")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.order_book_directory = ProtoField.new("Order Book Directory", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.orderbookdirectory", ftypes.STRING, nil, nil, nil, "At the start of each trading day, Order book directory messages are disseminated for all active securities, including halted securities, in the Genium INET Trading system. Intra-day transmissions of this message may occur when new order books are added to the system; updates to existing order books may also be represented by intra-day Order book Directory messages")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.order_book_state_message = ProtoField.new("Order Book State Message", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.orderbookstatemessage", ftypes.STRING, nil, nil, nil, "The Order book state message relays information on state changes")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.order_delete_message = ProtoField.new("Order Delete Message", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.orderdeletemessage", ftypes.STRING, nil, nil, nil, "Sent whenever an order on the book is being deleted. Order Deletes are also sent when an order with an undisclosed quantity is fully filled, when orders are suspended due to connection loss, and for all existing orders prior to an auction where market by order dissemination is disabled")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.order_executed_message = ProtoField.new("Order Executed Message", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "Sent whenever an order on the book is executed in whole or in part. Multiple Order Executed Messages on the same order are cumulative")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.order_executed_with_price_message = ProtoField.new("Order Executed With Price Message", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.orderexecutedwithpricemessage", ftypes.STRING, nil, nil, nil, "Sent in the relatively rare event that an order on the book is executed in whole or in part with a price different than the initial display price. Combination orders on the book that execute are always represented by this message, with the Printable flag set to N")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.order_replace_message = ProtoField.new("Order Replace Message", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.orderreplacemessage", ftypes.STRING, nil, nil, nil, "Sent whenever an existing order on the book has been modified through an alter action. The Side, Order book ID and attribution (if any) remain the same as the original order. NOTE: The Order Replace Message is not used, it remains in the ITCH specification for future reference")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.quote_request_message = ProtoField.new("Quote Request Message", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.quoterequestmessage", ftypes.STRING, nil, nil, nil, "Used to publish Quote Requests from clients")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.seconds_message = ProtoField.new("Seconds Message", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.secondsmessage", ftypes.STRING, nil, nil, nil, "This message is sent every second for which at least one ITCH message is being generated. The message contains the number of seconds since the start of 1970-01-01 00:00:00 UTC, also called Unix Time")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.stressed_market_message = ProtoField.new("Stressed Market Message", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.stressedmarketmessage", ftypes.STRING, nil, nil, nil, "The Stressed Market Message is sent whenever the Stressed Market state has changed")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.systemeventmessage", ftypes.STRING, nil, nil, nil, "The system event message type is used to signal a market or data feed handler event")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.tick_size_table_entry = ProtoField.new("Tick Size Table Entry", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.ticksizetableentry", ftypes.STRING, nil, nil, nil, "Contains information on a tick size for a price range. Together, all Tick Size messages with the same order book ID form a complete Tick Size Table. The number of decimals in prices are given by the Order Book Directory message for this order book")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.trade_message = ProtoField.new("Trade Message", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.trademessage", ftypes.STRING, nil, nil, nil, "Provides execution details for normal match events involving non-displayable order types, and is also used to publish individual cross trades")

-- Nasdaq NordicDerivatives DepthOfBook 2.22.4 Session Messages
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.heartbeat = ProtoField.new("Heartbeat", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")

-- Nasdaq NordicDerivatives DepthOfBook Itch 2.22.4 Generated Fields
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.message_index = ProtoField.new("Message Index", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.messageindex", ftypes.UINT16)
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.messagesequencenumber", ftypes.UINT64)
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.nordicderivatives.depthofbook.itch.v2.22.4.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Nasdaq NordicDerivatives DepthOfBook Itch 2.22.4 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nasdaq NordicDerivatives DepthOfBook Itch 2.22.4 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.padding = false
show.indexes = true
show.sequences = true

-- Register Nasdaq NordicDerivatives DepthOfBook Itch 2.22.4 Show Options
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.prefs.show_headers then
    show.headers = omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.prefs.show_headers
  end
  if show.padding ~= omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.prefs.show_padding then
    show.padding = omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.prefs.show_padding
  end
  if show.structs ~= omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.prefs.show_structs then
    show.structs = omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.prefs.show_indexes then
    show.indexes = omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.prefs.show_indexes
  end
  if show.sequences ~= omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.prefs.show_sequences then
    show.sequences = omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.prefs.show_sequences
  end
  if nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp_format ~= omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.prefs.timestamp_format then
    nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp_format = omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.prefs.timestamp_format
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
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.conversation = {}
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.conversation.data = function(packet)
  local key = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.conversation.key(packet)
  local data = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.conversation.flows[key]
  if data == nil then
    data = { second = { last = nil, frames = {} } }
    nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.conversation.current = nil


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
-- Nasdaq NordicDerivatives DepthOfBook Itch 2.22.4 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Available Ask Quantity At Equilibrium Price: Quantity at equilibrium price on the ask side

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.available_ask_quantity_at_equilibrium_price = {}

-- Size: Available Ask Quantity At Equilibrium Price
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.available_ask_quantity_at_equilibrium_price.size = 8

-- Parse: Available Ask Quantity At Equilibrium Price
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.available_ask_quantity_at_equilibrium_price.parse = TvbRange.uint64

-- Display: Available Ask Quantity At Equilibrium Price
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.available_ask_quantity_at_equilibrium_price.display = function(value)
  return "Available Ask Quantity At Equilibrium Price: "..value
end

-- Dissect: Available Ask Quantity At Equilibrium Price
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.available_ask_quantity_at_equilibrium_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.available_ask_quantity_at_equilibrium_price.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.available_ask_quantity_at_equilibrium_price.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.available_ask_quantity_at_equilibrium_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.available_ask_quantity_at_equilibrium_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Available Bid Quantity At Equilibrium Price: Quantity at equilibrium price on the bid side

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.available_bid_quantity_at_equilibrium_price = {}

-- Size: Available Bid Quantity At Equilibrium Price
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.available_bid_quantity_at_equilibrium_price.size = 8

-- Parse: Available Bid Quantity At Equilibrium Price
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.available_bid_quantity_at_equilibrium_price.parse = TvbRange.uint64

-- Display: Available Bid Quantity At Equilibrium Price
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.available_bid_quantity_at_equilibrium_price.display = function(value)
  return "Available Bid Quantity At Equilibrium Price: "..value
end

-- Dissect: Available Bid Quantity At Equilibrium Price
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.available_bid_quantity_at_equilibrium_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.available_bid_quantity_at_equilibrium_price.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.available_bid_quantity_at_equilibrium_price.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.available_bid_quantity_at_equilibrium_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.available_bid_quantity_at_equilibrium_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Lot Size: Indicates the number of securities that represents an odd lot for the order book
-- (the document repeats the Odd Lot Size wording for this block lot field). NOTE: A value of 0
-- indicates that this lot type is undefined for the order book

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.block_lot_size = {}

-- Size: Block Lot Size
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.block_lot_size.size = 4

-- Parse: Block Lot Size
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.block_lot_size.parse = TvbRange.uint

-- Display: Block Lot Size
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.block_lot_size.display = function(value)
  return "Block Lot Size: "..value
end

-- Dissect: Block Lot Size
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.block_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.block_lot_size.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.block_lot_size.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.block_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.block_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Equilibrium Price

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.equilibrium_price = {}

-- Size: Equilibrium Price
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.equilibrium_price.size = 4

-- Parse: Equilibrium Price
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.equilibrium_price.parse = TvbRange.int

-- Display: Equilibrium Price
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.equilibrium_price.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Equilibrium Price: No Price"
  end

  return "Equilibrium Price: "..value
end

-- Dissect: Equilibrium Price
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.equilibrium_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.equilibrium_price.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.equilibrium_price.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.equilibrium_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.equilibrium_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: The system supports the following event codes on a daily basis: O = Start of
-- Messages. Outside of time stamp messages, the start of day message is the first message sent in
-- any trading day. C = End of Messages. This is always the last message sent in any trading day

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.event_code = {}

-- Size: Event Code
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.event_code.size = 1

-- Parse: Event Code
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["C"] = "Event Code: End Of Messages (C)",
}

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.event_code.display = function(value)
  return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.event_code.parse(range, ENC_ISO_8859_1)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exceptional Market: Values: Y = Yes, exceptional market is active. N = No, exceptional market is
-- not active

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.exceptional_market = {}

-- Size: Exceptional Market
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.exceptional_market.size = 1

-- Parse: Exceptional Market
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.exceptional_market.parse = TvbRange.string

-- Display: Exceptional Market
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.exceptional_market.labels = {
  ["Y"] = "Exceptional Market: Yes (Y)",
  ["N"] = "Exceptional Market: No (N)",
}

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.exceptional_market.display = function(value)
  return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.exceptional_market.labels[value] or "Exceptional Market: Unknown("..value..")"
end

-- Dissect: Exceptional Market
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.exceptional_market.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.exceptional_market.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.exceptional_market.parse(range, ENC_ISO_8859_1)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.exceptional_market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.exceptional_market, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Quantity: The quantity being executed

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.executed_quantity = {}

-- Size: Executed Quantity
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.executed_quantity.size = 8

-- Parse: Executed Quantity
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.executed_quantity.parse = TvbRange.uint64

-- Display: Executed Quantity
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.executed_quantity.display = function(value)
  return "Executed Quantity: "..value
end

-- Dissect: Executed Quantity
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.executed_quantity.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.executed_quantity.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.executed_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Product: Financial product of the order book

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.financial_product = {}

-- Size: Financial Product
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.financial_product.size = 1

-- Parse: Financial Product
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.financial_product.parse = TvbRange.uint

-- Display: Financial Product
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.financial_product.labels = {
  [1] = "Financial Product: Option (1)",
  [2] = "Financial Product: Forward (2)",
  [3] = "Financial Product: Future (3)",
  [4] = "Financial Product: Fra (4)",
  [5] = "Financial Product: Cash (5)",
  [6] = "Financial Product: Payment (6)",
  [7] = "Financial Product: Exchange Rate (7)",
  [8] = "Financial Product: Interest Rate Swap (8)",
  [9] = "Financial Product: Repo (9)",
  [10] = "Financial Product: Synthetic Box Leg Or Reference (10)",
  [11] = "Financial Product: Standard Combination (11)",
  [12] = "Financial Product: Guarantee (12)",
  [13] = "Financial Product: Otc General (13)",
  [14] = "Financial Product: Equity Warrant (14)",
  [15] = "Financial Product: Security Lending (15)",
  [16] = "Financial Product: Non Deliverable Rolling Spot (16)",
  [17] = "Financial Product: Strip (17)",
}

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.financial_product.display = function(value)
  return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.financial_product.labels[value] or "Financial Product: Unknown("..value..")"
end

-- Dissect: Financial Product
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.financial_product.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.financial_product.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.financial_product.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.financial_product.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.financial_product, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Isin: ISIN code identifying security

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.isin = {}

-- Size: Isin
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.isin.size = 12

-- Display: Isin
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.isin.display = function(value)
  return "Isin: "..value
end

-- Dissect: Isin
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.isin.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.isin.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.isin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.isin, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 1 Ratio: Leg ratio

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_ratio = {}

-- Size: Leg 1 Ratio
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_ratio.size = 4

-- Parse: Leg 1 Ratio
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_ratio.parse = TvbRange.uint

-- Display: Leg 1 Ratio
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_ratio.display = function(value)
  return "Leg 1 Ratio: "..value
end

-- Dissect: Leg 1 Ratio
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_ratio.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_ratio.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_ratio.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.leg_1_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 1 Side: Leg side. Values: B = As Defined, C = Opposite

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_side = {}

-- Size: Leg 1 Side
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_side.size = 1

-- Parse: Leg 1 Side
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_side.parse = TvbRange.string

-- Display: Leg 1 Side
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_side.labels = {
  ["B"] = "Leg 1 Side: As Defined (B)",
  ["C"] = "Leg 1 Side: Opposite (C)",
}

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_side.display = function(value)
  return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_side.labels[value] or "Leg 1 Side: Unknown("..value..")"
end

-- Dissect: Leg 1 Side
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_side.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_side.parse(range, ENC_ISO_8859_1)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.leg_1_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 1 Symbol: Leg Symbol

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_symbol = {}

-- Size: Leg 1 Symbol
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_symbol.size = 32

-- Display: Leg 1 Symbol
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_symbol.display = function(value)
  return "Leg 1 Symbol: "..value
end

-- Dissect: Leg 1 Symbol
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.leg_1_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 2 Ratio: Leg ratio

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_ratio = {}

-- Size: Leg 2 Ratio
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_ratio.size = 4

-- Parse: Leg 2 Ratio
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_ratio.parse = TvbRange.uint

-- Display: Leg 2 Ratio
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_ratio.display = function(value)
  return "Leg 2 Ratio: "..value
end

-- Dissect: Leg 2 Ratio
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_ratio.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_ratio.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_ratio.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.leg_2_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 2 Side: Leg side. Values: B = As Defined, C = Opposite

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_side = {}

-- Size: Leg 2 Side
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_side.size = 1

-- Parse: Leg 2 Side
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_side.parse = TvbRange.string

-- Display: Leg 2 Side
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_side.labels = {
  ["B"] = "Leg 2 Side: As Defined (B)",
  ["C"] = "Leg 2 Side: Opposite (C)",
}

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_side.display = function(value)
  return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_side.labels[value] or "Leg 2 Side: Unknown("..value..")"
end

-- Dissect: Leg 2 Side
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_side.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_side.parse(range, ENC_ISO_8859_1)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.leg_2_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 2 Symbol: Leg Symbol

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_symbol = {}

-- Size: Leg 2 Symbol
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_symbol.size = 32

-- Display: Leg 2 Symbol
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_symbol.display = function(value)
  return "Leg 2 Symbol: "..value
end

-- Dissect: Leg 2 Symbol
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.leg_2_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 3 Ratio: Leg ratio

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_ratio = {}

-- Size: Leg 3 Ratio
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_ratio.size = 4

-- Parse: Leg 3 Ratio
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_ratio.parse = TvbRange.uint

-- Display: Leg 3 Ratio
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_ratio.display = function(value)
  return "Leg 3 Ratio: "..value
end

-- Dissect: Leg 3 Ratio
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_ratio.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_ratio.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_ratio.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.leg_3_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 3 Side: Leg side. Values: B = As Defined, C = Opposite

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_side = {}

-- Size: Leg 3 Side
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_side.size = 1

-- Parse: Leg 3 Side
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_side.parse = TvbRange.string

-- Display: Leg 3 Side
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_side.labels = {
  ["B"] = "Leg 3 Side: As Defined (B)",
  ["C"] = "Leg 3 Side: Opposite (C)",
}

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_side.display = function(value)
  return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_side.labels[value] or "Leg 3 Side: Unknown("..value..")"
end

-- Dissect: Leg 3 Side
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_side.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_side.parse(range, ENC_ISO_8859_1)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.leg_3_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 3 Symbol: Leg Symbol

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_symbol = {}

-- Size: Leg 3 Symbol
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_symbol.size = 32

-- Display: Leg 3 Symbol
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_symbol.display = function(value)
  return "Leg 3 Symbol: "..value
end

-- Dissect: Leg 3 Symbol
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.leg_3_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 4 Ratio: Leg ratio

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_ratio = {}

-- Size: Leg 4 Ratio
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_ratio.size = 4

-- Parse: Leg 4 Ratio
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_ratio.parse = TvbRange.uint

-- Display: Leg 4 Ratio
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_ratio.display = function(value)
  return "Leg 4 Ratio: "..value
end

-- Dissect: Leg 4 Ratio
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_ratio.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_ratio.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_ratio.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.leg_4_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 4 Side: Leg side. Values: B = As Defined, C = Opposite

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_side = {}

-- Size: Leg 4 Side
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_side.size = 1

-- Parse: Leg 4 Side
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_side.parse = TvbRange.string

-- Display: Leg 4 Side
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_side.labels = {
  ["B"] = "Leg 4 Side: As Defined (B)",
  ["C"] = "Leg 4 Side: Opposite (C)",
}

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_side.display = function(value)
  return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_side.labels[value] or "Leg 4 Side: Unknown("..value..")"
end

-- Dissect: Leg 4 Side
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_side.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_side.parse(range, ENC_ISO_8859_1)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.leg_4_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 4 Symbol: Leg Symbol

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_symbol = {}

-- Size: Leg 4 Symbol
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_symbol.size = 32

-- Display: Leg 4 Symbol
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_symbol.display = function(value)
  return "Leg 4 Symbol: "..value
end

-- Dissect: Leg 4 Symbol
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.leg_4_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Long Name: Human-readable long name of security

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.long_name = {}

-- Size: Long Name
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.long_name.size = 32

-- Display: Long Name
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.long_name.display = function(value)
  return "Long Name: "..value
end

-- Dissect: Long Name
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.long_name.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.long_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.long_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.long_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lot Type: Lot Type. Values: 0 = Undefined, 1 = Odd Lot, 2 = Round Lot, 3 = Block Lot, 4 = All or
-- None Lot

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.lot_type = {}

-- Size: Lot Type
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.lot_type.size = 1

-- Parse: Lot Type
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.lot_type.parse = TvbRange.uint

-- Display: Lot Type
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.lot_type.labels = {
  [0] = "Lot Type: Undefined (0)",
  [1] = "Lot Type: Odd Lot (1)",
  [2] = "Lot Type: Round Lot (2)",
  [3] = "Lot Type: Block Lot (3)",
  [4] = "Lot Type: All Or None Lot (4)",
}

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.lot_type.display = function(value)
  return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.lot_type.labels[value] or "Lot Type: Unknown("..value..")"
end

-- Dissect: Lot Type
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.lot_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.lot_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.lot_type.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.lot_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.lot_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Id: Assigned by the system to each match executed

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.match_id = {}

-- Size: Match Id
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.match_id.size = 12

-- Parse: Match Id
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.match_id.parse = TvbRange.bytes

-- Display: Match Id
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.match_id.display = function(value)
  return "Match Id: "..value
end

-- Dissect: Match Id
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.match_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.match_id.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.match_id.parse(range):tohex(false, " ")
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.match_id, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_count = {}

-- Size: Message Count
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_count.size = 2

-- Parse: Message Count
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_count.parse = TvbRange.uint

-- Display: Message Count
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_count.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_count.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_length = {}

-- Size: Message Length
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_length.size = 2

-- Parse: Message Length
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_length.parse = TvbRange.uint

-- Display: Message Length
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_length.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_length.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_type = {}

-- Size: Message Type
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_type.size = 1

-- Parse: Message Type
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_type.parse = TvbRange.string

-- Display: Message Type
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_type.labels = {
  ["T"] = "Message Type: Seconds Message (T)",
  ["R"] = "Message Type: Order Book Directory (R)",
  ["M"] = "Message Type: Combination Order Book Directory (M)",
  ["L"] = "Message Type: Tick Size Table Entry (L)",
  ["S"] = "Message Type: System Event Message (S)",
  ["O"] = "Message Type: Order Book State Message (O)",
  ["K"] = "Message Type: Stressed Market Message (K)",
  ["X"] = "Message Type: Exceptional Market Message (X)",
  ["A"] = "Message Type: Add Order No Mpid Attribution (A)",
  ["F"] = "Message Type: Add Order With Mpid Attribution (F)",
  ["E"] = "Message Type: Order Executed Message (E)",
  ["C"] = "Message Type: Order Executed With Price Message (C)",
  ["U"] = "Message Type: Order Replace Message (U)",
  ["D"] = "Message Type: Order Delete Message (D)",
  ["P"] = "Message Type: Trade Message (P)",
  ["Z"] = "Message Type: Equilibrium Price Update (Z)",
  ["q"] = "Message Type: Quote Request Message (q)",
}

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_type.display = function(value)
  return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_type.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: Timestamp - Nanoseconds. Nanoseconds portion of the timestamp

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds = {}

-- Size: Nanoseconds
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds.size = 4

-- Parse: Nanoseconds
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Order Book Position: New Rank within order book. See Appendix A, How to Build an Order Book
-- View

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.new_order_book_position = {}

-- Size: New Order Book Position
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.new_order_book_position.size = 4

-- Parse: New Order Book Position
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.new_order_book_position.parse = TvbRange.uint

-- Display: New Order Book Position
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.new_order_book_position.display = function(value)
  return "New Order Book Position: "..value
end

-- Dissect: New Order Book Position
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.new_order_book_position.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.new_order_book_position.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.new_order_book_position.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.new_order_book_position.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.new_order_book_position, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nominal Value

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nominal_value = {}

-- Size: Nominal Value
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nominal_value.size = 8

-- Parse: Nominal Value
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nominal_value.parse = TvbRange.uint64

-- Display: Nominal Value
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nominal_value.display = function(value)
  return "Nominal Value: "..value
end

-- Dissect: Nominal Value
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nominal_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nominal_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nominal_value.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nominal_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.nominal_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Decimals In Nominal Value

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.number_of_decimals_in_nominal_value = {}

-- Size: Number Of Decimals In Nominal Value
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.number_of_decimals_in_nominal_value.size = 2

-- Parse: Number Of Decimals In Nominal Value
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.number_of_decimals_in_nominal_value.parse = TvbRange.uint

-- Display: Number Of Decimals In Nominal Value
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.number_of_decimals_in_nominal_value.display = function(value)
  return "Number Of Decimals In Nominal Value: "..value
end

-- Dissect: Number Of Decimals In Nominal Value
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.number_of_decimals_in_nominal_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.number_of_decimals_in_nominal_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.number_of_decimals_in_nominal_value.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.number_of_decimals_in_nominal_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.number_of_decimals_in_nominal_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Decimals In Price: Number of decimals used in price for this order book. NOTE: A value
-- of 256 means that the instrument is traded in fractions (each fraction is 1/256)

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.number_of_decimals_in_price = {}

-- Size: Number Of Decimals In Price
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.number_of_decimals_in_price.size = 2

-- Parse: Number Of Decimals In Price
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.number_of_decimals_in_price.parse = TvbRange.uint

-- Display: Number Of Decimals In Price
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.number_of_decimals_in_price.display = function(value)
  return "Number Of Decimals In Price: "..value
end

-- Dissect: Number Of Decimals In Price
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.number_of_decimals_in_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.number_of_decimals_in_price.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.number_of_decimals_in_price.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.number_of_decimals_in_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.number_of_decimals_in_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Occurred At Cross: Values: Y = Yes, trade occurred at the cross. N = No, trade occurred at
-- continuous market

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.occurred_at_cross = {}

-- Size: Occurred At Cross
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.occurred_at_cross.size = 1

-- Parse: Occurred At Cross
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.occurred_at_cross.parse = TvbRange.string

-- Display: Occurred At Cross
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.occurred_at_cross.labels = {
  ["Y"] = "Occurred At Cross: Yes (Y)",
  ["N"] = "Occurred At Cross: No (N)",
}

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.occurred_at_cross.display = function(value)
  return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.occurred_at_cross.labels[value] or "Occurred At Cross: Unknown("..value..")"
end

-- Dissect: Occurred At Cross
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.occurred_at_cross.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.occurred_at_cross.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.occurred_at_cross.parse(range, ENC_ISO_8859_1)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.occurred_at_cross.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.occurred_at_cross, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Size: Indicates the number of securities that represent an odd lot for the order book.
-- NOTE: A value of 0 indicates that this lot type is undefined for the order book

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.odd_lot_size = {}

-- Size: Odd Lot Size
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.odd_lot_size.size = 4

-- Parse: Odd Lot Size
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.odd_lot_size.parse = TvbRange.uint

-- Display: Odd Lot Size
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.odd_lot_size.display = function(value)
  return "Odd Lot Size: "..value
end

-- Dissect: Odd Lot Size
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.odd_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.odd_lot_size.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.odd_lot_size.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.odd_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.odd_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Book Id: Denotes the primary identifier of an order book. NOTE: Expired Order book IDs may
-- be reused for new instruments

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id = {}

-- Size: Order Book Id
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.size = 4

-- Parse: Order Book Id
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.parse = TvbRange.uint

-- Display: Order Book Id
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.display = function(value)
  return "Order Book Id: "..value
end

-- Dissect: Order Book Id
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.order_book_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Book Position: Rank within order book. See Appendix A, How to Build an Order Book View

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_position = {}

-- Size: Order Book Position
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_position.size = 4

-- Parse: Order Book Position
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_position.parse = TvbRange.uint

-- Display: Order Book Position
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_position.display = function(value)
  return "Order Book Position: "..value
end

-- Dissect: Order Book Position
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_position.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_position.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_position.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_position.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.order_book_position, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: The identifier assigned to the new order. NOTE: The number is only unique per Order
-- book and side

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_id = {}

-- Size: Order Id
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_id.size = 8

-- Parse: Order Id
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_id.parse = TvbRange.uint64

-- Display: Order Id
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_id.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_id.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id: Market participant identifier associated with the entered order

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id = {}

-- Size: Participant Id
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id.size = 7

-- Display: Participant Id
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id.display = function(value)
  return "Participant Id: "..value
end

-- Dissect: Participant Id
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id Counterparty: Participant ID, counterparty. NOTE: Will be set to blank (space) for
-- anonymous markets

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id_counterparty = {}

-- Size: Participant Id Counterparty
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id_counterparty.size = 7

-- Display: Participant Id Counterparty
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id_counterparty.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Participant Id Counterparty: No Value"
  end

  return "Participant Id Counterparty: "..value
end

-- Dissect: Participant Id Counterparty
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id_counterparty.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id_counterparty.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id_counterparty.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Participant Id Counterparty: No Value"
  end

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.participant_id_counterparty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id Owner: Participant ID, owner. NOTE: Will be set to blank (space) for anonymous
-- markets

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id_owner = {}

-- Size: Participant Id Owner
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id_owner.size = 7

-- Display: Participant Id Owner
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id_owner.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Participant Id Owner: No Value"
  end

  return "Participant Id Owner: "..value
end

-- Dissect: Participant Id Owner
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id_owner.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id_owner.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id_owner.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Participant Id Owner: No Value"
  end

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.participant_id_owner, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: The display price of the new order. See Data Types for field processing notes

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price = {}

-- Size: Price
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price.size = 4

-- Parse: Price
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price.parse = TvbRange.int

-- Display: Price
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Price: Market Order"
  end

  return "Price: "..value
end

-- Dissect: Price
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price From: Start of price range for this entry

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price_from = {}

-- Size: Price From
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price_from.size = 4

-- Parse: Price From
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price_from.parse = TvbRange.int

-- Display: Price From
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price_from.display = function(value)
  return "Price From: "..value
end

-- Dissect: Price From
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price_from.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price_from.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price_from.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price_from.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.price_from, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price To: End of price range for this entry. Zero (0) means infinity

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price_to = {}

-- Size: Price To
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price_to.size = 4

-- Parse: Price To
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price_to.parse = TvbRange.int

-- Display: Price To
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price_to.display = function(value)
  return "Price To: "..value
end

-- Dissect: Price To
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price_to.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price_to.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price_to.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price_to.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.price_to, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Printable: Indicates if the trade should be included in trade tickers and volume calculations.
-- Values: N = non-printable, Y = printable

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.printable = {}

-- Size: Printable
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.printable.size = 1

-- Parse: Printable
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.printable.parse = TvbRange.string

-- Display: Printable
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.printable.labels = {
  ["N"] = "Printable: Non Printable (N)",
  ["Y"] = "Printable: Printable (Y)",
}

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.printable.display = function(value)
  return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.printable.labels[value] or "Printable: Unknown("..value..")"
end

-- Dissect: Printable
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.printable.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.printable.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.printable.parse(range, ENC_ISO_8859_1)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.printable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.printable, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: The visible quantity of the order. NOTE: Orders with an undisclosed quantity will have
-- this field set to 0

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quantity = {}

-- Size: Quantity
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quantity.size = 8

-- Parse: Quantity
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quantity.parse = TvbRange.uint64

-- Display: Quantity
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quantity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quantity.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quantity.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_1 = {}

-- Size: Reserved 1
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_1.size = 1

-- Parse: Reserved 1
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_1.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_1.parse(range):tohex(false, " ")
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 4 A: Reserved

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_4_a = {}

-- Size: Reserved 4 A
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_4_a.size = 4

-- Parse: Reserved 4 A
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_4_a.parse = TvbRange.bytes

-- Display: Reserved 4 A
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_4_a.display = function(value)
  return "Reserved 4 A: "..value
end

-- Dissect: Reserved 4 A
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_4_a.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_4_a.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_4_a.parse(range):tohex(false, " ")
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_4_a.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.reserved_4_a, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 4 B: Reserved

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_4_b = {}

-- Size: Reserved 4 B
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_4_b.size = 4

-- Parse: Reserved 4 B
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_4_b.parse = TvbRange.bytes

-- Display: Reserved 4 B
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_4_b.display = function(value)
  return "Reserved 4 B: "..value
end

-- Dissect: Reserved 4 B
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_4_b.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_4_b.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_4_b.parse(range):tohex(false, " ")
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_4_b.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.reserved_4_b, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 5: Reserved

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_5 = {}

-- Size: Reserved 5
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_5.size = 5

-- Parse: Reserved 5
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_5.parse = TvbRange.bytes

-- Display: Reserved 5
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_5.display = function(value)
  return "Reserved 5: "..value
end

-- Dissect: Reserved 5
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_5.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_5.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_5.parse(range):tohex(false, " ")
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_5.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.reserved_5, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 7: Reserved

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_7 = {}

-- Size: Reserved 7
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_7.size = 7

-- Parse: Reserved 7
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_7.parse = TvbRange.bytes

-- Display: Reserved 7
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_7.display = function(value)
  return "Reserved 7: "..value
end

-- Dissect: Reserved 7
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_7.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_7.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_7.parse(range):tohex(false, " ")
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_7.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.reserved_7, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 8 A: Reserved

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_8_a = {}

-- Size: Reserved 8 A
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_8_a.size = 8

-- Parse: Reserved 8 A
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_8_a.parse = TvbRange.bytes

-- Display: Reserved 8 A
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_8_a.display = function(value)
  return "Reserved 8 A: "..value
end

-- Dissect: Reserved 8 A
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_8_a.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_8_a.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_8_a.parse(range):tohex(false, " ")
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_8_a.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.reserved_8_a, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 8 B: Reserved

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_8_b = {}

-- Size: Reserved 8 B
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_8_b.size = 8

-- Parse: Reserved 8 B
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_8_b.parse = TvbRange.bytes

-- Display: Reserved 8 B
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_8_b.display = function(value)
  return "Reserved 8 B: "..value
end

-- Dissect: Reserved 8 B
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_8_b.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_8_b.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_8_b.parse(range):tohex(false, " ")
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_8_b.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.reserved_8_b, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Indicates the quantity that represents a round lot for the issue

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.round_lot_size = {}

-- Size: Round Lot Size
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.round_lot_size.size = 4

-- Parse: Round Lot Size
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.round_lot_size.parse = TvbRange.uint

-- Display: Round Lot Size
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.round_lot_size.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.round_lot_size.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Second: Unix time (number of seconds since 1970-01-01 00:00:00 UTC)

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.second = {}

-- Size: Second
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.second.size = 4

-- Parse: Second
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.second.parse = TvbRange.uint

-- Store: Second
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.second.current = nil

-- Generated: Second
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.second.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.second
  if nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp_format == 3 then field = omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.second_utc end
  local second = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(second)
end

-- Dissect: Second
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.second.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.second.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.second.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.second
  if nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp_format == 3 then field = omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.second_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.sequence_number = {}

-- Size: Sequence Number
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.sequence_number.size = 8

-- Parse: Sequence Number
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.sequence_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.sequence_number.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.session = {}

-- Size: Session
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.session.size = 10

-- Display: Session
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.session.size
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

  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: The type of order. Values: B = buy order, S = sell order

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.side = {}

-- Size: Side
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.side.size = 1

-- Parse: Side
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.side.parse = TvbRange.string

-- Display: Side
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.side.display = function(value)
  if value == "B" then
    return "Side: Buy (B)"
  end
  if value == "S" then
    return "Side: Sell (S)"
  end
  if value == "C" then
    return "Side: Request For Cross (C)"
  end
  if value == " " then
    return "Side: Blank (<whitespace>)"
  end

  return "Side: Unknown("..value..")"
end

-- Dissect: Side
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.side.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.side.parse(range, ENC_ISO_8859_1)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- State Name: Name of Order Book State

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.state_name = {}

-- Size: State Name
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.state_name.size = 20

-- Display: State Name
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.state_name.display = function(value)
  return "State Name: "..value
end

-- Dissect: State Name
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.state_name.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.state_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.state_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.state_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stressed Market: Values: Y = Yes, stressed market is active. N = No, stressed market is not
-- active

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.stressed_market = {}

-- Size: Stressed Market
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.stressed_market.size = 1

-- Parse: Stressed Market
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.stressed_market.parse = TvbRange.string

-- Display: Stressed Market
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.stressed_market.labels = {
  ["Y"] = "Stressed Market: Yes (Y)",
  ["N"] = "Stressed Market: No (N)",
}

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.stressed_market.display = function(value)
  return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.stressed_market.labels[value] or "Stressed Market: Unknown("..value..")"
end

-- Dissect: Stressed Market
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.stressed_market.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.stressed_market.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.stressed_market.parse(range, ENC_ISO_8859_1)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.stressed_market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.stressed_market, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Security short name

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.symbol = {}

-- Size: Symbol
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.symbol.size = 32

-- Display: Symbol
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tick Size: Tick Size for the given price range

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.tick_size = {}

-- Size: Tick Size
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.tick_size.size = 8

-- Parse: Tick Size
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.tick_size.parse = TvbRange.int64

-- Display: Tick Size
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.tick_size.display = function(value)
  return "Tick Size: "..value
end

-- Dissect: Tick Size
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.tick_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.tick_size.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.tick_size.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.tick_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trade_price = {}

-- Size: Trade Price
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trade_price.size = 4

-- Parse: Trade Price
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trade_price.parse = TvbRange.int

-- Display: Trade Price
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Dissect: Trade Price
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trade_price.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trade_price.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Currency

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trading_currency = {}

-- Size: Trading Currency
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trading_currency.size = 3

-- Display: Trading Currency
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trading_currency.display = function(value)
  return "Trading Currency: "..value
end

-- Dissect: Trading Currency
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trading_currency.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trading_currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trading_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.trading_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp = {}

-- Translate: Timestamp
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp.translate = function(nanoseconds, stored_second)
  return UInt64.new(stored_second) * 1000000000 + nanoseconds
end

-- Display: Timestamp
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp.display = function(nanoseconds, stored_second)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_second + math.floor(nanoseconds / 1000000000)
  local fraction = nanoseconds % 1000000000

  local format = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp.composite = function(buffer, offset, stored_second, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds.size
  local range = buffer(offset, length)
  local nanoseconds = range:uint()
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp.translate(nanoseconds, stored_second)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp.display(nanoseconds, stored_second, packet)
  parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.timestamp, range, value, display)

  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.second.generated(stored_second, range, packet, parent)

  display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds.display(nanoseconds)
  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.nanoseconds, range, nanoseconds, display)

  return offset + length, value
end

-- Dissect: Timestamp
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp.dissect = function(buffer, offset, packet, parent)
  if nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp_format ~= 0 then
    local stored_second = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.second.current

    if stored_second ~= nil then
      return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp.composite(buffer, offset, stored_second, packet, parent)
    end
  end

  return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Nasdaq NordicDerivatives DepthOfBook Itch 2.22.4
-----------------------------------------------------------------------

-- ***********************************************************************
-- Quote Request Message: Used to publish Quote Requests from clients

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quote_request_message = {}

-- Size: Quote Request Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quote_request_message.size =
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_7.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_5.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_1.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.side.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quantity.size

-- Display: Quote Request Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quote_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Request Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quote_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.dissect(buffer, index, packet, parent)

  -- Reserved 7: Reserved
  if show.padding then
    index, reserved_7 = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_7.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_7.size
  end

  -- Reserved 5: Reserved
  if show.padding then
    index, reserved_5 = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_5.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_5.size
  end

  -- Reserved 1: Reserved
  if show.padding then
    index, reserved_1 = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_1.size
  end

  -- Side: Alpha
  index, side = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.side.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Request Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quote_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.quote_request_message, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quote_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quote_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quote_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Equilibrium Price Update: Used when auctions occur. The message provides the changes in
-- equilibrium price. If any Price field has bit 31 set (the highest bit, MIN_INT) while all other
-- bits are zero (decimal -2147483648), this means that no price is available

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.equilibrium_price_update = {}

-- Size: Equilibrium Price Update
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.equilibrium_price_update.size =
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.available_bid_quantity_at_equilibrium_price.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.available_ask_quantity_at_equilibrium_price.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.equilibrium_price.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_4_a.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_4_b.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_8_a.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_8_b.size

-- Display: Equilibrium Price Update
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.equilibrium_price_update.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Equilibrium Price Update
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.equilibrium_price_update.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.dissect(buffer, index, packet, parent)

  -- Available Bid Quantity At Equilibrium Price: Numeric
  index, available_bid_quantity_at_equilibrium_price = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.available_bid_quantity_at_equilibrium_price.dissect(buffer, index, packet, parent)

  -- Available Ask Quantity At Equilibrium Price: Numeric
  index, available_ask_quantity_at_equilibrium_price = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.available_ask_quantity_at_equilibrium_price.dissect(buffer, index, packet, parent)

  -- Equilibrium Price: Price
  index, equilibrium_price = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.equilibrium_price.dissect(buffer, index, packet, parent)

  -- Reserved 4 A: Reserved
  if show.padding then
    index, reserved_4_a = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_4_a.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_4_a.size
  end

  -- Reserved 4 B: Reserved
  if show.padding then
    index, reserved_4_b = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_4_b.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_4_b.size
  end

  -- Reserved 8 A: Reserved
  if show.padding then
    index, reserved_8_a = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_8_a.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_8_a.size
  end

  -- Reserved 8 B: Reserved
  if show.padding then
    index, reserved_8_b = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_8_b.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.reserved_8_b.size
  end

  return index
end

-- Dissect: Equilibrium Price Update
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.equilibrium_price_update.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.equilibrium_price_update, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.equilibrium_price_update.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.equilibrium_price_update.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.equilibrium_price_update.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message: Provides execution details for normal match events involving non-displayable order
-- types, and is also used to publish individual cross trades

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trade_message = {}

-- Size: Trade Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trade_message.size =
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.match_id.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.side.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quantity.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trade_price.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id_owner.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id_counterparty.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.printable.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.occurred_at_cross.size

-- Display: Trade Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp.dissect(buffer, index, packet, parent)

  -- Match Id: Numeric
  index, match_id = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.match_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.side.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quantity.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.dissect(buffer, index, packet, parent)

  -- Trade Price: Price
  index, trade_price = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trade_price.dissect(buffer, index, packet, parent)

  -- Participant Id Owner: Alpha
  index, participant_id_owner = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id_owner.dissect(buffer, index, packet, parent)

  -- Participant Id Counterparty: Alpha
  index, participant_id_counterparty = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id_counterparty.dissect(buffer, index, packet, parent)

  -- Printable: Alpha
  index, printable = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.printable.dissect(buffer, index, packet, parent)

  -- Occurred At Cross: Alpha
  index, occurred_at_cross = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.occurred_at_cross.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.trade_message, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Delete Message: Sent whenever an order on the book is being deleted. Order Deletes are also
-- sent when an order with an undisclosed quantity is fully filled, when orders are suspended due to
-- connection loss, and for all existing orders prior to an auction where market by order
-- dissemination is disabled

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_delete_message = {}

-- Size: Order Delete Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_delete_message.size =
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_id.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.side.size

-- Display: Order Delete Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_delete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Delete Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_delete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric
  index, order_id = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_id.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Delete Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_delete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.order_delete_message, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_delete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_delete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_delete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Attributes: Additional order attributes. Applicable types may be defined by the
-- marketplace. The field is a bit map, multiple values may be set simultaneously; 0 = Not
-- applicable

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_attributes = {}

-- Size: Order Attributes
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_attributes.size = 2

-- Parse: Order Attributes
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_attributes.parse = TvbRange.uint

-- Display: Order Attributes
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_attributes.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Force flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Force"
  end
  -- Is Short Sell flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Short Sell"
  end
  -- Is Market Bid flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Market Bid"
  end
  -- Is Price Stabilization flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Price Stabilization"
  end
  -- Is Override Crossing flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Override Crossing"
  end
  -- Is Undisclosed flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Undisclosed"
  end
  -- Is Fill And Kill Immediately flag set?
  if bit.band(value, 0x0400) ~= 0 then
    flags[#flags + 1] = "Fill And Kill Immediately"
  end
  -- Is Firm Color Disabled flag set?
  if bit.band(value, 0x0800) ~= 0 then
    flags[#flags + 1] = "Firm Color Disabled"
  end
  -- Is Convert To Aggressive flag set?
  if bit.band(value, 0x1000) ~= 0 then
    flags[#flags + 1] = "Convert To Aggressive"
  end
  -- Is Bait Implied Order flag set?
  if bit.band(value, 0x2000) ~= 0 then
    flags[#flags + 1] = "Bait Implied Order"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Order Attributes
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_attributes.bits = function(range, value, packet, parent)

  -- Force: 1 Bit
  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.force, range, value)

  -- Short Sell: 1 Bit
  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.short_sell, range, value)

  -- Market Bid: 1 Bit
  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.market_bid, range, value)

  -- Price Stabilization: 1 Bit
  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.price_stabilization, range, value)

  -- Override Crossing: 1 Bit
  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.override_crossing, range, value)

  -- Undisclosed: 1 Bit
  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.undisclosed, range, value)

  -- Reserved Bits 7 To 10: 4 Bit
  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.reserved_bits_7_to_10, range, value)

  -- Fill And Kill Immediately: 1 Bit
  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.fill_and_kill_immediately, range, value)

  -- Firm Color Disabled: 1 Bit
  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.firm_color_disabled, range, value)

  -- Convert To Aggressive: 1 Bit
  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.convert_to_aggressive, range, value)

  -- Bait Implied Order: 1 Bit
  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.bait_implied_order, range, value)

  -- Reserved Bits 15 To 16: 2 Bit
  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.reserved_bits_15_to_16, range, value)
end

-- Dissect: Order Attributes
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_attributes.dissect = function(buffer, offset, packet, parent)
  local size = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_attributes.size
  local range = buffer(offset, size)
  local value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_attributes.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_attributes.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.order_attributes, range, display)

  if show.structs then
    nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_attributes.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Order Replace Message: Sent whenever an existing order on the book has been modified through an
-- alter action. The Side, Order book ID and attribution (if any) remain the same as the original
-- order. NOTE: The Order Replace Message is not used, it remains in the ITCH specification for
-- future reference

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_replace_message = {}

-- Size: Order Replace Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_replace_message.size =
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_id.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.side.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.new_order_book_position.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quantity.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_attributes.size

-- Display: Order Replace Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_replace_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Replace Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_replace_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric
  index, order_id = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_id.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.side.dissect(buffer, index, packet, parent)

  -- New Order Book Position: Numeric
  index, new_order_book_position = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.new_order_book_position.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price.dissect(buffer, index, packet, parent)

  -- Order Attributes: Struct of 12 fields
  index, order_attributes = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_attributes.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Replace Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_replace_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.order_replace_message, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_replace_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_replace_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_replace_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed With Price Message: Sent in the relatively rare event that an order on the book is
-- executed in whole or in part with a price different than the initial display price. Combination
-- orders on the book that execute are always represented by this message, with the Printable flag
-- set to N

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_executed_with_price_message = {}

-- Size: Order Executed With Price Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_executed_with_price_message.size =
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_id.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.side.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.executed_quantity.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.match_id.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id_owner.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id_counterparty.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trade_price.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.occurred_at_cross.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.printable.size

-- Display: Order Executed With Price Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_executed_with_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed With Price Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_executed_with_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric
  index, order_id = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_id.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.side.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Numeric
  index, executed_quantity = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.executed_quantity.dissect(buffer, index, packet, parent)

  -- Match Id: Numeric
  index, match_id = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.match_id.dissect(buffer, index, packet, parent)

  -- Participant Id Owner: Alpha
  index, participant_id_owner = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id_owner.dissect(buffer, index, packet, parent)

  -- Participant Id Counterparty: Alpha
  index, participant_id_counterparty = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id_counterparty.dissect(buffer, index, packet, parent)

  -- Trade Price: Price
  index, trade_price = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trade_price.dissect(buffer, index, packet, parent)

  -- Occurred At Cross: Alpha
  index, occurred_at_cross = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.occurred_at_cross.dissect(buffer, index, packet, parent)

  -- Printable: Alpha
  index, printable = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.printable.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed With Price Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_executed_with_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.order_executed_with_price_message, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_executed_with_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_executed_with_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_executed_with_price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message: Sent whenever an order on the book is executed in whole or in part.
-- Multiple Order Executed Messages on the same order are cumulative

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_executed_message = {}

-- Size: Order Executed Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_executed_message.size =
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_id.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.side.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.executed_quantity.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.match_id.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id_owner.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id_counterparty.size

-- Display: Order Executed Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric
  index, order_id = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_id.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.side.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Numeric
  index, executed_quantity = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.executed_quantity.dissect(buffer, index, packet, parent)

  -- Match Id: Numeric
  index, match_id = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.match_id.dissect(buffer, index, packet, parent)

  -- Participant Id Owner: Alpha
  index, participant_id_owner = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id_owner.dissect(buffer, index, packet, parent)

  -- Participant Id Counterparty: Alpha
  index, participant_id_counterparty = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id_counterparty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.order_executed_message, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order With Mpid Attribution: Add Order Message. Indicates that a new order has been accepted
-- by the Genium INET Trading system and was added to the displayable book. Generated for attributed
-- orders and quotations

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.add_order_with_mpid_attribution = {}

-- Size: Add Order With Mpid Attribution
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.add_order_with_mpid_attribution.size =
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_id.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.side.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_position.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quantity.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_attributes.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.lot_type.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id.size

-- Display: Add Order With Mpid Attribution
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.add_order_with_mpid_attribution.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order With Mpid Attribution
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.add_order_with_mpid_attribution.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric
  index, order_id = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_id.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.side.dissect(buffer, index, packet, parent)

  -- Order Book Position: Numeric
  index, order_book_position = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_position.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price.dissect(buffer, index, packet, parent)

  -- Order Attributes: Struct of 12 fields
  index, order_attributes = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_attributes.dissect(buffer, index, packet, parent)

  -- Lot Type: Numeric
  index, lot_type = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.lot_type.dissect(buffer, index, packet, parent)

  -- Participant Id: Alpha
  index, participant_id = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.participant_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order With Mpid Attribution
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.add_order_with_mpid_attribution.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.add_order_with_mpid_attribution, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.add_order_with_mpid_attribution.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.add_order_with_mpid_attribution.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.add_order_with_mpid_attribution.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order No Mpid Attribution: Add Order Message. Indicates that a new order has been accepted by
-- the Genium INET Trading system and was added to the displayable book. Generated for unattributed
-- orders

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.add_order_no_mpid_attribution = {}

-- Size: Add Order No Mpid Attribution
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.add_order_no_mpid_attribution.size =
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_id.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.side.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_position.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quantity.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_attributes.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.lot_type.size

-- Display: Add Order No Mpid Attribution
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.add_order_no_mpid_attribution.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order No Mpid Attribution
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.add_order_no_mpid_attribution.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric
  index, order_id = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_id.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.side.dissect(buffer, index, packet, parent)

  -- Order Book Position: Numeric
  index, order_book_position = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_position.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price.dissect(buffer, index, packet, parent)

  -- Order Attributes: Struct of 12 fields
  index, order_attributes = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_attributes.dissect(buffer, index, packet, parent)

  -- Lot Type: Numeric
  index, lot_type = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.lot_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order No Mpid Attribution
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.add_order_no_mpid_attribution.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.add_order_no_mpid_attribution, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.add_order_no_mpid_attribution.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.add_order_no_mpid_attribution.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.add_order_no_mpid_attribution.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Exceptional Market Message: The Exceptional Market Message is sent whenever the Exceptional
-- Market state has changed

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.exceptional_market_message = {}

-- Size: Exceptional Market Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.exceptional_market_message.size =
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.exceptional_market.size

-- Display: Exceptional Market Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.exceptional_market_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Exceptional Market Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.exceptional_market_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.dissect(buffer, index, packet, parent)

  -- Exceptional Market: Alpha
  index, exceptional_market = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.exceptional_market.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Exceptional Market Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.exceptional_market_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.exceptional_market_message, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.exceptional_market_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.exceptional_market_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.exceptional_market_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Stressed Market Message: The Stressed Market Message is sent whenever the Stressed Market state
-- has changed

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.stressed_market_message = {}

-- Size: Stressed Market Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.stressed_market_message.size =
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.stressed_market.size

-- Display: Stressed Market Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.stressed_market_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stressed Market Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.stressed_market_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.dissect(buffer, index, packet, parent)

  -- Stressed Market: Alpha
  index, stressed_market = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.stressed_market.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stressed Market Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.stressed_market_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.stressed_market_message, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.stressed_market_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.stressed_market_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.stressed_market_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Book State Message: The Order book state message relays information on state changes

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_state_message = {}

-- Size: Order Book State Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_state_message.size =
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.state_name.size

-- Display: Order Book State Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book State Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.dissect(buffer, index, packet, parent)

  -- State Name: Alpha
  index, state_name = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.state_name.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book State Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.order_book_state_message, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_state_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: The system event message type is used to signal a market or data feed
-- handler event

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.system_event_message = {}

-- Size: System Event Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.system_event_message.size =
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.event_code.size

-- Display: System Event Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Tick Size Table Entry: Contains information on a tick size for a price range. Together, all Tick
-- Size messages with the same order book ID form a complete Tick Size Table. The number of decimals
-- in prices are given by the Order Book Directory message for this order book

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.tick_size_table_entry = {}

-- Size: Tick Size Table Entry
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.tick_size_table_entry.size =
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.tick_size.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price_from.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price_to.size

-- Display: Tick Size Table Entry
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.tick_size_table_entry.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tick Size Table Entry
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.tick_size_table_entry.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.dissect(buffer, index, packet, parent)

  -- Tick Size: Price
  index, tick_size = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.tick_size.dissect(buffer, index, packet, parent)

  -- Price From: Price
  index, price_from = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price_from.dissect(buffer, index, packet, parent)

  -- Price To: Price
  index, price_to = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.price_to.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Tick Size Table Entry
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.tick_size_table_entry.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.tick_size_table_entry, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.tick_size_table_entry.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.tick_size_table_entry.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.tick_size_table_entry.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Combination Order Book Directory: Specialized directory message used when Combination order books
-- are traded in the marketplace. It represents both standard combinations defined by the exchange
-- and tailor-made combinations created by members. Intra-day transmissions may occur when new
-- combination order books are added, typically for tailor-made combinations

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.combination_order_book_directory = {}

-- Size: Combination Order Book Directory
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.combination_order_book_directory.size =
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.symbol.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.long_name.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.isin.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.financial_product.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trading_currency.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.number_of_decimals_in_price.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.number_of_decimals_in_nominal_value.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.odd_lot_size.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.round_lot_size.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.block_lot_size.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nominal_value.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_symbol.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_side.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_ratio.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_symbol.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_side.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_ratio.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_symbol.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_side.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_ratio.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_symbol.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_side.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_ratio.size

-- Display: Combination Order Book Directory
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.combination_order_book_directory.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Combination Order Book Directory
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.combination_order_book_directory.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.dissect(buffer, index, packet, parent)

  -- Symbol: Alpha
  index, symbol = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.symbol.dissect(buffer, index, packet, parent)

  -- Long Name: Alpha
  index, long_name = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.long_name.dissect(buffer, index, packet, parent)

  -- Isin: Alpha
  index, isin = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.isin.dissect(buffer, index, packet, parent)

  -- Financial Product: Numeric
  index, financial_product = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.financial_product.dissect(buffer, index, packet, parent)

  -- Trading Currency: Alpha
  index, trading_currency = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trading_currency.dissect(buffer, index, packet, parent)

  -- Number Of Decimals In Price: Numeric
  index, number_of_decimals_in_price = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.number_of_decimals_in_price.dissect(buffer, index, packet, parent)

  -- Number Of Decimals In Nominal Value: Numeric
  index, number_of_decimals_in_nominal_value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.number_of_decimals_in_nominal_value.dissect(buffer, index, packet, parent)

  -- Odd Lot Size: Numeric
  index, odd_lot_size = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.odd_lot_size.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Numeric
  index, round_lot_size = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.round_lot_size.dissect(buffer, index, packet, parent)

  -- Block Lot Size: Numeric
  index, block_lot_size = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.block_lot_size.dissect(buffer, index, packet, parent)

  -- Nominal Value: Numeric
  index, nominal_value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nominal_value.dissect(buffer, index, packet, parent)

  -- Leg 1 Symbol: Alpha
  index, leg_1_symbol = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_symbol.dissect(buffer, index, packet, parent)

  -- Leg 1 Side: Alpha
  index, leg_1_side = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_side.dissect(buffer, index, packet, parent)

  -- Leg 1 Ratio: Numeric
  index, leg_1_ratio = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_1_ratio.dissect(buffer, index, packet, parent)

  -- Leg 2 Symbol: Alpha
  index, leg_2_symbol = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_symbol.dissect(buffer, index, packet, parent)

  -- Leg 2 Side: Alpha
  index, leg_2_side = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_side.dissect(buffer, index, packet, parent)

  -- Leg 2 Ratio: Numeric
  index, leg_2_ratio = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_2_ratio.dissect(buffer, index, packet, parent)

  -- Leg 3 Symbol: Alpha
  index, leg_3_symbol = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_symbol.dissect(buffer, index, packet, parent)

  -- Leg 3 Side: Alpha
  index, leg_3_side = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_side.dissect(buffer, index, packet, parent)

  -- Leg 3 Ratio: Numeric
  index, leg_3_ratio = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_3_ratio.dissect(buffer, index, packet, parent)

  -- Leg 4 Symbol: Alpha
  index, leg_4_symbol = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_symbol.dissect(buffer, index, packet, parent)

  -- Leg 4 Side: Alpha
  index, leg_4_side = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_side.dissect(buffer, index, packet, parent)

  -- Leg 4 Ratio: Numeric
  index, leg_4_ratio = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.leg_4_ratio.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Combination Order Book Directory
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.combination_order_book_directory.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.combination_order_book_directory, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.combination_order_book_directory.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.combination_order_book_directory.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.combination_order_book_directory.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Book Directory: At the start of each trading day, Order book directory messages are
-- disseminated for all active securities, including halted securities, in the Genium INET Trading
-- system. Intra-day transmissions of this message may occur when new order books are added to the
-- system; updates to existing order books may also be represented by intra-day Order book Directory
-- messages

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_directory = {}

-- Size: Order Book Directory
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_directory.size =
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nanoseconds.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.symbol.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.long_name.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.isin.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.financial_product.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trading_currency.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.number_of_decimals_in_price.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.number_of_decimals_in_nominal_value.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.odd_lot_size.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.round_lot_size.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.block_lot_size.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nominal_value.size

-- Display: Order Book Directory
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_directory.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book Directory
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_directory.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.timestamp.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_id.dissect(buffer, index, packet, parent)

  -- Symbol: Alpha
  index, symbol = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.symbol.dissect(buffer, index, packet, parent)

  -- Long Name: Alpha
  index, long_name = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.long_name.dissect(buffer, index, packet, parent)

  -- Isin: Alpha
  index, isin = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.isin.dissect(buffer, index, packet, parent)

  -- Financial Product: Numeric
  index, financial_product = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.financial_product.dissect(buffer, index, packet, parent)

  -- Trading Currency: Alpha
  index, trading_currency = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trading_currency.dissect(buffer, index, packet, parent)

  -- Number Of Decimals In Price: Numeric
  index, number_of_decimals_in_price = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.number_of_decimals_in_price.dissect(buffer, index, packet, parent)

  -- Number Of Decimals In Nominal Value: Numeric
  index, number_of_decimals_in_nominal_value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.number_of_decimals_in_nominal_value.dissect(buffer, index, packet, parent)

  -- Odd Lot Size: Numeric
  index, odd_lot_size = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.odd_lot_size.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Numeric
  index, round_lot_size = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.round_lot_size.dissect(buffer, index, packet, parent)

  -- Block Lot Size: Numeric
  index, block_lot_size = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.block_lot_size.dissect(buffer, index, packet, parent)

  -- Nominal Value: Numeric
  index, nominal_value = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.nominal_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book Directory
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_directory.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.order_book_directory, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_directory.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_directory.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_directory.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Seconds Message: This message is sent every second for which at least one ITCH message is being
-- generated. The message contains the number of seconds since the start of 1970-01-01 00:00:00 UTC,
-- also called Unix Time

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.seconds_message = {}

-- Size: Seconds Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.seconds_message.size =
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.second.size

-- Display: Seconds Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.seconds_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Seconds Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.seconds_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Second: Numeric
  index, second = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.second.dissect(buffer, index, packet, parent)

  -- Store Second Value
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.second.current = second

  if not packet.visited then
    nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.conversation.current.second.last = second
  end

  return index
end

-- Dissect: Seconds Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.seconds_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.seconds_message, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.seconds_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.seconds_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.seconds_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.payload = {}

-- Dispatch: Payload
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.payload.dispatch = {
  ["T"] = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.seconds_message.dissect,
  ["R"] = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_directory.dissect,
  ["M"] = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.combination_order_book_directory.dissect,
  ["L"] = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.tick_size_table_entry.dissect,
  ["S"] = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.system_event_message.dissect,
  ["O"] = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_book_state_message.dissect,
  ["K"] = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.stressed_market_message.dissect,
  ["X"] = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.exceptional_market_message.dissect,
  ["A"] = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.add_order_no_mpid_attribution.dissect,
  ["F"] = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.add_order_with_mpid_attribution.dissect,
  ["E"] = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_executed_message.dissect,
  ["C"] = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_executed_with_price_message.dissect,
  ["U"] = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_replace_message.dissect,
  ["D"] = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.order_delete_message.dissect,
  ["P"] = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.trade_message.dissect,
  ["Z"] = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.equilibrium_price_update.dissect,
  ["q"] = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.quote_request_message.dissect,
}

-- Dissect: Payload
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp 64 Message Header

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_header = {}

-- Size: Message Header
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_header.size =
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_length.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_type.size

-- Display: Message Header
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 17 values
  index, message_type = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.message_header, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Mold Udp64 Message

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message = {}

-- Read runtime size of: Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.message_sequence_number, UInt64.new(nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 17 branches
  index = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.message, buffer(offset, 0))
    local current = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.end_of_session = {}

-- Display: End Of Session
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.heartbeat = {}

-- Display: Heartbeat
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.messages = {}

-- Dispatch: Messages
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.messages.dispatch = {
  [0] = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.heartbeat.dissect,
  [65535] = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.end_of_session.dissect,
}

-- Dissect: Messages
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.messages.dispatch[message_count]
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
    offset = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.packet_header = {}

-- Size: Packet Header
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.packet_header.size =
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.session.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.sequence_number.size + 
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_count.size

-- Display: Packet Header
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.fields.packet_header, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.packet = {}

-- Verify required size of Udp packet
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.packet_header.size
end

-- Dissect Packet
nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.conversation.data(packet)
  if not packet.visited then
    data.second.frames[packet.number] = data.second.last
  end
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.second.current = data.second.frames[packet.number]
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.init()
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.second.current = nil
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.conversation.current = nil
  nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.conversation.flows = {}
end

-- Dissector for Nasdaq NordicDerivatives DepthOfBook Itch 2.22.4
function omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4, buffer(), omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.description, "("..buffer:len().." Bytes)")
  return nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq NordicDerivatives DepthOfBook Itch 2.22.4 (Udp)
local function omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4
  omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nasdaq NordicDerivatives DepthOfBook Itch 2.22.4
omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4:register_heuristic("udp", omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4_udp_heuristic)

-- Register Nasdaq NordicDerivatives DepthOfBook Itch 2.22.4 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nasdaq_nordicderivatives_depthofbook_itch_v2_22_4)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 2.22.4
--   Date: Wednesday, August 16, 2017
--   Specification: Nasdaq Nordic Genium INET ITCH Protocol Specification (a2.22.4).pdf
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
