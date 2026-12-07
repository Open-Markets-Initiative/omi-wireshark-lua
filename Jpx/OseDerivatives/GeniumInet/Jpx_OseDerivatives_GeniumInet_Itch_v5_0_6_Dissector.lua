-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Jpx OseDerivatives GeniumInet Itch 5.0.6 Protocol
local omi_jpx_osederivatives_geniuminet_itch_v5_0_6 = Proto("Omi.Jpx.OseDerivatives.GeniumInet.Itch.v5.0.6", "Jpx OseDerivatives GeniumInet Itch 5.0.6")

-- Protocol table
local jpx_osederivatives_geniuminet_itch_v5_0_6 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Jpx OseDerivatives GeniumInet Itch 5.0.6 Fields
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.available_ask_quantity_at_equilibrium_price = ProtoField.new("Available Ask Quantity At Equilibrium Price", "jpx.osederivatives.geniuminet.itch.v5.0.6.availableaskquantityatequilibriumprice", ftypes.UINT64, nil, nil, nil, "Quantity at equilibrium price on the ask side")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.available_bid_quantity_at_equilibrium_price = ProtoField.new("Available Bid Quantity At Equilibrium Price", "jpx.osederivatives.geniuminet.itch.v5.0.6.availablebidquantityatequilibriumprice", ftypes.UINT64, nil, nil, nil, "Quantity at equilibrium price on the bid side")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.block_lot_size = ProtoField.new("Block Lot Size", "jpx.osederivatives.geniuminet.itch.v5.0.6.blocklotsize", ftypes.UINT32)
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.combination_orderbook_id = ProtoField.new("Combination Orderbook Id", "jpx.osederivatives.geniuminet.itch.v5.0.6.combinationorderbookid", ftypes.UINT32, nil, nil, nil, "Identifier of combo orderbook")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.combo_group_id = ProtoField.new("Combo Group Id", "jpx.osederivatives.geniuminet.itch.v5.0.6.combogroupid", ftypes.UINT32, nil, nil, nil, "Used to group combination executions")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.counterparty_participant_id = ProtoField.new("Counterparty Participant Id", "jpx.osederivatives.geniuminet.itch.v5.0.6.counterpartyparticipantid", ftypes.STRING, nil, nil, nil, "Counterparty ID (blank for anonymous markets)")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.decimals_in_nominal_value = ProtoField.new("Decimals In Nominal Value", "jpx.osederivatives.geniuminet.itch.v5.0.6.decimalsinnominalvalue", ftypes.UINT16, nil, nil, nil, "Number of decimals in Nominal Value")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.decimals_in_price = ProtoField.new("Decimals In Price", "jpx.osederivatives.geniuminet.itch.v5.0.6.decimalsinprice", ftypes.UINT16, nil, nil, nil, "Number of decimals in price (256=fractions)")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.decimals_in_strike_price = ProtoField.new("Decimals In Strike Price", "jpx.osederivatives.geniuminet.itch.v5.0.6.decimalsinstrikeprice", ftypes.UINT16)
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.equilibrium_price = ProtoField.new("Equilibrium Price", "jpx.osederivatives.geniuminet.itch.v5.0.6.equilibriumprice", ftypes.INT32)
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.event_code = ProtoField.new("Event Code", "jpx.osederivatives.geniuminet.itch.v5.0.6.eventcode", ftypes.STRING, nil, nil, nil, "O=Start of Messages, C=End of Messages")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.executed_quantity = ProtoField.new("Executed Quantity", "jpx.osederivatives.geniuminet.itch.v5.0.6.executedquantity", ftypes.UINT64, nil, nil, nil, "The quantity being executed")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.expiration_date = ProtoField.new("Expiration Date", "jpx.osederivatives.geniuminet.itch.v5.0.6.expirationdate", ftypes.UINT32, nil, nil, nil, "Date of expiration")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.financial_product = ProtoField.new("Financial Product", "jpx.osederivatives.geniuminet.itch.v5.0.6.financialproduct", ftypes.UINT8, nil, nil, nil, "Product type")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.force = ProtoField.new("Force", "jpx.osederivatives.geniuminet.itch.v5.0.6.force", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001)
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.isin = ProtoField.new("Isin", "jpx.osederivatives.geniuminet.itch.v5.0.6.isin", ftypes.STRING, nil, nil, nil, "ISIN code")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.leg_orderbook_id = ProtoField.new("Leg Orderbook Id", "jpx.osederivatives.geniuminet.itch.v5.0.6.legorderbookid", ftypes.UINT32, nil, nil, nil, "Orderbook ID of Leg instrument")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.leg_ratio = ProtoField.new("Leg Ratio", "jpx.osederivatives.geniuminet.itch.v5.0.6.legratio", ftypes.UINT32)
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.leg_side = ProtoField.new("Leg Side", "jpx.osederivatives.geniuminet.itch.v5.0.6.legside", ftypes.STRING)
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.long_name = ProtoField.new("Long Name", "jpx.osederivatives.geniuminet.itch.v5.0.6.longname", ftypes.STRING, nil, nil, nil, "Human-readable long name")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.lot_type = ProtoField.new("Lot Type", "jpx.osederivatives.geniuminet.itch.v5.0.6.lottype", ftypes.UINT8)
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.market_bid = ProtoField.new("Market Bid", "jpx.osederivatives.geniuminet.itch.v5.0.6.marketbid", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004)
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.match_id = ProtoField.new("Match Id", "jpx.osederivatives.geniuminet.itch.v5.0.6.matchid", ftypes.UINT64, nil, nil, nil, "Assigned by the system to each match executed")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.message_count = ProtoField.new("Message Count", "jpx.osederivatives.geniuminet.itch.v5.0.6.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.message_length = ProtoField.new("Message Length", "jpx.osederivatives.geniuminet.itch.v5.0.6.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.message_type = ProtoField.new("Message Type", "jpx.osederivatives.geniuminet.itch.v5.0.6.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.nanoseconds = ProtoField.new("Nanoseconds", "jpx.osederivatives.geniuminet.itch.v5.0.6.nanoseconds", ftypes.UINT32, nil, nil, nil, "Nanoseconds portion")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.new_orderbook_position = ProtoField.new("New Orderbook Position", "jpx.osederivatives.geniuminet.itch.v5.0.6.neworderbookposition", ftypes.UINT32, nil, nil, nil, "New rank within orderbook")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.nominal_value = ProtoField.new("Nominal Value", "jpx.osederivatives.geniuminet.itch.v5.0.6.nominalvalue", ftypes.UINT64)
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.number_of_legs = ProtoField.new("Number Of Legs", "jpx.osederivatives.geniuminet.itch.v5.0.6.numberoflegs", ftypes.UINT8, nil, nil, nil, "Only for combination instruments")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.occurred_at_cross = ProtoField.new("Occurred At Cross", "jpx.osederivatives.geniuminet.itch.v5.0.6.occurredatcross", ftypes.STRING, nil, nil, nil, "Y=Yes, N=No")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.odd_lot_size = ProtoField.new("Odd Lot Size", "jpx.osederivatives.geniuminet.itch.v5.0.6.oddlotsize", ftypes.UINT32)
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.order_attributes = ProtoField.new("Order Attributes", "jpx.osederivatives.geniuminet.itch.v5.0.6.orderattributes", ftypes.STRING, nil, nil, nil, "Additional order attributes")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.order_book_id = ProtoField.new("Order Book Id", "jpx.osederivatives.geniuminet.itch.v5.0.6.orderbookid", ftypes.UINT32, nil, nil, nil, "Primary identifier of an order book")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.order_book_position = ProtoField.new("Order Book Position", "jpx.osederivatives.geniuminet.itch.v5.0.6.orderbookposition", ftypes.UINT32, nil, nil, nil, "Rank within orderbook")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.order_id = ProtoField.new("Order Id", "jpx.osederivatives.geniuminet.itch.v5.0.6.orderid", ftypes.UINT64, nil, nil, nil, "Identifier assigned to the new order")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.override_crossing = ProtoField.new("Override Crossing", "jpx.osederivatives.geniuminet.itch.v5.0.6.overridecrossing", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010)
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.owner_participant_id = ProtoField.new("Owner Participant Id", "jpx.osederivatives.geniuminet.itch.v5.0.6.ownerparticipantid", ftypes.STRING, nil, nil, nil, "Owner ID (blank for anonymous markets)")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.participant_id = ProtoField.new("Participant Id", "jpx.osederivatives.geniuminet.itch.v5.0.6.participantid", ftypes.STRING, nil, nil, nil, "Market participant identifier")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.participant_id_counterparty = ProtoField.new("Participant Id Counterparty", "jpx.osederivatives.geniuminet.itch.v5.0.6.participantidcounterparty", ftypes.STRING, nil, nil, nil, "Counterparty ID (blank for anonymous markets)")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.participant_id_owner = ProtoField.new("Participant Id Owner", "jpx.osederivatives.geniuminet.itch.v5.0.6.participantidowner", ftypes.STRING, nil, nil, nil, "Owner ID (blank for anonymous markets)")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.price = ProtoField.new("Price", "jpx.osederivatives.geniuminet.itch.v5.0.6.price", ftypes.INT32, nil, nil, nil, "Display price")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.price_from = ProtoField.new("Price From", "jpx.osederivatives.geniuminet.itch.v5.0.6.pricefrom", ftypes.INT32, nil, nil, nil, "Start of price range")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.price_stabilization = ProtoField.new("Price Stabilization", "jpx.osederivatives.geniuminet.itch.v5.0.6.pricestabilization", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008)
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.price_to = ProtoField.new("Price To", "jpx.osederivatives.geniuminet.itch.v5.0.6.priceto", ftypes.INT32, nil, nil, nil, "End of price range")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.printable = ProtoField.new("Printable", "jpx.osederivatives.geniuminet.itch.v5.0.6.printable", ftypes.STRING, nil, nil, nil, "Y=Printable, N=Non-printable")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.put_or_call = ProtoField.new("Put Or Call", "jpx.osederivatives.geniuminet.itch.v5.0.6.putorcall", ftypes.UINT8, nil, nil, nil, "1=Call, 2=Put")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.quantity = ProtoField.new("Quantity", "jpx.osederivatives.geniuminet.itch.v5.0.6.quantity", ftypes.UINT64, nil, nil, nil, "Visible quantity")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.reserved_24 = ProtoField.new("Reserved 24", "jpx.osederivatives.geniuminet.itch.v5.0.6.reserved24", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.round_lot_size = ProtoField.new("Round Lot Size", "jpx.osederivatives.geniuminet.itch.v5.0.6.roundlotsize", ftypes.UINT32)
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.seconds_utc = ProtoField.new("Seconds", "jpx.osederivatives.geniuminet.itch.v5.0.6.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Unix time (seconds since 1970-01-01 00:00:00 UTC)")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.seconds = ProtoField.new("Seconds", "jpx.osederivatives.geniuminet.itch.v5.0.6.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Unix time (seconds since 1970-01-01 00:00:00 UTC)")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.sequence_number = ProtoField.new("Sequence Number", "jpx.osederivatives.geniuminet.itch.v5.0.6.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.session = ProtoField.new("Session", "jpx.osederivatives.geniuminet.itch.v5.0.6.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.short_sell = ProtoField.new("Short Sell", "jpx.osederivatives.geniuminet.itch.v5.0.6.shortsell", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002)
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.side = ProtoField.new("Side", "jpx.osederivatives.geniuminet.itch.v5.0.6.side", ftypes.STRING, nil, nil, nil, "B=Buy, S=Sell")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.state_name = ProtoField.new("State Name", "jpx.osederivatives.geniuminet.itch.v5.0.6.statename", ftypes.STRING, nil, nil, nil, "Name of Order Book State")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.strike_price = ProtoField.new("Strike Price", "jpx.osederivatives.geniuminet.itch.v5.0.6.strikeprice", ftypes.INT32, nil, nil, nil, "Derivative strike price")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.symbol = ProtoField.new("Symbol", "jpx.osederivatives.geniuminet.itch.v5.0.6.symbol", ftypes.STRING, nil, nil, nil, "Security short name")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.tick_size = ProtoField.new("Tick Size", "jpx.osederivatives.geniuminet.itch.v5.0.6.ticksize", ftypes.UINT64, nil, nil, nil, "Tick Size for the range")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.trade_price = ProtoField.new("Trade Price", "jpx.osederivatives.geniuminet.itch.v5.0.6.tradeprice", ftypes.INT32, nil, nil, nil, "Execution price")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.trading_currency = ProtoField.new("Trading Currency", "jpx.osederivatives.geniuminet.itch.v5.0.6.tradingcurrency", ftypes.STRING)
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.underlying_orderbook_id = ProtoField.new("Underlying Orderbook Id", "jpx.osederivatives.geniuminet.itch.v5.0.6.underlyingorderbookid", ftypes.UINT32, nil, nil, nil, "Underlying instrument ID")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.undisclosed = ProtoField.new("Undisclosed", "jpx.osederivatives.geniuminet.itch.v5.0.6.undisclosed", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020)
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.unused = ProtoField.new("Unused", "jpx.osederivatives.geniuminet.itch.v5.0.6.unused", ftypes.UINT16, nil, base.DEC, 0xFFC0)

-- Jpx OseDerivatives GeniumInet Itch 5.0.6 Framing
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.message = ProtoField.new("Message", "jpx.osederivatives.geniuminet.itch.v5.0.6.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.message_header = ProtoField.new("Message Header", "jpx.osederivatives.geniuminet.itch.v5.0.6.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.packet = ProtoField.new("Packet", "jpx.osederivatives.geniuminet.itch.v5.0.6.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.packet_header = ProtoField.new("Packet Header", "jpx.osederivatives.geniuminet.itch.v5.0.6.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")

-- Jpx OseDerivatives GeniumInet 5.0.6 Application Messages
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.add_order_no_mpid = ProtoField.new("Add Order No Mpid", "jpx.osederivatives.geniuminet.itch.v5.0.6.addordernompid", ftypes.STRING, nil, nil, nil, "New order accepted (unattributed).")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.add_order_with_mpid = ProtoField.new("Add Order With Mpid", "jpx.osederivatives.geniuminet.itch.v5.0.6.addorderwithmpid", ftypes.STRING, nil, nil, nil, "New order accepted (attributed).")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.combination_orderbook_leg = ProtoField.new("Combination Orderbook Leg", "jpx.osederivatives.geniuminet.itch.v5.0.6.combinationorderbookleg", ftypes.STRING, nil, nil, nil, "Mapping between a combination orderbook and its leg orderbooks.")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.equilibrium_price_update = ProtoField.new("Equilibrium Price Update", "jpx.osederivatives.geniuminet.itch.v5.0.6.equilibriumpriceupdate", ftypes.STRING, nil, nil, nil, "Provides changes in equilibrium price during auctions.")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.order_book_directory = ProtoField.new("Order Book Directory", "jpx.osederivatives.geniuminet.itch.v5.0.6.orderbookdirectory", ftypes.STRING, nil, nil, nil, "Disseminated for all active securities at start of day or intra-day.")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.order_book_state_message = ProtoField.new("Order Book State Message", "jpx.osederivatives.geniuminet.itch.v5.0.6.orderbookstatemessage", ftypes.STRING, nil, nil, nil, "Relays information on state changes.")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.order_delete_message = ProtoField.new("Order Delete Message", "jpx.osederivatives.geniuminet.itch.v5.0.6.orderdeletemessage", ftypes.STRING, nil, nil, nil, "Sent whenever an order on the book is being deleted. There will be no remaining quantity.")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.order_executed_message = ProtoField.new("Order Executed Message", "jpx.osederivatives.geniuminet.itch.v5.0.6.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "Sent whenever an order on the book is executed in whole or in part.")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.order_executed_with_price_message = ProtoField.new("Order Executed With Price Message", "jpx.osederivatives.geniuminet.itch.v5.0.6.orderexecutedwithpricemessage", ftypes.STRING, nil, nil, nil, "Sent when an order is executed at a price different than the initial display price.")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.order_replace_message = ProtoField.new("Order Replace Message", "jpx.osederivatives.geniuminet.itch.v5.0.6.orderreplacemessage", ftypes.STRING, nil, nil, nil, "Sent whenever an existing order on the book has been modified. Note: Specification says this message is not used, but remains for future reference.")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.seconds_message = ProtoField.new("Seconds Message", "jpx.osederivatives.geniuminet.itch.v5.0.6.secondsmessage", ftypes.STRING, nil, nil, nil, "Sent every second for which at least one ITCH message is being generated")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.system_event_message = ProtoField.new("System Event Message", "jpx.osederivatives.geniuminet.itch.v5.0.6.systemeventmessage", ftypes.STRING, nil, nil, nil, "Signals a market or data feed handler event.")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.tick_size_table_entry = ProtoField.new("Tick Size Table Entry", "jpx.osederivatives.geniuminet.itch.v5.0.6.ticksizetableentry", ftypes.STRING, nil, nil, nil, "Information on a tick size for a price range.")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.trade_message = ProtoField.new("Trade Message", "jpx.osederivatives.geniuminet.itch.v5.0.6.trademessage", ftypes.STRING, nil, nil, nil, "Execution details for normal match events involving non-displayable order types or cross trades.")

-- Jpx OseDerivatives GeniumInet 5.0.6 Session Messages
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.end_of_session = ProtoField.new("End Of Session", "jpx.osederivatives.geniuminet.itch.v5.0.6.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.heartbeat = ProtoField.new("Heartbeat", "jpx.osederivatives.geniuminet.itch.v5.0.6.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")

-- Jpx OseDerivatives GeniumInet Itch 5.0.6 Generated Fields
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.message_index = ProtoField.new("Message Index", "jpx.osederivatives.geniuminet.itch.v5.0.6.messageindex", ftypes.UINT16)
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "jpx.osederivatives.geniuminet.itch.v5.0.6.messagesequencenumber", ftypes.UINT64)
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.timestamp = ProtoField.new("Timestamp", "jpx.osederivatives.geniuminet.itch.v5.0.6.timestamp", ftypes.UINT64)
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.scaled_equilibrium_price = ProtoField.new("Scaled Equilibrium Price", "jpx.osederivatives.geniuminet.itch.v5.0.6.scaledequilibriumprice", ftypes.DOUBLE)
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.scaled_nominal_value = ProtoField.new("Scaled Nominal Value", "jpx.osederivatives.geniuminet.itch.v5.0.6.scalednominalvalue", ftypes.DOUBLE)
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.scaled_price = ProtoField.new("Scaled Price", "jpx.osederivatives.geniuminet.itch.v5.0.6.scaledprice", ftypes.DOUBLE)
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.scaled_price_from = ProtoField.new("Scaled Price From", "jpx.osederivatives.geniuminet.itch.v5.0.6.scaledpricefrom", ftypes.DOUBLE)
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.scaled_price_to = ProtoField.new("Scaled Price To", "jpx.osederivatives.geniuminet.itch.v5.0.6.scaledpriceto", ftypes.DOUBLE)
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.scaled_strike_price = ProtoField.new("Scaled Strike Price", "jpx.osederivatives.geniuminet.itch.v5.0.6.scaledstrikeprice", ftypes.DOUBLE)
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.scaled_trade_price = ProtoField.new("Scaled Trade Price", "jpx.osederivatives.geniuminet.itch.v5.0.6.scaledtradeprice", ftypes.DOUBLE)

-----------------------------------------------------------------------
-- Jpx OseDerivatives GeniumInet Itch 5.0.6 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp_format = 3

-- Scaled Nominal Value format (true = decimal-scaled, false = raw mantissa)
jpx_osederivatives_geniuminet_itch_v5_0_6.format_decimals = true


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Jpx OseDerivatives GeniumInet Itch 5.0.6 Element Dissection Options
show.records = true
show.application_messages = true
show.structs = true
show.headers = true
show.padding = false
show.indexes = true
show.sequences = true

-- Register Jpx OseDerivatives GeniumInet Itch 5.0.6 Show Options
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.resolve_records = Pref.bool("Order Book Directory", show.records, "Cache records and resolve cross-packet lookups")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")
omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.format_decimals = Pref.bool("Format Decimals", true, "Format decimal-scaled fields as scaled values (off = raw mantissa)")

omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs_changed()

  -- Check if preferences have changed
  if show.records ~= omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.resolve_records then
    show.records = omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.resolve_records
  end
  if show.application_messages ~= omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.show_application_messages then
    show.application_messages = omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.show_application_messages
  end
  if show.headers ~= omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.show_headers then
    show.headers = omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.show_headers
  end
  if show.padding ~= omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.show_padding then
    show.padding = omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.show_padding
  end
  if show.structs ~= omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.show_structs then
    show.structs = omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.show_structs
  end
  if show.indexes ~= omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.show_indexes then
    show.indexes = omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.show_indexes
  end
  if show.sequences ~= omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.show_sequences then
    show.sequences = omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.show_sequences
  end
  if jpx_osederivatives_geniuminet_itch_v5_0_6.format_decimals ~= omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.format_decimals then
    jpx_osederivatives_geniuminet_itch_v5_0_6.format_decimals = omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.format_decimals
  end
  if jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp_format ~= omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.timestamp_format then
    jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp_format = omi_jpx_osederivatives_geniuminet_itch_v5_0_6.prefs.timestamp_format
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
jpx_osederivatives_geniuminet_itch_v5_0_6.conversation = {}
jpx_osederivatives_geniuminet_itch_v5_0_6.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
jpx_osederivatives_geniuminet_itch_v5_0_6.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
jpx_osederivatives_geniuminet_itch_v5_0_6.conversation.data = function(packet)
  local key = jpx_osederivatives_geniuminet_itch_v5_0_6.conversation.key(packet)
  local data = jpx_osederivatives_geniuminet_itch_v5_0_6.conversation.flows[key]
  if data == nil then
    data = { seconds = { last = nil, frames = {} }, order_book_directory = {} }
    jpx_osederivatives_geniuminet_itch_v5_0_6.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
jpx_osederivatives_geniuminet_itch_v5_0_6.conversation.current = nil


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
-- Jpx OseDerivatives GeniumInet Itch 5.0.6 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Available Ask Quantity At Equilibrium Price: Quantity at equilibrium price on the ask side

jpx_osederivatives_geniuminet_itch_v5_0_6.available_ask_quantity_at_equilibrium_price = {}

-- Size: Available Ask Quantity At Equilibrium Price
jpx_osederivatives_geniuminet_itch_v5_0_6.available_ask_quantity_at_equilibrium_price.size = 8

-- Parse: Available Ask Quantity At Equilibrium Price
jpx_osederivatives_geniuminet_itch_v5_0_6.available_ask_quantity_at_equilibrium_price.parse = TvbRange.uint64

-- Display: Available Ask Quantity At Equilibrium Price
jpx_osederivatives_geniuminet_itch_v5_0_6.available_ask_quantity_at_equilibrium_price.display = function(value)
  return "Available Ask Quantity At Equilibrium Price: "..value
end

-- Dissect: Available Ask Quantity At Equilibrium Price
jpx_osederivatives_geniuminet_itch_v5_0_6.available_ask_quantity_at_equilibrium_price.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.available_ask_quantity_at_equilibrium_price.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.available_ask_quantity_at_equilibrium_price.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.available_ask_quantity_at_equilibrium_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.available_ask_quantity_at_equilibrium_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Available Bid Quantity At Equilibrium Price: Quantity at equilibrium price on the bid side

jpx_osederivatives_geniuminet_itch_v5_0_6.available_bid_quantity_at_equilibrium_price = {}

-- Size: Available Bid Quantity At Equilibrium Price
jpx_osederivatives_geniuminet_itch_v5_0_6.available_bid_quantity_at_equilibrium_price.size = 8

-- Parse: Available Bid Quantity At Equilibrium Price
jpx_osederivatives_geniuminet_itch_v5_0_6.available_bid_quantity_at_equilibrium_price.parse = TvbRange.uint64

-- Display: Available Bid Quantity At Equilibrium Price
jpx_osederivatives_geniuminet_itch_v5_0_6.available_bid_quantity_at_equilibrium_price.display = function(value)
  return "Available Bid Quantity At Equilibrium Price: "..value
end

-- Dissect: Available Bid Quantity At Equilibrium Price
jpx_osederivatives_geniuminet_itch_v5_0_6.available_bid_quantity_at_equilibrium_price.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.available_bid_quantity_at_equilibrium_price.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.available_bid_quantity_at_equilibrium_price.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.available_bid_quantity_at_equilibrium_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.available_bid_quantity_at_equilibrium_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Lot Size

jpx_osederivatives_geniuminet_itch_v5_0_6.block_lot_size = {}

-- Size: Block Lot Size
jpx_osederivatives_geniuminet_itch_v5_0_6.block_lot_size.size = 4

-- Parse: Block Lot Size
jpx_osederivatives_geniuminet_itch_v5_0_6.block_lot_size.parse = TvbRange.uint

-- Display: Block Lot Size
jpx_osederivatives_geniuminet_itch_v5_0_6.block_lot_size.display = function(value)
  return "Block Lot Size: "..value
end

-- Dissect: Block Lot Size
jpx_osederivatives_geniuminet_itch_v5_0_6.block_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.block_lot_size.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.block_lot_size.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.block_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.block_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Combination Orderbook Id: Identifier of combo orderbook

jpx_osederivatives_geniuminet_itch_v5_0_6.combination_orderbook_id = {}

-- Size: Combination Orderbook Id
jpx_osederivatives_geniuminet_itch_v5_0_6.combination_orderbook_id.size = 4

-- Parse: Combination Orderbook Id
jpx_osederivatives_geniuminet_itch_v5_0_6.combination_orderbook_id.parse = TvbRange.uint

-- Display: Combination Orderbook Id
jpx_osederivatives_geniuminet_itch_v5_0_6.combination_orderbook_id.display = function(value)
  return "Combination Orderbook Id: "..value
end

-- Dissect: Combination Orderbook Id
jpx_osederivatives_geniuminet_itch_v5_0_6.combination_orderbook_id.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.combination_orderbook_id.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.combination_orderbook_id.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.combination_orderbook_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.combination_orderbook_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Combo Group Id: Used to group combination executions

jpx_osederivatives_geniuminet_itch_v5_0_6.combo_group_id = {}

-- Size: Combo Group Id
jpx_osederivatives_geniuminet_itch_v5_0_6.combo_group_id.size = 4

-- Parse: Combo Group Id
jpx_osederivatives_geniuminet_itch_v5_0_6.combo_group_id.parse = TvbRange.uint

-- Display: Combo Group Id
jpx_osederivatives_geniuminet_itch_v5_0_6.combo_group_id.display = function(value)
  return "Combo Group Id: "..value
end

-- Dissect: Combo Group Id
jpx_osederivatives_geniuminet_itch_v5_0_6.combo_group_id.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.combo_group_id.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.combo_group_id.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.combo_group_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.combo_group_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Counterparty Participant Id: Counterparty ID (blank for anonymous markets)

jpx_osederivatives_geniuminet_itch_v5_0_6.counterparty_participant_id = {}

-- Size: Counterparty Participant Id
jpx_osederivatives_geniuminet_itch_v5_0_6.counterparty_participant_id.size = 7

-- Display: Counterparty Participant Id
jpx_osederivatives_geniuminet_itch_v5_0_6.counterparty_participant_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Counterparty Participant Id: No Value"
  end

  return "Counterparty Participant Id: "..value
end

-- Dissect: Counterparty Participant Id
jpx_osederivatives_geniuminet_itch_v5_0_6.counterparty_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.counterparty_participant_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.counterparty_participant_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Counterparty Participant Id: No Value"
  end

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.counterparty_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Decimals In Nominal Value: Number of decimals in Nominal Value

jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_nominal_value = {}

-- Size: Decimals In Nominal Value
jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_nominal_value.size = 2

-- Parse: Decimals In Nominal Value
jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_nominal_value.parse = TvbRange.uint

-- Display: Decimals In Nominal Value
jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_nominal_value.labels = {
  [0] = "Decimals In Nominal Value: Zero Decimals (0)",
  [1] = "Decimals In Nominal Value: One Decimals (1)",
  [2] = "Decimals In Nominal Value: Two Decimals (2)",
  [3] = "Decimals In Nominal Value: Three Decimals (3)",
  [4] = "Decimals In Nominal Value: Four Decimals (4)",
  [5] = "Decimals In Nominal Value: Five Decimals (5)",
  [6] = "Decimals In Nominal Value: Six Decimals (6)",
  [7] = "Decimals In Nominal Value: Seven Decimals (7)",
  [8] = "Decimals In Nominal Value: Eight Decimals (8)",
  [9] = "Decimals In Nominal Value: Nine Decimals (9)",
}

jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_nominal_value.display = function(value)
  return jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_nominal_value.labels[value] or "Decimals In Nominal Value: Unknown("..value..")"
end

-- Dissect: Decimals In Nominal Value
jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_nominal_value.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_nominal_value.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_nominal_value.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_nominal_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.decimals_in_nominal_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Decimals In Price: Number of decimals in price (256=fractions)

jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_price = {}

-- Size: Decimals In Price
jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_price.size = 2

-- Parse: Decimals In Price
jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_price.parse = TvbRange.uint

-- Display: Decimals In Price
jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_price.display = function(value)
  return "Decimals In Price: "..value
end

-- Dissect: Decimals In Price
jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_price.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_price.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_price.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.decimals_in_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Decimals In Strike Price

jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_strike_price = {}

-- Size: Decimals In Strike Price
jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_strike_price.size = 2

-- Parse: Decimals In Strike Price
jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_strike_price.parse = TvbRange.uint

-- Display: Decimals In Strike Price
jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_strike_price.labels = {
  [0] = "Decimals In Strike Price: Zero Decimals (0)",
  [1] = "Decimals In Strike Price: One Decimals (1)",
  [2] = "Decimals In Strike Price: Two Decimals (2)",
  [3] = "Decimals In Strike Price: Three Decimals (3)",
  [4] = "Decimals In Strike Price: Four Decimals (4)",
  [5] = "Decimals In Strike Price: Five Decimals (5)",
  [6] = "Decimals In Strike Price: Six Decimals (6)",
  [7] = "Decimals In Strike Price: Seven Decimals (7)",
  [8] = "Decimals In Strike Price: Eight Decimals (8)",
  [9] = "Decimals In Strike Price: Nine Decimals (9)",
}

jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_strike_price.display = function(value)
  return jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_strike_price.labels[value] or "Decimals In Strike Price: Unknown("..value..")"
end

-- Dissect: Decimals In Strike Price
jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_strike_price.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_strike_price.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.decimals_in_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Equilibrium Price

jpx_osederivatives_geniuminet_itch_v5_0_6.equilibrium_price = {}

-- Size: Equilibrium Price
jpx_osederivatives_geniuminet_itch_v5_0_6.equilibrium_price.size = 4

-- Parse: Equilibrium Price
jpx_osederivatives_geniuminet_itch_v5_0_6.equilibrium_price.parse = TvbRange.int

-- Display: Equilibrium Price
jpx_osederivatives_geniuminet_itch_v5_0_6.equilibrium_price.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Equilibrium Price: No Value"
  end

  return "Equilibrium Price: "..value
end

-- Dissect: Equilibrium Price
jpx_osederivatives_geniuminet_itch_v5_0_6.equilibrium_price.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.equilibrium_price.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.equilibrium_price.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.equilibrium_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.equilibrium_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: O=Start of Messages, C=End of Messages

jpx_osederivatives_geniuminet_itch_v5_0_6.event_code = {}

-- Size: Event Code
jpx_osederivatives_geniuminet_itch_v5_0_6.event_code.size = 1

-- Parse: Event Code
jpx_osederivatives_geniuminet_itch_v5_0_6.event_code.parse = TvbRange.string

-- Display: Event Code
jpx_osederivatives_geniuminet_itch_v5_0_6.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["C"] = "Event Code: End Of Messages (C)",
}

jpx_osederivatives_geniuminet_itch_v5_0_6.event_code.display = function(value)
  return jpx_osederivatives_geniuminet_itch_v5_0_6.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
jpx_osederivatives_geniuminet_itch_v5_0_6.event_code.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.event_code.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.event_code.parse(range, ENC_ISO_8859_1)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Quantity: The quantity being executed

jpx_osederivatives_geniuminet_itch_v5_0_6.executed_quantity = {}

-- Size: Executed Quantity
jpx_osederivatives_geniuminet_itch_v5_0_6.executed_quantity.size = 8

-- Parse: Executed Quantity
jpx_osederivatives_geniuminet_itch_v5_0_6.executed_quantity.parse = TvbRange.uint64

-- Display: Executed Quantity
jpx_osederivatives_geniuminet_itch_v5_0_6.executed_quantity.display = function(value)
  return "Executed Quantity: "..value
end

-- Dissect: Executed Quantity
jpx_osederivatives_geniuminet_itch_v5_0_6.executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.executed_quantity.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.executed_quantity.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.executed_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Date: Date of expiration

jpx_osederivatives_geniuminet_itch_v5_0_6.expiration_date = {}

-- Size: Expiration Date
jpx_osederivatives_geniuminet_itch_v5_0_6.expiration_date.size = 4

-- Parse: Expiration Date
jpx_osederivatives_geniuminet_itch_v5_0_6.expiration_date.parse = TvbRange.uint

-- Display: Expiration Date
jpx_osederivatives_geniuminet_itch_v5_0_6.expiration_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Expiration Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Expiration Date
jpx_osederivatives_geniuminet_itch_v5_0_6.expiration_date.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.expiration_date.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.expiration_date.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.expiration_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.expiration_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Product: Product type

jpx_osederivatives_geniuminet_itch_v5_0_6.financial_product = {}

-- Size: Financial Product
jpx_osederivatives_geniuminet_itch_v5_0_6.financial_product.size = 1

-- Parse: Financial Product
jpx_osederivatives_geniuminet_itch_v5_0_6.financial_product.parse = TvbRange.uint

-- Display: Financial Product
jpx_osederivatives_geniuminet_itch_v5_0_6.financial_product.labels = {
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
  [11] = "Financial Product: Combination (11)",
  [12] = "Financial Product: Guarantee (12)",
  [13] = "Financial Product: Otc General (13)",
  [14] = "Financial Product: Equity Warrant (14)",
  [15] = "Financial Product: Security Lending (15)",
}

jpx_osederivatives_geniuminet_itch_v5_0_6.financial_product.display = function(value)
  return jpx_osederivatives_geniuminet_itch_v5_0_6.financial_product.labels[value] or "Financial Product: Unknown("..value..")"
end

-- Dissect: Financial Product
jpx_osederivatives_geniuminet_itch_v5_0_6.financial_product.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.financial_product.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.financial_product.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.financial_product.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.financial_product, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Isin: ISIN code

jpx_osederivatives_geniuminet_itch_v5_0_6.isin = {}

-- Size: Isin
jpx_osederivatives_geniuminet_itch_v5_0_6.isin.size = 12

-- Display: Isin
jpx_osederivatives_geniuminet_itch_v5_0_6.isin.display = function(value)
  return "Isin: "..value
end

-- Dissect: Isin
jpx_osederivatives_geniuminet_itch_v5_0_6.isin.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.isin.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.isin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.isin, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Orderbook Id: Orderbook ID of Leg instrument

jpx_osederivatives_geniuminet_itch_v5_0_6.leg_orderbook_id = {}

-- Size: Leg Orderbook Id
jpx_osederivatives_geniuminet_itch_v5_0_6.leg_orderbook_id.size = 4

-- Parse: Leg Orderbook Id
jpx_osederivatives_geniuminet_itch_v5_0_6.leg_orderbook_id.parse = TvbRange.uint

-- Display: Leg Orderbook Id
jpx_osederivatives_geniuminet_itch_v5_0_6.leg_orderbook_id.display = function(value)
  return "Leg Orderbook Id: "..value
end

-- Dissect: Leg Orderbook Id
jpx_osederivatives_geniuminet_itch_v5_0_6.leg_orderbook_id.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.leg_orderbook_id.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.leg_orderbook_id.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.leg_orderbook_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.leg_orderbook_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio

jpx_osederivatives_geniuminet_itch_v5_0_6.leg_ratio = {}

-- Size: Leg Ratio
jpx_osederivatives_geniuminet_itch_v5_0_6.leg_ratio.size = 4

-- Parse: Leg Ratio
jpx_osederivatives_geniuminet_itch_v5_0_6.leg_ratio.parse = TvbRange.uint

-- Display: Leg Ratio
jpx_osederivatives_geniuminet_itch_v5_0_6.leg_ratio.display = function(value)
  return "Leg Ratio: "..value
end

-- Dissect: Leg Ratio
jpx_osederivatives_geniuminet_itch_v5_0_6.leg_ratio.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.leg_ratio.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.leg_ratio.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.leg_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.leg_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Side

jpx_osederivatives_geniuminet_itch_v5_0_6.leg_side = {}

-- Size: Leg Side
jpx_osederivatives_geniuminet_itch_v5_0_6.leg_side.size = 1

-- Parse: Leg Side
jpx_osederivatives_geniuminet_itch_v5_0_6.leg_side.parse = TvbRange.string

-- Display: Leg Side
jpx_osederivatives_geniuminet_itch_v5_0_6.leg_side.labels = {
  ["B"] = "Leg Side: As Defined (B)",
  ["C"] = "Leg Side: Opposite (C)",
}

jpx_osederivatives_geniuminet_itch_v5_0_6.leg_side.display = function(value)
  return jpx_osederivatives_geniuminet_itch_v5_0_6.leg_side.labels[value] or "Leg Side: Unknown("..value..")"
end

-- Dissect: Leg Side
jpx_osederivatives_geniuminet_itch_v5_0_6.leg_side.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.leg_side.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.leg_side.parse(range, ENC_ISO_8859_1)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.leg_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.leg_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Long Name: Human-readable long name

jpx_osederivatives_geniuminet_itch_v5_0_6.long_name = {}

-- Size: Long Name
jpx_osederivatives_geniuminet_itch_v5_0_6.long_name.size = 32

-- Display: Long Name
jpx_osederivatives_geniuminet_itch_v5_0_6.long_name.display = function(value)
  return "Long Name: "..value
end

-- Dissect: Long Name
jpx_osederivatives_geniuminet_itch_v5_0_6.long_name.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.long_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.long_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.long_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lot Type

jpx_osederivatives_geniuminet_itch_v5_0_6.lot_type = {}

-- Size: Lot Type
jpx_osederivatives_geniuminet_itch_v5_0_6.lot_type.size = 1

-- Parse: Lot Type
jpx_osederivatives_geniuminet_itch_v5_0_6.lot_type.parse = TvbRange.uint

-- Display: Lot Type
jpx_osederivatives_geniuminet_itch_v5_0_6.lot_type.labels = {
  [0] = "Lot Type: Undefined (0)",
  [1] = "Lot Type: Odd Lot (1)",
  [2] = "Lot Type: Round Lot (2)",
  [3] = "Lot Type: Block Lot (3)",
  [4] = "Lot Type: All Or None Lot (4)",
}

jpx_osederivatives_geniuminet_itch_v5_0_6.lot_type.display = function(value)
  return jpx_osederivatives_geniuminet_itch_v5_0_6.lot_type.labels[value] or "Lot Type: Unknown("..value..")"
end

-- Dissect: Lot Type
jpx_osederivatives_geniuminet_itch_v5_0_6.lot_type.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.lot_type.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.lot_type.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.lot_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.lot_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Id: Assigned by the system to each match executed

jpx_osederivatives_geniuminet_itch_v5_0_6.match_id = {}

-- Size: Match Id
jpx_osederivatives_geniuminet_itch_v5_0_6.match_id.size = 8

-- Parse: Match Id
jpx_osederivatives_geniuminet_itch_v5_0_6.match_id.parse = TvbRange.uint64

-- Display: Match Id
jpx_osederivatives_geniuminet_itch_v5_0_6.match_id.display = function(value)
  return "Match Id: "..value
end

-- Dissect: Match Id
jpx_osederivatives_geniuminet_itch_v5_0_6.match_id.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.match_id.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.match_id.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.match_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

jpx_osederivatives_geniuminet_itch_v5_0_6.message_count = {}

-- Size: Message Count
jpx_osederivatives_geniuminet_itch_v5_0_6.message_count.size = 2

-- Parse: Message Count
jpx_osederivatives_geniuminet_itch_v5_0_6.message_count.parse = TvbRange.uint

-- Display: Message Count
jpx_osederivatives_geniuminet_itch_v5_0_6.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
jpx_osederivatives_geniuminet_itch_v5_0_6.message_count.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.message_count.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.message_count.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

jpx_osederivatives_geniuminet_itch_v5_0_6.message_length = {}

-- Size: Message Length
jpx_osederivatives_geniuminet_itch_v5_0_6.message_length.size = 2

-- Parse: Message Length
jpx_osederivatives_geniuminet_itch_v5_0_6.message_length.parse = TvbRange.uint

-- Display: Message Length
jpx_osederivatives_geniuminet_itch_v5_0_6.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
jpx_osederivatives_geniuminet_itch_v5_0_6.message_length.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.message_length.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.message_length.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

jpx_osederivatives_geniuminet_itch_v5_0_6.message_type = {}

-- Size: Message Type
jpx_osederivatives_geniuminet_itch_v5_0_6.message_type.size = 1

-- Parse: Message Type
jpx_osederivatives_geniuminet_itch_v5_0_6.message_type.parse = TvbRange.string

-- Display: Message Type
jpx_osederivatives_geniuminet_itch_v5_0_6.message_type.labels = {
  ["T"] = "Message Type: Seconds Message (T)",
  ["R"] = "Message Type: Order Book Directory (R)",
  ["M"] = "Message Type: Combination Orderbook Leg (M)",
  ["L"] = "Message Type: Tick Size Table Entry (L)",
  ["S"] = "Message Type: System Event Message (S)",
  ["O"] = "Message Type: Order Book State Message (O)",
  ["A"] = "Message Type: Add Order No Mpid (A)",
  ["F"] = "Message Type: Add Order With Mpid (F)",
  ["E"] = "Message Type: Order Executed Message (E)",
  ["C"] = "Message Type: Order Executed With Price Message (C)",
  ["U"] = "Message Type: Order Replace Message (U)",
  ["D"] = "Message Type: Order Delete Message (D)",
  ["P"] = "Message Type: Trade Message (P)",
  ["Z"] = "Message Type: Equilibrium Price Update (Z)",
}

jpx_osederivatives_geniuminet_itch_v5_0_6.message_type.display = function(value)
  return jpx_osederivatives_geniuminet_itch_v5_0_6.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
jpx_osederivatives_geniuminet_itch_v5_0_6.message_type.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.message_type.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.message_type.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: Nanoseconds portion

jpx_osederivatives_geniuminet_itch_v5_0_6.nanoseconds = {}

-- Size: Nanoseconds
jpx_osederivatives_geniuminet_itch_v5_0_6.nanoseconds.size = 4

-- Parse: Nanoseconds
jpx_osederivatives_geniuminet_itch_v5_0_6.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
jpx_osederivatives_geniuminet_itch_v5_0_6.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
jpx_osederivatives_geniuminet_itch_v5_0_6.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.nanoseconds.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.nanoseconds.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Orderbook Position: New rank within orderbook

jpx_osederivatives_geniuminet_itch_v5_0_6.new_orderbook_position = {}

-- Size: New Orderbook Position
jpx_osederivatives_geniuminet_itch_v5_0_6.new_orderbook_position.size = 4

-- Parse: New Orderbook Position
jpx_osederivatives_geniuminet_itch_v5_0_6.new_orderbook_position.parse = TvbRange.uint

-- Display: New Orderbook Position
jpx_osederivatives_geniuminet_itch_v5_0_6.new_orderbook_position.display = function(value)
  return "New Orderbook Position: "..value
end

-- Dissect: New Orderbook Position
jpx_osederivatives_geniuminet_itch_v5_0_6.new_orderbook_position.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.new_orderbook_position.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.new_orderbook_position.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.new_orderbook_position.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.new_orderbook_position, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nominal Value

jpx_osederivatives_geniuminet_itch_v5_0_6.nominal_value = {}

-- Size: Nominal Value
jpx_osederivatives_geniuminet_itch_v5_0_6.nominal_value.size = 8

-- Parse: Nominal Value
jpx_osederivatives_geniuminet_itch_v5_0_6.nominal_value.parse = TvbRange.uint64

-- Display: Nominal Value
jpx_osederivatives_geniuminet_itch_v5_0_6.nominal_value.display = function(value)
  return "Nominal Value: "..value
end

-- Dissect: Nominal Value
jpx_osederivatives_geniuminet_itch_v5_0_6.nominal_value.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.nominal_value.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.nominal_value.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.nominal_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.nominal_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Legs: Only for combination instruments

jpx_osederivatives_geniuminet_itch_v5_0_6.number_of_legs = {}

-- Size: Number Of Legs
jpx_osederivatives_geniuminet_itch_v5_0_6.number_of_legs.size = 1

-- Parse: Number Of Legs
jpx_osederivatives_geniuminet_itch_v5_0_6.number_of_legs.parse = TvbRange.uint

-- Display: Number Of Legs
jpx_osederivatives_geniuminet_itch_v5_0_6.number_of_legs.display = function(value)
  return "Number Of Legs: "..value
end

-- Dissect: Number Of Legs
jpx_osederivatives_geniuminet_itch_v5_0_6.number_of_legs.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.number_of_legs.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.number_of_legs.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.number_of_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.number_of_legs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Occurred At Cross: Y=Yes, N=No

jpx_osederivatives_geniuminet_itch_v5_0_6.occurred_at_cross = {}

-- Size: Occurred At Cross
jpx_osederivatives_geniuminet_itch_v5_0_6.occurred_at_cross.size = 1

-- Parse: Occurred At Cross
jpx_osederivatives_geniuminet_itch_v5_0_6.occurred_at_cross.parse = TvbRange.string

-- Display: Occurred At Cross
jpx_osederivatives_geniuminet_itch_v5_0_6.occurred_at_cross.labels = {
  ["N"] = "Occurred At Cross: No (N)",
  ["Y"] = "Occurred At Cross: Yes (Y)",
}

jpx_osederivatives_geniuminet_itch_v5_0_6.occurred_at_cross.display = function(value)
  return jpx_osederivatives_geniuminet_itch_v5_0_6.occurred_at_cross.labels[value] or "Occurred At Cross: Unknown("..value..")"
end

-- Dissect: Occurred At Cross
jpx_osederivatives_geniuminet_itch_v5_0_6.occurred_at_cross.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.occurred_at_cross.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.occurred_at_cross.parse(range, ENC_ISO_8859_1)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.occurred_at_cross.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.occurred_at_cross, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Size

jpx_osederivatives_geniuminet_itch_v5_0_6.odd_lot_size = {}

-- Size: Odd Lot Size
jpx_osederivatives_geniuminet_itch_v5_0_6.odd_lot_size.size = 4

-- Parse: Odd Lot Size
jpx_osederivatives_geniuminet_itch_v5_0_6.odd_lot_size.parse = TvbRange.uint

-- Display: Odd Lot Size
jpx_osederivatives_geniuminet_itch_v5_0_6.odd_lot_size.display = function(value)
  return "Odd Lot Size: "..value
end

-- Dissect: Odd Lot Size
jpx_osederivatives_geniuminet_itch_v5_0_6.odd_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.odd_lot_size.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.odd_lot_size.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.odd_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.odd_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Book Id: Primary identifier of an order book

jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id = {}

-- Size: Order Book Id
jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.size = 4

-- Parse: Order Book Id
jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.parse = TvbRange.uint

-- Lookup: Order Book Id
jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.lookup = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.display(value, buffer, offset, packet, parent)

  if not show.records then
    jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_directory.current = nil
    tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.order_book_id, range, value, display)

    return offset + length, value
  end

  -- Lookup Order Book Directory record
  local record = jpx_osederivatives_geniuminet_itch_v5_0_6.conversation.current.order_book_directory[value]

  -- The record as it stood at this frame, however often it is dissected again
  while record ~= nil and record.record_frame > packet.number do
    record = record.record_previous
  end

  -- A key with no record clears the last one, so nothing reads another key's values
  jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_directory.current = record

  local field_tree = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.order_book_id, range, value, display)

  if record ~= nil then
    if record.decimals_in_price ~= nil then
      local entry_decimals_in_price = tree.add(field_tree, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.decimals_in_price, record.decimals_in_price)
      tree.set_generated(entry_decimals_in_price)
    end
  end

  return offset + length, value, record
end

-- Display: Order Book Id
jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.display = function(value)
  return "Order Book Id: "..value
end

-- Dissect: Order Book Id
jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.order_book_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Book Position: Rank within orderbook

jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_position = {}

-- Size: Order Book Position
jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_position.size = 4

-- Parse: Order Book Position
jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_position.parse = TvbRange.uint

-- Display: Order Book Position
jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_position.display = function(value)
  return "Order Book Position: "..value
end

-- Dissect: Order Book Position
jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_position.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_position.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_position.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_position.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.order_book_position, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Identifier assigned to the new order

jpx_osederivatives_geniuminet_itch_v5_0_6.order_id = {}

-- Size: Order Id
jpx_osederivatives_geniuminet_itch_v5_0_6.order_id.size = 8

-- Parse: Order Id
jpx_osederivatives_geniuminet_itch_v5_0_6.order_id.parse = TvbRange.uint64

-- Display: Order Id
jpx_osederivatives_geniuminet_itch_v5_0_6.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
jpx_osederivatives_geniuminet_itch_v5_0_6.order_id.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.order_id.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.order_id.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Owner Participant Id: Owner ID (blank for anonymous markets)

jpx_osederivatives_geniuminet_itch_v5_0_6.owner_participant_id = {}

-- Size: Owner Participant Id
jpx_osederivatives_geniuminet_itch_v5_0_6.owner_participant_id.size = 7

-- Display: Owner Participant Id
jpx_osederivatives_geniuminet_itch_v5_0_6.owner_participant_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Owner Participant Id: No Value"
  end

  return "Owner Participant Id: "..value
end

-- Dissect: Owner Participant Id
jpx_osederivatives_geniuminet_itch_v5_0_6.owner_participant_id.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.owner_participant_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.owner_participant_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Owner Participant Id: No Value"
  end

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.owner_participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id: Market participant identifier

jpx_osederivatives_geniuminet_itch_v5_0_6.participant_id = {}

-- Size: Participant Id
jpx_osederivatives_geniuminet_itch_v5_0_6.participant_id.size = 7

-- Display: Participant Id
jpx_osederivatives_geniuminet_itch_v5_0_6.participant_id.display = function(value)
  return "Participant Id: "..value
end

-- Dissect: Participant Id
jpx_osederivatives_geniuminet_itch_v5_0_6.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.participant_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id Counterparty: Counterparty ID (blank for anonymous markets)

jpx_osederivatives_geniuminet_itch_v5_0_6.participant_id_counterparty = {}

-- Size: Participant Id Counterparty
jpx_osederivatives_geniuminet_itch_v5_0_6.participant_id_counterparty.size = 7

-- Display: Participant Id Counterparty
jpx_osederivatives_geniuminet_itch_v5_0_6.participant_id_counterparty.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Participant Id Counterparty: No Value"
  end

  return "Participant Id Counterparty: "..value
end

-- Dissect: Participant Id Counterparty
jpx_osederivatives_geniuminet_itch_v5_0_6.participant_id_counterparty.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.participant_id_counterparty.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.participant_id_counterparty.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Participant Id Counterparty: No Value"
  end

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.participant_id_counterparty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id Owner: Owner ID (blank for anonymous markets)

jpx_osederivatives_geniuminet_itch_v5_0_6.participant_id_owner = {}

-- Size: Participant Id Owner
jpx_osederivatives_geniuminet_itch_v5_0_6.participant_id_owner.size = 7

-- Display: Participant Id Owner
jpx_osederivatives_geniuminet_itch_v5_0_6.participant_id_owner.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Participant Id Owner: No Value"
  end

  return "Participant Id Owner: "..value
end

-- Dissect: Participant Id Owner
jpx_osederivatives_geniuminet_itch_v5_0_6.participant_id_owner.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.participant_id_owner.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.participant_id_owner.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Participant Id Owner: No Value"
  end

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.participant_id_owner, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Display price

jpx_osederivatives_geniuminet_itch_v5_0_6.price = {}

-- Size: Price
jpx_osederivatives_geniuminet_itch_v5_0_6.price.size = 4

-- Parse: Price
jpx_osederivatives_geniuminet_itch_v5_0_6.price.parse = TvbRange.int

-- Display: Price
jpx_osederivatives_geniuminet_itch_v5_0_6.price.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Price: No Value"
  end

  return "Price: "..value
end

-- Dissect: Price
jpx_osederivatives_geniuminet_itch_v5_0_6.price.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.price.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.price.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price From: Start of price range

jpx_osederivatives_geniuminet_itch_v5_0_6.price_from = {}

-- Size: Price From
jpx_osederivatives_geniuminet_itch_v5_0_6.price_from.size = 4

-- Parse: Price From
jpx_osederivatives_geniuminet_itch_v5_0_6.price_from.parse = TvbRange.int

-- Display: Price From
jpx_osederivatives_geniuminet_itch_v5_0_6.price_from.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Price From: No Value"
  end

  return "Price From: "..value
end

-- Dissect: Price From
jpx_osederivatives_geniuminet_itch_v5_0_6.price_from.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.price_from.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.price_from.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.price_from.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.price_from, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price To: End of price range

jpx_osederivatives_geniuminet_itch_v5_0_6.price_to = {}

-- Size: Price To
jpx_osederivatives_geniuminet_itch_v5_0_6.price_to.size = 4

-- Parse: Price To
jpx_osederivatives_geniuminet_itch_v5_0_6.price_to.parse = TvbRange.int

-- Display: Price To
jpx_osederivatives_geniuminet_itch_v5_0_6.price_to.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Price To: No Value"
  end
  if value == 0 then
    return "Price To: Infinity"
  end

  return "Price To: "..value
end

-- Dissect: Price To
jpx_osederivatives_geniuminet_itch_v5_0_6.price_to.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.price_to.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.price_to.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.price_to.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.price_to, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Printable: Y=Printable, N=Non-printable

jpx_osederivatives_geniuminet_itch_v5_0_6.printable = {}

-- Size: Printable
jpx_osederivatives_geniuminet_itch_v5_0_6.printable.size = 1

-- Parse: Printable
jpx_osederivatives_geniuminet_itch_v5_0_6.printable.parse = TvbRange.string

-- Display: Printable
jpx_osederivatives_geniuminet_itch_v5_0_6.printable.labels = {
  ["N"] = "Printable: Non Printable (N)",
  ["Y"] = "Printable: Printable (Y)",
}

jpx_osederivatives_geniuminet_itch_v5_0_6.printable.display = function(value)
  return jpx_osederivatives_geniuminet_itch_v5_0_6.printable.labels[value] or "Printable: Unknown("..value..")"
end

-- Dissect: Printable
jpx_osederivatives_geniuminet_itch_v5_0_6.printable.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.printable.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.printable.parse(range, ENC_ISO_8859_1)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.printable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.printable, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Put Or Call: 1=Call, 2=Put

jpx_osederivatives_geniuminet_itch_v5_0_6.put_or_call = {}

-- Size: Put Or Call
jpx_osederivatives_geniuminet_itch_v5_0_6.put_or_call.size = 1

-- Parse: Put Or Call
jpx_osederivatives_geniuminet_itch_v5_0_6.put_or_call.parse = TvbRange.uint

-- Display: Put Or Call
jpx_osederivatives_geniuminet_itch_v5_0_6.put_or_call.labels = {
  [1] = "Put Or Call: Call (1)",
  [2] = "Put Or Call: Put (2)",
}

jpx_osederivatives_geniuminet_itch_v5_0_6.put_or_call.display = function(value)
  return jpx_osederivatives_geniuminet_itch_v5_0_6.put_or_call.labels[value] or "Put Or Call: Unknown("..value..")"
end

-- Dissect: Put Or Call
jpx_osederivatives_geniuminet_itch_v5_0_6.put_or_call.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.put_or_call.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.put_or_call.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.put_or_call.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.put_or_call, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Visible quantity

jpx_osederivatives_geniuminet_itch_v5_0_6.quantity = {}

-- Size: Quantity
jpx_osederivatives_geniuminet_itch_v5_0_6.quantity.size = 8

-- Parse: Quantity
jpx_osederivatives_geniuminet_itch_v5_0_6.quantity.parse = TvbRange.uint64

-- Display: Quantity
jpx_osederivatives_geniuminet_itch_v5_0_6.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
jpx_osederivatives_geniuminet_itch_v5_0_6.quantity.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.quantity.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.quantity.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 24: Reserved

jpx_osederivatives_geniuminet_itch_v5_0_6.reserved_24 = {}

-- Size: Reserved 24
jpx_osederivatives_geniuminet_itch_v5_0_6.reserved_24.size = 24

-- Parse: Reserved 24
jpx_osederivatives_geniuminet_itch_v5_0_6.reserved_24.parse = TvbRange.bytes

-- Display: Reserved 24
jpx_osederivatives_geniuminet_itch_v5_0_6.reserved_24.display = function(value)
  return "Reserved 24: "..value
end

-- Dissect: Reserved 24
jpx_osederivatives_geniuminet_itch_v5_0_6.reserved_24.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.reserved_24.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.reserved_24.parse(range):tohex(false, " ")
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.reserved_24.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.reserved_24, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size

jpx_osederivatives_geniuminet_itch_v5_0_6.round_lot_size = {}

-- Size: Round Lot Size
jpx_osederivatives_geniuminet_itch_v5_0_6.round_lot_size.size = 4

-- Parse: Round Lot Size
jpx_osederivatives_geniuminet_itch_v5_0_6.round_lot_size.parse = TvbRange.uint

-- Display: Round Lot Size
jpx_osederivatives_geniuminet_itch_v5_0_6.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
jpx_osederivatives_geniuminet_itch_v5_0_6.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.round_lot_size.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.round_lot_size.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: Unix time (seconds since 1970-01-01 00:00:00 UTC)

jpx_osederivatives_geniuminet_itch_v5_0_6.seconds = {}

-- Size: Seconds
jpx_osederivatives_geniuminet_itch_v5_0_6.seconds.size = 4

-- Parse: Seconds
jpx_osederivatives_geniuminet_itch_v5_0_6.seconds.parse = TvbRange.uint

-- Store: Seconds
jpx_osederivatives_geniuminet_itch_v5_0_6.seconds.current = nil

-- Generated: Seconds
jpx_osederivatives_geniuminet_itch_v5_0_6.seconds.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.seconds
  if jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp_format == 3 then field = omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.seconds_utc end
  local seconds = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(seconds)
end

-- Dissect: Seconds
jpx_osederivatives_geniuminet_itch_v5_0_6.seconds.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.seconds.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.seconds
  if jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp_format == 3 then field = omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

jpx_osederivatives_geniuminet_itch_v5_0_6.sequence_number = {}

-- Size: Sequence Number
jpx_osederivatives_geniuminet_itch_v5_0_6.sequence_number.size = 8

-- Parse: Sequence Number
jpx_osederivatives_geniuminet_itch_v5_0_6.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
jpx_osederivatives_geniuminet_itch_v5_0_6.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
jpx_osederivatives_geniuminet_itch_v5_0_6.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.sequence_number.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.sequence_number.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session

jpx_osederivatives_geniuminet_itch_v5_0_6.session = {}

-- Size: Session
jpx_osederivatives_geniuminet_itch_v5_0_6.session.size = 10

-- Display: Session
jpx_osederivatives_geniuminet_itch_v5_0_6.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
jpx_osederivatives_geniuminet_itch_v5_0_6.session.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.session.size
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

  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: B=Buy, S=Sell

jpx_osederivatives_geniuminet_itch_v5_0_6.side = {}

-- Size: Side
jpx_osederivatives_geniuminet_itch_v5_0_6.side.size = 1

-- Display: Side
jpx_osederivatives_geniuminet_itch_v5_0_6.side.labels = {
  ["B"] = "Side: Buy Order (B)",
  ["S"] = "Side: Sell Order (S)",
}

jpx_osederivatives_geniuminet_itch_v5_0_6.side.display = function(value)
  return jpx_osederivatives_geniuminet_itch_v5_0_6.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
jpx_osederivatives_geniuminet_itch_v5_0_6.side.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string(ENC_ISO_8859_1)
  end

  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.side.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Side: No Value"
  end

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- State Name: Name of Order Book State

jpx_osederivatives_geniuminet_itch_v5_0_6.state_name = {}

-- Size: State Name
jpx_osederivatives_geniuminet_itch_v5_0_6.state_name.size = 20

-- Display: State Name
jpx_osederivatives_geniuminet_itch_v5_0_6.state_name.display = function(value)
  return "State Name: "..value
end

-- Dissect: State Name
jpx_osederivatives_geniuminet_itch_v5_0_6.state_name.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.state_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.state_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.state_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: Derivative strike price

jpx_osederivatives_geniuminet_itch_v5_0_6.strike_price = {}

-- Size: Strike Price
jpx_osederivatives_geniuminet_itch_v5_0_6.strike_price.size = 4

-- Parse: Strike Price
jpx_osederivatives_geniuminet_itch_v5_0_6.strike_price.parse = TvbRange.int

-- Display: Strike Price
jpx_osederivatives_geniuminet_itch_v5_0_6.strike_price.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Strike Price: No Value"
  end

  return "Strike Price: "..value
end

-- Dissect: Strike Price
jpx_osederivatives_geniuminet_itch_v5_0_6.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.strike_price.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.strike_price.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Security short name

jpx_osederivatives_geniuminet_itch_v5_0_6.symbol = {}

-- Size: Symbol
jpx_osederivatives_geniuminet_itch_v5_0_6.symbol.size = 32

-- Display: Symbol
jpx_osederivatives_geniuminet_itch_v5_0_6.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
jpx_osederivatives_geniuminet_itch_v5_0_6.symbol.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tick Size: Tick Size for the range

jpx_osederivatives_geniuminet_itch_v5_0_6.tick_size = {}

-- Size: Tick Size
jpx_osederivatives_geniuminet_itch_v5_0_6.tick_size.size = 8

-- Parse: Tick Size
jpx_osederivatives_geniuminet_itch_v5_0_6.tick_size.parse = TvbRange.uint64

-- Display: Tick Size
jpx_osederivatives_geniuminet_itch_v5_0_6.tick_size.display = function(value)
  return "Tick Size: "..value
end

-- Dissect: Tick Size
jpx_osederivatives_geniuminet_itch_v5_0_6.tick_size.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.tick_size.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.tick_size.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.tick_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price: Execution price

jpx_osederivatives_geniuminet_itch_v5_0_6.trade_price = {}

-- Size: Trade Price
jpx_osederivatives_geniuminet_itch_v5_0_6.trade_price.size = 4

-- Parse: Trade Price
jpx_osederivatives_geniuminet_itch_v5_0_6.trade_price.parse = TvbRange.int

-- Display: Trade Price
jpx_osederivatives_geniuminet_itch_v5_0_6.trade_price.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Trade Price: No Value"
  end

  return "Trade Price: "..value
end

-- Dissect: Trade Price
jpx_osederivatives_geniuminet_itch_v5_0_6.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.trade_price.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.trade_price.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Currency

jpx_osederivatives_geniuminet_itch_v5_0_6.trading_currency = {}

-- Size: Trading Currency
jpx_osederivatives_geniuminet_itch_v5_0_6.trading_currency.size = 3

-- Display: Trading Currency
jpx_osederivatives_geniuminet_itch_v5_0_6.trading_currency.display = function(value)
  return "Trading Currency: "..value
end

-- Dissect: Trading Currency
jpx_osederivatives_geniuminet_itch_v5_0_6.trading_currency.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.trading_currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.trading_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.trading_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Orderbook Id: Underlying instrument ID

jpx_osederivatives_geniuminet_itch_v5_0_6.underlying_orderbook_id = {}

-- Size: Underlying Orderbook Id
jpx_osederivatives_geniuminet_itch_v5_0_6.underlying_orderbook_id.size = 4

-- Parse: Underlying Orderbook Id
jpx_osederivatives_geniuminet_itch_v5_0_6.underlying_orderbook_id.parse = TvbRange.uint

-- Display: Underlying Orderbook Id
jpx_osederivatives_geniuminet_itch_v5_0_6.underlying_orderbook_id.display = function(value)
  return "Underlying Orderbook Id: "..value
end

-- Dissect: Underlying Orderbook Id
jpx_osederivatives_geniuminet_itch_v5_0_6.underlying_orderbook_id.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.underlying_orderbook_id.size
  local range = buffer(offset, length)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.underlying_orderbook_id.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.underlying_orderbook_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.underlying_orderbook_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Equilibrium Price

jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_equilibrium_price = {}

-- Display: Scaled Equilibrium Price in fractions
jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_equilibrium_price.display_fraction = function(value)
  local text = string.format("%.8f", value)
  text = text:gsub("0+$", "")
  text = text:gsub("%.$", "")
  return "Scaled Equilibrium Price: " .. text
end

-- Display: Scaled Equilibrium Price
jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_equilibrium_price.display = function(value)
  return "Scaled Equilibrium Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Equilibrium Price
jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_equilibrium_price.composite = function(buffer, offset, record, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.equilibrium_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  if mantissa == -2147483648 then
    local field_tree = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.scaled_equilibrium_price, range, 0/0, "Scaled Equilibrium Price: No Value")
    local mantissa_display = jpx_osederivatives_geniuminet_itch_v5_0_6.equilibrium_price.display(mantissa)

    tree.add(field_tree, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.equilibrium_price, range, mantissa, mantissa_display)

    return offset + length, 0/0
  end


  local value
  local display
  if record.decimals_in_price == 256 then
    value = mantissa / 256
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_equilibrium_price.display_fraction(value)
  else
    value = mantissa / (10 ^ record.decimals_in_price)
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_equilibrium_price.display(value)
  end

  local field_tree = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.scaled_equilibrium_price, range, value, display)
  local mantissa_display = jpx_osederivatives_geniuminet_itch_v5_0_6.equilibrium_price.display(mantissa)

  tree.add(field_tree, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.equilibrium_price, range, mantissa, mantissa_display)

  local decimals_in_price_entry = tree.add(field_tree, "Decimals In Price: " .. tostring(record.decimals_in_price))
  tree.set_generated(decimals_in_price_entry)

  return offset + length, value
end

-- Dissect: Scaled Equilibrium Price
jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_equilibrium_price.dissect = function(buffer, offset, packet, parent)
  if jpx_osederivatives_geniuminet_itch_v5_0_6.format_decimals then
    local record = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_directory.current
    if record ~= nil and record.decimals_in_price ~= nil then
      return jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_equilibrium_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return jpx_osederivatives_geniuminet_itch_v5_0_6.equilibrium_price.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Timestamp

jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp = {}

-- Translate: Timestamp
jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp.translate = function(nanoseconds, stored_seconds)
  return UInt64.new(stored_seconds) * 1000000000 + nanoseconds
end

-- Display: Timestamp
jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp.display = function(nanoseconds, stored_seconds)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_seconds + math.floor(nanoseconds / 1000000000)
  local fraction = nanoseconds % 1000000000

  local format = jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp.composite = function(buffer, offset, stored_seconds, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.nanoseconds.size
  local range = buffer(offset, length)
  local nanoseconds = range:uint()
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp.translate(nanoseconds, stored_seconds)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp.display(nanoseconds, stored_seconds, packet)
  parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.timestamp, range, value, display)

  jpx_osederivatives_geniuminet_itch_v5_0_6.seconds.generated(stored_seconds, range, packet, parent)

  display = jpx_osederivatives_geniuminet_itch_v5_0_6.nanoseconds.display(nanoseconds)
  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.nanoseconds, range, nanoseconds, display)

  return offset + length, value
end

-- Dissect: Timestamp
jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp.dissect = function(buffer, offset, packet, parent)
  if jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp_format ~= 0 then
    local stored_seconds = jpx_osederivatives_geniuminet_itch_v5_0_6.seconds.current

    if stored_seconds ~= nil then
      return jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp.composite(buffer, offset, stored_seconds, packet, parent)
    end
  end

  return jpx_osederivatives_geniuminet_itch_v5_0_6.nanoseconds.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Nominal Value

jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_nominal_value = {}

-- Display: Scaled Nominal Value
jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_nominal_value.display = function(value)
  return "Scaled Nominal Value: " .. string.format("%.15g", value)
end

-- Display: Scaled Nominal Value with an unrecognised code
jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_nominal_value.display_uncoded = function(value)
  return "Scaled Nominal Value: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Nominal Value
jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_nominal_value.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.nominal_value.size
  local range = buffer(offset, length)
  local mantissa = range:uint64()

  local value
  local display
  if decimals_in_nominal_value == 0 then
    value = mantissa:tonumber()
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_nominal_value.display(value)
  elseif decimals_in_nominal_value == 1 then
    value = mantissa:tonumber() / (10 ^ 1)
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_nominal_value.display(value)
  elseif decimals_in_nominal_value == 2 then
    value = mantissa:tonumber() / (10 ^ 2)
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_nominal_value.display(value)
  elseif decimals_in_nominal_value == 3 then
    value = mantissa:tonumber() / (10 ^ 3)
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_nominal_value.display(value)
  elseif decimals_in_nominal_value == 4 then
    value = mantissa:tonumber() / (10 ^ 4)
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_nominal_value.display(value)
  elseif decimals_in_nominal_value == 5 then
    value = mantissa:tonumber() / (10 ^ 5)
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_nominal_value.display(value)
  elseif decimals_in_nominal_value == 6 then
    value = mantissa:tonumber() / (10 ^ 6)
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_nominal_value.display(value)
  elseif decimals_in_nominal_value == 7 then
    value = mantissa:tonumber() / (10 ^ 7)
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_nominal_value.display(value)
  elseif decimals_in_nominal_value == 8 then
    value = mantissa:tonumber() / (10 ^ 8)
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_nominal_value.display(value)
  elseif decimals_in_nominal_value == 9 then
    value = mantissa:tonumber() / (10 ^ 9)
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_nominal_value.display(value)
  else
    value = mantissa:tonumber()
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_nominal_value.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.scaled_nominal_value, range, value, display)
  local mantissa_display = jpx_osederivatives_geniuminet_itch_v5_0_6.nominal_value.display(mantissa)

  tree.add(field_tree, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.nominal_value, range, mantissa, mantissa_display)

  local decimals_in_nominal_value_entry = tree.add(field_tree, "Decimals In Nominal Value: " .. tostring(decimals_in_nominal_value))
  tree.set_generated(decimals_in_nominal_value_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Price

jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price = {}

-- Display: Scaled Price in fractions
jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price.display_fraction = function(value)
  local text = string.format("%.8f", value)
  text = text:gsub("0+$", "")
  text = text:gsub("%.$", "")
  return "Scaled Price: " .. text
end

-- Display: Scaled Price
jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price.display = function(value)
  return "Scaled Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Price
jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price.composite = function(buffer, offset, record, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.price.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  if mantissa == -2147483648 then
    local field_tree = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.scaled_price, range, 0/0, "Scaled Price: No Value")
    local mantissa_display = jpx_osederivatives_geniuminet_itch_v5_0_6.price.display(mantissa)

    tree.add(field_tree, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.price, range, mantissa, mantissa_display)

    return offset + length, 0/0
  end


  local value
  local display
  if record.decimals_in_price == 256 then
    value = mantissa / 256
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price.display_fraction(value)
  else
    value = mantissa / (10 ^ record.decimals_in_price)
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price.display(value)
  end

  local field_tree = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.scaled_price, range, value, display)
  local mantissa_display = jpx_osederivatives_geniuminet_itch_v5_0_6.price.display(mantissa)

  tree.add(field_tree, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.price, range, mantissa, mantissa_display)

  local decimals_in_price_entry = tree.add(field_tree, "Decimals In Price: " .. tostring(record.decimals_in_price))
  tree.set_generated(decimals_in_price_entry)

  return offset + length, value
end

-- Dissect: Scaled Price
jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price.dissect = function(buffer, offset, packet, parent)
  if jpx_osederivatives_geniuminet_itch_v5_0_6.format_decimals then
    local record = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_directory.current
    if record ~= nil and record.decimals_in_price ~= nil then
      return jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return jpx_osederivatives_geniuminet_itch_v5_0_6.price.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Price From

jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price_from = {}

-- Display: Scaled Price From in fractions
jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price_from.display_fraction = function(value)
  local text = string.format("%.8f", value)
  text = text:gsub("0+$", "")
  text = text:gsub("%.$", "")
  return "Scaled Price From: " .. text
end

-- Display: Scaled Price From
jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price_from.display = function(value)
  return "Scaled Price From: " .. string.format("%.15g", value)
end

-- Composite: Scaled Price From
jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price_from.composite = function(buffer, offset, record, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.price_from.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  if mantissa == -2147483648 then
    local field_tree = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.scaled_price_from, range, 0/0, "Scaled Price From: No Value")
    local mantissa_display = jpx_osederivatives_geniuminet_itch_v5_0_6.price_from.display(mantissa)

    tree.add(field_tree, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.price_from, range, mantissa, mantissa_display)

    return offset + length, 0/0
  end


  local value
  local display
  if record.decimals_in_price == 256 then
    value = mantissa / 256
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price_from.display_fraction(value)
  else
    value = mantissa / (10 ^ record.decimals_in_price)
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price_from.display(value)
  end

  local field_tree = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.scaled_price_from, range, value, display)
  local mantissa_display = jpx_osederivatives_geniuminet_itch_v5_0_6.price_from.display(mantissa)

  tree.add(field_tree, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.price_from, range, mantissa, mantissa_display)

  local decimals_in_price_entry = tree.add(field_tree, "Decimals In Price: " .. tostring(record.decimals_in_price))
  tree.set_generated(decimals_in_price_entry)

  return offset + length, value
end

-- Dissect: Scaled Price From
jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price_from.dissect = function(buffer, offset, packet, parent)
  if jpx_osederivatives_geniuminet_itch_v5_0_6.format_decimals then
    local record = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_directory.current
    if record ~= nil and record.decimals_in_price ~= nil then
      return jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price_from.composite(buffer, offset, record, packet, parent)
    end
  end

  return jpx_osederivatives_geniuminet_itch_v5_0_6.price_from.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Price To

jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price_to = {}

-- Display: Scaled Price To in fractions
jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price_to.display_fraction = function(value)
  local text = string.format("%.8f", value)
  text = text:gsub("0+$", "")
  text = text:gsub("%.$", "")
  return "Scaled Price To: " .. text
end

-- Display: Scaled Price To
jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price_to.display = function(value)
  return "Scaled Price To: " .. string.format("%.15g", value)
end

-- Composite: Scaled Price To
jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price_to.composite = function(buffer, offset, record, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.price_to.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  if mantissa == -2147483648 then
    local field_tree = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.scaled_price_to, range, 0/0, "Scaled Price To: No Value")
    local mantissa_display = jpx_osederivatives_geniuminet_itch_v5_0_6.price_to.display(mantissa)

    tree.add(field_tree, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.price_to, range, mantissa, mantissa_display)

    return offset + length, 0/0
  end

  if mantissa == 0 then
    local field_tree = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.scaled_price_to, range, 0/0, "Scaled Price To: Infinity")
    tree.add(field_tree, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.price_to, range, mantissa, jpx_osederivatives_geniuminet_itch_v5_0_6.price_to.display(mantissa))

    return offset + length, 0/0
  end


  local value
  local display
  if record.decimals_in_price == 256 then
    value = mantissa / 256
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price_to.display_fraction(value)
  else
    value = mantissa / (10 ^ record.decimals_in_price)
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price_to.display(value)
  end

  local field_tree = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.scaled_price_to, range, value, display)
  local mantissa_display = jpx_osederivatives_geniuminet_itch_v5_0_6.price_to.display(mantissa)

  tree.add(field_tree, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.price_to, range, mantissa, mantissa_display)

  local decimals_in_price_entry = tree.add(field_tree, "Decimals In Price: " .. tostring(record.decimals_in_price))
  tree.set_generated(decimals_in_price_entry)

  return offset + length, value
end

-- Dissect: Scaled Price To
jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price_to.dissect = function(buffer, offset, packet, parent)
  if jpx_osederivatives_geniuminet_itch_v5_0_6.format_decimals then
    local record = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_directory.current
    if record ~= nil and record.decimals_in_price ~= nil then
      return jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price_to.composite(buffer, offset, record, packet, parent)
    end
  end

  return jpx_osederivatives_geniuminet_itch_v5_0_6.price_to.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Scaled Strike Price

jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_strike_price = {}

-- Display: Scaled Strike Price
jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_strike_price.display = function(value)
  return "Scaled Strike Price: " .. string.format("%.15g", value)
end

-- Display: Scaled Strike Price with an unrecognised code
jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_strike_price.display_uncoded = function(value)
  return "Scaled Strike Price: " .. string.format("%.15g", value) .. " (unscaled: denominator code not recognised)"
end

-- Composite: Scaled Strike Price
jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.strike_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()
  local decimals_in_strike_price = buffer(offset + length + jpx_osederivatives_geniuminet_itch_v5_0_6.expiration_date.size, jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_strike_price.size):uint()

  if mantissa == -2147483648 then
    local field_tree = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.scaled_strike_price, range, 0/0, "Scaled Strike Price: No Value")
    tree.add(field_tree, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.strike_price, range, mantissa, jpx_osederivatives_geniuminet_itch_v5_0_6.strike_price.display(mantissa))

    return offset + length, 0/0
  end

  local value
  local display
  if decimals_in_strike_price == 0 then
    value = mantissa
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_strike_price.display(value)
  elseif decimals_in_strike_price == 1 then
    value = mantissa / (10 ^ 1)
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_strike_price.display(value)
  elseif decimals_in_strike_price == 2 then
    value = mantissa / (10 ^ 2)
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_strike_price.display(value)
  elseif decimals_in_strike_price == 3 then
    value = mantissa / (10 ^ 3)
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_strike_price.display(value)
  elseif decimals_in_strike_price == 4 then
    value = mantissa / (10 ^ 4)
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_strike_price.display(value)
  elseif decimals_in_strike_price == 5 then
    value = mantissa / (10 ^ 5)
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_strike_price.display(value)
  elseif decimals_in_strike_price == 6 then
    value = mantissa / (10 ^ 6)
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_strike_price.display(value)
  elseif decimals_in_strike_price == 7 then
    value = mantissa / (10 ^ 7)
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_strike_price.display(value)
  elseif decimals_in_strike_price == 8 then
    value = mantissa / (10 ^ 8)
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_strike_price.display(value)
  elseif decimals_in_strike_price == 9 then
    value = mantissa / (10 ^ 9)
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_strike_price.display(value)
  else
    value = mantissa
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_strike_price.display_uncoded(value)
  end

  local field_tree = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.scaled_strike_price, range, value, display)
  local mantissa_display = jpx_osederivatives_geniuminet_itch_v5_0_6.strike_price.display(mantissa)

  tree.add(field_tree, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.strike_price, range, mantissa, mantissa_display)

  local decimals_in_strike_price_entry = tree.add(field_tree, "Decimals In Strike Price: " .. tostring(decimals_in_strike_price))
  tree.set_generated(decimals_in_strike_price_entry)

  return offset + length, value
end

-- ***********************************************************************
-- Scaled Trade Price

jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_trade_price = {}

-- Display: Scaled Trade Price in fractions
jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_trade_price.display_fraction = function(value)
  local text = string.format("%.8f", value)
  text = text:gsub("0+$", "")
  text = text:gsub("%.$", "")
  return "Scaled Trade Price: " .. text
end

-- Display: Scaled Trade Price
jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_trade_price.display = function(value)
  return "Scaled Trade Price: " .. string.format("%.15g", value)
end

-- Composite: Scaled Trade Price
jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_trade_price.composite = function(buffer, offset, record, packet, parent)
  local length = jpx_osederivatives_geniuminet_itch_v5_0_6.trade_price.size
  local range = buffer(offset, length)
  local mantissa = range:int()

  if mantissa == -2147483648 then
    local field_tree = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.scaled_trade_price, range, 0/0, "Scaled Trade Price: No Value")
    local mantissa_display = jpx_osederivatives_geniuminet_itch_v5_0_6.trade_price.display(mantissa)

    tree.add(field_tree, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.trade_price, range, mantissa, mantissa_display)

    return offset + length, 0/0
  end


  local value
  local display
  if record.decimals_in_price == 256 then
    value = mantissa / 256
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_trade_price.display_fraction(value)
  else
    value = mantissa / (10 ^ record.decimals_in_price)
    display = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_trade_price.display(value)
  end

  local field_tree = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.scaled_trade_price, range, value, display)
  local mantissa_display = jpx_osederivatives_geniuminet_itch_v5_0_6.trade_price.display(mantissa)

  tree.add(field_tree, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.trade_price, range, mantissa, mantissa_display)

  local decimals_in_price_entry = tree.add(field_tree, "Decimals In Price: " .. tostring(record.decimals_in_price))
  tree.set_generated(decimals_in_price_entry)

  return offset + length, value
end

-- Dissect: Scaled Trade Price
jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_trade_price.dissect = function(buffer, offset, packet, parent)
  if jpx_osederivatives_geniuminet_itch_v5_0_6.format_decimals then
    local record = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_directory.current
    if record ~= nil and record.decimals_in_price ~= nil then
      return jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_trade_price.composite(buffer, offset, record, packet, parent)
    end
  end

  return jpx_osederivatives_geniuminet_itch_v5_0_6.trade_price.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Jpx OseDerivatives GeniumInet Itch 5.0.6
-----------------------------------------------------------------------

-- ***********************************************************************
-- Equilibrium Price Update: Provides changes in equilibrium price during auctions.

jpx_osederivatives_geniuminet_itch_v5_0_6.equilibrium_price_update = {}

-- Size: Equilibrium Price Update
jpx_osederivatives_geniuminet_itch_v5_0_6.equilibrium_price_update.size =
  jpx_osederivatives_geniuminet_itch_v5_0_6.nanoseconds.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.available_bid_quantity_at_equilibrium_price.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.available_ask_quantity_at_equilibrium_price.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.equilibrium_price.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.reserved_24.size

-- Display: Equilibrium Price Update
jpx_osederivatives_geniuminet_itch_v5_0_6.equilibrium_price_update.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Equilibrium Price Update
jpx_osederivatives_geniuminet_itch_v5_0_6.equilibrium_price_update.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric (record lookup)
  index, order_book_id, order_book_id_record = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.lookup(buffer, index, packet, parent)

  -- Available Bid Quantity At Equilibrium Price: Numeric
  index, available_bid_quantity_at_equilibrium_price = jpx_osederivatives_geniuminet_itch_v5_0_6.available_bid_quantity_at_equilibrium_price.dissect(buffer, index, packet, parent)

  -- Available Ask Quantity At Equilibrium Price: Numeric
  index, available_ask_quantity_at_equilibrium_price = jpx_osederivatives_geniuminet_itch_v5_0_6.available_ask_quantity_at_equilibrium_price.dissect(buffer, index, packet, parent)

  -- Equilibrium Price: Price
  index, equilibrium_price = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_equilibrium_price.dissect(buffer, index, packet, parent)

  -- Reserved 24: Reserved
  if show.padding then
    index, reserved_24 = jpx_osederivatives_geniuminet_itch_v5_0_6.reserved_24.dissect(buffer, index, packet, parent)
  else
    index = index + jpx_osederivatives_geniuminet_itch_v5_0_6.reserved_24.size
  end

  return index
end

-- Dissect: Equilibrium Price Update
jpx_osederivatives_geniuminet_itch_v5_0_6.equilibrium_price_update.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.equilibrium_price_update, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_itch_v5_0_6.equilibrium_price_update.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_itch_v5_0_6.equilibrium_price_update.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_itch_v5_0_6.equilibrium_price_update.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message: Execution details for normal match events involving non-displayable order types or
-- cross trades.

jpx_osederivatives_geniuminet_itch_v5_0_6.trade_message = {}

-- Size: Trade Message
jpx_osederivatives_geniuminet_itch_v5_0_6.trade_message.size =
  jpx_osederivatives_geniuminet_itch_v5_0_6.nanoseconds.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.match_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.combo_group_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.side.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.quantity.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.trade_price.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.owner_participant_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.counterparty_participant_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.printable.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.occurred_at_cross.size

-- Display: Trade Message
jpx_osederivatives_geniuminet_itch_v5_0_6.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
jpx_osederivatives_geniuminet_itch_v5_0_6.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp.dissect(buffer, index, packet, parent)

  -- Match Id: Numeric
  index, match_id = jpx_osederivatives_geniuminet_itch_v5_0_6.match_id.dissect(buffer, index, packet, parent)

  -- Combo Group Id: Numeric
  index, combo_group_id = jpx_osederivatives_geniuminet_itch_v5_0_6.combo_group_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = jpx_osederivatives_geniuminet_itch_v5_0_6.side.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = jpx_osederivatives_geniuminet_itch_v5_0_6.quantity.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric (record lookup)
  index, order_book_id, order_book_id_record = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.lookup(buffer, index, packet, parent)

  -- Trade Price: Price
  index, trade_price = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_trade_price.dissect(buffer, index, packet, parent)

  -- Owner Participant Id: Alpha
  index, owner_participant_id = jpx_osederivatives_geniuminet_itch_v5_0_6.owner_participant_id.dissect(buffer, index, packet, parent)

  -- Counterparty Participant Id: Alpha
  index, counterparty_participant_id = jpx_osederivatives_geniuminet_itch_v5_0_6.counterparty_participant_id.dissect(buffer, index, packet, parent)

  -- Printable: Alpha
  index, printable = jpx_osederivatives_geniuminet_itch_v5_0_6.printable.dissect(buffer, index, packet, parent)

  -- Occurred At Cross: Alpha
  index, occurred_at_cross = jpx_osederivatives_geniuminet_itch_v5_0_6.occurred_at_cross.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
jpx_osederivatives_geniuminet_itch_v5_0_6.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.trade_message, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_itch_v5_0_6.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_itch_v5_0_6.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_itch_v5_0_6.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Delete Message: Sent whenever an order on the book is being deleted. There will be no
-- remaining quantity.

jpx_osederivatives_geniuminet_itch_v5_0_6.order_delete_message = {}

-- Size: Order Delete Message
jpx_osederivatives_geniuminet_itch_v5_0_6.order_delete_message.size =
  jpx_osederivatives_geniuminet_itch_v5_0_6.nanoseconds.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.order_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.side.size

-- Display: Order Delete Message
jpx_osederivatives_geniuminet_itch_v5_0_6.order_delete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Delete Message
jpx_osederivatives_geniuminet_itch_v5_0_6.order_delete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric
  index, order_id = jpx_osederivatives_geniuminet_itch_v5_0_6.order_id.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric (record lookup)
  index, order_book_id, order_book_id_record = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.lookup(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = jpx_osederivatives_geniuminet_itch_v5_0_6.side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Delete Message
jpx_osederivatives_geniuminet_itch_v5_0_6.order_delete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.order_delete_message, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_itch_v5_0_6.order_delete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_itch_v5_0_6.order_delete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_itch_v5_0_6.order_delete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Attributes: Additional order attributes

jpx_osederivatives_geniuminet_itch_v5_0_6.order_attributes = {}

-- Size: Order Attributes
jpx_osederivatives_geniuminet_itch_v5_0_6.order_attributes.size = 2

-- Parse: Order Attributes
jpx_osederivatives_geniuminet_itch_v5_0_6.order_attributes.parse = TvbRange.uint

-- Display: Order Attributes
jpx_osederivatives_geniuminet_itch_v5_0_6.order_attributes.display = function(range, value, packet, parent)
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

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Order Attributes
jpx_osederivatives_geniuminet_itch_v5_0_6.order_attributes.bits = function(range, value, packet, parent)

  -- Force: 1 Bit
  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.force, range, value)

  -- Short Sell: 1 Bit
  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.short_sell, range, value)

  -- Market Bid: 1 Bit
  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.market_bid, range, value)

  -- Price Stabilization: 1 Bit
  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.price_stabilization, range, value)

  -- Override Crossing: 1 Bit
  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.override_crossing, range, value)

  -- Undisclosed: 1 Bit
  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.undisclosed, range, value)

  -- Unused: 10 Bit
  tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.unused, range, value)
end

-- Dissect: Order Attributes
jpx_osederivatives_geniuminet_itch_v5_0_6.order_attributes.dissect = function(buffer, offset, packet, parent)
  local size = jpx_osederivatives_geniuminet_itch_v5_0_6.order_attributes.size
  local range = buffer(offset, size)
  local value = jpx_osederivatives_geniuminet_itch_v5_0_6.order_attributes.parse(range)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.order_attributes.display(range, value, packet, parent)
  local element = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.order_attributes, range, display)

  if show.structs then
    jpx_osederivatives_geniuminet_itch_v5_0_6.order_attributes.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Order Replace Message: Sent whenever an existing order on the book has been modified. Note:
-- Specification says this message is not used, but remains for future reference.

jpx_osederivatives_geniuminet_itch_v5_0_6.order_replace_message = {}

-- Size: Order Replace Message
jpx_osederivatives_geniuminet_itch_v5_0_6.order_replace_message.size =
  jpx_osederivatives_geniuminet_itch_v5_0_6.nanoseconds.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.order_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.side.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.new_orderbook_position.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.quantity.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.price.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.order_attributes.size

-- Display: Order Replace Message
jpx_osederivatives_geniuminet_itch_v5_0_6.order_replace_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Replace Message
jpx_osederivatives_geniuminet_itch_v5_0_6.order_replace_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric
  index, order_id = jpx_osederivatives_geniuminet_itch_v5_0_6.order_id.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric (record lookup)
  index, order_book_id, order_book_id_record = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.lookup(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = jpx_osederivatives_geniuminet_itch_v5_0_6.side.dissect(buffer, index, packet, parent)

  -- New Orderbook Position: Numeric
  index, new_orderbook_position = jpx_osederivatives_geniuminet_itch_v5_0_6.new_orderbook_position.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = jpx_osederivatives_geniuminet_itch_v5_0_6.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price.dissect(buffer, index, packet, parent)

  -- Order Attributes: Struct of 7 fields
  index, order_attributes = jpx_osederivatives_geniuminet_itch_v5_0_6.order_attributes.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Replace Message
jpx_osederivatives_geniuminet_itch_v5_0_6.order_replace_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.order_replace_message, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_itch_v5_0_6.order_replace_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_itch_v5_0_6.order_replace_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_itch_v5_0_6.order_replace_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed With Price Message: Sent when an order is executed at a price different than the
-- initial display price.

jpx_osederivatives_geniuminet_itch_v5_0_6.order_executed_with_price_message = {}

-- Size: Order Executed With Price Message
jpx_osederivatives_geniuminet_itch_v5_0_6.order_executed_with_price_message.size =
  jpx_osederivatives_geniuminet_itch_v5_0_6.nanoseconds.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.order_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.side.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.executed_quantity.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.match_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.combo_group_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.owner_participant_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.counterparty_participant_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.trade_price.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.occurred_at_cross.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.printable.size

-- Display: Order Executed With Price Message
jpx_osederivatives_geniuminet_itch_v5_0_6.order_executed_with_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed With Price Message
jpx_osederivatives_geniuminet_itch_v5_0_6.order_executed_with_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric
  index, order_id = jpx_osederivatives_geniuminet_itch_v5_0_6.order_id.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric (record lookup)
  index, order_book_id, order_book_id_record = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.lookup(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = jpx_osederivatives_geniuminet_itch_v5_0_6.side.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Numeric
  index, executed_quantity = jpx_osederivatives_geniuminet_itch_v5_0_6.executed_quantity.dissect(buffer, index, packet, parent)

  -- Match Id: Numeric
  index, match_id = jpx_osederivatives_geniuminet_itch_v5_0_6.match_id.dissect(buffer, index, packet, parent)

  -- Combo Group Id: Numeric
  index, combo_group_id = jpx_osederivatives_geniuminet_itch_v5_0_6.combo_group_id.dissect(buffer, index, packet, parent)

  -- Owner Participant Id: Alpha
  index, owner_participant_id = jpx_osederivatives_geniuminet_itch_v5_0_6.owner_participant_id.dissect(buffer, index, packet, parent)

  -- Counterparty Participant Id: Alpha
  index, counterparty_participant_id = jpx_osederivatives_geniuminet_itch_v5_0_6.counterparty_participant_id.dissect(buffer, index, packet, parent)

  -- Trade Price: Price
  index, trade_price = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_trade_price.dissect(buffer, index, packet, parent)

  -- Occurred At Cross: Alpha
  index, occurred_at_cross = jpx_osederivatives_geniuminet_itch_v5_0_6.occurred_at_cross.dissect(buffer, index, packet, parent)

  -- Printable: Alpha
  index, printable = jpx_osederivatives_geniuminet_itch_v5_0_6.printable.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed With Price Message
jpx_osederivatives_geniuminet_itch_v5_0_6.order_executed_with_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.order_executed_with_price_message, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_itch_v5_0_6.order_executed_with_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_itch_v5_0_6.order_executed_with_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_itch_v5_0_6.order_executed_with_price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message: Sent whenever an order on the book is executed in whole or in part.

jpx_osederivatives_geniuminet_itch_v5_0_6.order_executed_message = {}

-- Size: Order Executed Message
jpx_osederivatives_geniuminet_itch_v5_0_6.order_executed_message.size =
  jpx_osederivatives_geniuminet_itch_v5_0_6.nanoseconds.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.order_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.side.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.executed_quantity.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.match_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.combo_group_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.participant_id_owner.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.participant_id_counterparty.size

-- Display: Order Executed Message
jpx_osederivatives_geniuminet_itch_v5_0_6.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
jpx_osederivatives_geniuminet_itch_v5_0_6.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric
  index, order_id = jpx_osederivatives_geniuminet_itch_v5_0_6.order_id.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric (record lookup)
  index, order_book_id, order_book_id_record = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.lookup(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = jpx_osederivatives_geniuminet_itch_v5_0_6.side.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Numeric
  index, executed_quantity = jpx_osederivatives_geniuminet_itch_v5_0_6.executed_quantity.dissect(buffer, index, packet, parent)

  -- Match Id: Numeric
  index, match_id = jpx_osederivatives_geniuminet_itch_v5_0_6.match_id.dissect(buffer, index, packet, parent)

  -- Combo Group Id: Numeric
  index, combo_group_id = jpx_osederivatives_geniuminet_itch_v5_0_6.combo_group_id.dissect(buffer, index, packet, parent)

  -- Participant Id Owner: Alpha
  index, participant_id_owner = jpx_osederivatives_geniuminet_itch_v5_0_6.participant_id_owner.dissect(buffer, index, packet, parent)

  -- Participant Id Counterparty: Alpha
  index, participant_id_counterparty = jpx_osederivatives_geniuminet_itch_v5_0_6.participant_id_counterparty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
jpx_osederivatives_geniuminet_itch_v5_0_6.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.order_executed_message, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_itch_v5_0_6.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_itch_v5_0_6.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_itch_v5_0_6.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order With Mpid: New order accepted (attributed).

jpx_osederivatives_geniuminet_itch_v5_0_6.add_order_with_mpid = {}

-- Size: Add Order With Mpid
jpx_osederivatives_geniuminet_itch_v5_0_6.add_order_with_mpid.size =
  jpx_osederivatives_geniuminet_itch_v5_0_6.nanoseconds.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.order_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.side.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_position.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.quantity.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.price.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.order_attributes.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.lot_type.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.participant_id.size

-- Display: Add Order With Mpid
jpx_osederivatives_geniuminet_itch_v5_0_6.add_order_with_mpid.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order With Mpid
jpx_osederivatives_geniuminet_itch_v5_0_6.add_order_with_mpid.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric
  index, order_id = jpx_osederivatives_geniuminet_itch_v5_0_6.order_id.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric (record lookup)
  index, order_book_id, order_book_id_record = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.lookup(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = jpx_osederivatives_geniuminet_itch_v5_0_6.side.dissect(buffer, index, packet, parent)

  -- Order Book Position: Numeric
  index, order_book_position = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_position.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = jpx_osederivatives_geniuminet_itch_v5_0_6.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price.dissect(buffer, index, packet, parent)

  -- Order Attributes: Struct of 7 fields
  index, order_attributes = jpx_osederivatives_geniuminet_itch_v5_0_6.order_attributes.dissect(buffer, index, packet, parent)

  -- Lot Type: Numeric
  index, lot_type = jpx_osederivatives_geniuminet_itch_v5_0_6.lot_type.dissect(buffer, index, packet, parent)

  -- Participant Id: Alpha
  index, participant_id = jpx_osederivatives_geniuminet_itch_v5_0_6.participant_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order With Mpid
jpx_osederivatives_geniuminet_itch_v5_0_6.add_order_with_mpid.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.add_order_with_mpid, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_itch_v5_0_6.add_order_with_mpid.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_itch_v5_0_6.add_order_with_mpid.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_itch_v5_0_6.add_order_with_mpid.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order No Mpid: New order accepted (unattributed).

jpx_osederivatives_geniuminet_itch_v5_0_6.add_order_no_mpid = {}

-- Size: Add Order No Mpid
jpx_osederivatives_geniuminet_itch_v5_0_6.add_order_no_mpid.size =
  jpx_osederivatives_geniuminet_itch_v5_0_6.nanoseconds.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.order_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.side.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_position.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.quantity.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.price.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.order_attributes.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.lot_type.size

-- Display: Add Order No Mpid
jpx_osederivatives_geniuminet_itch_v5_0_6.add_order_no_mpid.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order No Mpid
jpx_osederivatives_geniuminet_itch_v5_0_6.add_order_no_mpid.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric
  index, order_id = jpx_osederivatives_geniuminet_itch_v5_0_6.order_id.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric (record lookup)
  index, order_book_id, order_book_id_record = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.lookup(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = jpx_osederivatives_geniuminet_itch_v5_0_6.side.dissect(buffer, index, packet, parent)

  -- Order Book Position: Numeric
  index, order_book_position = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_position.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = jpx_osederivatives_geniuminet_itch_v5_0_6.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price.dissect(buffer, index, packet, parent)

  -- Order Attributes: Struct of 7 fields
  index, order_attributes = jpx_osederivatives_geniuminet_itch_v5_0_6.order_attributes.dissect(buffer, index, packet, parent)

  -- Lot Type: Numeric
  index, lot_type = jpx_osederivatives_geniuminet_itch_v5_0_6.lot_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order No Mpid
jpx_osederivatives_geniuminet_itch_v5_0_6.add_order_no_mpid.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.add_order_no_mpid, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_itch_v5_0_6.add_order_no_mpid.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_itch_v5_0_6.add_order_no_mpid.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_itch_v5_0_6.add_order_no_mpid.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Book State Message: Relays information on state changes.

jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_state_message = {}

-- Size: Order Book State Message
jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_state_message.size =
  jpx_osederivatives_geniuminet_itch_v5_0_6.nanoseconds.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.state_name.size

-- Display: Order Book State Message
jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book State Message
jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric (record lookup)
  index, order_book_id, order_book_id_record = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.lookup(buffer, index, packet, parent)

  -- State Name: Alpha
  index, state_name = jpx_osederivatives_geniuminet_itch_v5_0_6.state_name.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book State Message
jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.order_book_state_message, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_state_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: Signals a market or data feed handler event.

jpx_osederivatives_geniuminet_itch_v5_0_6.system_event_message = {}

-- Size: System Event Message
jpx_osederivatives_geniuminet_itch_v5_0_6.system_event_message.size =
  jpx_osederivatives_geniuminet_itch_v5_0_6.nanoseconds.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.event_code.size

-- Display: System Event Message
jpx_osederivatives_geniuminet_itch_v5_0_6.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
jpx_osederivatives_geniuminet_itch_v5_0_6.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = jpx_osederivatives_geniuminet_itch_v5_0_6.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
jpx_osederivatives_geniuminet_itch_v5_0_6.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.system_event_message, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_itch_v5_0_6.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_itch_v5_0_6.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_itch_v5_0_6.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Tick Size Table Entry: Information on a tick size for a price range.

jpx_osederivatives_geniuminet_itch_v5_0_6.tick_size_table_entry = {}

-- Size: Tick Size Table Entry
jpx_osederivatives_geniuminet_itch_v5_0_6.tick_size_table_entry.size =
  jpx_osederivatives_geniuminet_itch_v5_0_6.nanoseconds.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.tick_size.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.price_from.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.price_to.size

-- Display: Tick Size Table Entry
jpx_osederivatives_geniuminet_itch_v5_0_6.tick_size_table_entry.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tick Size Table Entry
jpx_osederivatives_geniuminet_itch_v5_0_6.tick_size_table_entry.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric (record lookup)
  index, order_book_id, order_book_id_record = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.lookup(buffer, index, packet, parent)

  -- Tick Size: Numeric
  index, tick_size = jpx_osederivatives_geniuminet_itch_v5_0_6.tick_size.dissect(buffer, index, packet, parent)

  -- Price From: Price
  index, price_from = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price_from.dissect(buffer, index, packet, parent)

  -- Price To: Price
  index, price_to = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_price_to.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Tick Size Table Entry
jpx_osederivatives_geniuminet_itch_v5_0_6.tick_size_table_entry.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.tick_size_table_entry, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_itch_v5_0_6.tick_size_table_entry.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_itch_v5_0_6.tick_size_table_entry.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_itch_v5_0_6.tick_size_table_entry.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Combination Orderbook Leg: Mapping between a combination orderbook and its leg orderbooks.

jpx_osederivatives_geniuminet_itch_v5_0_6.combination_orderbook_leg = {}

-- Size: Combination Orderbook Leg
jpx_osederivatives_geniuminet_itch_v5_0_6.combination_orderbook_leg.size =
  jpx_osederivatives_geniuminet_itch_v5_0_6.nanoseconds.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.combination_orderbook_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.leg_orderbook_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.leg_side.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.leg_ratio.size

-- Display: Combination Orderbook Leg
jpx_osederivatives_geniuminet_itch_v5_0_6.combination_orderbook_leg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Combination Orderbook Leg
jpx_osederivatives_geniuminet_itch_v5_0_6.combination_orderbook_leg.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp.dissect(buffer, index, packet, parent)

  -- Combination Orderbook Id: Numeric
  index, combination_orderbook_id = jpx_osederivatives_geniuminet_itch_v5_0_6.combination_orderbook_id.dissect(buffer, index, packet, parent)

  -- Leg Orderbook Id: Numeric
  index, leg_orderbook_id = jpx_osederivatives_geniuminet_itch_v5_0_6.leg_orderbook_id.dissect(buffer, index, packet, parent)

  -- Leg Side: Alpha
  index, leg_side = jpx_osederivatives_geniuminet_itch_v5_0_6.leg_side.dissect(buffer, index, packet, parent)

  -- Leg Ratio: Numeric
  index, leg_ratio = jpx_osederivatives_geniuminet_itch_v5_0_6.leg_ratio.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Combination Orderbook Leg
jpx_osederivatives_geniuminet_itch_v5_0_6.combination_orderbook_leg.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.combination_orderbook_leg, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_itch_v5_0_6.combination_orderbook_leg.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_itch_v5_0_6.combination_orderbook_leg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_itch_v5_0_6.combination_orderbook_leg.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Book Directory: Disseminated for all active securities at start of day or intra-day.

jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_directory = {}

-- Size: Order Book Directory
jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_directory.size =
  jpx_osederivatives_geniuminet_itch_v5_0_6.nanoseconds.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.symbol.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.long_name.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.isin.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.financial_product.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.trading_currency.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_price.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_nominal_value.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.odd_lot_size.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.round_lot_size.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.block_lot_size.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.nominal_value.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.number_of_legs.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.underlying_orderbook_id.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.strike_price.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.expiration_date.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_strike_price.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.put_or_call.size

-- Display: Order Book Directory
jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_directory.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book Directory
jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_directory.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = jpx_osederivatives_geniuminet_itch_v5_0_6.timestamp.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_id.dissect(buffer, index, packet, parent)

  -- Symbol: Alpha
  index, symbol = jpx_osederivatives_geniuminet_itch_v5_0_6.symbol.dissect(buffer, index, packet, parent)

  -- Long Name: Alpha
  index, long_name = jpx_osederivatives_geniuminet_itch_v5_0_6.long_name.dissect(buffer, index, packet, parent)

  -- Isin: Alpha
  index, isin = jpx_osederivatives_geniuminet_itch_v5_0_6.isin.dissect(buffer, index, packet, parent)

  -- Financial Product: Numeric
  index, financial_product = jpx_osederivatives_geniuminet_itch_v5_0_6.financial_product.dissect(buffer, index, packet, parent)

  -- Trading Currency: Alpha
  index, trading_currency = jpx_osederivatives_geniuminet_itch_v5_0_6.trading_currency.dissect(buffer, index, packet, parent)

  -- Decimals In Price: Numeric
  index, decimals_in_price = jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_price.dissect(buffer, index, packet, parent)

  -- Decimals In Nominal Value: Numeric
  index, decimals_in_nominal_value = jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_nominal_value.dissect(buffer, index, packet, parent)

  -- Odd Lot Size: Numeric
  index, odd_lot_size = jpx_osederivatives_geniuminet_itch_v5_0_6.odd_lot_size.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Numeric
  index, round_lot_size = jpx_osederivatives_geniuminet_itch_v5_0_6.round_lot_size.dissect(buffer, index, packet, parent)

  -- Block Lot Size: Numeric
  index, block_lot_size = jpx_osederivatives_geniuminet_itch_v5_0_6.block_lot_size.dissect(buffer, index, packet, parent)

  -- Nominal Value: Numeric
  index, nominal_value = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_nominal_value.dissect(buffer, index, packet, parent)

  -- Number Of Legs: Numeric
  index, number_of_legs = jpx_osederivatives_geniuminet_itch_v5_0_6.number_of_legs.dissect(buffer, index, packet, parent)

  -- Underlying Orderbook Id: Numeric
  index, underlying_orderbook_id = jpx_osederivatives_geniuminet_itch_v5_0_6.underlying_orderbook_id.dissect(buffer, index, packet, parent)

  -- Strike Price: Price
  index, strike_price = jpx_osederivatives_geniuminet_itch_v5_0_6.scaled_strike_price.dissect(buffer, index, packet, parent)

  -- Expiration Date: Date
  index, expiration_date = jpx_osederivatives_geniuminet_itch_v5_0_6.expiration_date.dissect(buffer, index, packet, parent)

  -- Decimals In Strike Price: Numeric
  index, decimals_in_strike_price = jpx_osederivatives_geniuminet_itch_v5_0_6.decimals_in_strike_price.dissect(buffer, index, packet, parent)

  -- Put Or Call: Numeric
  index, put_or_call = jpx_osederivatives_geniuminet_itch_v5_0_6.put_or_call.dissect(buffer, index, packet, parent)

  -- Cache Order Book Directory record by order_book_id
  if show.records and not packet.visited then
    jpx_osederivatives_geniuminet_itch_v5_0_6.conversation.current.order_book_directory[order_book_id] = {
      record_frame = packet.number,
      record_previous = jpx_osederivatives_geniuminet_itch_v5_0_6.conversation.current.order_book_directory[order_book_id],
      order_book_id = order_book_id,
      decimals_in_price = decimals_in_price,
    }
  end

  return index
end

-- Dissect: Order Book Directory
jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_directory.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.order_book_directory, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_directory.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_directory.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_directory.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Seconds Message: Sent every second for which at least one ITCH message is being generated

jpx_osederivatives_geniuminet_itch_v5_0_6.seconds_message = {}

-- Size: Seconds Message
jpx_osederivatives_geniuminet_itch_v5_0_6.seconds_message.size =
  jpx_osederivatives_geniuminet_itch_v5_0_6.seconds.size

-- Display: Seconds Message
jpx_osederivatives_geniuminet_itch_v5_0_6.seconds_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Seconds Message
jpx_osederivatives_geniuminet_itch_v5_0_6.seconds_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Numeric
  index, seconds = jpx_osederivatives_geniuminet_itch_v5_0_6.seconds.dissect(buffer, index, packet, parent)

  -- Store Seconds Value
  jpx_osederivatives_geniuminet_itch_v5_0_6.seconds.current = seconds

  if not packet.visited then
    jpx_osederivatives_geniuminet_itch_v5_0_6.conversation.current.seconds.last = seconds
  end

  return index
end

-- Dissect: Seconds Message
jpx_osederivatives_geniuminet_itch_v5_0_6.seconds_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.seconds_message, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_itch_v5_0_6.seconds_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_itch_v5_0_6.seconds_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_itch_v5_0_6.seconds_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

jpx_osederivatives_geniuminet_itch_v5_0_6.payload = {}

-- Dispatch: Payload
jpx_osederivatives_geniuminet_itch_v5_0_6.payload.dispatch = {
  ["T"] = jpx_osederivatives_geniuminet_itch_v5_0_6.seconds_message.dissect,
  ["R"] = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_directory.dissect,
  ["M"] = jpx_osederivatives_geniuminet_itch_v5_0_6.combination_orderbook_leg.dissect,
  ["L"] = jpx_osederivatives_geniuminet_itch_v5_0_6.tick_size_table_entry.dissect,
  ["S"] = jpx_osederivatives_geniuminet_itch_v5_0_6.system_event_message.dissect,
  ["O"] = jpx_osederivatives_geniuminet_itch_v5_0_6.order_book_state_message.dissect,
  ["A"] = jpx_osederivatives_geniuminet_itch_v5_0_6.add_order_no_mpid.dissect,
  ["F"] = jpx_osederivatives_geniuminet_itch_v5_0_6.add_order_with_mpid.dissect,
  ["E"] = jpx_osederivatives_geniuminet_itch_v5_0_6.order_executed_message.dissect,
  ["C"] = jpx_osederivatives_geniuminet_itch_v5_0_6.order_executed_with_price_message.dissect,
  ["U"] = jpx_osederivatives_geniuminet_itch_v5_0_6.order_replace_message.dissect,
  ["D"] = jpx_osederivatives_geniuminet_itch_v5_0_6.order_delete_message.dissect,
  ["P"] = jpx_osederivatives_geniuminet_itch_v5_0_6.trade_message.dissect,
  ["Z"] = jpx_osederivatives_geniuminet_itch_v5_0_6.equilibrium_price_update.dissect,
}

-- Dissect: Payload
jpx_osederivatives_geniuminet_itch_v5_0_6.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = jpx_osederivatives_geniuminet_itch_v5_0_6.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp 64 Message Header

jpx_osederivatives_geniuminet_itch_v5_0_6.message_header = {}

-- Size: Message Header
jpx_osederivatives_geniuminet_itch_v5_0_6.message_header.size =
  jpx_osederivatives_geniuminet_itch_v5_0_6.message_length.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.message_type.size

-- Display: Message Header
jpx_osederivatives_geniuminet_itch_v5_0_6.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
jpx_osederivatives_geniuminet_itch_v5_0_6.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = jpx_osederivatives_geniuminet_itch_v5_0_6.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 14 values
  index, message_type = jpx_osederivatives_geniuminet_itch_v5_0_6.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
jpx_osederivatives_geniuminet_itch_v5_0_6.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.message_header, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_itch_v5_0_6.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_itch_v5_0_6.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_itch_v5_0_6.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Mold Udp64 Message

jpx_osederivatives_geniuminet_itch_v5_0_6.message = {}

-- Read runtime size of: Message
jpx_osederivatives_geniuminet_itch_v5_0_6.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
jpx_osederivatives_geniuminet_itch_v5_0_6.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
jpx_osederivatives_geniuminet_itch_v5_0_6.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and jpx_osederivatives_geniuminet_itch_v5_0_6.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.message_sequence_number, UInt64.new(jpx_osederivatives_geniuminet_itch_v5_0_6.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = jpx_osederivatives_geniuminet_itch_v5_0_6.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 14 branches
  index = jpx_osederivatives_geniuminet_itch_v5_0_6.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
jpx_osederivatives_geniuminet_itch_v5_0_6.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = jpx_osederivatives_geniuminet_itch_v5_0_6.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.message, buffer(offset, 0))
    local current = jpx_osederivatives_geniuminet_itch_v5_0_6.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = jpx_osederivatives_geniuminet_itch_v5_0_6.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    jpx_osederivatives_geniuminet_itch_v5_0_6.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

jpx_osederivatives_geniuminet_itch_v5_0_6.end_of_session = {}

-- Display: End Of Session
jpx_osederivatives_geniuminet_itch_v5_0_6.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
jpx_osederivatives_geniuminet_itch_v5_0_6.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

jpx_osederivatives_geniuminet_itch_v5_0_6.heartbeat = {}

-- Display: Heartbeat
jpx_osederivatives_geniuminet_itch_v5_0_6.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
jpx_osederivatives_geniuminet_itch_v5_0_6.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = jpx_osederivatives_geniuminet_itch_v5_0_6.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

jpx_osederivatives_geniuminet_itch_v5_0_6.messages = {}

-- Dispatch: Messages
jpx_osederivatives_geniuminet_itch_v5_0_6.messages.dispatch = {
  [0] = jpx_osederivatives_geniuminet_itch_v5_0_6.heartbeat.dissect,
  [65535] = jpx_osederivatives_geniuminet_itch_v5_0_6.end_of_session.dissect,
}

-- Dissect: Messages
jpx_osederivatives_geniuminet_itch_v5_0_6.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = jpx_osederivatives_geniuminet_itch_v5_0_6.messages.dispatch[message_count]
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
    offset = jpx_osederivatives_geniuminet_itch_v5_0_6.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

jpx_osederivatives_geniuminet_itch_v5_0_6.packet_header = {}

-- Size: Packet Header
jpx_osederivatives_geniuminet_itch_v5_0_6.packet_header.size =
  jpx_osederivatives_geniuminet_itch_v5_0_6.session.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.sequence_number.size + 
  jpx_osederivatives_geniuminet_itch_v5_0_6.message_count.size

-- Display: Packet Header
jpx_osederivatives_geniuminet_itch_v5_0_6.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
jpx_osederivatives_geniuminet_itch_v5_0_6.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = jpx_osederivatives_geniuminet_itch_v5_0_6.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = jpx_osederivatives_geniuminet_itch_v5_0_6.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = jpx_osederivatives_geniuminet_itch_v5_0_6.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  jpx_osederivatives_geniuminet_itch_v5_0_6.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
jpx_osederivatives_geniuminet_itch_v5_0_6.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6.fields.packet_header, buffer(offset, 0))
    local index = jpx_osederivatives_geniuminet_itch_v5_0_6.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_osederivatives_geniuminet_itch_v5_0_6.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_osederivatives_geniuminet_itch_v5_0_6.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

jpx_osederivatives_geniuminet_itch_v5_0_6.packet = {}

-- Verify required size of Udp packet
jpx_osederivatives_geniuminet_itch_v5_0_6.packet.requiredsize = function(buffer)
  return buffer:len() >= jpx_osederivatives_geniuminet_itch_v5_0_6.packet_header.size
end

-- Dissect Packet
jpx_osederivatives_geniuminet_itch_v5_0_6.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = jpx_osederivatives_geniuminet_itch_v5_0_6.conversation.data(packet)
  if not packet.visited then
    data.seconds.frames[packet.number] = data.seconds.last
  end
  jpx_osederivatives_geniuminet_itch_v5_0_6.seconds.current = data.seconds.frames[packet.number]
  jpx_osederivatives_geniuminet_itch_v5_0_6.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = jpx_osederivatives_geniuminet_itch_v5_0_6.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = jpx_osederivatives_geniuminet_itch_v5_0_6.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_jpx_osederivatives_geniuminet_itch_v5_0_6.init()
  jpx_osederivatives_geniuminet_itch_v5_0_6.seconds.current = nil
  jpx_osederivatives_geniuminet_itch_v5_0_6.conversation.current = nil
  jpx_osederivatives_geniuminet_itch_v5_0_6.conversation.flows = {}
end

-- Dissector for Jpx OseDerivatives GeniumInet Itch 5.0.6
function omi_jpx_osederivatives_geniuminet_itch_v5_0_6.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_jpx_osederivatives_geniuminet_itch_v5_0_6.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_jpx_osederivatives_geniuminet_itch_v5_0_6, buffer(), omi_jpx_osederivatives_geniuminet_itch_v5_0_6.description, "("..buffer:len().." Bytes)")
  return jpx_osederivatives_geniuminet_itch_v5_0_6.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Jpx OseDerivatives GeniumInet Itch 5.0.6 (Udp)
local function omi_jpx_osederivatives_geniuminet_itch_v5_0_6_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not jpx_osederivatives_geniuminet_itch_v5_0_6.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_jpx_osederivatives_geniuminet_itch_v5_0_6
  omi_jpx_osederivatives_geniuminet_itch_v5_0_6.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Jpx OseDerivatives GeniumInet Itch 5.0.6
omi_jpx_osederivatives_geniuminet_itch_v5_0_6:register_heuristic("udp", omi_jpx_osederivatives_geniuminet_itch_v5_0_6_udp_heuristic)

-- Register Jpx OseDerivatives GeniumInet Itch 5.0.6 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_jpx_osederivatives_geniuminet_itch_v5_0_6)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Japan Exchange Group
--   Version: 5.0.6
--   Date: Wednesday, May 8, 2024
--   Specification: ITCH_ProtSpec_OSE_va70.pdf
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
