-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq PhlxOptions Cti Itch 3.0 Protocol
local omi_nasdaq_phlxoptions_cti_itch_v3_0 = Proto("Omi.Nasdaq.PhlxOptions.Cti.Itch.v3.0", "Nasdaq PhlxOptions Cti Itch 3.0")

-- Protocol table
local nasdaq_phlxoptions_cti_itch_v3_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq PhlxOptions Cti Itch 3.0 Fields
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "nasdaq.phlxoptions.cti.itch.v3.0.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.accepted_session = ProtoField.new("Accepted Session", "nasdaq.phlxoptions.cti.itch.v3.0.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.account = ProtoField.new("Account", "nasdaq.phlxoptions.cti.itch.v3.0.account", ftypes.STRING, nil, nil, nil, "Account as specified in the order (FIX tag 1 Account)")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.action = ProtoField.new("Action", "nasdaq.phlxoptions.cti.itch.v3.0.action", ftypes.STRING, nil, nil, nil, "State of the strategy: A = Add, D = Delete")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.auction_id = ProtoField.new("Auction Id", "nasdaq.phlxoptions.cti.itch.v3.0.auctionid", ftypes.UINT32, nil, nil, nil, "Auction id for trades resulting from an auction (e.g. Complex Order Live Auction (Exposure/COLA), PIXL/PRISM/PIM Auction) or 0 if none")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.auction_type = ProtoField.new("Auction Type", "nasdaq.phlxoptions.cti.itch.v3.0.auctiontype", ftypes.STRING, nil, nil, nil, "Auction Type for trades resulting from an auction. Blank for Manual Trades.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.broker = ProtoField.new("Broker", "nasdaq.phlxoptions.cti.itch.v3.0.broker", ftypes.STRING, nil, nil, nil, "Same side: Floor broker number/Executing Broker")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.capacity = ProtoField.new("Capacity", "nasdaq.phlxoptions.cti.itch.v3.0.capacity", ftypes.STRING, nil, nil, nil, "Same side capacity")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.clearing_flags = ProtoField.new("Clearing Flags", "nasdaq.phlxoptions.cti.itch.v3.0.clearingflags", ftypes.STRING, nil, nil, nil, "Same side clearing flags (2 bytes). Only Bit 0 is defined; numbered, as in the other 2 byte flag fields of this message, with bit 15 the least significant bit.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.client_packet_type = ProtoField.new("Packet Type", "nasdaq.phlxoptions.cti.itch.v3.0.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the client")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.closing_only = ProtoField.new("Closing Only", "nasdaq.phlxoptions.cti.itch.v3.0.closingonly", ftypes.STRING, nil, nil, nil, "Y = Option is Closing Position Only (only MM origin orders can have open position in the series), N = Option is not Closing Position Only")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.contra_broker = ProtoField.new("Contra Broker", "nasdaq.phlxoptions.cti.itch.v3.0.contrabroker", ftypes.UINT32, nil, nil, nil, "Contra side: Floor broker number")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.contra_capacity = ProtoField.new("Contra Capacity", "nasdaq.phlxoptions.cti.itch.v3.0.contracapacity", ftypes.STRING, nil, nil, nil, "Contra side capacity")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.contra_exchange_clearing_number = ProtoField.new("Contra Exchange Clearing Number", "nasdaq.phlxoptions.cti.itch.v3.0.contraexchangeclearingnumber", ftypes.UINT32, nil, nil, nil, "Contra side: Exchange assigned clearing number")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.contra_exchange_house = ProtoField.new("Contra Exchange House", "nasdaq.phlxoptions.cti.itch.v3.0.contraexchangehouse", ftypes.UINT32, nil, nil, nil, "Contra side: Exchange assigned house number")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.contra_give_up_occ_clearing_number = ProtoField.new("Contra Give Up Occ Clearing Number", "nasdaq.phlxoptions.cti.itch.v3.0.contragiveupoccclearingnumber", ftypes.UINT32, nil, nil, nil, "Contra side: OCC clearing number of the giving-up firm if OCC clearing number above is CMTA, otherwise 0")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.contra_mpid = ProtoField.new("Contra Mpid", "nasdaq.phlxoptions.cti.itch.v3.0.contrampid", ftypes.STRING, nil, nil, nil, "Contra side: NASDAQ assigned MPID for a stock leg")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.contra_nscc = ProtoField.new("Contra Nscc", "nasdaq.phlxoptions.cti.itch.v3.0.contranscc", ftypes.UINT32, nil, nil, nil, "Contra side: NSCC clearing number for a stock leg")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.contra_occ_clearing_number = ProtoField.new("Contra Occ Clearing Number", "nasdaq.phlxoptions.cti.itch.v3.0.contraoccclearingnumber", ftypes.UINT32, nil, nil, nil, "Contra side: OCC clearing number or CMTA provided by firm")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.contra_second_broker = ProtoField.new("Contra Second Broker", "nasdaq.phlxoptions.cti.itch.v3.0.contrasecondbroker", ftypes.UINT32, nil, nil, nil, "Contra side: 2nd floor broker number")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.contract_size = ProtoField.new("Contract Size", "nasdaq.phlxoptions.cti.itch.v3.0.contractsize", ftypes.UINT32, nil, nil, nil, "Underlying Deliverable size")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.correction_number = ProtoField.new("Correction Number", "nasdaq.phlxoptions.cti.itch.v3.0.correctionnumber", ftypes.UINT16, nil, nil, nil, "Trade correction number. 0 for new trades. Used to identify version of the trade being corrected.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.cross_id = ProtoField.new("Cross Id", "nasdaq.phlxoptions.cti.itch.v3.0.crossid", ftypes.UINT32, nil, nil, nil, "Trade Group Id. Ties together all clearing trades of a given atomic transaction in the matching engine. 0 if cross id is not available.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.current_trading_state = ProtoField.new("Current Trading State", "nasdaq.phlxoptions.cti.itch.v3.0.currenttradingstate", ftypes.STRING, nil, nil, nil, "Current trading state for the option on the exchange: H = Halt in effect, T = Trading resumed")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.customer_strategy_leg = ProtoField.new("Customer Strategy Leg", "nasdaq.phlxoptions.cti.itch.v3.0.customerstrategyleg", ftypes.STRING, nil, nil, nil, "Leg reference id of a complex order as sent by the customer or spaces")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.debug_text = ProtoField.new("Debug Text", "nasdaq.phlxoptions.cti.itch.v3.0.debugtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.directed_preferenced = ProtoField.new("Directed Preferenced", "nasdaq.phlxoptions.cti.itch.v3.0.directedpreferenced", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000, "Bit 1: Directed/Preferenced (0-no, 1-yes)")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.event_code = ProtoField.new("Event Code", "nasdaq.phlxoptions.cti.itch.v3.0.eventcode", ftypes.STRING, nil, nil, nil, "Refer to System Event Codes")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.exchange_clearing_number = ProtoField.new("Exchange Clearing Number", "nasdaq.phlxoptions.cti.itch.v3.0.exchangeclearingnumber", ftypes.UINT32, nil, nil, nil, "Same side: Exchange assigned clearing number")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.exchange_house = ProtoField.new("Exchange House", "nasdaq.phlxoptions.cti.itch.v3.0.exchangehouse", ftypes.UINT32, nil, nil, nil, "Same side: Exchange assigned house number")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.exchange_suffix = ProtoField.new("Exchange Suffix", "nasdaq.phlxoptions.cti.itch.v3.0.exchangesuffix", ftypes.STRING, nil, nil, nil, "Same side: Exchange assigned house suffix for market makers (badge suffix)")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.executing_broker = ProtoField.new("Executing Broker", "nasdaq.phlxoptions.cti.itch.v3.0.executingbroker", ftypes.STRING)
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.execution_market = ProtoField.new("Execution Market", "nasdaq.phlxoptions.cti.itch.v3.0.executionmarket", ftypes.STRING, nil, nil, nil, "Away execution market id for options, space for stock legs on PHLX/ISE/MRX and for trades that are not away. The document types this field Integer; its values are characters.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.execution_type = ProtoField.new("Execution Type", "nasdaq.phlxoptions.cti.itch.v3.0.executiontype", ftypes.STRING, nil, nil, nil, "A = automatic, M = manual. A trade is automatic when it is assigned by the electronic matching engine; order bookings and QCCs originating from the Phlx floor are marked automatic.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.expiration = ProtoField.new("Expiration", "nasdaq.phlxoptions.cti.itch.v3.0.expiration", ftypes.STRING, nil, nil, nil, "Expiration date of the option packed into 2 bytes: Bits 0-6 = Year (0-99), Bits 7-10 = Month (1-12), Bits 11-15 = Day (1-31); bit 15 is the least significant bit")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.expiration_day = ProtoField.new("Expiration Day", "nasdaq.phlxoptions.cti.itch.v3.0.expirationday", ftypes.UINT16, nil, base.DEC, 0x001F, "Day (1-31): document bits 11-15")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.expiration_month = ProtoField.new("Expiration Month", "nasdaq.phlxoptions.cti.itch.v3.0.expirationmonth", ftypes.UINT16, nil, base.DEC, 0x01E0, "Month (1-12): document bits 7-10")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.expiration_year = ProtoField.new("Expiration Year", "nasdaq.phlxoptions.cti.itch.v3.0.expirationyear", ftypes.UINT16, nil, base.DEC, 0xFE00, "Year (0-99): document bits 0-6")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.fbms_order = ProtoField.new("Fbms Order", "nasdaq.phlxoptions.cti.itch.v3.0.fbmsorder", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "Bit 0: FBMS order (0-no, 1-yes)")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.firm = ProtoField.new("Firm", "nasdaq.phlxoptions.cti.itch.v3.0.firm", ftypes.STRING, nil, nil, nil, "Firm Identifier for the order or Quote")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.give_up_occ_clearing_number = ProtoField.new("Give Up Occ Clearing Number", "nasdaq.phlxoptions.cti.itch.v3.0.giveupoccclearingnumber", ftypes.UINT32, nil, nil, nil, "Same side: OCC clearing number of the giving-up firm if OCC clearing number above is CMTA, otherwise 0")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.ise_directed_order = ProtoField.new("Ise Directed Order", "nasdaq.phlxoptions.cti.itch.v3.0.isedirectedorder", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0800, "Bit 4: ISE Directed Order")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.leg_expiration = ProtoField.new("Leg Expiration", "nasdaq.phlxoptions.cti.itch.v3.0.legexpiration", ftypes.STRING, nil, nil, nil, "Leg expiration date packed into 2 bytes: Bits 0-6 = Year (0-99), Bits 7-10 = Month (1-12), Bits 11-15 = Day (1-31); bit 15 is the least significant bit")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.leg_expiration_day = ProtoField.new("Leg Expiration Day", "nasdaq.phlxoptions.cti.itch.v3.0.legexpirationday", ftypes.UINT16, nil, base.DEC, 0x001F, "Day (1-31): document bits 11-15")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.leg_expiration_month = ProtoField.new("Leg Expiration Month", "nasdaq.phlxoptions.cti.itch.v3.0.legexpirationmonth", ftypes.UINT16, nil, base.DEC, 0x01E0, "Month (1-12): document bits 7-10")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.leg_expiration_year = ProtoField.new("Leg Expiration Year", "nasdaq.phlxoptions.cti.itch.v3.0.legexpirationyear", ftypes.UINT16, nil, base.DEC, 0xFE00, "Year (0-99): document bits 0-6")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.leg_option_id = ProtoField.new("Leg Option Id", "nasdaq.phlxoptions.cti.itch.v3.0.legoptionid", ftypes.UINT32, nil, nil, nil, "Option id for this leg (matches with id in the options directory message). Zero for stock leg.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.leg_option_kind = ProtoField.new("Leg Option Kind", "nasdaq.phlxoptions.cti.itch.v3.0.legoptionkind", ftypes.STRING, nil, nil, nil, "C = Call, P = Put, space = Stock leg")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.leg_ratio = ProtoField.new("Leg Ratio", "nasdaq.phlxoptions.cti.itch.v3.0.legratio", ftypes.UINT32, nil, nil, nil, "Strategy leg ratio")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.leg_security_symbol = ProtoField.new("Leg Security Symbol", "nasdaq.phlxoptions.cti.itch.v3.0.legsecuritysymbol", ftypes.STRING, nil, nil, nil, "Option root symbol. Blank for a stock leg (use underlying symbol instead).")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.leg_side = ProtoField.new("Leg Side", "nasdaq.phlxoptions.cti.itch.v3.0.legside", ftypes.STRING, nil, nil, nil, "B = Leg is on buy side, S = Leg is on sell side")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.leg_strike_price = ProtoField.new("Leg Strike Price", "nasdaq.phlxoptions.cti.itch.v3.0.legstrikeprice", ftypes.DOUBLE, nil, nil, nil, "Strike price of the option: fixed point with 4 decimal digits. Zero for stock leg.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.liquidity = ProtoField.new("Liquidity", "nasdaq.phlxoptions.cti.itch.v3.0.liquidity", ftypes.UINT8, nil, nil, nil, "See Liquidity Codes")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.make_take_program = ProtoField.new("Make Take Program", "nasdaq.phlxoptions.cti.itch.v3.0.maketakeprogram", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000, "Bit 1: Symbol In Make/Take Program (0=no, 1=yes)")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.match_id = ProtoField.new("Match Id", "nasdaq.phlxoptions.cti.itch.v3.0.matchid", ftypes.UINT32, nil, nil, nil, "Execution Id of the trade")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.mkt_order = ProtoField.new("Mkt Order", "nasdaq.phlxoptions.cti.itch.v3.0.mktorder", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000, "Bit 3: MKT Order (0-no, 1-yes)")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.monthly_expiration = ProtoField.new("Monthly Expiration", "nasdaq.phlxoptions.cti.itch.v3.0.monthlyexpiration", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0800, "Bit 4: Monthly Expiration (0=no, 1=yes). Will be available at a future date.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.mpid = ProtoField.new("Mpid", "nasdaq.phlxoptions.cti.itch.v3.0.mpid", ftypes.STRING, nil, nil, nil, "Same side: MPID for the Stock Leg")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.mpv = ProtoField.new("Mpv", "nasdaq.phlxoptions.cti.itch.v3.0.mpv", ftypes.STRING, nil, nil, nil, "Minimum Price Variation for this option: E = penny Everywhere, S = Scaled, P = penny Pilot")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.multi_account = ProtoField.new("Multi Account", "nasdaq.phlxoptions.cti.itch.v3.0.multiaccount", ftypes.STRING, nil, nil, nil, "Same side: Sub or multi account. Stores the Market Maker badge (house + suffix) for On-Floor Market Maker orders with CMTA.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.nanoseconds = ProtoField.new("Nanoseconds", "nasdaq.phlxoptions.cti.itch.v3.0.nanoseconds", ftypes.UINT32, nil, nil, nil, "Nanoseconds portion of timestamp (0 to 999999999)")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.nscc = ProtoField.new("Nscc", "nasdaq.phlxoptions.cti.itch.v3.0.nscc", ftypes.UINT32, nil, nil, nil, "Same side: NSCC clearing number for a stock leg")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.number_of_legs = ProtoField.new("Number Of Legs", "nasdaq.phlxoptions.cti.itch.v3.0.numberoflegs", ftypes.UINT8, nil, nil, nil, "Number of legs in the strategy")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.occ_clearing_number = ProtoField.new("Occ Clearing Number", "nasdaq.phlxoptions.cti.itch.v3.0.occclearingnumber", ftypes.UINT32, nil, nil, nil, "Same side: OCC clearing number or CMTA provided by firm")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.open_close_indicator = ProtoField.new("Open Close Indicator", "nasdaq.phlxoptions.cti.itch.v3.0.opencloseindicator", ftypes.STRING, nil, nil, nil, "Open/Close indicator from FIX/OTTO orders. Space for stock leg.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.option_closing_type = ProtoField.new("Option Closing Type", "nasdaq.phlxoptions.cti.itch.v3.0.optionclosingtype", ftypes.STRING, nil, nil, nil, "N = Normal hours, L = Late hours, W = WCO Early Closing at 12:00 Noon (PHLX only), E = Extended Close (ETH edition)")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.option_id = ProtoField.new("Option Id", "nasdaq.phlxoptions.cti.itch.v3.0.optionid", ftypes.UINT32, nil, nil, nil, "Option id assigned by exchange daily")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.option_kind = ProtoField.new("Option Kind", "nasdaq.phlxoptions.cti.itch.v3.0.optionkind", ftypes.STRING, nil, nil, nil, "C = Call, P = Put")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.order_date = ProtoField.new("Order Date", "nasdaq.phlxoptions.cti.itch.v3.0.orderdate", ftypes.STRING, nil, nil, nil, "Date when a FIX order is entered, packed into 2 bytes: Bits 0-6 = Year (0-99), Bits 7-10 = Month (1-12), Bits 11-15 = Day (1-31); bit 15 is the least significant bit. 0 if the order is not a GTC or GTD order.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.order_date_day = ProtoField.new("Order Date Day", "nasdaq.phlxoptions.cti.itch.v3.0.orderdateday", ftypes.UINT16, nil, base.DEC, 0x001F, "Day (1-31): document bits 11-15")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.order_date_month = ProtoField.new("Order Date Month", "nasdaq.phlxoptions.cti.itch.v3.0.orderdatemonth", ftypes.UINT16, nil, base.DEC, 0x01E0, "Month (1-12): document bits 7-10")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.order_date_year = ProtoField.new("Order Date Year", "nasdaq.phlxoptions.cti.itch.v3.0.orderdateyear", ftypes.UINT16, nil, base.DEC, 0xFE00, "Year (0-99): document bits 0-6")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.order_id = ProtoField.new("Order Id", "nasdaq.phlxoptions.cti.itch.v3.0.orderid", ftypes.STRING, nil, nil, nil, "Right padded FIX/OTTO order id or spaces. Populated with CLOrderID. Not populated when the origin source is FBMS FIX.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.order_indicators = ProtoField.new("Order Indicators", "nasdaq.phlxoptions.cti.itch.v3.0.orderindicators", ftypes.STRING, nil, nil, nil, "Same side order indicators (2 bytes); bit 15 is the least significant bit. Directed/Preferenced, Post Only, ISE Directed and MKT Order indicators are not available for Manual Trades, Trade Correction and Cancels.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.order_price = ProtoField.new("Order Price", "nasdaq.phlxoptions.cti.itch.v3.0.orderprice", ftypes.DOUBLE, nil, nil, nil, "Price of the order/quote/sweep: fixed point with 4 decimal digits. 0 for MKT Orders (indicated by the MKT bit in Order Indicators) and for manual trades.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.order_size = ProtoField.new("Order Size", "nasdaq.phlxoptions.cti.itch.v3.0.ordersize", ftypes.UINT32, nil, nil, nil, "Size of the order/quote/sweep or 0 for manual trades")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.origin_market = ProtoField.new("Origin Market", "nasdaq.phlxoptions.cti.itch.v3.0.originmarket", ftypes.STRING, nil, nil, nil, "Originating market of the order for market makers (FIX tag 207 Security Exchange); space when the capacity of this side of the trade is not O")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.origin_type = ProtoField.new("Origin Type", "nasdaq.phlxoptions.cti.itch.v3.0.origintype", ftypes.STRING, nil, nil, nil, "Origin of this side of the trade")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.packet_length = ProtoField.new("Packet Length", "nasdaq.phlxoptions.cti.itch.v3.0.packetlength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.password = ProtoField.new("Password", "nasdaq.phlxoptions.cti.itch.v3.0.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.penny_pilot = ProtoField.new("Penny Pilot", "nasdaq.phlxoptions.cti.itch.v3.0.pennypilot", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "Bit 0: Symbol in Penny Pilot (0=no, 1=yes)")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.post_only_alo = ProtoField.new("Post Only Alo", "nasdaq.phlxoptions.cti.itch.v3.0.postonlyalo", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000, "Bit 2: Post Only/ALO (0-no, 1-yes)")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.principal_agent = ProtoField.new("Principal Agent", "nasdaq.phlxoptions.cti.itch.v3.0.principalagent", ftypes.STRING, nil, nil, nil, "Capacity for a stock leg: A = Agency Order, P = Principle, R = Riskless Principle, space = Not a stock leg")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.priority_market_maker = ProtoField.new("Priority Market Maker", "nasdaq.phlxoptions.cti.itch.v3.0.prioritymarketmaker", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "Bit 0: Priority Market Maker (0=no, 1=yes)")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.quarterly_expiration = ProtoField.new("Quarterly Expiration", "nasdaq.phlxoptions.cti.itch.v3.0.quarterlyexpiration", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0400, "Bit 5: Quarterly Expiration (0=no, 1=yes). Will be available at a future date.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.quote_id = ProtoField.new("Quote Id", "nasdaq.phlxoptions.cti.itch.v3.0.quoteid", ftypes.UINT64, nil, nil, nil, "Quote id for quotes with ids (from SQF feed v6 and higher). Right padded 1 for quotes without ids, spaces if this side of the trade is not a quote. Binary.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.ref_correction_number = ProtoField.new("Ref Correction Number", "nasdaq.phlxoptions.cti.itch.v3.0.refcorrectionnumber", ftypes.UINT16, nil, nil, nil, "For corrected trades, correction number of prior trade. 0 if never corrected.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.ref_match_id = ProtoField.new("Ref Match Id", "nasdaq.phlxoptions.cti.itch.v3.0.refmatchid", ftypes.UINT32, nil, nil, nil, "For corrected trades, Execution Id of the prior trade")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.ref_trade_id = ProtoField.new("Ref Trade Id", "nasdaq.phlxoptions.cti.itch.v3.0.reftradeid", ftypes.UINT32, nil, nil, nil, "For corrected trades, trade id of prior trade. 0 if never corrected.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "nasdaq.phlxoptions.cti.itch.v3.0.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "nasdaq.phlxoptions.cti.itch.v3.0.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.requested_session = ProtoField.new("Requested Session", "nasdaq.phlxoptions.cti.itch.v3.0.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.reserved_16 = ProtoField.new("Reserved 16", "nasdaq.phlxoptions.cti.itch.v3.0.reserved16", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.reserved_4 = ProtoField.new("Reserved 4", "nasdaq.phlxoptions.cti.itch.v3.0.reserved4", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.reserved_6 = ProtoField.new("Reserved 6", "nasdaq.phlxoptions.cti.itch.v3.0.reserved6", ftypes.BYTES, nil, nil, nil, "Reserved for future extension")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.reserved_8 = ProtoField.new("Reserved 8", "nasdaq.phlxoptions.cti.itch.v3.0.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.reserved_clearing_flags = ProtoField.new("Reserved Clearing Flags", "nasdaq.phlxoptions.cti.itch.v3.0.reservedclearingflags", ftypes.UINT16, nil, base.DEC, 0x7FFF, "Bits 1-15: Not Used")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.reserved_order_indicators = ProtoField.new("Reserved Order Indicators", "nasdaq.phlxoptions.cti.itch.v3.0.reservedorderindicators", ftypes.UINT16, nil, base.DEC, 0x07FF, "Bits 5-15: not used")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.reserved_trade_flags = ProtoField.new("Reserved Trade Flags", "nasdaq.phlxoptions.cti.itch.v3.0.reservedtradeflags", ftypes.UINT16, nil, base.DEC, 0x03FF, "Bits 6-15: Not Used")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.second_broker = ProtoField.new("Second Broker", "nasdaq.phlxoptions.cti.itch.v3.0.secondbroker", ftypes.UINT32, nil, nil, nil, "Same side: 2nd floor broker number")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.second_reserved_8 = ProtoField.new("Second Reserved 8", "nasdaq.phlxoptions.cti.itch.v3.0.secondreserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.seconds = ProtoField.new("Seconds", "nasdaq.phlxoptions.cti.itch.v3.0.seconds", ftypes.UINT32, nil, nil, nil, "Seconds portion of timestamp: whole seconds after midnight US Eastern Time (0 to 86400)")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.security_symbol = ProtoField.new("Security Symbol", "nasdaq.phlxoptions.cti.itch.v3.0.securitysymbol", ftypes.STRING, nil, nil, nil, "Option root symbol")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.send_type = ProtoField.new("Send Type", "nasdaq.phlxoptions.cti.itch.v3.0.sendtype", ftypes.STRING, nil, nil, nil, "S = Send (original transmission), P = Possible duplicate (unsolicited retransmission)")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "nasdaq.phlxoptions.cti.itch.v3.0.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying sequenced message type")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.server_packet_type = ProtoField.new("Packet Type", "nasdaq.phlxoptions.cti.itch.v3.0.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the server")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.short_sell = ProtoField.new("Short Sell", "nasdaq.phlxoptions.cti.itch.v3.0.shortsell", ftypes.STRING, nil, nil, nil, "Short sell for a stock leg: Y = Short Sale, N = Not a Short Sale, E = Short Sale Exempt, space = Not Applicable (Not a Stock Leg)")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.side_changed = ProtoField.new("Side Changed", "nasdaq.phlxoptions.cti.itch.v3.0.sidechanged", ftypes.STRING, nil, nil, nil, "Y = new trades and corrections that affected this side of the trade, N = corrections that affected only contra side")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.single_listed = ProtoField.new("Single Listed", "nasdaq.phlxoptions.cti.itch.v3.0.singlelisted", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000, "Bit 2: Single Listed (0=no, 1=yes). Will be available at a future date.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.sqf_sweep_id = ProtoField.new("Sqf Sweep Id", "nasdaq.phlxoptions.cti.itch.v3.0.sqfsweepid", ftypes.UINT64, nil, nil, nil, "Sweep id for order sweeps with ids (from SQF feed v6 and higher). Right padded 1 for sweeps without ids, spaces if this side of the trade is not a sweep. Binary.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.strategy_id = ProtoField.new("Strategy Id", "nasdaq.phlxoptions.cti.itch.v3.0.strategyid", ftypes.UINT32, nil, nil, nil, "Strategy id assigned daily")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.strategy_leg = ProtoField.new("Strategy Leg", "nasdaq.phlxoptions.cti.itch.v3.0.strategyleg", ftypes.UINT16, nil, nil, nil, "Leg reference (leg index starting from 0 in the Complex Order Strategy message) if either side of the trade involves a complex order or sweep")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.strategy_legs = ProtoField.new("Strategy Legs", "nasdaq.phlxoptions.cti.itch.v3.0.strategylegs", ftypes.STRING, nil, nil, nil, "Leg information of the Complex Order Strategy message, 32 bytes per leg at offset 32n + 45")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.strike_price = ProtoField.new("Strike Price", "nasdaq.phlxoptions.cti.itch.v3.0.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Strike price of the option: fixed point with 4 decimal digits")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.supplementary_id = ProtoField.new("Supplementary Id", "nasdaq.phlxoptions.cti.itch.v3.0.supplementaryid", ftypes.STRING, nil, nil, nil, "Supplementary Id from FIX orders (FIX tag 58 Text)")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.third_reserved_8 = ProtoField.new("Third Reserved 8", "nasdaq.phlxoptions.cti.itch.v3.0.thirdreserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.tif = ProtoField.new("Tif", "nasdaq.phlxoptions.cti.itch.v3.0.tif", ftypes.STRING, nil, nil, nil, "Time In Force for the order/quote/sweep. FOK orders are returned with TIF = IOC.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.tradable = ProtoField.new("Tradable", "nasdaq.phlxoptions.cti.itch.v3.0.tradable", ftypes.STRING, nil, nil, nil, "Y = Tradable, N = Non-Tradable")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.trade_contracts = ProtoField.new("Trade Contracts", "nasdaq.phlxoptions.cti.itch.v3.0.tradecontracts", ftypes.UINT32)
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.trade_flags = ProtoField.new("Trade Flags", "nasdaq.phlxoptions.cti.itch.v3.0.tradeflags", ftypes.STRING, nil, nil, nil, "Trade message symbol flags (2 bytes); bit 15 is the least significant bit. When available, only one of Bits 3, 4 and 5 will be set to 1 for an option.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.trade_id = ProtoField.new("Trade Id", "nasdaq.phlxoptions.cti.itch.v3.0.tradeid", ftypes.UINT32, nil, nil, nil, "Clearing trade Id. Coupled with correction number and trade side uniquely identifies a clearing trade for a given day.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.trade_price = ProtoField.new("Trade Price", "nasdaq.phlxoptions.cti.itch.v3.0.tradeprice", ftypes.DOUBLE, nil, nil, nil, "Trade price: long, fixed point with 6 decimal digits")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.trade_side = ProtoField.new("Trade Side", "nasdaq.phlxoptions.cti.itch.v3.0.tradeside", ftypes.STRING, nil, nil, nil, "B = Buy, S = Sell")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.transaction_type = ProtoField.new("Transaction Type", "nasdaq.phlxoptions.cti.itch.v3.0.transactiontype", ftypes.STRING, nil, nil, nil, "X = new trade, Y = trade correction, Z = trade cancel (if trade cancel messages are to be sent using this message)")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "nasdaq.phlxoptions.cti.itch.v3.0.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Underlying stock symbol (left justified, space filled). The document types this field Integer.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.unsequenced_message = ProtoField.new("Unsequenced Message", "nasdaq.phlxoptions.cti.itch.v3.0.unsequencedmessage", ftypes.BYTES, nil, nil, nil, "The unsequenced (client to server) message carried by the packet, opaque bytes unless an application source dispatches it")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "nasdaq.phlxoptions.cti.itch.v3.0.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying unsequenced message type")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.username = ProtoField.new("Username", "nasdaq.phlxoptions.cti.itch.v3.0.username", ftypes.STRING, nil, nil, nil, "Session username")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.version = ProtoField.new("Version", "nasdaq.phlxoptions.cti.itch.v3.0.version", ftypes.UINT8, nil, nil, nil, "CTI version, decoded as Mn (major, minor): currently set to 30")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.weekly_expiration = ProtoField.new("Weekly Expiration", "nasdaq.phlxoptions.cti.itch.v3.0.weeklyexpiration", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000, "Bit 3: Weekly Expiration (0=no, 1=yes). Will be available at a future date.")

-- Nasdaq PhlxOptions Cti Itch 3.0 Framing
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.client_packet = ProtoField.new("Packet", "nasdaq.phlxoptions.cti.itch.v3.0.clientpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the client")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.client_packet_header = ProtoField.new("Packet Header", "nasdaq.phlxoptions.cti.itch.v3.0.clientpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the client")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.client_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nasdaq.phlxoptions.cti.itch.v3.0.clientsoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the client")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.server_packet = ProtoField.new("Packet", "nasdaq.phlxoptions.cti.itch.v3.0.serverpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the server")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.server_packet_header = ProtoField.new("Packet Header", "nasdaq.phlxoptions.cti.itch.v3.0.serverpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the server")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.server_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nasdaq.phlxoptions.cti.itch.v3.0.serversoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the server")

-- Nasdaq PhlxOptions Cti 3.0 Application Messages
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.cancel_trade_message = ProtoField.new("Cancel Trade Message", "nasdaq.phlxoptions.cti.itch.v3.0.canceltrademessage", ftypes.STRING, nil, nil, nil, "By default CTI sends trade cancels using this message; alternatively a firm and connection block can be configured to send extended cancels with all the trade information using the Trade message with Transaction Type Z. 66 bytes.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.complex_order_strategy_message = ProtoField.new("Complex Order Strategy Message", "nasdaq.phlxoptions.cti.itch.v3.0.complexorderstrategymessage", ftypes.STRING, nil, nil, nil, "The strategy associated to a complex order (PHLX, ISE and MRX only). The Strategy ID assigned for a new complex strategy is unique for a particular complex instrument for a trading session, however Strategy IDs are independent of session Option IDs and uniqueness across complex and simple options is not guaranteed.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.complex_trading_action_message = ProtoField.new("Complex Trading Action Message", "nasdaq.phlxoptions.cti.itch.v3.0.complextradingactionmessage", ftypes.STRING, nil, nil, nil, "Indicates the current trading status of a strategy within the exchange (PHLX, ISE and MRX only). A T (Trading Resumed) message is sent for all strategies eligible for trading at the start of system hours.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.options_directory_message = ProtoField.new("Options Directory Message", "nasdaq.phlxoptions.cti.itch.v3.0.optionsdirectorymessage", ftypes.STRING, nil, nil, nil, "At the start of each trading day, the exchange disseminates directory messages for all symbols trading on a given ring. Sent once per symbol, typically before the Start of System Hours System Event; intra-day updates are sent as they occur.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.security_trading_action_message = ProtoField.new("Security Trading Action Message", "nasdaq.phlxoptions.cti.itch.v3.0.securitytradingactionmessage", ftypes.STRING, nil, nil, nil, "Indicates the current trading status of an option within the exchange. A T (Trading resumed) message is sent for all options eligible for trading at the start of system hours; a security absent from the pre-opening spin should be treated as halted.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.phlxoptions.cti.itch.v3.0.systemeventmessage", ftypes.STRING, nil, nil, nil, "The system event message is used to signal a ring wide event.")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.trade_message = ProtoField.new("Trade Message", "nasdaq.phlxoptions.cti.itch.v3.0.trademessage", ftypes.STRING, nil, nil, nil, "Clearing trades and trade corrections, with contra side clearing information (trade cancels too when a firm and connection block is configured for extended cancels, Transaction Type Z). 337 bytes. Contra side clearing fields carry a Contra prefix.")

-- Nasdaq PhlxOptions Cti 3.0 Session Messages
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "nasdaq.phlxoptions.cti.itch.v3.0.clientheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.debug_packet = ProtoField.new("Debug Packet", "nasdaq.phlxoptions.cti.itch.v3.0.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.phlxoptions.cti.itch.v3.0.endofsession", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server signals end of session; client may now disconnect. Carries no payload")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "nasdaq.phlxoptions.cti.itch.v3.0.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends a Login Accepted Packet in response to receiving a valid Login Request from the client")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "nasdaq.phlxoptions.cti.itch.v3.0.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends this packet in response to an invalid Login Request Packet from the client")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.login_request_packet = ProtoField.new("Login Request Packet", "nasdaq.phlxoptions.cti.itch.v3.0.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.logout_request = ProtoField.new("Logout Request", "nasdaq.phlxoptions.cti.itch.v3.0.logoutrequest", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "nasdaq.phlxoptions.cti.itch.v3.0.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "nasdaq.phlxoptions.cti.itch.v3.0.serverheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "nasdaq.phlxoptions.cti.itch.v3.0.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server")

-- Nasdaq PhlxOptions Cti Itch 3.0 Generated Fields
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.strategy_legs_index = ProtoField.new("Strategy Legs Index", "nasdaq.phlxoptions.cti.itch.v3.0.strategylegsindex", ftypes.UINT16)
omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.sequenced_data_packet_sequence_number = ProtoField.new("Sequenced Data Packet Sequence Number", "nasdaq.phlxoptions.cti.itch.v3.0.sequenceddatapacketsequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nasdaq_phlxoptions_cti_itch_v3_0.experts.not_a_number = ProtoExpert.new("nasdaq.phlxoptions.cti.itch.v3.0.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_nasdaq_phlxoptions_cti_itch_v3_0.experts.undecoded = ProtoExpert.new("nasdaq.phlxoptions.cti.itch.v3.0.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nasdaq_phlxoptions_cti_itch_v3_0.experts.trailing_bytes = ProtoExpert.new("nasdaq.phlxoptions.cti.itch.v3.0.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nasdaq_phlxoptions_cti_itch_v3_0.experts.packet_length_too_small = ProtoExpert.new("nasdaq.phlxoptions.cti.itch.v3.0.packetlengthtoosmall", "Packet Length too small to reach the end of its Client Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Nasdaq PhlxOptions Cti Itch 3.0 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nasdaq_phlxoptions_cti_itch_v3_0.timestamp_format = 3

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

-- Nasdaq PhlxOptions Cti Itch 3.0 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.session_messages = true
show.repeating_groups = true
show.padding = false
show.indexes = true
show.sequences = true

-- Register Nasdaq PhlxOptions Cti Itch 3.0 Show Options
omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.show_headers then
    show.headers = omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.show_headers
  end
  if show.padding ~= omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.show_padding then
    show.padding = omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.show_padding
  end
  if show.repeating_groups ~= omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.show_repeating_groups then
    show.repeating_groups = omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.show_repeating_groups
  end
  if show.session_messages ~= omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.show_session_messages then
    show.session_messages = omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.show_session_messages
  end
  if show.structs ~= omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.show_structs then
    show.structs = omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.show_indexes then
    show.indexes = omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.show_indexes
  end
  if show.sequences ~= omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.show_sequences then
    show.sequences = omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.show_sequences
  end
  if nasdaq_phlxoptions_cti_itch_v3_0.timestamp_format ~= omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.timestamp_format then
    nasdaq_phlxoptions_cti_itch_v3_0.timestamp_format = omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.timestamp_format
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
nasdaq_phlxoptions_cti_itch_v3_0.conversation = {}
nasdaq_phlxoptions_cti_itch_v3_0.conversation.flows = {}

-- Revisit replay cursor for stream sequences: which frame is being
-- re-dissected and which memoized occurrence within it is next
nasdaq_phlxoptions_cti_itch_v3_0.stream_frame = nil
nasdaq_phlxoptions_cti_itch_v3_0.stream_occurrence = 0

-- Conversation key for the current packet (src/dst tuple)
nasdaq_phlxoptions_cti_itch_v3_0.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nasdaq_phlxoptions_cti_itch_v3_0.conversation.data = function(packet)
  local key = nasdaq_phlxoptions_cti_itch_v3_0.conversation.key(packet)
  local data = nasdaq_phlxoptions_cti_itch_v3_0.conversation.flows[key]
  if data == nil then
    data = { accepted_sequence_number = { last = nil, frames = {} }, sequence = { next = nil, frames = {} } }
    nasdaq_phlxoptions_cti_itch_v3_0.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nasdaq_phlxoptions_cti_itch_v3_0.conversation.current = nil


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
-- Nasdaq PhlxOptions Cti Itch 3.0 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

nasdaq_phlxoptions_cti_itch_v3_0.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
nasdaq_phlxoptions_cti_itch_v3_0.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
nasdaq_phlxoptions_cti_itch_v3_0.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
nasdaq_phlxoptions_cti_itch_v3_0.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_phlxoptions_cti_itch_v3_0.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_phlxoptions_cti_itch_v3_0.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

nasdaq_phlxoptions_cti_itch_v3_0.accepted_session = {}

-- Size: Accepted Session
nasdaq_phlxoptions_cti_itch_v3_0.accepted_session.size = 10

-- Display: Accepted Session
nasdaq_phlxoptions_cti_itch_v3_0.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
nasdaq_phlxoptions_cti_itch_v3_0.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_phlxoptions_cti_itch_v3_0.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.accepted_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Account: Account as specified in the order (FIX tag 1 Account)

nasdaq_phlxoptions_cti_itch_v3_0.account = {}

-- Size: Account
nasdaq_phlxoptions_cti_itch_v3_0.account.size = 32

-- Display: Account
nasdaq_phlxoptions_cti_itch_v3_0.account.display = function(value)
  return "Account: "..value
end

-- Dissect: Account
nasdaq_phlxoptions_cti_itch_v3_0.account.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.account.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_cti_itch_v3_0.account.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.account, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Action: State of the strategy: A = Add, D = Delete

nasdaq_phlxoptions_cti_itch_v3_0.action = {}

-- Size: Action
nasdaq_phlxoptions_cti_itch_v3_0.action.size = 1

-- Parse: Action
nasdaq_phlxoptions_cti_itch_v3_0.action.parse = TvbRange.string

-- Display: Action
nasdaq_phlxoptions_cti_itch_v3_0.action.labels = {
  ["A"] = "Action: Add (A)",
  ["D"] = "Action: Delete (D)",
}

nasdaq_phlxoptions_cti_itch_v3_0.action.display = function(value)
  return nasdaq_phlxoptions_cti_itch_v3_0.action.labels[value] or "Action: Unknown("..value..")"
end

-- Dissect: Action
nasdaq_phlxoptions_cti_itch_v3_0.action.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.action.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.action.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Id: Auction id for trades resulting from an auction (e.g. Complex Order Live Auction
-- (Exposure/COLA), PIXL/PRISM/PIM Auction) or 0 if none

nasdaq_phlxoptions_cti_itch_v3_0.auction_id = {}

-- Size: Auction Id
nasdaq_phlxoptions_cti_itch_v3_0.auction_id.size = 4

-- Parse: Auction Id
nasdaq_phlxoptions_cti_itch_v3_0.auction_id.parse = TvbRange.uint

-- Display: Auction Id
nasdaq_phlxoptions_cti_itch_v3_0.auction_id.display = function(value)
  return "Auction Id: "..value
end

-- Dissect: Auction Id
nasdaq_phlxoptions_cti_itch_v3_0.auction_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.auction_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.auction_id.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.auction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.auction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type: Auction Type for trades resulting from an auction. Blank for Manual Trades.

nasdaq_phlxoptions_cti_itch_v3_0.auction_type = {}

-- Size: Auction Type
nasdaq_phlxoptions_cti_itch_v3_0.auction_type.size = 1

-- Parse: Auction Type
nasdaq_phlxoptions_cti_itch_v3_0.auction_type.parse = TvbRange.string

-- Display: Auction Type
nasdaq_phlxoptions_cti_itch_v3_0.auction_type.display = function(value)
  if value == "P" then
    return "Auction Type: Simple Order Pixl Prism Pim (P)"
  end
  if value == "Q" then
    return "Auction Type: Complex Order Pixl Pim (Q)"
  end
  if value == "O" then
    return "Auction Type: Opening (O)"
  end
  if value == "C" then
    return "Auction Type: Complex Order Live Auction (C)"
  end
  if value == "Z" then
    return "Auction Type: Complex Opening Auction (Z)"
  end
  if value == "S" then
    return "Auction Type: Simple Order Solicitation (S)"
  end
  if value == "R" then
    return "Auction Type: Complex Order Solicitation (R)"
  end
  if value == "F" then
    return "Auction Type: Simple Facilitation (F)"
  end
  if value == "G" then
    return "Auction Type: Complex Facilitation (G)"
  end
  if value == "B" then
    return "Auction Type: Block (B)"
  end
  if value == "X" then
    return "Auction Type: Flex Auction (X)"
  end
  if value == "Y" then
    return "Auction Type: Complex Flex Auction (Y)"
  end
  if value == " " then
    return "Auction Type: No Auction (<whitespace>)"
  end

  return "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
nasdaq_phlxoptions_cti_itch_v3_0.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.auction_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.auction_type.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Broker: Same side: Floor broker number/Executing Broker

nasdaq_phlxoptions_cti_itch_v3_0.broker = {}

-- Size: Broker
nasdaq_phlxoptions_cti_itch_v3_0.broker.size = 4

-- Display: Broker
nasdaq_phlxoptions_cti_itch_v3_0.broker.display = function(value)
  return "Broker: "..value
end

-- Dissect: Broker
nasdaq_phlxoptions_cti_itch_v3_0.broker.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.broker.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_cti_itch_v3_0.broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.broker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Capacity: Same side capacity

nasdaq_phlxoptions_cti_itch_v3_0.capacity = {}

-- Size: Capacity
nasdaq_phlxoptions_cti_itch_v3_0.capacity.size = 1

-- Parse: Capacity
nasdaq_phlxoptions_cti_itch_v3_0.capacity.parse = TvbRange.string

-- Display: Capacity
nasdaq_phlxoptions_cti_itch_v3_0.capacity.display = function(value)
  if value == "C" then
    return "Capacity: Customer (C)"
  end
  if value == "P" then
    return "Capacity: Professional Customer (P)"
  end
  if value == "B" then
    return "Capacity: Broker Dealer Customer (B)"
  end
  if value == "M" then
    return "Capacity: Exchange Registered Market Maker (M)"
  end
  if value == "O" then
    return "Capacity: Other Exchange Registered Market Maker (O)"
  end
  if value == " " then
    return "Capacity: Not Applicable (<whitespace>)"
  end
  if value == "J" then
    return "Capacity: Joint Back Office (J)"
  end
  if value == "F" then
    return "Capacity: Firm (F)"
  end

  return "Capacity: Unknown("..value..")"
end

-- Dissect: Capacity
nasdaq_phlxoptions_cti_itch_v3_0.capacity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.capacity.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.capacity.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Packet Type: Code identifying this packet type sent by the client

nasdaq_phlxoptions_cti_itch_v3_0.client_packet_type = {}

-- Size: Client Packet Type
nasdaq_phlxoptions_cti_itch_v3_0.client_packet_type.size = 1

-- Parse: Client Packet Type
nasdaq_phlxoptions_cti_itch_v3_0.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
nasdaq_phlxoptions_cti_itch_v3_0.client_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["L"] = "Packet Type: Login Request Packet (L)",
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Packet Type: Logout Request Packet (O)",
}

nasdaq_phlxoptions_cti_itch_v3_0.client_packet_type.display = function(value)
  return nasdaq_phlxoptions_cti_itch_v3_0.client_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
nasdaq_phlxoptions_cti_itch_v3_0.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.client_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.client_packet_type.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Only: Y = Option is Closing Position Only (only MM origin orders can have open position
-- in the series), N = Option is not Closing Position Only

nasdaq_phlxoptions_cti_itch_v3_0.closing_only = {}

-- Size: Closing Only
nasdaq_phlxoptions_cti_itch_v3_0.closing_only.size = 1

-- Parse: Closing Only
nasdaq_phlxoptions_cti_itch_v3_0.closing_only.parse = TvbRange.string

-- Display: Closing Only
nasdaq_phlxoptions_cti_itch_v3_0.closing_only.labels = {
  ["Y"] = "Closing Only: Closing Position Only (Y)",
  ["N"] = "Closing Only: Not Closing Position Only (N)",
}

nasdaq_phlxoptions_cti_itch_v3_0.closing_only.display = function(value)
  return nasdaq_phlxoptions_cti_itch_v3_0.closing_only.labels[value] or "Closing Only: Unknown("..value..")"
end

-- Dissect: Closing Only
nasdaq_phlxoptions_cti_itch_v3_0.closing_only.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.closing_only.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.closing_only.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.closing_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.closing_only, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Broker: Contra side: Floor broker number

nasdaq_phlxoptions_cti_itch_v3_0.contra_broker = {}

-- Size: Contra Broker
nasdaq_phlxoptions_cti_itch_v3_0.contra_broker.size = 4

-- Parse: Contra Broker
nasdaq_phlxoptions_cti_itch_v3_0.contra_broker.parse = TvbRange.uint

-- Display: Contra Broker
nasdaq_phlxoptions_cti_itch_v3_0.contra_broker.display = function(value)
  return "Contra Broker: "..value
end

-- Dissect: Contra Broker
nasdaq_phlxoptions_cti_itch_v3_0.contra_broker.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.contra_broker.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.contra_broker.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.contra_broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.contra_broker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Capacity: Contra side capacity

nasdaq_phlxoptions_cti_itch_v3_0.contra_capacity = {}

-- Size: Contra Capacity
nasdaq_phlxoptions_cti_itch_v3_0.contra_capacity.size = 1

-- Parse: Contra Capacity
nasdaq_phlxoptions_cti_itch_v3_0.contra_capacity.parse = TvbRange.string

-- Display: Contra Capacity
nasdaq_phlxoptions_cti_itch_v3_0.contra_capacity.display = function(value)
  if value == "C" then
    return "Contra Capacity: Customer (C)"
  end
  if value == "E" then
    return "Contra Capacity: Proprietary Customer (E)"
  end
  if value == "R" then
    return "Contra Capacity: Retail Customer (R)"
  end
  if value == "P" then
    return "Contra Capacity: Professional Customer (P)"
  end
  if value == "B" then
    return "Contra Capacity: Broker Dealer Customer (B)"
  end
  if value == "M" then
    return "Contra Capacity: Exchange Registered Market Maker (M)"
  end
  if value == "O" then
    return "Contra Capacity: Other Exchange Registered Market Maker (O)"
  end
  if value == " " then
    return "Contra Capacity: Not Applicable (<whitespace>)"
  end
  if value == "J" then
    return "Contra Capacity: Joint Back Office (J)"
  end
  if value == "F" then
    return "Contra Capacity: Firm (F)"
  end
  if value == "f" then
    return "Contra Capacity: Proprietary Firm (f)"
  end
  if value == "K" then
    return "Contra Capacity: Broker Dealer Firm (K)"
  end

  return "Contra Capacity: Unknown("..value..")"
end

-- Dissect: Contra Capacity
nasdaq_phlxoptions_cti_itch_v3_0.contra_capacity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.contra_capacity.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.contra_capacity.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.contra_capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.contra_capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Exchange Clearing Number: Contra side: Exchange assigned clearing number

nasdaq_phlxoptions_cti_itch_v3_0.contra_exchange_clearing_number = {}

-- Size: Contra Exchange Clearing Number
nasdaq_phlxoptions_cti_itch_v3_0.contra_exchange_clearing_number.size = 4

-- Parse: Contra Exchange Clearing Number
nasdaq_phlxoptions_cti_itch_v3_0.contra_exchange_clearing_number.parse = TvbRange.uint

-- Display: Contra Exchange Clearing Number
nasdaq_phlxoptions_cti_itch_v3_0.contra_exchange_clearing_number.display = function(value)
  return "Contra Exchange Clearing Number: "..value
end

-- Dissect: Contra Exchange Clearing Number
nasdaq_phlxoptions_cti_itch_v3_0.contra_exchange_clearing_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.contra_exchange_clearing_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.contra_exchange_clearing_number.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.contra_exchange_clearing_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.contra_exchange_clearing_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Exchange House: Contra side: Exchange assigned house number

nasdaq_phlxoptions_cti_itch_v3_0.contra_exchange_house = {}

-- Size: Contra Exchange House
nasdaq_phlxoptions_cti_itch_v3_0.contra_exchange_house.size = 4

-- Parse: Contra Exchange House
nasdaq_phlxoptions_cti_itch_v3_0.contra_exchange_house.parse = TvbRange.uint

-- Display: Contra Exchange House
nasdaq_phlxoptions_cti_itch_v3_0.contra_exchange_house.display = function(value)
  return "Contra Exchange House: "..value
end

-- Dissect: Contra Exchange House
nasdaq_phlxoptions_cti_itch_v3_0.contra_exchange_house.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.contra_exchange_house.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.contra_exchange_house.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.contra_exchange_house.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.contra_exchange_house, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Give Up Occ Clearing Number: Contra side: OCC clearing number of the giving-up firm if OCC
-- clearing number above is CMTA, otherwise 0

nasdaq_phlxoptions_cti_itch_v3_0.contra_give_up_occ_clearing_number = {}

-- Size: Contra Give Up Occ Clearing Number
nasdaq_phlxoptions_cti_itch_v3_0.contra_give_up_occ_clearing_number.size = 4

-- Parse: Contra Give Up Occ Clearing Number
nasdaq_phlxoptions_cti_itch_v3_0.contra_give_up_occ_clearing_number.parse = TvbRange.uint

-- Display: Contra Give Up Occ Clearing Number
nasdaq_phlxoptions_cti_itch_v3_0.contra_give_up_occ_clearing_number.display = function(value)
  return "Contra Give Up Occ Clearing Number: "..value
end

-- Dissect: Contra Give Up Occ Clearing Number
nasdaq_phlxoptions_cti_itch_v3_0.contra_give_up_occ_clearing_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.contra_give_up_occ_clearing_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.contra_give_up_occ_clearing_number.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.contra_give_up_occ_clearing_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.contra_give_up_occ_clearing_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Mpid: Contra side: NASDAQ assigned MPID for a stock leg

nasdaq_phlxoptions_cti_itch_v3_0.contra_mpid = {}

-- Size: Contra Mpid
nasdaq_phlxoptions_cti_itch_v3_0.contra_mpid.size = 5

-- Display: Contra Mpid
nasdaq_phlxoptions_cti_itch_v3_0.contra_mpid.display = function(value)
  return "Contra Mpid: "..value
end

-- Dissect: Contra Mpid
nasdaq_phlxoptions_cti_itch_v3_0.contra_mpid.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.contra_mpid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_cti_itch_v3_0.contra_mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.contra_mpid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Nscc: Contra side: NSCC clearing number for a stock leg

nasdaq_phlxoptions_cti_itch_v3_0.contra_nscc = {}

-- Size: Contra Nscc
nasdaq_phlxoptions_cti_itch_v3_0.contra_nscc.size = 4

-- Parse: Contra Nscc
nasdaq_phlxoptions_cti_itch_v3_0.contra_nscc.parse = TvbRange.uint

-- Display: Contra Nscc
nasdaq_phlxoptions_cti_itch_v3_0.contra_nscc.display = function(value)
  return "Contra Nscc: "..value
end

-- Dissect: Contra Nscc
nasdaq_phlxoptions_cti_itch_v3_0.contra_nscc.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.contra_nscc.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.contra_nscc.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.contra_nscc.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.contra_nscc, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Occ Clearing Number: Contra side: OCC clearing number or CMTA provided by firm

nasdaq_phlxoptions_cti_itch_v3_0.contra_occ_clearing_number = {}

-- Size: Contra Occ Clearing Number
nasdaq_phlxoptions_cti_itch_v3_0.contra_occ_clearing_number.size = 4

-- Parse: Contra Occ Clearing Number
nasdaq_phlxoptions_cti_itch_v3_0.contra_occ_clearing_number.parse = TvbRange.uint

-- Display: Contra Occ Clearing Number
nasdaq_phlxoptions_cti_itch_v3_0.contra_occ_clearing_number.display = function(value)
  return "Contra Occ Clearing Number: "..value
end

-- Dissect: Contra Occ Clearing Number
nasdaq_phlxoptions_cti_itch_v3_0.contra_occ_clearing_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.contra_occ_clearing_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.contra_occ_clearing_number.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.contra_occ_clearing_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.contra_occ_clearing_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Second Broker: Contra side: 2nd floor broker number

nasdaq_phlxoptions_cti_itch_v3_0.contra_second_broker = {}

-- Size: Contra Second Broker
nasdaq_phlxoptions_cti_itch_v3_0.contra_second_broker.size = 4

-- Parse: Contra Second Broker
nasdaq_phlxoptions_cti_itch_v3_0.contra_second_broker.parse = TvbRange.uint

-- Display: Contra Second Broker
nasdaq_phlxoptions_cti_itch_v3_0.contra_second_broker.display = function(value)
  return "Contra Second Broker: "..value
end

-- Dissect: Contra Second Broker
nasdaq_phlxoptions_cti_itch_v3_0.contra_second_broker.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.contra_second_broker.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.contra_second_broker.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.contra_second_broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.contra_second_broker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contract Size: Underlying Deliverable size

nasdaq_phlxoptions_cti_itch_v3_0.contract_size = {}

-- Size: Contract Size
nasdaq_phlxoptions_cti_itch_v3_0.contract_size.size = 4

-- Parse: Contract Size
nasdaq_phlxoptions_cti_itch_v3_0.contract_size.parse = TvbRange.uint

-- Display: Contract Size
nasdaq_phlxoptions_cti_itch_v3_0.contract_size.display = function(value)
  return "Contract Size: "..value
end

-- Dissect: Contract Size
nasdaq_phlxoptions_cti_itch_v3_0.contract_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.contract_size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.contract_size.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.contract_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.contract_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Correction Number: Trade correction number. 0 for new trades. Used to identify version of the
-- trade being corrected.

nasdaq_phlxoptions_cti_itch_v3_0.correction_number = {}

-- Size: Correction Number
nasdaq_phlxoptions_cti_itch_v3_0.correction_number.size = 2

-- Parse: Correction Number
nasdaq_phlxoptions_cti_itch_v3_0.correction_number.parse = TvbRange.uint

-- Display: Correction Number
nasdaq_phlxoptions_cti_itch_v3_0.correction_number.display = function(value)
  return "Correction Number: "..value
end

-- Dissect: Correction Number
nasdaq_phlxoptions_cti_itch_v3_0.correction_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.correction_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.correction_number.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.correction_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.correction_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Id: Trade Group Id. Ties together all clearing trades of a given atomic transaction in the
-- matching engine. 0 if cross id is not available.

nasdaq_phlxoptions_cti_itch_v3_0.cross_id = {}

-- Size: Cross Id
nasdaq_phlxoptions_cti_itch_v3_0.cross_id.size = 4

-- Parse: Cross Id
nasdaq_phlxoptions_cti_itch_v3_0.cross_id.parse = TvbRange.uint

-- Display: Cross Id
nasdaq_phlxoptions_cti_itch_v3_0.cross_id.display = function(value)
  return "Cross Id: "..value
end

-- Dissect: Cross Id
nasdaq_phlxoptions_cti_itch_v3_0.cross_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.cross_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.cross_id.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.cross_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.cross_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Trading State: Current trading state for the option on the exchange: H = Halt in effect,
-- T = Trading resumed

nasdaq_phlxoptions_cti_itch_v3_0.current_trading_state = {}

-- Size: Current Trading State
nasdaq_phlxoptions_cti_itch_v3_0.current_trading_state.size = 1

-- Parse: Current Trading State
nasdaq_phlxoptions_cti_itch_v3_0.current_trading_state.parse = TvbRange.string

-- Display: Current Trading State
nasdaq_phlxoptions_cti_itch_v3_0.current_trading_state.labels = {
  ["H"] = "Current Trading State: Halt In Effect (H)",
  ["T"] = "Current Trading State: Trading Resumed (T)",
}

nasdaq_phlxoptions_cti_itch_v3_0.current_trading_state.display = function(value)
  return nasdaq_phlxoptions_cti_itch_v3_0.current_trading_state.labels[value] or "Current Trading State: Unknown("..value..")"
end

-- Dissect: Current Trading State
nasdaq_phlxoptions_cti_itch_v3_0.current_trading_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.current_trading_state.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.current_trading_state.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.current_trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.current_trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Customer Strategy Leg: Leg reference id of a complex order as sent by the customer or spaces

nasdaq_phlxoptions_cti_itch_v3_0.customer_strategy_leg = {}

-- Size: Customer Strategy Leg
nasdaq_phlxoptions_cti_itch_v3_0.customer_strategy_leg.size = 10

-- Display: Customer Strategy Leg
nasdaq_phlxoptions_cti_itch_v3_0.customer_strategy_leg.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Customer Strategy Leg: No Value"
  end

  return "Customer Strategy Leg: "..value
end

-- Dissect: Customer Strategy Leg
nasdaq_phlxoptions_cti_itch_v3_0.customer_strategy_leg.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.customer_strategy_leg.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_cti_itch_v3_0.customer_strategy_leg.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Customer Strategy Leg: No Value"
  end

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.customer_strategy_leg, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Debug Text: Free form human readable text

nasdaq_phlxoptions_cti_itch_v3_0.debug_text = {}

-- Display: Debug Text
nasdaq_phlxoptions_cti_itch_v3_0.debug_text.display = function(value)
  return "Debug Text: "..value
end

-- Dissect runtime sized field: Debug Text
nasdaq_phlxoptions_cti_itch_v3_0.debug_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = nasdaq_phlxoptions_cti_itch_v3_0.debug_text.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.debug_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Event Code: Refer to System Event Codes

nasdaq_phlxoptions_cti_itch_v3_0.event_code = {}

-- Size: Event Code
nasdaq_phlxoptions_cti_itch_v3_0.event_code.size = 1

-- Parse: Event Code
nasdaq_phlxoptions_cti_itch_v3_0.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_phlxoptions_cti_itch_v3_0.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Opening Process (Q)",
  ["N"] = "Event Code: End Of Normal Hours Processing (N)",
  ["L"] = "Event Code: End Of Late Hours Processing (L)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Messages (C)",
  ["W"] = "Event Code: End Of Wco Early Closing (W)",
}

nasdaq_phlxoptions_cti_itch_v3_0.event_code.display = function(value)
  return nasdaq_phlxoptions_cti_itch_v3_0.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_phlxoptions_cti_itch_v3_0.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.event_code.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exchange Clearing Number: Same side: Exchange assigned clearing number

nasdaq_phlxoptions_cti_itch_v3_0.exchange_clearing_number = {}

-- Size: Exchange Clearing Number
nasdaq_phlxoptions_cti_itch_v3_0.exchange_clearing_number.size = 4

-- Parse: Exchange Clearing Number
nasdaq_phlxoptions_cti_itch_v3_0.exchange_clearing_number.parse = TvbRange.uint

-- Display: Exchange Clearing Number
nasdaq_phlxoptions_cti_itch_v3_0.exchange_clearing_number.display = function(value)
  return "Exchange Clearing Number: "..value
end

-- Dissect: Exchange Clearing Number
nasdaq_phlxoptions_cti_itch_v3_0.exchange_clearing_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.exchange_clearing_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.exchange_clearing_number.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.exchange_clearing_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.exchange_clearing_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exchange House: Same side: Exchange assigned house number

nasdaq_phlxoptions_cti_itch_v3_0.exchange_house = {}

-- Size: Exchange House
nasdaq_phlxoptions_cti_itch_v3_0.exchange_house.size = 4

-- Parse: Exchange House
nasdaq_phlxoptions_cti_itch_v3_0.exchange_house.parse = TvbRange.uint

-- Display: Exchange House
nasdaq_phlxoptions_cti_itch_v3_0.exchange_house.display = function(value)
  return "Exchange House: "..value
end

-- Dissect: Exchange House
nasdaq_phlxoptions_cti_itch_v3_0.exchange_house.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.exchange_house.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.exchange_house.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.exchange_house.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.exchange_house, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exchange Suffix: Same side: Exchange assigned house suffix for market makers (badge suffix)

nasdaq_phlxoptions_cti_itch_v3_0.exchange_suffix = {}

-- Size: Exchange Suffix
nasdaq_phlxoptions_cti_itch_v3_0.exchange_suffix.size = 1

-- Parse: Exchange Suffix
nasdaq_phlxoptions_cti_itch_v3_0.exchange_suffix.parse = TvbRange.string

-- Display: Exchange Suffix
nasdaq_phlxoptions_cti_itch_v3_0.exchange_suffix.display = function(value)
  return "Exchange Suffix: "..value
end

-- Dissect: Exchange Suffix
nasdaq_phlxoptions_cti_itch_v3_0.exchange_suffix.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.exchange_suffix.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.exchange_suffix.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.exchange_suffix.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.exchange_suffix, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executing Broker

nasdaq_phlxoptions_cti_itch_v3_0.executing_broker = {}

-- Size: Executing Broker
nasdaq_phlxoptions_cti_itch_v3_0.executing_broker.size = 4

-- Display: Executing Broker
nasdaq_phlxoptions_cti_itch_v3_0.executing_broker.display = function(value)
  return "Executing Broker: "..value
end

-- Dissect: Executing Broker
nasdaq_phlxoptions_cti_itch_v3_0.executing_broker.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.executing_broker.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_cti_itch_v3_0.executing_broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.executing_broker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Market: Away execution market id for options, space for stock legs on PHLX/ISE/MRX and
-- for trades that are not away. The document types this field Integer; its values are characters.

nasdaq_phlxoptions_cti_itch_v3_0.execution_market = {}

-- Size: Execution Market
nasdaq_phlxoptions_cti_itch_v3_0.execution_market.size = 1

-- Parse: Execution Market
nasdaq_phlxoptions_cti_itch_v3_0.execution_market.parse = TvbRange.string

-- Display: Execution Market
nasdaq_phlxoptions_cti_itch_v3_0.execution_market.display = function(value)
  if value == "A" then
    return "Execution Market: Amex (A)"
  end
  if value == "B" then
    return "Execution Market: Box (B)"
  end
  if value == "C" then
    return "Execution Market: Cboe (C)"
  end
  if value == "D" then
    return "Execution Market: Miax Emerald (D)"
  end
  if value == "I" then
    return "Execution Market: Ise (I)"
  end
  if value == "N" then
    return "Execution Market: Nyse (N)"
  end
  if value == "Q" then
    return "Execution Market: Nasdaq (Q)"
  end
  if value == "W" then
    return "Execution Market: C 2 (W)"
  end
  if value == "Z" then
    return "Execution Market: Bats (Z)"
  end
  if value == "X" then
    return "Execution Market: Phlx (X)"
  end
  if value == "T" then
    return "Execution Market: Ntx Options (T)"
  end
  if value == "M" then
    return "Execution Market: Miax (M)"
  end
  if value == "P" then
    return "Execution Market: Miax Pearl (P)"
  end
  if value == "H" then
    return "Execution Market: Gemx (H)"
  end
  if value == "E" then
    return "Execution Market: Bats Edgx (E)"
  end
  if value == "J" then
    return "Execution Market: Mrx (J)"
  end
  if value == "U" then
    return "Execution Market: Memx (U)"
  end
  if value == "S" then
    return "Execution Market: Miax Sapphire (S)"
  end
  if value == "V" then
    return "Execution Market: Iex (V)"
  end
  if value == "G" then
    return "Execution Market: Mx 2 (G)"
  end
  if value == " " then
    return "Execution Market: Not Away Trade (<whitespace>)"
  end

  return "Execution Market: Unknown("..value..")"
end

-- Dissect: Execution Market
nasdaq_phlxoptions_cti_itch_v3_0.execution_market.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.execution_market.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.execution_market.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.execution_market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.execution_market, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Type: A = automatic, M = manual. A trade is automatic when it is assigned by the
-- electronic matching engine; order bookings and QCCs originating from the Phlx floor are marked
-- automatic.

nasdaq_phlxoptions_cti_itch_v3_0.execution_type = {}

-- Size: Execution Type
nasdaq_phlxoptions_cti_itch_v3_0.execution_type.size = 1

-- Parse: Execution Type
nasdaq_phlxoptions_cti_itch_v3_0.execution_type.parse = TvbRange.string

-- Display: Execution Type
nasdaq_phlxoptions_cti_itch_v3_0.execution_type.labels = {
  ["A"] = "Execution Type: Automatic (A)",
  ["M"] = "Execution Type: Manual (M)",
}

nasdaq_phlxoptions_cti_itch_v3_0.execution_type.display = function(value)
  return nasdaq_phlxoptions_cti_itch_v3_0.execution_type.labels[value] or "Execution Type: Unknown("..value..")"
end

-- Dissect: Execution Type
nasdaq_phlxoptions_cti_itch_v3_0.execution_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.execution_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.execution_type.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.execution_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.execution_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Firm: Firm Identifier for the order or Quote

nasdaq_phlxoptions_cti_itch_v3_0.firm = {}

-- Size: Firm
nasdaq_phlxoptions_cti_itch_v3_0.firm.size = 4

-- Display: Firm
nasdaq_phlxoptions_cti_itch_v3_0.firm.display = function(value)
  return "Firm: "..value
end

-- Dissect: Firm
nasdaq_phlxoptions_cti_itch_v3_0.firm.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.firm.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_cti_itch_v3_0.firm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.firm, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Give Up Occ Clearing Number: Same side: OCC clearing number of the giving-up firm if OCC clearing
-- number above is CMTA, otherwise 0

nasdaq_phlxoptions_cti_itch_v3_0.give_up_occ_clearing_number = {}

-- Size: Give Up Occ Clearing Number
nasdaq_phlxoptions_cti_itch_v3_0.give_up_occ_clearing_number.size = 4

-- Parse: Give Up Occ Clearing Number
nasdaq_phlxoptions_cti_itch_v3_0.give_up_occ_clearing_number.parse = TvbRange.uint

-- Display: Give Up Occ Clearing Number
nasdaq_phlxoptions_cti_itch_v3_0.give_up_occ_clearing_number.display = function(value)
  return "Give Up Occ Clearing Number: "..value
end

-- Dissect: Give Up Occ Clearing Number
nasdaq_phlxoptions_cti_itch_v3_0.give_up_occ_clearing_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.give_up_occ_clearing_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.give_up_occ_clearing_number.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.give_up_occ_clearing_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.give_up_occ_clearing_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Option Id: Option id for this leg (matches with id in the options directory message). Zero
-- for stock leg.

nasdaq_phlxoptions_cti_itch_v3_0.leg_option_id = {}

-- Size: Leg Option Id
nasdaq_phlxoptions_cti_itch_v3_0.leg_option_id.size = 4

-- Parse: Leg Option Id
nasdaq_phlxoptions_cti_itch_v3_0.leg_option_id.parse = TvbRange.uint

-- Display: Leg Option Id
nasdaq_phlxoptions_cti_itch_v3_0.leg_option_id.display = function(value)
  return "Leg Option Id: "..value
end

-- Dissect: Leg Option Id
nasdaq_phlxoptions_cti_itch_v3_0.leg_option_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.leg_option_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.leg_option_id.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.leg_option_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.leg_option_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Option Kind: C = Call, P = Put, space = Stock leg

nasdaq_phlxoptions_cti_itch_v3_0.leg_option_kind = {}

-- Size: Leg Option Kind
nasdaq_phlxoptions_cti_itch_v3_0.leg_option_kind.size = 1

-- Parse: Leg Option Kind
nasdaq_phlxoptions_cti_itch_v3_0.leg_option_kind.parse = TvbRange.string

-- Display: Leg Option Kind
nasdaq_phlxoptions_cti_itch_v3_0.leg_option_kind.display = function(value)
  if value == "C" then
    return "Leg Option Kind: Call (C)"
  end
  if value == "P" then
    return "Leg Option Kind: Put (P)"
  end
  if value == " " then
    return "Leg Option Kind: Stock Leg (<whitespace>)"
  end

  return "Leg Option Kind: Unknown("..value..")"
end

-- Dissect: Leg Option Kind
nasdaq_phlxoptions_cti_itch_v3_0.leg_option_kind.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.leg_option_kind.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.leg_option_kind.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.leg_option_kind.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.leg_option_kind, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio: Strategy leg ratio

nasdaq_phlxoptions_cti_itch_v3_0.leg_ratio = {}

-- Size: Leg Ratio
nasdaq_phlxoptions_cti_itch_v3_0.leg_ratio.size = 4

-- Parse: Leg Ratio
nasdaq_phlxoptions_cti_itch_v3_0.leg_ratio.parse = TvbRange.uint

-- Display: Leg Ratio
nasdaq_phlxoptions_cti_itch_v3_0.leg_ratio.display = function(value)
  return "Leg Ratio: "..value
end

-- Dissect: Leg Ratio
nasdaq_phlxoptions_cti_itch_v3_0.leg_ratio.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.leg_ratio.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.leg_ratio.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.leg_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.leg_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Security Symbol: Option root symbol. Blank for a stock leg (use underlying symbol instead).

nasdaq_phlxoptions_cti_itch_v3_0.leg_security_symbol = {}

-- Size: Leg Security Symbol
nasdaq_phlxoptions_cti_itch_v3_0.leg_security_symbol.size = 8

-- Display: Leg Security Symbol
nasdaq_phlxoptions_cti_itch_v3_0.leg_security_symbol.display = function(value)
  return "Leg Security Symbol: "..value
end

-- Dissect: Leg Security Symbol
nasdaq_phlxoptions_cti_itch_v3_0.leg_security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.leg_security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_cti_itch_v3_0.leg_security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.leg_security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Side: B = Leg is on buy side, S = Leg is on sell side

nasdaq_phlxoptions_cti_itch_v3_0.leg_side = {}

-- Size: Leg Side
nasdaq_phlxoptions_cti_itch_v3_0.leg_side.size = 1

-- Parse: Leg Side
nasdaq_phlxoptions_cti_itch_v3_0.leg_side.parse = TvbRange.string

-- Display: Leg Side
nasdaq_phlxoptions_cti_itch_v3_0.leg_side.labels = {
  ["B"] = "Leg Side: Buy (B)",
  ["S"] = "Leg Side: Sell (S)",
}

nasdaq_phlxoptions_cti_itch_v3_0.leg_side.display = function(value)
  return nasdaq_phlxoptions_cti_itch_v3_0.leg_side.labels[value] or "Leg Side: Unknown("..value..")"
end

-- Dissect: Leg Side
nasdaq_phlxoptions_cti_itch_v3_0.leg_side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.leg_side.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.leg_side.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.leg_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.leg_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Strike Price: Strike price of the option: fixed point with 4 decimal digits. Zero for stock
-- leg.

nasdaq_phlxoptions_cti_itch_v3_0.leg_strike_price = {}

-- Size: Leg Strike Price
nasdaq_phlxoptions_cti_itch_v3_0.leg_strike_price.size = 4

-- Parse: Leg Strike Price
nasdaq_phlxoptions_cti_itch_v3_0.leg_strike_price.parse = TvbRange.uint

-- Display: Leg Strike Price
nasdaq_phlxoptions_cti_itch_v3_0.leg_strike_price.display = function(value)
  return "Leg Strike Price: "..value
end

-- Translate: Leg Strike Price
nasdaq_phlxoptions_cti_itch_v3_0.leg_strike_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Leg Strike Price
nasdaq_phlxoptions_cti_itch_v3_0.leg_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.leg_strike_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_cti_itch_v3_0.leg_strike_price.parse(range)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.leg_strike_price.translate(raw)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.leg_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.leg_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquidity: See Liquidity Codes

nasdaq_phlxoptions_cti_itch_v3_0.liquidity = {}

-- Size: Liquidity
nasdaq_phlxoptions_cti_itch_v3_0.liquidity.size = 1

-- Parse: Liquidity
nasdaq_phlxoptions_cti_itch_v3_0.liquidity.parse = TvbRange.uint

-- Display: Liquidity
nasdaq_phlxoptions_cti_itch_v3_0.liquidity.labels = {
  [1] = "Liquidity: Add Maker (1)",
  [2] = "Liquidity: Remove Taker (2)",
  [4] = "Liquidity: Response (4)",
  [5] = "Liquidity: Hidden (5)",
  [6] = "Liquidity: Opening Trade (6)",
  [7] = "Liquidity: Cross (7)",
  [8] = "Liquidity: Flashed Order (8)",
  [9] = "Liquidity: Flash Response (9)",
  [10] = "Liquidity: Routed Out (10)",
  [11] = "Liquidity: Trade Report (11)",
  [12] = "Liquidity: Combo Maker Against Combo (12)",
  [13] = "Liquidity: Combo Taker Against Combo (13)",
  [14] = "Liquidity: Combo Response Against Combo (14)",
  [15] = "Liquidity: Combo Hidden Against Combo (15)",
  [16] = "Liquidity: Combo Opening Rotation (16)",
  [17] = "Liquidity: Combo Cross (17)",
  [18] = "Liquidity: Combo Taker Against Regular (18)",
  [19] = "Liquidity: Regular Maker Against Combo (19)",
  [20] = "Liquidity: Combo Taker Against Io (20)",
  [21] = "Liquidity: Regular Taker Against Io (21)",
  [23] = "Liquidity: Io Maker Against Regular (23)",
  [24] = "Liquidity: Regular Maker Against Io Participant (24)",
  [25] = "Liquidity: Io Participant Taker Against Regular (25)",
  [26] = "Liquidity: Broken Price Improvement (26)",
  [27] = "Liquidity: Broken Facilitation (27)",
  [28] = "Liquidity: Broken Solicitation (28)",
  [29] = "Liquidity: Combo Broken Price Improvement (29)",
  [30] = "Liquidity: Combo Broken Facilitation (30)",
  [31] = "Liquidity: Combo Broken Solicitation (31)",
  [32] = "Liquidity: Block (32)",
  [33] = "Liquidity: Block Response (33)",
  [34] = "Liquidity: Directed Response (34)",
  [35] = "Liquidity: Facilitation (35)",
  [36] = "Liquidity: Facilitation Response (36)",
  [37] = "Liquidity: Price Improvement (37)",
  [38] = "Liquidity: Price Improvement Response (38)",
  [39] = "Liquidity: Solicitation (39)",
  [40] = "Liquidity: Solicitation Response (40)",
  [41] = "Liquidity: Qualified Contingent Cross (41)",
  [42] = "Liquidity: Customer To Customer (42)",
  [43] = "Liquidity: Combo Facilitation (43)",
  [44] = "Liquidity: Combo Facilitation Response (44)",
  [45] = "Liquidity: Combo Price Improvement (45)",
  [46] = "Liquidity: Combo Price Improvement Response (46)",
  [47] = "Liquidity: Combo Solicitation (47)",
  [48] = "Liquidity: Combo Solicitation Response (48)",
  [49] = "Liquidity: Combo Qualified Contingent Cross (49)",
  [50] = "Liquidity: Combo Customer To Customer (50)",
  [51] = "Liquidity: Sweep Routed Out (51)",
  [52] = "Liquidity: Sweep Trade Report (52)",
  [53] = "Liquidity: Combo Taker Against Regular Thru Nbbo (53)",
  [55] = "Liquidity: Simple Exposure Order Upon Receipt (55)",
  [57] = "Liquidity: Simple Exposure Order Responder (57)",
  [58] = "Liquidity: Flex Auction (58)",
  [59] = "Liquidity: Flex Auction Responder (59)",
  [60] = "Liquidity: Flex Price Improvement (60)",
  [61] = "Liquidity: Flex Price Improvement Responder (61)",
  [62] = "Liquidity: Flex Broken Price Improvement (62)",
  [63] = "Liquidity: Flex Solicitation (63)",
  [64] = "Liquidity: Flex Solicitation Responder (64)",
  [65] = "Liquidity: Flex Broken Solicitation (65)",
  [66] = "Liquidity: Combo Flex Auction (66)",
  [67] = "Liquidity: Combo Flex Auction Responder (67)",
  [68] = "Liquidity: Combo Flex Price Improvement (68)",
  [69] = "Liquidity: Combo Flex Price Improvement Responder (69)",
  [70] = "Liquidity: Combo Flex Broken Price Improvement (70)",
  [71] = "Liquidity: Combo Flex Solicitation (71)",
  [72] = "Liquidity: Combo Flex Solicitation Responder (72)",
  [73] = "Liquidity: Combo Flex Broken Solicitation (73)",
}

nasdaq_phlxoptions_cti_itch_v3_0.liquidity.display = function(value)
  return nasdaq_phlxoptions_cti_itch_v3_0.liquidity.labels[value] or "Liquidity: Unknown("..value..")"
end

-- Dissect: Liquidity
nasdaq_phlxoptions_cti_itch_v3_0.liquidity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.liquidity.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.liquidity.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.liquidity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.liquidity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Id: Execution Id of the trade

nasdaq_phlxoptions_cti_itch_v3_0.match_id = {}

-- Size: Match Id
nasdaq_phlxoptions_cti_itch_v3_0.match_id.size = 4

-- Parse: Match Id
nasdaq_phlxoptions_cti_itch_v3_0.match_id.parse = TvbRange.uint

-- Display: Match Id
nasdaq_phlxoptions_cti_itch_v3_0.match_id.display = function(value)
  return "Match Id: "..value
end

-- Dissect: Match Id
nasdaq_phlxoptions_cti_itch_v3_0.match_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.match_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.match_id.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.match_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpid: Same side: MPID for the Stock Leg

nasdaq_phlxoptions_cti_itch_v3_0.mpid = {}

-- Size: Mpid
nasdaq_phlxoptions_cti_itch_v3_0.mpid.size = 5

-- Display: Mpid
nasdaq_phlxoptions_cti_itch_v3_0.mpid.display = function(value)
  return "Mpid: "..value
end

-- Dissect: Mpid
nasdaq_phlxoptions_cti_itch_v3_0.mpid.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.mpid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_cti_itch_v3_0.mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.mpid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpv: Minimum Price Variation for this option: E = penny Everywhere, S = Scaled, P = penny Pilot

nasdaq_phlxoptions_cti_itch_v3_0.mpv = {}

-- Size: Mpv
nasdaq_phlxoptions_cti_itch_v3_0.mpv.size = 1

-- Parse: Mpv
nasdaq_phlxoptions_cti_itch_v3_0.mpv.parse = TvbRange.string

-- Display: Mpv
nasdaq_phlxoptions_cti_itch_v3_0.mpv.labels = {
  ["E"] = "Mpv: Penny Everywhere (E)",
  ["S"] = "Mpv: Scaled (S)",
  ["P"] = "Mpv: Penny Pilot (P)",
}

nasdaq_phlxoptions_cti_itch_v3_0.mpv.display = function(value)
  return nasdaq_phlxoptions_cti_itch_v3_0.mpv.labels[value] or "Mpv: Unknown("..value..")"
end

-- Dissect: Mpv
nasdaq_phlxoptions_cti_itch_v3_0.mpv.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.mpv.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.mpv.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.mpv.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.mpv, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Multi Account: Same side: Sub or multi account. Stores the Market Maker badge (house + suffix)
-- for On-Floor Market Maker orders with CMTA.

nasdaq_phlxoptions_cti_itch_v3_0.multi_account = {}

-- Size: Multi Account
nasdaq_phlxoptions_cti_itch_v3_0.multi_account.size = 5

-- Display: Multi Account
nasdaq_phlxoptions_cti_itch_v3_0.multi_account.display = function(value)
  return "Multi Account: "..value
end

-- Dissect: Multi Account
nasdaq_phlxoptions_cti_itch_v3_0.multi_account.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.multi_account.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_cti_itch_v3_0.multi_account.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.multi_account, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: Nanoseconds portion of timestamp (0 to 999999999)

nasdaq_phlxoptions_cti_itch_v3_0.nanoseconds = {}

-- Size: Nanoseconds
nasdaq_phlxoptions_cti_itch_v3_0.nanoseconds.size = 4

-- Parse: Nanoseconds
nasdaq_phlxoptions_cti_itch_v3_0.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
nasdaq_phlxoptions_cti_itch_v3_0.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
nasdaq_phlxoptions_cti_itch_v3_0.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.nanoseconds.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.nanoseconds.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nscc: Same side: NSCC clearing number for a stock leg

nasdaq_phlxoptions_cti_itch_v3_0.nscc = {}

-- Size: Nscc
nasdaq_phlxoptions_cti_itch_v3_0.nscc.size = 4

-- Parse: Nscc
nasdaq_phlxoptions_cti_itch_v3_0.nscc.parse = TvbRange.uint

-- Display: Nscc
nasdaq_phlxoptions_cti_itch_v3_0.nscc.display = function(value)
  return "Nscc: "..value
end

-- Dissect: Nscc
nasdaq_phlxoptions_cti_itch_v3_0.nscc.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.nscc.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.nscc.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.nscc.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.nscc, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Legs: Number of legs in the strategy

nasdaq_phlxoptions_cti_itch_v3_0.number_of_legs = {}

-- Size: Number Of Legs
nasdaq_phlxoptions_cti_itch_v3_0.number_of_legs.size = 1

-- Parse: Number Of Legs
nasdaq_phlxoptions_cti_itch_v3_0.number_of_legs.parse = TvbRange.uint

-- Display: Number Of Legs
nasdaq_phlxoptions_cti_itch_v3_0.number_of_legs.display = function(value)
  return "Number Of Legs: "..value
end

-- Dissect: Number Of Legs
nasdaq_phlxoptions_cti_itch_v3_0.number_of_legs.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.number_of_legs.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.number_of_legs.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.number_of_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.number_of_legs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Occ Clearing Number: Same side: OCC clearing number or CMTA provided by firm

nasdaq_phlxoptions_cti_itch_v3_0.occ_clearing_number = {}

-- Size: Occ Clearing Number
nasdaq_phlxoptions_cti_itch_v3_0.occ_clearing_number.size = 4

-- Parse: Occ Clearing Number
nasdaq_phlxoptions_cti_itch_v3_0.occ_clearing_number.parse = TvbRange.uint

-- Display: Occ Clearing Number
nasdaq_phlxoptions_cti_itch_v3_0.occ_clearing_number.display = function(value)
  return "Occ Clearing Number: "..value
end

-- Dissect: Occ Clearing Number
nasdaq_phlxoptions_cti_itch_v3_0.occ_clearing_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.occ_clearing_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.occ_clearing_number.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.occ_clearing_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.occ_clearing_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Close Indicator: Open/Close indicator from FIX/OTTO orders. Space for stock leg.

nasdaq_phlxoptions_cti_itch_v3_0.open_close_indicator = {}

-- Size: Open Close Indicator
nasdaq_phlxoptions_cti_itch_v3_0.open_close_indicator.size = 1

-- Parse: Open Close Indicator
nasdaq_phlxoptions_cti_itch_v3_0.open_close_indicator.parse = TvbRange.string

-- Display: Open Close Indicator
nasdaq_phlxoptions_cti_itch_v3_0.open_close_indicator.display = function(value)
  return "Open Close Indicator: "..value
end

-- Dissect: Open Close Indicator
nasdaq_phlxoptions_cti_itch_v3_0.open_close_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.open_close_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.open_close_indicator.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.open_close_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.open_close_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Closing Type: N = Normal hours, L = Late hours, W = WCO Early Closing at 12:00 Noon (PHLX
-- only), E = Extended Close (ETH edition)

nasdaq_phlxoptions_cti_itch_v3_0.option_closing_type = {}

-- Size: Option Closing Type
nasdaq_phlxoptions_cti_itch_v3_0.option_closing_type.size = 1

-- Parse: Option Closing Type
nasdaq_phlxoptions_cti_itch_v3_0.option_closing_type.parse = TvbRange.string

-- Display: Option Closing Type
nasdaq_phlxoptions_cti_itch_v3_0.option_closing_type.labels = {
  ["N"] = "Option Closing Type: Normal Hours (N)",
  ["L"] = "Option Closing Type: Late Hours (L)",
  ["W"] = "Option Closing Type: Wco Early Closing (W)",
}

nasdaq_phlxoptions_cti_itch_v3_0.option_closing_type.display = function(value)
  return nasdaq_phlxoptions_cti_itch_v3_0.option_closing_type.labels[value] or "Option Closing Type: Unknown("..value..")"
end

-- Dissect: Option Closing Type
nasdaq_phlxoptions_cti_itch_v3_0.option_closing_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.option_closing_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.option_closing_type.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.option_closing_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.option_closing_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Id: Option id assigned by exchange daily

nasdaq_phlxoptions_cti_itch_v3_0.option_id = {}

-- Size: Option Id
nasdaq_phlxoptions_cti_itch_v3_0.option_id.size = 4

-- Parse: Option Id
nasdaq_phlxoptions_cti_itch_v3_0.option_id.parse = TvbRange.uint

-- Display: Option Id
nasdaq_phlxoptions_cti_itch_v3_0.option_id.display = function(value)
  return "Option Id: "..value
end

-- Dissect: Option Id
nasdaq_phlxoptions_cti_itch_v3_0.option_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.option_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.option_id.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.option_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.option_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Kind: C = Call, P = Put

nasdaq_phlxoptions_cti_itch_v3_0.option_kind = {}

-- Size: Option Kind
nasdaq_phlxoptions_cti_itch_v3_0.option_kind.size = 1

-- Parse: Option Kind
nasdaq_phlxoptions_cti_itch_v3_0.option_kind.parse = TvbRange.string

-- Display: Option Kind
nasdaq_phlxoptions_cti_itch_v3_0.option_kind.display = function(value)
  if value == "C" then
    return "Option Kind: Call (C)"
  end
  if value == "P" then
    return "Option Kind: Put (P)"
  end
  if value == " " then
    return "Option Kind: Stock Leg (<whitespace>)"
  end

  return "Option Kind: Unknown("..value..")"
end

-- Dissect: Option Kind
nasdaq_phlxoptions_cti_itch_v3_0.option_kind.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.option_kind.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.option_kind.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.option_kind.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.option_kind, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Right padded FIX/OTTO order id or spaces. Populated with CLOrderID. Not populated when
-- the origin source is FBMS FIX.

nasdaq_phlxoptions_cti_itch_v3_0.order_id = {}

-- Size: Order Id
nasdaq_phlxoptions_cti_itch_v3_0.order_id.size = 30

-- Display: Order Id
nasdaq_phlxoptions_cti_itch_v3_0.order_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Order Id: No Value"
  end

  return "Order Id: "..value
end

-- Dissect: Order Id
nasdaq_phlxoptions_cti_itch_v3_0.order_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.order_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_cti_itch_v3_0.order_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Order Id: No Value"
  end

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Price: Price of the order/quote/sweep: fixed point with 4 decimal digits. 0 for MKT Orders
-- (indicated by the MKT bit in Order Indicators) and for manual trades.

nasdaq_phlxoptions_cti_itch_v3_0.order_price = {}

-- Size: Order Price
nasdaq_phlxoptions_cti_itch_v3_0.order_price.size = 4

-- Parse: Order Price
nasdaq_phlxoptions_cti_itch_v3_0.order_price.parse = TvbRange.uint

-- Display: Order Price
nasdaq_phlxoptions_cti_itch_v3_0.order_price.display = function(value)
  return "Order Price: "..value
end

-- Translate: Order Price
nasdaq_phlxoptions_cti_itch_v3_0.order_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Order Price
nasdaq_phlxoptions_cti_itch_v3_0.order_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.order_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_cti_itch_v3_0.order_price.parse(range)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.order_price.translate(raw)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.order_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.order_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Size: Size of the order/quote/sweep or 0 for manual trades

nasdaq_phlxoptions_cti_itch_v3_0.order_size = {}

-- Size: Order Size
nasdaq_phlxoptions_cti_itch_v3_0.order_size.size = 4

-- Parse: Order Size
nasdaq_phlxoptions_cti_itch_v3_0.order_size.parse = TvbRange.uint

-- Display: Order Size
nasdaq_phlxoptions_cti_itch_v3_0.order_size.display = function(value)
  return "Order Size: "..value
end

-- Dissect: Order Size
nasdaq_phlxoptions_cti_itch_v3_0.order_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.order_size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.order_size.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.order_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.order_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Origin Market: Originating market of the order for market makers (FIX tag 207 Security Exchange);
-- space when the capacity of this side of the trade is not O

nasdaq_phlxoptions_cti_itch_v3_0.origin_market = {}

-- Size: Origin Market
nasdaq_phlxoptions_cti_itch_v3_0.origin_market.size = 1

-- Parse: Origin Market
nasdaq_phlxoptions_cti_itch_v3_0.origin_market.parse = TvbRange.string

-- Display: Origin Market
nasdaq_phlxoptions_cti_itch_v3_0.origin_market.display = function(value)
  if value == "A" then
    return "Origin Market: Amex (A)"
  end
  if value == "B" then
    return "Origin Market: Box (B)"
  end
  if value == "C" then
    return "Origin Market: Cboe (C)"
  end
  if value == "D" then
    return "Origin Market: Miax Emerald (D)"
  end
  if value == "I" then
    return "Origin Market: Ise (I)"
  end
  if value == "N" then
    return "Origin Market: Nyse (N)"
  end
  if value == "Q" then
    return "Origin Market: Nasdaq (Q)"
  end
  if value == "W" then
    return "Origin Market: C 2 (W)"
  end
  if value == "X" then
    return "Origin Market: Phlx (X)"
  end
  if value == "T" then
    return "Origin Market: Ntx Options (T)"
  end
  if value == "M" then
    return "Origin Market: Miax (M)"
  end
  if value == "H" then
    return "Origin Market: Gemx (H)"
  end
  if value == "E" then
    return "Origin Market: Bats Edgx (E)"
  end
  if value == "J" then
    return "Origin Market: Mrx (J)"
  end
  if value == "U" then
    return "Origin Market: Memx (U)"
  end
  if value == "S" then
    return "Origin Market: Miax Sapphire (S)"
  end
  if value == "V" then
    return "Origin Market: Iex (V)"
  end
  if value == "G" then
    return "Origin Market: Mx 2 (G)"
  end
  if value == " " then
    return "Origin Market: Not Applicable (<whitespace>)"
  end

  return "Origin Market: Unknown("..value..")"
end

-- Dissect: Origin Market
nasdaq_phlxoptions_cti_itch_v3_0.origin_market.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.origin_market.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.origin_market.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.origin_market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.origin_market, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Origin Type: Origin of this side of the trade

nasdaq_phlxoptions_cti_itch_v3_0.origin_type = {}

-- Size: Origin Type
nasdaq_phlxoptions_cti_itch_v3_0.origin_type.size = 1

-- Parse: Origin Type
nasdaq_phlxoptions_cti_itch_v3_0.origin_type.parse = TvbRange.string

-- Display: Origin Type
nasdaq_phlxoptions_cti_itch_v3_0.origin_type.display = function(value)
  if value == "O" then
    return "Origin Type: Fix Order (O)"
  end
  if value == "C" then
    return "Origin Type: Fix Complex Order (C)"
  end
  if value == "T" then
    return "Origin Type: Otto Order (T)"
  end
  if value == "Z" then
    return "Origin Type: Otto Complex Order (Z)"
  end
  if value == "Q" then
    return "Origin Type: Sqf Quote (Q)"
  end
  if value == "W" then
    return "Origin Type: Sqf Sweep (W)"
  end
  if value == "S" then
    return "Origin Type: Sqf Complex Sweep (S)"
  end
  if value == "P" then
    return "Origin Type: Block Order (P)"
  end
  if value == "X" then
    return "Origin Type: Block Response (X)"
  end
  if value == "G" then
    return "Origin Type: Pim Primary Order (G)"
  end
  if value == "H" then
    return "Origin Type: Pim Contra Order (H)"
  end
  if value == "I" then
    return "Origin Type: Pim Response Order (I)"
  end
  if value == "J" then
    return "Origin Type: Pim Response Sqf Sweep (J)"
  end
  if value == "g" then
    return "Origin Type: Pim Primary Complex Order (g)"
  end
  if value == "h" then
    return "Origin Type: Pim Contra Complex Order (h)"
  end
  if value == "i" then
    return "Origin Type: Pim Response Complex Order (i)"
  end
  if value == "j" then
    return "Origin Type: Pim Response Sqf Complex Sweep (j)"
  end
  if value == "B" then
    return "Origin Type: Fbms Floor Trade (B)"
  end
  if value == "K" then
    return "Origin Type: Qcc Primary (K)"
  end
  if value == "L" then
    return "Origin Type: Qcc Contra (L)"
  end
  if value == "M" then
    return "Origin Type: Solicitation Primary Order (M)"
  end
  if value == "N" then
    return "Origin Type: Solicitation Contra Order (N)"
  end
  if value == "U" then
    return "Origin Type: Solicitation Response Order (U)"
  end
  if value == "V" then
    return "Origin Type: Solicitation Response Sqf Sweep (V)"
  end
  if value == "m" then
    return "Origin Type: Solicitation Primary Complex Order (m)"
  end
  if value == "n" then
    return "Origin Type: Solicitation Contra Complex Order (n)"
  end
  if value == "u" then
    return "Origin Type: Solicitation Response Complex Order (u)"
  end
  if value == "v" then
    return "Origin Type: Solicitation Response Sqf Complex Sweep (v)"
  end
  if value == "F" then
    return "Origin Type: Facilitation Primary Order (F)"
  end
  if value == "A" then
    return "Origin Type: Facilitation Contra Order (A)"
  end
  if value == "D" then
    return "Origin Type: Facilitation Response Order (D)"
  end
  if value == "Y" then
    return "Origin Type: Facilitation Response Sqf Sweep (Y)"
  end
  if value == "f" then
    return "Origin Type: Facilitation Primary Complex Order (f)"
  end
  if value == "a" then
    return "Origin Type: Facilitation Contra Complex Order (a)"
  end
  if value == "d" then
    return "Origin Type: Facilitation Response Complex Order (d)"
  end
  if value == "y" then
    return "Origin Type: Facilitation Response Sqf Complex Sweep (y)"
  end
  if value == " " then
    return "Origin Type: Others (<whitespace>)"
  end
  if value == "0" then
    return "Origin Type: Simple Flex Initiator (0)"
  end
  if value == "1" then
    return "Origin Type: Simple Flex Response Order (1)"
  end
  if value == "2" then
    return "Origin Type: Simple Flex Response Sqf Sweep (2)"
  end
  if value == "3" then
    return "Origin Type: Complex Flex Initiator (3)"
  end
  if value == "4" then
    return "Origin Type: Complex Flex Response Order (4)"
  end
  if value == "5" then
    return "Origin Type: Complex Flex Response Sqf Sweep (5)"
  end

  return "Origin Type: Unknown("..value..")"
end

-- Dissect: Origin Type
nasdaq_phlxoptions_cti_itch_v3_0.origin_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.origin_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.origin_type.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.origin_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.origin_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of data message not including this field

nasdaq_phlxoptions_cti_itch_v3_0.packet_length = {}

-- Size: Packet Length
nasdaq_phlxoptions_cti_itch_v3_0.packet_length.size = 2

-- Parse: Packet Length
nasdaq_phlxoptions_cti_itch_v3_0.packet_length.parse = TvbRange.uint

-- Display: Packet Length
nasdaq_phlxoptions_cti_itch_v3_0.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
nasdaq_phlxoptions_cti_itch_v3_0.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.packet_length.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.packet_length.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Login password

nasdaq_phlxoptions_cti_itch_v3_0.password = {}

-- Size: Password
nasdaq_phlxoptions_cti_itch_v3_0.password.size = 10

-- Display: Password
nasdaq_phlxoptions_cti_itch_v3_0.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
nasdaq_phlxoptions_cti_itch_v3_0.password.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_cti_itch_v3_0.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Principal Agent: Capacity for a stock leg: A = Agency Order, P = Principle, R = Riskless
-- Principle, space = Not a stock leg

nasdaq_phlxoptions_cti_itch_v3_0.principal_agent = {}

-- Size: Principal Agent
nasdaq_phlxoptions_cti_itch_v3_0.principal_agent.size = 1

-- Parse: Principal Agent
nasdaq_phlxoptions_cti_itch_v3_0.principal_agent.parse = TvbRange.string

-- Display: Principal Agent
nasdaq_phlxoptions_cti_itch_v3_0.principal_agent.display = function(value)
  if value == "A" then
    return "Principal Agent: Agency (A)"
  end
  if value == "P" then
    return "Principal Agent: Principal (P)"
  end
  if value == "R" then
    return "Principal Agent: Riskless Principal (R)"
  end
  if value == " " then
    return "Principal Agent: Not A Stock Leg (<whitespace>)"
  end

  return "Principal Agent: Unknown("..value..")"
end

-- Dissect: Principal Agent
nasdaq_phlxoptions_cti_itch_v3_0.principal_agent.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.principal_agent.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.principal_agent.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.principal_agent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.principal_agent, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Id: Quote id for quotes with ids (from SQF feed v6 and higher). Right padded 1 for quotes
-- without ids, spaces if this side of the trade is not a quote. Binary.

nasdaq_phlxoptions_cti_itch_v3_0.quote_id = {}

-- Size: Quote Id
nasdaq_phlxoptions_cti_itch_v3_0.quote_id.size = 8

-- Parse: Quote Id
nasdaq_phlxoptions_cti_itch_v3_0.quote_id.parse = TvbRange.uint64

-- Display: Quote Id
nasdaq_phlxoptions_cti_itch_v3_0.quote_id.display = function(value)
  return "Quote Id: "..value
end

-- Dissect: Quote Id
nasdaq_phlxoptions_cti_itch_v3_0.quote_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.quote_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.quote_id.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.quote_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.quote_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ref Correction Number: For corrected trades, correction number of prior trade. 0 if never
-- corrected.

nasdaq_phlxoptions_cti_itch_v3_0.ref_correction_number = {}

-- Size: Ref Correction Number
nasdaq_phlxoptions_cti_itch_v3_0.ref_correction_number.size = 2

-- Parse: Ref Correction Number
nasdaq_phlxoptions_cti_itch_v3_0.ref_correction_number.parse = TvbRange.uint

-- Display: Ref Correction Number
nasdaq_phlxoptions_cti_itch_v3_0.ref_correction_number.display = function(value)
  return "Ref Correction Number: "..value
end

-- Dissect: Ref Correction Number
nasdaq_phlxoptions_cti_itch_v3_0.ref_correction_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.ref_correction_number.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.ref_correction_number.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.ref_correction_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.ref_correction_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ref Match Id: For corrected trades, Execution Id of the prior trade

nasdaq_phlxoptions_cti_itch_v3_0.ref_match_id = {}

-- Size: Ref Match Id
nasdaq_phlxoptions_cti_itch_v3_0.ref_match_id.size = 4

-- Parse: Ref Match Id
nasdaq_phlxoptions_cti_itch_v3_0.ref_match_id.parse = TvbRange.uint

-- Display: Ref Match Id
nasdaq_phlxoptions_cti_itch_v3_0.ref_match_id.display = function(value)
  return "Ref Match Id: "..value
end

-- Dissect: Ref Match Id
nasdaq_phlxoptions_cti_itch_v3_0.ref_match_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.ref_match_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.ref_match_id.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.ref_match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.ref_match_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ref Trade Id: For corrected trades, trade id of prior trade. 0 if never corrected.

nasdaq_phlxoptions_cti_itch_v3_0.ref_trade_id = {}

-- Size: Ref Trade Id
nasdaq_phlxoptions_cti_itch_v3_0.ref_trade_id.size = 4

-- Parse: Ref Trade Id
nasdaq_phlxoptions_cti_itch_v3_0.ref_trade_id.parse = TvbRange.uint

-- Display: Ref Trade Id
nasdaq_phlxoptions_cti_itch_v3_0.ref_trade_id.display = function(value)
  return "Ref Trade Id: "..value
end

-- Dissect: Ref Trade Id
nasdaq_phlxoptions_cti_itch_v3_0.ref_trade_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.ref_trade_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.ref_trade_id.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.ref_trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.ref_trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Login Reject Codes

nasdaq_phlxoptions_cti_itch_v3_0.reject_reason_code = {}

-- Size: Reject Reason Code
nasdaq_phlxoptions_cti_itch_v3_0.reject_reason_code.size = 1

-- Parse: Reject Reason Code
nasdaq_phlxoptions_cti_itch_v3_0.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
nasdaq_phlxoptions_cti_itch_v3_0.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Not Authorized (A)",
  ["S"] = "Reject Reason Code: Session Not Available (S)",
}

nasdaq_phlxoptions_cti_itch_v3_0.reject_reason_code.display = function(value)
  return nasdaq_phlxoptions_cti_itch_v3_0.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
nasdaq_phlxoptions_cti_itch_v3_0.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.reject_reason_code.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.reject_reason_code.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

nasdaq_phlxoptions_cti_itch_v3_0.requested_sequence_number = {}

-- Size: Requested Sequence Number
nasdaq_phlxoptions_cti_itch_v3_0.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
nasdaq_phlxoptions_cti_itch_v3_0.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
nasdaq_phlxoptions_cti_itch_v3_0.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_phlxoptions_cti_itch_v3_0.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_phlxoptions_cti_itch_v3_0.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

nasdaq_phlxoptions_cti_itch_v3_0.requested_session = {}

-- Size: Requested Session
nasdaq_phlxoptions_cti_itch_v3_0.requested_session.size = 10

-- Display: Requested Session
nasdaq_phlxoptions_cti_itch_v3_0.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
nasdaq_phlxoptions_cti_itch_v3_0.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_phlxoptions_cti_itch_v3_0.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 16: Reserved for future use

nasdaq_phlxoptions_cti_itch_v3_0.reserved_16 = {}

-- Size: Reserved 16
nasdaq_phlxoptions_cti_itch_v3_0.reserved_16.size = 16

-- Parse: Reserved 16
nasdaq_phlxoptions_cti_itch_v3_0.reserved_16.parse = TvbRange.bytes

-- Display: Reserved 16
nasdaq_phlxoptions_cti_itch_v3_0.reserved_16.display = function(value)
  return "Reserved 16: "..value
end

-- Dissect: Reserved 16
nasdaq_phlxoptions_cti_itch_v3_0.reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.reserved_16.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.reserved_16.parse(range):tohex(false, " ")
  local display = nasdaq_phlxoptions_cti_itch_v3_0.reserved_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.reserved_16, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 4: Reserved for future use

nasdaq_phlxoptions_cti_itch_v3_0.reserved_4 = {}

-- Size: Reserved 4
nasdaq_phlxoptions_cti_itch_v3_0.reserved_4.size = 4

-- Parse: Reserved 4
nasdaq_phlxoptions_cti_itch_v3_0.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
nasdaq_phlxoptions_cti_itch_v3_0.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
nasdaq_phlxoptions_cti_itch_v3_0.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.reserved_4.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.reserved_4.parse(range):tohex(false, " ")
  local display = nasdaq_phlxoptions_cti_itch_v3_0.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 6: Reserved for future extension

nasdaq_phlxoptions_cti_itch_v3_0.reserved_6 = {}

-- Size: Reserved 6
nasdaq_phlxoptions_cti_itch_v3_0.reserved_6.size = 6

-- Parse: Reserved 6
nasdaq_phlxoptions_cti_itch_v3_0.reserved_6.parse = TvbRange.bytes

-- Display: Reserved 6
nasdaq_phlxoptions_cti_itch_v3_0.reserved_6.display = function(value)
  return "Reserved 6: "..value
end

-- Dissect: Reserved 6
nasdaq_phlxoptions_cti_itch_v3_0.reserved_6.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.reserved_6.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.reserved_6.parse(range):tohex(false, " ")
  local display = nasdaq_phlxoptions_cti_itch_v3_0.reserved_6.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.reserved_6, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 8: Reserved for future use

nasdaq_phlxoptions_cti_itch_v3_0.reserved_8 = {}

-- Size: Reserved 8
nasdaq_phlxoptions_cti_itch_v3_0.reserved_8.size = 8

-- Parse: Reserved 8
nasdaq_phlxoptions_cti_itch_v3_0.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
nasdaq_phlxoptions_cti_itch_v3_0.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
nasdaq_phlxoptions_cti_itch_v3_0.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.reserved_8.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.reserved_8.parse(range):tohex(false, " ")
  local display = nasdaq_phlxoptions_cti_itch_v3_0.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Broker: Same side: 2nd floor broker number

nasdaq_phlxoptions_cti_itch_v3_0.second_broker = {}

-- Size: Second Broker
nasdaq_phlxoptions_cti_itch_v3_0.second_broker.size = 4

-- Parse: Second Broker
nasdaq_phlxoptions_cti_itch_v3_0.second_broker.parse = TvbRange.uint

-- Display: Second Broker
nasdaq_phlxoptions_cti_itch_v3_0.second_broker.display = function(value)
  return "Second Broker: "..value
end

-- Dissect: Second Broker
nasdaq_phlxoptions_cti_itch_v3_0.second_broker.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.second_broker.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.second_broker.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.second_broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.second_broker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved 8: Reserved for future use

nasdaq_phlxoptions_cti_itch_v3_0.second_reserved_8 = {}

-- Size: Second Reserved 8
nasdaq_phlxoptions_cti_itch_v3_0.second_reserved_8.size = 8

-- Parse: Second Reserved 8
nasdaq_phlxoptions_cti_itch_v3_0.second_reserved_8.parse = TvbRange.bytes

-- Display: Second Reserved 8
nasdaq_phlxoptions_cti_itch_v3_0.second_reserved_8.display = function(value)
  return "Second Reserved 8: "..value
end

-- Dissect: Second Reserved 8
nasdaq_phlxoptions_cti_itch_v3_0.second_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.second_reserved_8.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.second_reserved_8.parse(range):tohex(false, " ")
  local display = nasdaq_phlxoptions_cti_itch_v3_0.second_reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.second_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: Seconds portion of timestamp: whole seconds after midnight US Eastern Time (0 to 86400)

nasdaq_phlxoptions_cti_itch_v3_0.seconds = {}

-- Size: Seconds
nasdaq_phlxoptions_cti_itch_v3_0.seconds.size = 4

-- Parse: Seconds
nasdaq_phlxoptions_cti_itch_v3_0.seconds.parse = TvbRange.uint

-- Display: Seconds
nasdaq_phlxoptions_cti_itch_v3_0.seconds.display = function(value)
  return "Seconds: "..value
end

-- Dissect: Seconds
nasdaq_phlxoptions_cti_itch_v3_0.seconds.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.seconds.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.seconds.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.seconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.seconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: Option root symbol

nasdaq_phlxoptions_cti_itch_v3_0.security_symbol = {}

-- Size: Security Symbol
nasdaq_phlxoptions_cti_itch_v3_0.security_symbol.size = 8

-- Display: Security Symbol
nasdaq_phlxoptions_cti_itch_v3_0.security_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Symbol: No Value"
  end

  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
nasdaq_phlxoptions_cti_itch_v3_0.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_cti_itch_v3_0.security_symbol.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Security Symbol: No Value"
  end

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Send Type: S = Send (original transmission), P = Possible duplicate (unsolicited retransmission)

nasdaq_phlxoptions_cti_itch_v3_0.send_type = {}

-- Size: Send Type
nasdaq_phlxoptions_cti_itch_v3_0.send_type.size = 1

-- Parse: Send Type
nasdaq_phlxoptions_cti_itch_v3_0.send_type.parse = TvbRange.string

-- Display: Send Type
nasdaq_phlxoptions_cti_itch_v3_0.send_type.labels = {
  ["S"] = "Send Type: Send (S)",
  ["P"] = "Send Type: Possible Duplicate (P)",
}

nasdaq_phlxoptions_cti_itch_v3_0.send_type.display = function(value)
  return nasdaq_phlxoptions_cti_itch_v3_0.send_type.labels[value] or "Send Type: Unknown("..value..")"
end

-- Dissect: Send Type
nasdaq_phlxoptions_cti_itch_v3_0.send_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.send_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.send_type.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.send_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.send_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequenced Message Type: Value identifying sequenced message type

nasdaq_phlxoptions_cti_itch_v3_0.sequenced_message_type = {}

-- Size: Sequenced Message Type
nasdaq_phlxoptions_cti_itch_v3_0.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
nasdaq_phlxoptions_cti_itch_v3_0.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
nasdaq_phlxoptions_cti_itch_v3_0.sequenced_message_type.labels = {
  ["S"] = "Sequenced Message Type: System Event Message (S)",
  ["D"] = "Sequenced Message Type: Options Directory Message (D)",
  ["R"] = "Sequenced Message Type: Complex Order Strategy Message (R)",
  ["H"] = "Sequenced Message Type: Security Trading Action Message (H)",
  ["I"] = "Sequenced Message Type: Complex Trading Action Message (I)",
  ["T"] = "Sequenced Message Type: Trade Message (T)",
  ["V"] = "Sequenced Message Type: Cancel Trade Message (V)",
}

nasdaq_phlxoptions_cti_itch_v3_0.sequenced_message_type.display = function(value)
  return nasdaq_phlxoptions_cti_itch_v3_0.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
nasdaq_phlxoptions_cti_itch_v3_0.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.sequenced_message_type.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Packet Type: Code identifying this packet type sent by the server

nasdaq_phlxoptions_cti_itch_v3_0.server_packet_type = {}

-- Size: Server Packet Type
nasdaq_phlxoptions_cti_itch_v3_0.server_packet_type.size = 1

-- Parse: Server Packet Type
nasdaq_phlxoptions_cti_itch_v3_0.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
nasdaq_phlxoptions_cti_itch_v3_0.server_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["A"] = "Packet Type: Login Accepted Packet (A)",
  ["J"] = "Packet Type: Login Rejected Packet (J)",
  ["S"] = "Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Packet Type: Server Heartbeat Packet (H)",
  ["Z"] = "Packet Type: End Of Session Packet (Z)",
}

nasdaq_phlxoptions_cti_itch_v3_0.server_packet_type.display = function(value)
  return nasdaq_phlxoptions_cti_itch_v3_0.server_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
nasdaq_phlxoptions_cti_itch_v3_0.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.server_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.server_packet_type.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sell: Short sell for a stock leg: Y = Short Sale, N = Not a Short Sale, E = Short Sale
-- Exempt, space = Not Applicable (Not a Stock Leg)

nasdaq_phlxoptions_cti_itch_v3_0.short_sell = {}

-- Size: Short Sell
nasdaq_phlxoptions_cti_itch_v3_0.short_sell.size = 1

-- Parse: Short Sell
nasdaq_phlxoptions_cti_itch_v3_0.short_sell.parse = TvbRange.string

-- Display: Short Sell
nasdaq_phlxoptions_cti_itch_v3_0.short_sell.display = function(value)
  if value == "Y" then
    return "Short Sell: Short Sale (Y)"
  end
  if value == "N" then
    return "Short Sell: Not A Short Sale (N)"
  end
  if value == "E" then
    return "Short Sell: Short Sale Exempt (E)"
  end
  if value == " " then
    return "Short Sell: Not Applicable (<whitespace>)"
  end

  return "Short Sell: Unknown("..value..")"
end

-- Dissect: Short Sell
nasdaq_phlxoptions_cti_itch_v3_0.short_sell.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.short_sell.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.short_sell.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.short_sell.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.short_sell, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side Changed: Y = new trades and corrections that affected this side of the trade, N =
-- corrections that affected only contra side

nasdaq_phlxoptions_cti_itch_v3_0.side_changed = {}

-- Size: Side Changed
nasdaq_phlxoptions_cti_itch_v3_0.side_changed.size = 1

-- Parse: Side Changed
nasdaq_phlxoptions_cti_itch_v3_0.side_changed.parse = TvbRange.string

-- Display: Side Changed
nasdaq_phlxoptions_cti_itch_v3_0.side_changed.labels = {
  ["Y"] = "Side Changed: Yes (Y)",
  ["N"] = "Side Changed: No (N)",
}

nasdaq_phlxoptions_cti_itch_v3_0.side_changed.display = function(value)
  return nasdaq_phlxoptions_cti_itch_v3_0.side_changed.labels[value] or "Side Changed: Unknown("..value..")"
end

-- Dissect: Side Changed
nasdaq_phlxoptions_cti_itch_v3_0.side_changed.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.side_changed.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.side_changed.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.side_changed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.side_changed, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sqf Sweep Id: Sweep id for order sweeps with ids (from SQF feed v6 and higher). Right padded 1
-- for sweeps without ids, spaces if this side of the trade is not a sweep. Binary.

nasdaq_phlxoptions_cti_itch_v3_0.sqf_sweep_id = {}

-- Size: Sqf Sweep Id
nasdaq_phlxoptions_cti_itch_v3_0.sqf_sweep_id.size = 8

-- Parse: Sqf Sweep Id
nasdaq_phlxoptions_cti_itch_v3_0.sqf_sweep_id.parse = TvbRange.uint64

-- Display: Sqf Sweep Id
nasdaq_phlxoptions_cti_itch_v3_0.sqf_sweep_id.display = function(value)
  return "Sqf Sweep Id: "..value
end

-- Dissect: Sqf Sweep Id
nasdaq_phlxoptions_cti_itch_v3_0.sqf_sweep_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.sqf_sweep_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.sqf_sweep_id.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.sqf_sweep_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.sqf_sweep_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Id: Strategy id assigned daily

nasdaq_phlxoptions_cti_itch_v3_0.strategy_id = {}

-- Size: Strategy Id
nasdaq_phlxoptions_cti_itch_v3_0.strategy_id.size = 4

-- Parse: Strategy Id
nasdaq_phlxoptions_cti_itch_v3_0.strategy_id.parse = TvbRange.uint

-- Display: Strategy Id
nasdaq_phlxoptions_cti_itch_v3_0.strategy_id.display = function(value)
  return "Strategy Id: "..value
end

-- Dissect: Strategy Id
nasdaq_phlxoptions_cti_itch_v3_0.strategy_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.strategy_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.strategy_id.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.strategy_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.strategy_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Leg: Leg reference (leg index starting from 0 in the Complex Order Strategy message) if
-- either side of the trade involves a complex order or sweep

nasdaq_phlxoptions_cti_itch_v3_0.strategy_leg = {}

-- Size: Strategy Leg
nasdaq_phlxoptions_cti_itch_v3_0.strategy_leg.size = 2

-- Parse: Strategy Leg
nasdaq_phlxoptions_cti_itch_v3_0.strategy_leg.parse = TvbRange.uint

-- Display: Strategy Leg
nasdaq_phlxoptions_cti_itch_v3_0.strategy_leg.display = function(value)
  return "Strategy Leg: "..value
end

-- Dissect: Strategy Leg
nasdaq_phlxoptions_cti_itch_v3_0.strategy_leg.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.strategy_leg.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.strategy_leg.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.strategy_leg.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.strategy_leg, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: Strike price of the option: fixed point with 4 decimal digits

nasdaq_phlxoptions_cti_itch_v3_0.strike_price = {}

-- Size: Strike Price
nasdaq_phlxoptions_cti_itch_v3_0.strike_price.size = 4

-- Parse: Strike Price
nasdaq_phlxoptions_cti_itch_v3_0.strike_price.parse = TvbRange.uint

-- Display: Strike Price
nasdaq_phlxoptions_cti_itch_v3_0.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
nasdaq_phlxoptions_cti_itch_v3_0.strike_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Strike Price
nasdaq_phlxoptions_cti_itch_v3_0.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.strike_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_cti_itch_v3_0.strike_price.parse(range)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.strike_price.translate(raw)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Supplementary Id: Supplementary Id from FIX orders (FIX tag 58 Text)

nasdaq_phlxoptions_cti_itch_v3_0.supplementary_id = {}

-- Size: Supplementary Id
nasdaq_phlxoptions_cti_itch_v3_0.supplementary_id.size = 15

-- Display: Supplementary Id
nasdaq_phlxoptions_cti_itch_v3_0.supplementary_id.display = function(value)
  return "Supplementary Id: "..value
end

-- Dissect: Supplementary Id
nasdaq_phlxoptions_cti_itch_v3_0.supplementary_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.supplementary_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_cti_itch_v3_0.supplementary_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.supplementary_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Third Reserved 8: Reserved for future use

nasdaq_phlxoptions_cti_itch_v3_0.third_reserved_8 = {}

-- Size: Third Reserved 8
nasdaq_phlxoptions_cti_itch_v3_0.third_reserved_8.size = 8

-- Parse: Third Reserved 8
nasdaq_phlxoptions_cti_itch_v3_0.third_reserved_8.parse = TvbRange.bytes

-- Display: Third Reserved 8
nasdaq_phlxoptions_cti_itch_v3_0.third_reserved_8.display = function(value)
  return "Third Reserved 8: "..value
end

-- Dissect: Third Reserved 8
nasdaq_phlxoptions_cti_itch_v3_0.third_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.third_reserved_8.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.third_reserved_8.parse(range):tohex(false, " ")
  local display = nasdaq_phlxoptions_cti_itch_v3_0.third_reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.third_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Tif: Time In Force for the order/quote/sweep. FOK orders are returned with TIF = IOC.

nasdaq_phlxoptions_cti_itch_v3_0.tif = {}

-- Size: Tif
nasdaq_phlxoptions_cti_itch_v3_0.tif.size = 1

-- Parse: Tif
nasdaq_phlxoptions_cti_itch_v3_0.tif.parse = TvbRange.string

-- Display: Tif
nasdaq_phlxoptions_cti_itch_v3_0.tif.display = function(value)
  if value == "I" then
    return "Tif: Ioc Or Fok (I)"
  end
  if value == "D" then
    return "Tif: Day (D)"
  end
  if value == "G" then
    return "Tif: Gtc (G)"
  end
  if value == "O" then
    return "Tif: Opg (O)"
  end
  if value == "T" then
    return "Tif: Gtd (T)"
  end
  if value == " " then
    return "Tif: Not Applicable (<whitespace>)"
  end

  return "Tif: Unknown("..value..")"
end

-- Dissect: Tif
nasdaq_phlxoptions_cti_itch_v3_0.tif.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.tif.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.tif.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.tif.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.tif, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tradable: Y = Tradable, N = Non-Tradable

nasdaq_phlxoptions_cti_itch_v3_0.tradable = {}

-- Size: Tradable
nasdaq_phlxoptions_cti_itch_v3_0.tradable.size = 1

-- Parse: Tradable
nasdaq_phlxoptions_cti_itch_v3_0.tradable.parse = TvbRange.string

-- Display: Tradable
nasdaq_phlxoptions_cti_itch_v3_0.tradable.labels = {
  ["Y"] = "Tradable: Tradable (Y)",
  ["N"] = "Tradable: Non Tradable (N)",
}

nasdaq_phlxoptions_cti_itch_v3_0.tradable.display = function(value)
  return nasdaq_phlxoptions_cti_itch_v3_0.tradable.labels[value] or "Tradable: Unknown("..value..")"
end

-- Dissect: Tradable
nasdaq_phlxoptions_cti_itch_v3_0.tradable.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.tradable.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.tradable.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.tradable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.tradable, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Contracts

nasdaq_phlxoptions_cti_itch_v3_0.trade_contracts = {}

-- Size: Trade Contracts
nasdaq_phlxoptions_cti_itch_v3_0.trade_contracts.size = 4

-- Parse: Trade Contracts
nasdaq_phlxoptions_cti_itch_v3_0.trade_contracts.parse = TvbRange.uint

-- Display: Trade Contracts
nasdaq_phlxoptions_cti_itch_v3_0.trade_contracts.display = function(value)
  return "Trade Contracts: "..value
end

-- Dissect: Trade Contracts
nasdaq_phlxoptions_cti_itch_v3_0.trade_contracts.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.trade_contracts.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.trade_contracts.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.trade_contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.trade_contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id: Clearing trade Id. Coupled with correction number and trade side uniquely identifies a
-- clearing trade for a given day.

nasdaq_phlxoptions_cti_itch_v3_0.trade_id = {}

-- Size: Trade Id
nasdaq_phlxoptions_cti_itch_v3_0.trade_id.size = 4

-- Parse: Trade Id
nasdaq_phlxoptions_cti_itch_v3_0.trade_id.parse = TvbRange.uint

-- Display: Trade Id
nasdaq_phlxoptions_cti_itch_v3_0.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
nasdaq_phlxoptions_cti_itch_v3_0.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.trade_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.trade_id.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price: Trade price: long, fixed point with 6 decimal digits

nasdaq_phlxoptions_cti_itch_v3_0.trade_price = {}

-- Size: Trade Price
nasdaq_phlxoptions_cti_itch_v3_0.trade_price.size = 8

-- Parse: Trade Price
nasdaq_phlxoptions_cti_itch_v3_0.trade_price.parse = TvbRange.uint64

-- Display: Trade Price
nasdaq_phlxoptions_cti_itch_v3_0.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Translate: Trade Price
nasdaq_phlxoptions_cti_itch_v3_0.trade_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Trade Price
nasdaq_phlxoptions_cti_itch_v3_0.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.trade_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_cti_itch_v3_0.trade_price.parse(range)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.trade_price.translate(raw)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Side: B = Buy, S = Sell

nasdaq_phlxoptions_cti_itch_v3_0.trade_side = {}

-- Size: Trade Side
nasdaq_phlxoptions_cti_itch_v3_0.trade_side.size = 1

-- Parse: Trade Side
nasdaq_phlxoptions_cti_itch_v3_0.trade_side.parse = TvbRange.string

-- Display: Trade Side
nasdaq_phlxoptions_cti_itch_v3_0.trade_side.labels = {
  ["B"] = "Trade Side: Buy (B)",
  ["S"] = "Trade Side: Sell (S)",
}

nasdaq_phlxoptions_cti_itch_v3_0.trade_side.display = function(value)
  return nasdaq_phlxoptions_cti_itch_v3_0.trade_side.labels[value] or "Trade Side: Unknown("..value..")"
end

-- Dissect: Trade Side
nasdaq_phlxoptions_cti_itch_v3_0.trade_side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.trade_side.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.trade_side.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.trade_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.trade_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transaction Type: X = new trade, Y = trade correction, Z = trade cancel (if trade cancel messages
-- are to be sent using this message)

nasdaq_phlxoptions_cti_itch_v3_0.transaction_type = {}

-- Size: Transaction Type
nasdaq_phlxoptions_cti_itch_v3_0.transaction_type.size = 1

-- Parse: Transaction Type
nasdaq_phlxoptions_cti_itch_v3_0.transaction_type.parse = TvbRange.string

-- Display: Transaction Type
nasdaq_phlxoptions_cti_itch_v3_0.transaction_type.labels = {
  ["X"] = "Transaction Type: New Trade (X)",
  ["Y"] = "Transaction Type: Trade Correction (Y)",
  ["Z"] = "Transaction Type: Trade Cancel (Z)",
}

nasdaq_phlxoptions_cti_itch_v3_0.transaction_type.display = function(value)
  return nasdaq_phlxoptions_cti_itch_v3_0.transaction_type.labels[value] or "Transaction Type: Unknown("..value..")"
end

-- Dissect: Transaction Type
nasdaq_phlxoptions_cti_itch_v3_0.transaction_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.transaction_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.transaction_type.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.transaction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.transaction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol: Underlying stock symbol (left justified, space filled). The document types
-- this field Integer.

nasdaq_phlxoptions_cti_itch_v3_0.underlying_symbol = {}

-- Size: Underlying Symbol
nasdaq_phlxoptions_cti_itch_v3_0.underlying_symbol.size = 13

-- Display: Underlying Symbol
nasdaq_phlxoptions_cti_itch_v3_0.underlying_symbol.display = function(value)
  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
nasdaq_phlxoptions_cti_itch_v3_0.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.underlying_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_cti_itch_v3_0.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message: The unsequenced (client to server) message carried by the packet, opaque
-- bytes unless an application source dispatches it

nasdaq_phlxoptions_cti_itch_v3_0.unsequenced_message = {}

-- Display: Unsequenced Message
nasdaq_phlxoptions_cti_itch_v3_0.unsequenced_message.display = function(value)
  return "Unsequenced Message: "..value
end

-- Dissect runtime sized field: Unsequenced Message
nasdaq_phlxoptions_cti_itch_v3_0.unsequenced_message.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = nasdaq_phlxoptions_cti_itch_v3_0.unsequenced_message.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.unsequenced_message, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Unsequenced Message Type: Value identifying unsequenced message type

nasdaq_phlxoptions_cti_itch_v3_0.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
nasdaq_phlxoptions_cti_itch_v3_0.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
nasdaq_phlxoptions_cti_itch_v3_0.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
nasdaq_phlxoptions_cti_itch_v3_0.unsequenced_message_type.display = function(value)
  return "Unsequenced Message Type: "..value
end

-- Dissect: Unsequenced Message Type
nasdaq_phlxoptions_cti_itch_v3_0.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.unsequenced_message_type.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Session username

nasdaq_phlxoptions_cti_itch_v3_0.username = {}

-- Size: Username
nasdaq_phlxoptions_cti_itch_v3_0.username.size = 6

-- Display: Username
nasdaq_phlxoptions_cti_itch_v3_0.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
nasdaq_phlxoptions_cti_itch_v3_0.username.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_cti_itch_v3_0.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: CTI version, decoded as Mn (major, minor): currently set to 30

nasdaq_phlxoptions_cti_itch_v3_0.version = {}

-- Size: Version
nasdaq_phlxoptions_cti_itch_v3_0.version.size = 1

-- Parse: Version
nasdaq_phlxoptions_cti_itch_v3_0.version.parse = TvbRange.uint

-- Display: Version
nasdaq_phlxoptions_cti_itch_v3_0.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
nasdaq_phlxoptions_cti_itch_v3_0.version.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_cti_itch_v3_0.version.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.version.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq PhlxOptions Cti Itch 3.0
-----------------------------------------------------------------------

-- ***********************************************************************
-- End Of Session: SoupBinTCP server signals end of session; client may now disconnect. Carries no
-- payload

nasdaq_phlxoptions_cti_itch_v3_0.end_of_session = {}

-- Display: End Of Session
nasdaq_phlxoptions_cti_itch_v3_0.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_phlxoptions_cti_itch_v3_0.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Server Heartbeat: SoupBinTCP server sends a heartbeat to indicate the connection is alive;
-- carries no payload

nasdaq_phlxoptions_cti_itch_v3_0.server_heartbeat = {}

-- Display: Server Heartbeat
nasdaq_phlxoptions_cti_itch_v3_0.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
nasdaq_phlxoptions_cti_itch_v3_0.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Expiration: Expiration date of the option packed into 2 bytes: Bits 0-6 = Year (0-99), Bits 7-10
-- = Month (1-12), Bits 11-15 = Day (1-31); bit 15 is the least significant bit

nasdaq_phlxoptions_cti_itch_v3_0.expiration = {}

-- Size: Expiration
nasdaq_phlxoptions_cti_itch_v3_0.expiration.size = 2

-- Parse: Expiration
nasdaq_phlxoptions_cti_itch_v3_0.expiration.parse = TvbRange.uint

-- Display: Expiration
nasdaq_phlxoptions_cti_itch_v3_0.expiration.display = function(range, value, packet, parent)
  local flags = {}

  -- Expiration Day: 5 Bits
  flags[#flags + 1] = "Expiration Day: "..bit.rshift(bit.band(value, 0x001F), 0)
  -- Expiration Month: 4 Bits
  flags[#flags + 1] = "Expiration Month: "..bit.rshift(bit.band(value, 0x01E0), 5)
  -- Expiration Year: 7 Bits
  flags[#flags + 1] = "Expiration Year: "..bit.rshift(bit.band(value, 0xFE00), 9)

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Expiration
nasdaq_phlxoptions_cti_itch_v3_0.expiration.bits = function(range, value, packet, parent)

  -- Expiration Day: 5 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.expiration_day, range, value)

  -- Expiration Month: 4 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.expiration_month, range, value)

  -- Expiration Year: 7 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.expiration_year, range, value)
end

-- Dissect: Expiration
nasdaq_phlxoptions_cti_itch_v3_0.expiration.dissect = function(buffer, offset, packet, parent)
  local size = nasdaq_phlxoptions_cti_itch_v3_0.expiration.size
  local range = buffer(offset, size)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.expiration.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.expiration.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.expiration, range, display)

  if show.structs then
    nasdaq_phlxoptions_cti_itch_v3_0.expiration.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Cancel Trade Message: By default CTI sends trade cancels using this message; alternatively a firm
-- and connection block can be configured to send extended cancels with all the trade information
-- using the Trade message with Transaction Type Z. 66 bytes.

nasdaq_phlxoptions_cti_itch_v3_0.cancel_trade_message = {}

-- Size: Cancel Trade Message
nasdaq_phlxoptions_cti_itch_v3_0.cancel_trade_message.size =
  nasdaq_phlxoptions_cti_itch_v3_0.seconds.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.nanoseconds.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.version.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.send_type.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.option_id.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.underlying_symbol.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.security_symbol.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.expiration.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.strike_price.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.option_kind.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.trade_id.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.correction_number.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.cross_id.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.trade_side.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.match_id.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.reserved_8.size

-- Display: Cancel Trade Message
nasdaq_phlxoptions_cti_itch_v3_0.cancel_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Trade Message
nasdaq_phlxoptions_cti_itch_v3_0.cancel_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_cti_itch_v3_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_cti_itch_v3_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Version: Integer
  index, version = nasdaq_phlxoptions_cti_itch_v3_0.version.dissect(buffer, index, packet, parent)

  -- Send Type: Alpha
  index, send_type = nasdaq_phlxoptions_cti_itch_v3_0.send_type.dissect(buffer, index, packet, parent)

  -- Option Id: Integer
  index, option_id = nasdaq_phlxoptions_cti_itch_v3_0.option_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alpha
  index, underlying_symbol = nasdaq_phlxoptions_cti_itch_v3_0.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = nasdaq_phlxoptions_cti_itch_v3_0.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration: Struct of 3 fields
  index, expiration = nasdaq_phlxoptions_cti_itch_v3_0.expiration.dissect(buffer, index, packet, parent)

  -- Strike Price: Integer
  index, strike_price = nasdaq_phlxoptions_cti_itch_v3_0.strike_price.dissect(buffer, index, packet, parent)

  -- Option Kind: Alpha
  index, option_kind = nasdaq_phlxoptions_cti_itch_v3_0.option_kind.dissect(buffer, index, packet, parent)

  -- Trade Id: Integer
  index, trade_id = nasdaq_phlxoptions_cti_itch_v3_0.trade_id.dissect(buffer, index, packet, parent)

  -- Correction Number: Integer
  index, correction_number = nasdaq_phlxoptions_cti_itch_v3_0.correction_number.dissect(buffer, index, packet, parent)

  -- Cross Id: Integer
  index, cross_id = nasdaq_phlxoptions_cti_itch_v3_0.cross_id.dissect(buffer, index, packet, parent)

  -- Trade Side: Alpha
  index, trade_side = nasdaq_phlxoptions_cti_itch_v3_0.trade_side.dissect(buffer, index, packet, parent)

  -- Match Id: Integer
  index, match_id = nasdaq_phlxoptions_cti_itch_v3_0.match_id.dissect(buffer, index, packet, parent)

  -- Reserved 8: Alpha
  if show.padding then
    index, reserved_8 = nasdaq_phlxoptions_cti_itch_v3_0.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_cti_itch_v3_0.reserved_8.size
  end

  return index
end

-- Dissect: Cancel Trade Message
nasdaq_phlxoptions_cti_itch_v3_0.cancel_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.cancel_trade_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_cti_itch_v3_0.cancel_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_cti_itch_v3_0.cancel_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_cti_itch_v3_0.cancel_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Indicators: Same side order indicators (2 bytes); bit 15 is the least significant bit.
-- Directed/Preferenced, Post Only, ISE Directed and MKT Order indicators are not available for
-- Manual Trades, Trade Correction and Cancels.

nasdaq_phlxoptions_cti_itch_v3_0.order_indicators = {}

-- Size: Order Indicators
nasdaq_phlxoptions_cti_itch_v3_0.order_indicators.size = 2

-- Parse: Order Indicators
nasdaq_phlxoptions_cti_itch_v3_0.order_indicators.parse = TvbRange.uint

-- Display: Order Indicators
nasdaq_phlxoptions_cti_itch_v3_0.order_indicators.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Ise Directed Order flag set?
  if bit.band(value, 0x0800) ~= 0 then
    flags[#flags + 1] = "Ise Directed Order"
  end
  -- Is Mkt Order flag set?
  if bit.band(value, 0x1000) ~= 0 then
    flags[#flags + 1] = "Mkt Order"
  end
  -- Is Post Only Alo flag set?
  if bit.band(value, 0x2000) ~= 0 then
    flags[#flags + 1] = "Post Only Alo"
  end
  -- Is Directed Preferenced flag set?
  if bit.band(value, 0x4000) ~= 0 then
    flags[#flags + 1] = "Directed Preferenced"
  end
  -- Is Fbms Order flag set?
  if bit.band(value, 0x8000) ~= 0 then
    flags[#flags + 1] = "Fbms Order"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Order Indicators
nasdaq_phlxoptions_cti_itch_v3_0.order_indicators.bits = function(range, value, packet, parent)

  -- Reserved Order Indicators: 11 Bit
  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.reserved_order_indicators, range, value)

  -- Ise Directed Order: 1 Bit
  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.ise_directed_order, range, value)

  -- Mkt Order: 1 Bit
  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.mkt_order, range, value)

  -- Post Only Alo: 1 Bit
  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.post_only_alo, range, value)

  -- Directed Preferenced: 1 Bit
  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.directed_preferenced, range, value)

  -- Fbms Order: 1 Bit
  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.fbms_order, range, value)
end

-- Dissect: Order Indicators
nasdaq_phlxoptions_cti_itch_v3_0.order_indicators.dissect = function(buffer, offset, packet, parent)
  local size = nasdaq_phlxoptions_cti_itch_v3_0.order_indicators.size
  local range = buffer(offset, size)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.order_indicators.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.order_indicators.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.order_indicators, range, display)

  if show.structs then
    nasdaq_phlxoptions_cti_itch_v3_0.order_indicators.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Order Date: Date when a FIX order is entered, packed into 2 bytes: Bits 0-6 = Year (0-99), Bits
-- 7-10 = Month (1-12), Bits 11-15 = Day (1-31); bit 15 is the least significant bit. 0 if the order
-- is not a GTC or GTD order.

nasdaq_phlxoptions_cti_itch_v3_0.order_date = {}

-- Size: Order Date
nasdaq_phlxoptions_cti_itch_v3_0.order_date.size = 2

-- Parse: Order Date
nasdaq_phlxoptions_cti_itch_v3_0.order_date.parse = TvbRange.uint

-- Display: Order Date
nasdaq_phlxoptions_cti_itch_v3_0.order_date.display = function(range, value, packet, parent)
  local flags = {}

  -- Order Date Day: 5 Bits
  flags[#flags + 1] = "Order Date Day: "..bit.rshift(bit.band(value, 0x001F), 0)
  -- Order Date Month: 4 Bits
  flags[#flags + 1] = "Order Date Month: "..bit.rshift(bit.band(value, 0x01E0), 5)
  -- Order Date Year: 7 Bits
  flags[#flags + 1] = "Order Date Year: "..bit.rshift(bit.band(value, 0xFE00), 9)

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Order Date
nasdaq_phlxoptions_cti_itch_v3_0.order_date.bits = function(range, value, packet, parent)

  -- Order Date Day: 5 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.order_date_day, range, value)

  -- Order Date Month: 4 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.order_date_month, range, value)

  -- Order Date Year: 7 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.order_date_year, range, value)
end

-- Dissect: Order Date
nasdaq_phlxoptions_cti_itch_v3_0.order_date.dissect = function(buffer, offset, packet, parent)
  local size = nasdaq_phlxoptions_cti_itch_v3_0.order_date.size
  local range = buffer(offset, size)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.order_date.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.order_date.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.order_date, range, display)

  if show.structs then
    nasdaq_phlxoptions_cti_itch_v3_0.order_date.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Clearing Flags: Same side clearing flags (2 bytes). Only Bit 0 is defined; numbered, as in the
-- other 2 byte flag fields of this message, with bit 15 the least significant bit.

nasdaq_phlxoptions_cti_itch_v3_0.clearing_flags = {}

-- Size: Clearing Flags
nasdaq_phlxoptions_cti_itch_v3_0.clearing_flags.size = 2

-- Parse: Clearing Flags
nasdaq_phlxoptions_cti_itch_v3_0.clearing_flags.parse = TvbRange.uint

-- Display: Clearing Flags
nasdaq_phlxoptions_cti_itch_v3_0.clearing_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Priority Market Maker flag set?
  if bit.band(value, 0x8000) ~= 0 then
    flags[#flags + 1] = "Priority Market Maker"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Clearing Flags
nasdaq_phlxoptions_cti_itch_v3_0.clearing_flags.bits = function(range, value, packet, parent)

  -- Reserved Clearing Flags: 15 Bit
  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.reserved_clearing_flags, range, value)

  -- Priority Market Maker: 1 Bit
  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.priority_market_maker, range, value)
end

-- Dissect: Clearing Flags
nasdaq_phlxoptions_cti_itch_v3_0.clearing_flags.dissect = function(buffer, offset, packet, parent)
  local size = nasdaq_phlxoptions_cti_itch_v3_0.clearing_flags.size
  local range = buffer(offset, size)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.clearing_flags.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.clearing_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.clearing_flags, range, display)

  if show.structs then
    nasdaq_phlxoptions_cti_itch_v3_0.clearing_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Trade Flags: Trade message symbol flags (2 bytes); bit 15 is the least significant bit. When
-- available, only one of Bits 3, 4 and 5 will be set to 1 for an option.

nasdaq_phlxoptions_cti_itch_v3_0.trade_flags = {}

-- Size: Trade Flags
nasdaq_phlxoptions_cti_itch_v3_0.trade_flags.size = 2

-- Parse: Trade Flags
nasdaq_phlxoptions_cti_itch_v3_0.trade_flags.parse = TvbRange.uint

-- Display: Trade Flags
nasdaq_phlxoptions_cti_itch_v3_0.trade_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Quarterly Expiration flag set?
  if bit.band(value, 0x0400) ~= 0 then
    flags[#flags + 1] = "Quarterly Expiration"
  end
  -- Is Monthly Expiration flag set?
  if bit.band(value, 0x0800) ~= 0 then
    flags[#flags + 1] = "Monthly Expiration"
  end
  -- Is Weekly Expiration flag set?
  if bit.band(value, 0x1000) ~= 0 then
    flags[#flags + 1] = "Weekly Expiration"
  end
  -- Is Single Listed flag set?
  if bit.band(value, 0x2000) ~= 0 then
    flags[#flags + 1] = "Single Listed"
  end
  -- Is Make Take Program flag set?
  if bit.band(value, 0x4000) ~= 0 then
    flags[#flags + 1] = "Make Take Program"
  end
  -- Is Penny Pilot flag set?
  if bit.band(value, 0x8000) ~= 0 then
    flags[#flags + 1] = "Penny Pilot"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Trade Flags
nasdaq_phlxoptions_cti_itch_v3_0.trade_flags.bits = function(range, value, packet, parent)

  -- Reserved Trade Flags: 10 Bit
  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.reserved_trade_flags, range, value)

  -- Quarterly Expiration: 1 Bit
  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.quarterly_expiration, range, value)

  -- Monthly Expiration: 1 Bit
  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.monthly_expiration, range, value)

  -- Weekly Expiration: 1 Bit
  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.weekly_expiration, range, value)

  -- Single Listed: 1 Bit
  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.single_listed, range, value)

  -- Make Take Program: 1 Bit
  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.make_take_program, range, value)

  -- Penny Pilot: 1 Bit
  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.penny_pilot, range, value)
end

-- Dissect: Trade Flags
nasdaq_phlxoptions_cti_itch_v3_0.trade_flags.dissect = function(buffer, offset, packet, parent)
  local size = nasdaq_phlxoptions_cti_itch_v3_0.trade_flags.size
  local range = buffer(offset, size)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.trade_flags.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.trade_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.trade_flags, range, display)

  if show.structs then
    nasdaq_phlxoptions_cti_itch_v3_0.trade_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Trade Message: Clearing trades and trade corrections, with contra side clearing information
-- (trade cancels too when a firm and connection block is configured for extended cancels,
-- Transaction Type Z). 337 bytes. Contra side clearing fields carry a Contra prefix.

nasdaq_phlxoptions_cti_itch_v3_0.trade_message = {}

-- Size: Trade Message
nasdaq_phlxoptions_cti_itch_v3_0.trade_message.size =
  nasdaq_phlxoptions_cti_itch_v3_0.seconds.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.nanoseconds.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.version.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.send_type.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.option_id.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.underlying_symbol.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.security_symbol.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.expiration.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.strike_price.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.option_kind.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.trade_flags.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.reserved_4.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.transaction_type.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.liquidity.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.trade_id.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.correction_number.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.cross_id.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.match_id.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.auction_id.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.auction_type.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.ref_trade_id.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.ref_correction_number.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.ref_match_id.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.execution_type.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.execution_market.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.trade_side.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.trade_price.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.trade_contracts.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.side_changed.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.strategy_id.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.strategy_leg.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.reserved_8.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.occ_clearing_number.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.give_up_occ_clearing_number.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.exchange_clearing_number.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.exchange_house.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.exchange_suffix.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.capacity.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.multi_account.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.broker.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.second_broker.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.origin_market.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.account.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.nscc.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.mpid.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.clearing_flags.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.executing_broker.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.reserved_6.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.contra_occ_clearing_number.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.contra_give_up_occ_clearing_number.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.contra_exchange_clearing_number.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.contra_exchange_house.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.contra_capacity.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.contra_broker.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.contra_second_broker.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.contra_nscc.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.contra_mpid.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.second_reserved_8.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.firm.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.order_date.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.order_id.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.quote_id.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.sqf_sweep_id.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.open_close_indicator.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.customer_strategy_leg.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.short_sell.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.principal_agent.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.supplementary_id.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.order_indicators.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.origin_type.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.order_size.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.order_price.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.tif.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.third_reserved_8.size

-- Display: Trade Message
nasdaq_phlxoptions_cti_itch_v3_0.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
nasdaq_phlxoptions_cti_itch_v3_0.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_cti_itch_v3_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_cti_itch_v3_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Version: Integer
  index, version = nasdaq_phlxoptions_cti_itch_v3_0.version.dissect(buffer, index, packet, parent)

  -- Send Type: Alpha
  index, send_type = nasdaq_phlxoptions_cti_itch_v3_0.send_type.dissect(buffer, index, packet, parent)

  -- Option Id: Integer
  index, option_id = nasdaq_phlxoptions_cti_itch_v3_0.option_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alpha
  index, underlying_symbol = nasdaq_phlxoptions_cti_itch_v3_0.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = nasdaq_phlxoptions_cti_itch_v3_0.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration: Struct of 3 fields
  index, expiration = nasdaq_phlxoptions_cti_itch_v3_0.expiration.dissect(buffer, index, packet, parent)

  -- Strike Price: Integer
  index, strike_price = nasdaq_phlxoptions_cti_itch_v3_0.strike_price.dissect(buffer, index, packet, parent)

  -- Option Kind: Alpha
  index, option_kind = nasdaq_phlxoptions_cti_itch_v3_0.option_kind.dissect(buffer, index, packet, parent)

  -- Trade Flags: Struct of 7 fields
  index, trade_flags = nasdaq_phlxoptions_cti_itch_v3_0.trade_flags.dissect(buffer, index, packet, parent)

  -- Reserved 4: Alpha
  if show.padding then
    index, reserved_4 = nasdaq_phlxoptions_cti_itch_v3_0.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_cti_itch_v3_0.reserved_4.size
  end

  -- Transaction Type: Alpha
  index, transaction_type = nasdaq_phlxoptions_cti_itch_v3_0.transaction_type.dissect(buffer, index, packet, parent)

  -- Liquidity: Integer
  index, liquidity = nasdaq_phlxoptions_cti_itch_v3_0.liquidity.dissect(buffer, index, packet, parent)

  -- Trade Id: Integer
  index, trade_id = nasdaq_phlxoptions_cti_itch_v3_0.trade_id.dissect(buffer, index, packet, parent)

  -- Correction Number: Integer
  index, correction_number = nasdaq_phlxoptions_cti_itch_v3_0.correction_number.dissect(buffer, index, packet, parent)

  -- Cross Id: Integer
  index, cross_id = nasdaq_phlxoptions_cti_itch_v3_0.cross_id.dissect(buffer, index, packet, parent)

  -- Match Id: Integer
  index, match_id = nasdaq_phlxoptions_cti_itch_v3_0.match_id.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_cti_itch_v3_0.auction_id.dissect(buffer, index, packet, parent)

  -- Auction Type: Alpha
  index, auction_type = nasdaq_phlxoptions_cti_itch_v3_0.auction_type.dissect(buffer, index, packet, parent)

  -- Ref Trade Id: Integer
  index, ref_trade_id = nasdaq_phlxoptions_cti_itch_v3_0.ref_trade_id.dissect(buffer, index, packet, parent)

  -- Ref Correction Number: Integer
  index, ref_correction_number = nasdaq_phlxoptions_cti_itch_v3_0.ref_correction_number.dissect(buffer, index, packet, parent)

  -- Ref Match Id: Integer
  index, ref_match_id = nasdaq_phlxoptions_cti_itch_v3_0.ref_match_id.dissect(buffer, index, packet, parent)

  -- Execution Type: Alpha
  index, execution_type = nasdaq_phlxoptions_cti_itch_v3_0.execution_type.dissect(buffer, index, packet, parent)

  -- Execution Market: Alpha
  index, execution_market = nasdaq_phlxoptions_cti_itch_v3_0.execution_market.dissect(buffer, index, packet, parent)

  -- Trade Side: Alpha
  index, trade_side = nasdaq_phlxoptions_cti_itch_v3_0.trade_side.dissect(buffer, index, packet, parent)

  -- Trade Price: Long Integer
  index, trade_price = nasdaq_phlxoptions_cti_itch_v3_0.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Contracts: Integer
  index, trade_contracts = nasdaq_phlxoptions_cti_itch_v3_0.trade_contracts.dissect(buffer, index, packet, parent)

  -- Side Changed: Alpha
  index, side_changed = nasdaq_phlxoptions_cti_itch_v3_0.side_changed.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_cti_itch_v3_0.strategy_id.dissect(buffer, index, packet, parent)

  -- Strategy Leg: Integer
  index, strategy_leg = nasdaq_phlxoptions_cti_itch_v3_0.strategy_leg.dissect(buffer, index, packet, parent)

  -- Reserved 8: Alpha
  if show.padding then
    index, reserved_8 = nasdaq_phlxoptions_cti_itch_v3_0.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_cti_itch_v3_0.reserved_8.size
  end

  -- Occ Clearing Number: Integer
  index, occ_clearing_number = nasdaq_phlxoptions_cti_itch_v3_0.occ_clearing_number.dissect(buffer, index, packet, parent)

  -- Give Up Occ Clearing Number: Integer
  index, give_up_occ_clearing_number = nasdaq_phlxoptions_cti_itch_v3_0.give_up_occ_clearing_number.dissect(buffer, index, packet, parent)

  -- Exchange Clearing Number: Integer
  index, exchange_clearing_number = nasdaq_phlxoptions_cti_itch_v3_0.exchange_clearing_number.dissect(buffer, index, packet, parent)

  -- Exchange House: Integer
  index, exchange_house = nasdaq_phlxoptions_cti_itch_v3_0.exchange_house.dissect(buffer, index, packet, parent)

  -- Exchange Suffix: Alpha
  index, exchange_suffix = nasdaq_phlxoptions_cti_itch_v3_0.exchange_suffix.dissect(buffer, index, packet, parent)

  -- Capacity: Alpha
  index, capacity = nasdaq_phlxoptions_cti_itch_v3_0.capacity.dissect(buffer, index, packet, parent)

  -- Multi Account: Alphanumeric
  index, multi_account = nasdaq_phlxoptions_cti_itch_v3_0.multi_account.dissect(buffer, index, packet, parent)

  -- Broker: Alpha
  index, broker = nasdaq_phlxoptions_cti_itch_v3_0.broker.dissect(buffer, index, packet, parent)

  -- Second Broker: Integer
  index, second_broker = nasdaq_phlxoptions_cti_itch_v3_0.second_broker.dissect(buffer, index, packet, parent)

  -- Origin Market: Alpha
  index, origin_market = nasdaq_phlxoptions_cti_itch_v3_0.origin_market.dissect(buffer, index, packet, parent)

  -- Account: Alphanumeric
  index, account = nasdaq_phlxoptions_cti_itch_v3_0.account.dissect(buffer, index, packet, parent)

  -- Nscc: Integer
  index, nscc = nasdaq_phlxoptions_cti_itch_v3_0.nscc.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = nasdaq_phlxoptions_cti_itch_v3_0.mpid.dissect(buffer, index, packet, parent)

  -- Clearing Flags: Struct of 2 fields
  index, clearing_flags = nasdaq_phlxoptions_cti_itch_v3_0.clearing_flags.dissect(buffer, index, packet, parent)

  -- Executing Broker: Alpha
  index, executing_broker = nasdaq_phlxoptions_cti_itch_v3_0.executing_broker.dissect(buffer, index, packet, parent)

  -- Reserved 6: Alpha
  if show.padding then
    index, reserved_6 = nasdaq_phlxoptions_cti_itch_v3_0.reserved_6.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_cti_itch_v3_0.reserved_6.size
  end

  -- Contra Occ Clearing Number: Integer
  index, contra_occ_clearing_number = nasdaq_phlxoptions_cti_itch_v3_0.contra_occ_clearing_number.dissect(buffer, index, packet, parent)

  -- Contra Give Up Occ Clearing Number: Integer
  index, contra_give_up_occ_clearing_number = nasdaq_phlxoptions_cti_itch_v3_0.contra_give_up_occ_clearing_number.dissect(buffer, index, packet, parent)

  -- Contra Exchange Clearing Number: Integer
  index, contra_exchange_clearing_number = nasdaq_phlxoptions_cti_itch_v3_0.contra_exchange_clearing_number.dissect(buffer, index, packet, parent)

  -- Contra Exchange House: Integer
  index, contra_exchange_house = nasdaq_phlxoptions_cti_itch_v3_0.contra_exchange_house.dissect(buffer, index, packet, parent)

  -- Contra Capacity: Alpha
  index, contra_capacity = nasdaq_phlxoptions_cti_itch_v3_0.contra_capacity.dissect(buffer, index, packet, parent)

  -- Contra Broker: Integer
  index, contra_broker = nasdaq_phlxoptions_cti_itch_v3_0.contra_broker.dissect(buffer, index, packet, parent)

  -- Contra Second Broker: Integer
  index, contra_second_broker = nasdaq_phlxoptions_cti_itch_v3_0.contra_second_broker.dissect(buffer, index, packet, parent)

  -- Contra Nscc: Integer
  index, contra_nscc = nasdaq_phlxoptions_cti_itch_v3_0.contra_nscc.dissect(buffer, index, packet, parent)

  -- Contra Mpid: Alphanumeric
  index, contra_mpid = nasdaq_phlxoptions_cti_itch_v3_0.contra_mpid.dissect(buffer, index, packet, parent)

  -- Second Reserved 8: Alpha
  if show.padding then
    index, second_reserved_8 = nasdaq_phlxoptions_cti_itch_v3_0.second_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_cti_itch_v3_0.second_reserved_8.size
  end

  -- Firm: Alphanumeric
  index, firm = nasdaq_phlxoptions_cti_itch_v3_0.firm.dissect(buffer, index, packet, parent)

  -- Order Date: Struct of 3 fields
  index, order_date = nasdaq_phlxoptions_cti_itch_v3_0.order_date.dissect(buffer, index, packet, parent)

  -- Order Id: Alphanumeric
  index, order_id = nasdaq_phlxoptions_cti_itch_v3_0.order_id.dissect(buffer, index, packet, parent)

  -- Quote Id: Integer
  index, quote_id = nasdaq_phlxoptions_cti_itch_v3_0.quote_id.dissect(buffer, index, packet, parent)

  -- Sqf Sweep Id: Integer
  index, sqf_sweep_id = nasdaq_phlxoptions_cti_itch_v3_0.sqf_sweep_id.dissect(buffer, index, packet, parent)

  -- Open Close Indicator: Alphanumeric
  index, open_close_indicator = nasdaq_phlxoptions_cti_itch_v3_0.open_close_indicator.dissect(buffer, index, packet, parent)

  -- Customer Strategy Leg: Alphanumeric
  index, customer_strategy_leg = nasdaq_phlxoptions_cti_itch_v3_0.customer_strategy_leg.dissect(buffer, index, packet, parent)

  -- Short Sell: Alpha
  index, short_sell = nasdaq_phlxoptions_cti_itch_v3_0.short_sell.dissect(buffer, index, packet, parent)

  -- Principal Agent: Alpha
  index, principal_agent = nasdaq_phlxoptions_cti_itch_v3_0.principal_agent.dissect(buffer, index, packet, parent)

  -- Supplementary Id: Alphanumeric
  index, supplementary_id = nasdaq_phlxoptions_cti_itch_v3_0.supplementary_id.dissect(buffer, index, packet, parent)

  -- Order Indicators: Struct of 6 fields
  index, order_indicators = nasdaq_phlxoptions_cti_itch_v3_0.order_indicators.dissect(buffer, index, packet, parent)

  -- Origin Type: Alphanumeric
  index, origin_type = nasdaq_phlxoptions_cti_itch_v3_0.origin_type.dissect(buffer, index, packet, parent)

  -- Order Size: Integer
  index, order_size = nasdaq_phlxoptions_cti_itch_v3_0.order_size.dissect(buffer, index, packet, parent)

  -- Order Price: Integer
  index, order_price = nasdaq_phlxoptions_cti_itch_v3_0.order_price.dissect(buffer, index, packet, parent)

  -- Tif: Alpha
  index, tif = nasdaq_phlxoptions_cti_itch_v3_0.tif.dissect(buffer, index, packet, parent)

  -- Third Reserved 8: Alpha
  if show.padding then
    index, third_reserved_8 = nasdaq_phlxoptions_cti_itch_v3_0.third_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_cti_itch_v3_0.third_reserved_8.size
  end

  return index
end

-- Dissect: Trade Message
nasdaq_phlxoptions_cti_itch_v3_0.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.trade_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_cti_itch_v3_0.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_cti_itch_v3_0.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_cti_itch_v3_0.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Trading Action Message: Indicates the current trading status of a strategy within the
-- exchange (PHLX, ISE and MRX only). A T (Trading Resumed) message is sent for all strategies
-- eligible for trading at the start of system hours.

nasdaq_phlxoptions_cti_itch_v3_0.complex_trading_action_message = {}

-- Size: Complex Trading Action Message
nasdaq_phlxoptions_cti_itch_v3_0.complex_trading_action_message.size =
  nasdaq_phlxoptions_cti_itch_v3_0.seconds.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.nanoseconds.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.version.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.strategy_id.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.current_trading_state.size

-- Display: Complex Trading Action Message
nasdaq_phlxoptions_cti_itch_v3_0.complex_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Trading Action Message
nasdaq_phlxoptions_cti_itch_v3_0.complex_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_cti_itch_v3_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_cti_itch_v3_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Version: Integer
  index, version = nasdaq_phlxoptions_cti_itch_v3_0.version.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_cti_itch_v3_0.strategy_id.dissect(buffer, index, packet, parent)

  -- Current Trading State: Alpha
  index, current_trading_state = nasdaq_phlxoptions_cti_itch_v3_0.current_trading_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Trading Action Message
nasdaq_phlxoptions_cti_itch_v3_0.complex_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.complex_trading_action_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_cti_itch_v3_0.complex_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_cti_itch_v3_0.complex_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_cti_itch_v3_0.complex_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Trading Action Message: Indicates the current trading status of an option within the
-- exchange. A T (Trading resumed) message is sent for all options eligible for trading at the start
-- of system hours; a security absent from the pre-opening spin should be treated as halted.

nasdaq_phlxoptions_cti_itch_v3_0.security_trading_action_message = {}

-- Size: Security Trading Action Message
nasdaq_phlxoptions_cti_itch_v3_0.security_trading_action_message.size =
  nasdaq_phlxoptions_cti_itch_v3_0.seconds.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.nanoseconds.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.version.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.option_id.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.security_symbol.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.expiration.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.strike_price.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.option_kind.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.current_trading_state.size

-- Display: Security Trading Action Message
nasdaq_phlxoptions_cti_itch_v3_0.security_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Trading Action Message
nasdaq_phlxoptions_cti_itch_v3_0.security_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_cti_itch_v3_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_cti_itch_v3_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Version: Integer
  index, version = nasdaq_phlxoptions_cti_itch_v3_0.version.dissect(buffer, index, packet, parent)

  -- Option Id: Integer
  index, option_id = nasdaq_phlxoptions_cti_itch_v3_0.option_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = nasdaq_phlxoptions_cti_itch_v3_0.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration: Struct of 3 fields
  index, expiration = nasdaq_phlxoptions_cti_itch_v3_0.expiration.dissect(buffer, index, packet, parent)

  -- Strike Price: Integer
  index, strike_price = nasdaq_phlxoptions_cti_itch_v3_0.strike_price.dissect(buffer, index, packet, parent)

  -- Option Kind: Alpha
  index, option_kind = nasdaq_phlxoptions_cti_itch_v3_0.option_kind.dissect(buffer, index, packet, parent)

  -- Current Trading State: Alpha
  index, current_trading_state = nasdaq_phlxoptions_cti_itch_v3_0.current_trading_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Trading Action Message
nasdaq_phlxoptions_cti_itch_v3_0.security_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.security_trading_action_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_cti_itch_v3_0.security_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_cti_itch_v3_0.security_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_cti_itch_v3_0.security_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Leg Expiration: Leg expiration date packed into 2 bytes: Bits 0-6 = Year (0-99), Bits 7-10 =
-- Month (1-12), Bits 11-15 = Day (1-31); bit 15 is the least significant bit

nasdaq_phlxoptions_cti_itch_v3_0.leg_expiration = {}

-- Size: Leg Expiration
nasdaq_phlxoptions_cti_itch_v3_0.leg_expiration.size = 2

-- Parse: Leg Expiration
nasdaq_phlxoptions_cti_itch_v3_0.leg_expiration.parse = TvbRange.uint

-- Display: Leg Expiration
nasdaq_phlxoptions_cti_itch_v3_0.leg_expiration.display = function(range, value, packet, parent)
  local flags = {}

  -- Leg Expiration Day: 5 Bits
  flags[#flags + 1] = "Leg Expiration Day: "..bit.rshift(bit.band(value, 0x001F), 0)
  -- Leg Expiration Month: 4 Bits
  flags[#flags + 1] = "Leg Expiration Month: "..bit.rshift(bit.band(value, 0x01E0), 5)
  -- Leg Expiration Year: 7 Bits
  flags[#flags + 1] = "Leg Expiration Year: "..bit.rshift(bit.band(value, 0xFE00), 9)

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Leg Expiration
nasdaq_phlxoptions_cti_itch_v3_0.leg_expiration.bits = function(range, value, packet, parent)

  -- Leg Expiration Day: 5 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.leg_expiration_day, range, value)

  -- Leg Expiration Month: 4 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.leg_expiration_month, range, value)

  -- Leg Expiration Year: 7 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.leg_expiration_year, range, value)
end

-- Dissect: Leg Expiration
nasdaq_phlxoptions_cti_itch_v3_0.leg_expiration.dissect = function(buffer, offset, packet, parent)
  local size = nasdaq_phlxoptions_cti_itch_v3_0.leg_expiration.size
  local range = buffer(offset, size)
  local value = nasdaq_phlxoptions_cti_itch_v3_0.leg_expiration.parse(range)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.leg_expiration.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.leg_expiration, range, display)

  if show.structs then
    nasdaq_phlxoptions_cti_itch_v3_0.leg_expiration.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Strategy Legs: Leg information of the Complex Order Strategy message, 32 bytes per leg at offset
-- 32n + 45

nasdaq_phlxoptions_cti_itch_v3_0.strategy_legs = {}

-- Size: Strategy Legs
nasdaq_phlxoptions_cti_itch_v3_0.strategy_legs.size =
  nasdaq_phlxoptions_cti_itch_v3_0.leg_option_id.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.leg_security_symbol.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.leg_expiration.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.leg_strike_price.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.leg_option_kind.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.leg_side.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.leg_ratio.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.reserved_8.size

-- Display: Strategy Legs
nasdaq_phlxoptions_cti_itch_v3_0.strategy_legs.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Strategy Legs
nasdaq_phlxoptions_cti_itch_v3_0.strategy_legs.fields = function(buffer, offset, packet, parent, strategy_legs_index)
  local index = offset

  -- Implicit Strategy Legs Index
  if strategy_legs_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.strategy_legs_index, strategy_legs_index)
    tree.set_generated(iteration)
  end

  -- Leg Option Id: Integer
  index, leg_option_id = nasdaq_phlxoptions_cti_itch_v3_0.leg_option_id.dissect(buffer, index, packet, parent)

  -- Leg Security Symbol: Alphanumeric
  index, leg_security_symbol = nasdaq_phlxoptions_cti_itch_v3_0.leg_security_symbol.dissect(buffer, index, packet, parent)

  -- Leg Expiration: Struct of 3 fields
  index, leg_expiration = nasdaq_phlxoptions_cti_itch_v3_0.leg_expiration.dissect(buffer, index, packet, parent)

  -- Leg Strike Price: Integer
  index, leg_strike_price = nasdaq_phlxoptions_cti_itch_v3_0.leg_strike_price.dissect(buffer, index, packet, parent)

  -- Leg Option Kind: Alpha
  index, leg_option_kind = nasdaq_phlxoptions_cti_itch_v3_0.leg_option_kind.dissect(buffer, index, packet, parent)

  -- Leg Side: Alpha
  index, leg_side = nasdaq_phlxoptions_cti_itch_v3_0.leg_side.dissect(buffer, index, packet, parent)

  -- Leg Ratio: Integer
  index, leg_ratio = nasdaq_phlxoptions_cti_itch_v3_0.leg_ratio.dissect(buffer, index, packet, parent)

  -- Reserved 8: Alpha
  if show.padding then
    index, reserved_8 = nasdaq_phlxoptions_cti_itch_v3_0.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_cti_itch_v3_0.reserved_8.size
  end

  return index
end

-- Dissect: Strategy Legs
nasdaq_phlxoptions_cti_itch_v3_0.strategy_legs.dissect = function(buffer, offset, packet, parent, strategy_legs_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.strategy_legs, buffer(offset, 0))
    local index = nasdaq_phlxoptions_cti_itch_v3_0.strategy_legs.fields(buffer, offset, packet, parent, strategy_legs_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_cti_itch_v3_0.strategy_legs.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_cti_itch_v3_0.strategy_legs.fields(buffer, offset, packet, parent, strategy_legs_index)
  end
end

-- ***********************************************************************
-- Complex Order Strategy Message: The strategy associated to a complex order (PHLX, ISE and MRX
-- only). The Strategy ID assigned for a new complex strategy is unique for a particular complex
-- instrument for a trading session, however Strategy IDs are independent of session Option IDs and
-- uniqueness across complex and simple options is not guaranteed.

nasdaq_phlxoptions_cti_itch_v3_0.complex_order_strategy_message = {}

-- Calculate size of: Complex Order Strategy Message
nasdaq_phlxoptions_cti_itch_v3_0.complex_order_strategy_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_phlxoptions_cti_itch_v3_0.seconds.size

  index = index + nasdaq_phlxoptions_cti_itch_v3_0.nanoseconds.size

  index = index + nasdaq_phlxoptions_cti_itch_v3_0.version.size

  index = index + nasdaq_phlxoptions_cti_itch_v3_0.strategy_id.size

  index = index + nasdaq_phlxoptions_cti_itch_v3_0.underlying_symbol.size

  index = index + nasdaq_phlxoptions_cti_itch_v3_0.action.size

  index = index + nasdaq_phlxoptions_cti_itch_v3_0.reserved_16.size

  index = index + nasdaq_phlxoptions_cti_itch_v3_0.number_of_legs.size

  -- Calculate field size from count
  local strategy_legs_count = buffer(offset + index - 1, 1):uint()
  index = index + strategy_legs_count * 32

  return index
end

-- Display: Complex Order Strategy Message
nasdaq_phlxoptions_cti_itch_v3_0.complex_order_strategy_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Order Strategy Message
nasdaq_phlxoptions_cti_itch_v3_0.complex_order_strategy_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_cti_itch_v3_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_cti_itch_v3_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Version: Integer
  index, version = nasdaq_phlxoptions_cti_itch_v3_0.version.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_phlxoptions_cti_itch_v3_0.strategy_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alpha
  index, underlying_symbol = nasdaq_phlxoptions_cti_itch_v3_0.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Action: Alpha
  index, action = nasdaq_phlxoptions_cti_itch_v3_0.action.dissect(buffer, index, packet, parent)

  -- Reserved 16: Alpha
  if show.padding then
    index, reserved_16 = nasdaq_phlxoptions_cti_itch_v3_0.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_cti_itch_v3_0.reserved_16.size
  end

  -- Number Of Legs: Integer
  index, number_of_legs = nasdaq_phlxoptions_cti_itch_v3_0.number_of_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Strategy Legs
  for strategy_legs_index = 1, number_of_legs do
    index, strategy_legs = nasdaq_phlxoptions_cti_itch_v3_0.strategy_legs.dissect(buffer, index, packet, parent, strategy_legs_index)
  end

  return index
end

-- Dissect: Complex Order Strategy Message
nasdaq_phlxoptions_cti_itch_v3_0.complex_order_strategy_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.complex_order_strategy_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_cti_itch_v3_0.complex_order_strategy_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_cti_itch_v3_0.complex_order_strategy_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_cti_itch_v3_0.complex_order_strategy_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Options Directory Message: At the start of each trading day, the exchange disseminates directory
-- messages for all symbols trading on a given ring. Sent once per symbol, typically before the
-- Start of System Hours System Event; intra-day updates are sent as they occur.

nasdaq_phlxoptions_cti_itch_v3_0.options_directory_message = {}

-- Size: Options Directory Message
nasdaq_phlxoptions_cti_itch_v3_0.options_directory_message.size =
  nasdaq_phlxoptions_cti_itch_v3_0.seconds.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.nanoseconds.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.version.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.option_id.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.security_symbol.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.expiration.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.strike_price.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.option_kind.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.underlying_symbol.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.option_closing_type.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.tradable.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.mpv.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.closing_only.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.contract_size.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.reserved_16.size

-- Display: Options Directory Message
nasdaq_phlxoptions_cti_itch_v3_0.options_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Options Directory Message
nasdaq_phlxoptions_cti_itch_v3_0.options_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_cti_itch_v3_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_cti_itch_v3_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Version: Integer
  index, version = nasdaq_phlxoptions_cti_itch_v3_0.version.dissect(buffer, index, packet, parent)

  -- Option Id: Integer
  index, option_id = nasdaq_phlxoptions_cti_itch_v3_0.option_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = nasdaq_phlxoptions_cti_itch_v3_0.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration: Struct of 3 fields
  index, expiration = nasdaq_phlxoptions_cti_itch_v3_0.expiration.dissect(buffer, index, packet, parent)

  -- Strike Price: Integer
  index, strike_price = nasdaq_phlxoptions_cti_itch_v3_0.strike_price.dissect(buffer, index, packet, parent)

  -- Option Kind: Alpha
  index, option_kind = nasdaq_phlxoptions_cti_itch_v3_0.option_kind.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alpha
  index, underlying_symbol = nasdaq_phlxoptions_cti_itch_v3_0.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Option Closing Type: Alpha
  index, option_closing_type = nasdaq_phlxoptions_cti_itch_v3_0.option_closing_type.dissect(buffer, index, packet, parent)

  -- Tradable: Alpha
  index, tradable = nasdaq_phlxoptions_cti_itch_v3_0.tradable.dissect(buffer, index, packet, parent)

  -- Mpv: Alpha
  index, mpv = nasdaq_phlxoptions_cti_itch_v3_0.mpv.dissect(buffer, index, packet, parent)

  -- Closing Only: Alpha
  index, closing_only = nasdaq_phlxoptions_cti_itch_v3_0.closing_only.dissect(buffer, index, packet, parent)

  -- Contract Size: Integer
  index, contract_size = nasdaq_phlxoptions_cti_itch_v3_0.contract_size.dissect(buffer, index, packet, parent)

  -- Reserved 16: Alpha
  if show.padding then
    index, reserved_16 = nasdaq_phlxoptions_cti_itch_v3_0.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_cti_itch_v3_0.reserved_16.size
  end

  return index
end

-- Dissect: Options Directory Message
nasdaq_phlxoptions_cti_itch_v3_0.options_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.options_directory_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_cti_itch_v3_0.options_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_cti_itch_v3_0.options_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_cti_itch_v3_0.options_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: The system event message is used to signal a ring wide event.

nasdaq_phlxoptions_cti_itch_v3_0.system_event_message = {}

-- Size: System Event Message
nasdaq_phlxoptions_cti_itch_v3_0.system_event_message.size =
  nasdaq_phlxoptions_cti_itch_v3_0.seconds.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.nanoseconds.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.version.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.event_code.size

-- Display: System Event Message
nasdaq_phlxoptions_cti_itch_v3_0.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_phlxoptions_cti_itch_v3_0.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_phlxoptions_cti_itch_v3_0.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_phlxoptions_cti_itch_v3_0.nanoseconds.dissect(buffer, index, packet, parent)

  -- Version: Integer
  index, version = nasdaq_phlxoptions_cti_itch_v3_0.version.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = nasdaq_phlxoptions_cti_itch_v3_0.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_phlxoptions_cti_itch_v3_0.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_cti_itch_v3_0.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_cti_itch_v3_0.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_cti_itch_v3_0.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Message: The sequenced (server to client) message carried by the packet, opaque bytes
-- unless an application source dispatches it

nasdaq_phlxoptions_cti_itch_v3_0.sequenced_message = {}

-- Dispatch: Sequenced Message
nasdaq_phlxoptions_cti_itch_v3_0.sequenced_message.dispatch = {
  ["S"] = nasdaq_phlxoptions_cti_itch_v3_0.system_event_message.dissect,
  ["D"] = nasdaq_phlxoptions_cti_itch_v3_0.options_directory_message.dissect,
  ["R"] = nasdaq_phlxoptions_cti_itch_v3_0.complex_order_strategy_message.dissect,
  ["H"] = nasdaq_phlxoptions_cti_itch_v3_0.security_trading_action_message.dissect,
  ["I"] = nasdaq_phlxoptions_cti_itch_v3_0.complex_trading_action_message.dissect,
  ["T"] = nasdaq_phlxoptions_cti_itch_v3_0.trade_message.dissect,
  ["V"] = nasdaq_phlxoptions_cti_itch_v3_0.cancel_trade_message.dissect,
}

-- Dissect: Sequenced Message
nasdaq_phlxoptions_cti_itch_v3_0.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = nasdaq_phlxoptions_cti_itch_v3_0.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol

nasdaq_phlxoptions_cti_itch_v3_0.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
nasdaq_phlxoptions_cti_itch_v3_0.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Sequenced Data Packet
nasdaq_phlxoptions_cti_itch_v3_0.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
nasdaq_phlxoptions_cti_itch_v3_0.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Implicit Sequenced Data Packet Sequence Number
  local flow = nasdaq_phlxoptions_cti_itch_v3_0.conversation.current
  if flow ~= nil then
    local memo = flow.sequence.frames[packet.number]
    if not packet.visited then
      if flow.sequence.next == nil then
        flow.sequence.next = tonumber(nasdaq_phlxoptions_cti_itch_v3_0.accepted_sequence_number.current)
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
          local sequence = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    else
      if memo ~= nil and #memo > 0 then
        if nasdaq_phlxoptions_cti_itch_v3_0.stream_frame ~= packet.number or nasdaq_phlxoptions_cti_itch_v3_0.stream_occurrence >= #memo then
          nasdaq_phlxoptions_cti_itch_v3_0.stream_frame = packet.number
          nasdaq_phlxoptions_cti_itch_v3_0.stream_occurrence = 0
        end
        nasdaq_phlxoptions_cti_itch_v3_0.stream_occurrence = nasdaq_phlxoptions_cti_itch_v3_0.stream_occurrence + 1
        local value = memo[nasdaq_phlxoptions_cti_itch_v3_0.stream_occurrence]
        if show.sequences and value ~= nil then
          local sequence = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    end
  end

  -- Sequenced Message Type: 1 Byte Ascii String Enum with 7 values
  index, sequenced_message_type = nasdaq_phlxoptions_cti_itch_v3_0.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 7 branches
  index = nasdaq_phlxoptions_cti_itch_v3_0.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
nasdaq_phlxoptions_cti_itch_v3_0.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = nasdaq_phlxoptions_cti_itch_v3_0.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.sequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_phlxoptions_cti_itch_v3_0.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = nasdaq_phlxoptions_cti_itch_v3_0.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_phlxoptions_cti_itch_v3_0.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Rejected Packet: The SoupBinTCP server sends this packet in response to an invalid Login
-- Request Packet from the client

nasdaq_phlxoptions_cti_itch_v3_0.login_rejected_packet = {}

-- Size: Login Rejected Packet
nasdaq_phlxoptions_cti_itch_v3_0.login_rejected_packet.size =
  nasdaq_phlxoptions_cti_itch_v3_0.reject_reason_code.size

-- Display: Login Rejected Packet
nasdaq_phlxoptions_cti_itch_v3_0.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
nasdaq_phlxoptions_cti_itch_v3_0.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String Enum with 2 values
  index, reject_reason_code = nasdaq_phlxoptions_cti_itch_v3_0.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
nasdaq_phlxoptions_cti_itch_v3_0.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.login_rejected_packet, buffer(offset, 0))
    local index = nasdaq_phlxoptions_cti_itch_v3_0.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_cti_itch_v3_0.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_cti_itch_v3_0.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: The SoupBinTCP server sends a Login Accepted Packet in response to
-- receiving a valid Login Request from the client

nasdaq_phlxoptions_cti_itch_v3_0.login_accepted_packet = {}

-- Size: Login Accepted Packet
nasdaq_phlxoptions_cti_itch_v3_0.login_accepted_packet.size =
  nasdaq_phlxoptions_cti_itch_v3_0.accepted_session.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.accepted_sequence_number.size

-- Display: Login Accepted Packet
nasdaq_phlxoptions_cti_itch_v3_0.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
nasdaq_phlxoptions_cti_itch_v3_0.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = nasdaq_phlxoptions_cti_itch_v3_0.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = nasdaq_phlxoptions_cti_itch_v3_0.accepted_sequence_number.dissect(buffer, index, packet, parent)

  -- Store Accepted Sequence Number Value
  nasdaq_phlxoptions_cti_itch_v3_0.accepted_sequence_number.current = accepted_sequence_number

  if not packet.visited then
    nasdaq_phlxoptions_cti_itch_v3_0.conversation.current.accepted_sequence_number.last = accepted_sequence_number
  end

  return index
end

-- Dissect: Login Accepted Packet
nasdaq_phlxoptions_cti_itch_v3_0.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.login_accepted_packet, buffer(offset, 0))
    local index = nasdaq_phlxoptions_cti_itch_v3_0.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_cti_itch_v3_0.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_cti_itch_v3_0.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems

nasdaq_phlxoptions_cti_itch_v3_0.debug_packet = {}

-- Calculate size of: Debug Packet
nasdaq_phlxoptions_cti_itch_v3_0.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Debug Text
  local packet_length = buffer(offset + index - 3, 2):uint()
  index = index + packet_length - 1

  return index
end

-- Display: Debug Packet
nasdaq_phlxoptions_cti_itch_v3_0.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
nasdaq_phlxoptions_cti_itch_v3_0.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Debug Text
  local size_of_debug_text = packet_length - 1

  -- Debug Text: 0 Byte Ascii String
  index, debug_text = nasdaq_phlxoptions_cti_itch_v3_0.debug_text.dissect(buffer, index, packet, parent, size_of_debug_text)

  return index
end

-- Dissect: Debug Packet
nasdaq_phlxoptions_cti_itch_v3_0.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.debug_packet, buffer(offset, 0))
    local index = nasdaq_phlxoptions_cti_itch_v3_0.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_cti_itch_v3_0.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_cti_itch_v3_0.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

nasdaq_phlxoptions_cti_itch_v3_0.server_payload = {}

-- Dispatch: Server Payload
nasdaq_phlxoptions_cti_itch_v3_0.server_payload.dispatch = {
  ["+"] = nasdaq_phlxoptions_cti_itch_v3_0.debug_packet.dissect,
  ["A"] = nasdaq_phlxoptions_cti_itch_v3_0.login_accepted_packet.dissect,
  ["J"] = nasdaq_phlxoptions_cti_itch_v3_0.login_rejected_packet.dissect,
  ["S"] = nasdaq_phlxoptions_cti_itch_v3_0.sequenced_data_packet.dissect,
  ["H"] = nasdaq_phlxoptions_cti_itch_v3_0.server_heartbeat.dissect,
  ["Z"] = nasdaq_phlxoptions_cti_itch_v3_0.end_of_session.dissect,
}

-- Dissect: Server Payload
nasdaq_phlxoptions_cti_itch_v3_0.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = nasdaq_phlxoptions_cti_itch_v3_0.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Packet Header: Packet header of a packet sent by the server

nasdaq_phlxoptions_cti_itch_v3_0.server_packet_header = {}

-- Size: Server Packet Header
nasdaq_phlxoptions_cti_itch_v3_0.server_packet_header.size =
  nasdaq_phlxoptions_cti_itch_v3_0.packet_length.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.server_packet_type.size

-- Display: Server Packet Header
nasdaq_phlxoptions_cti_itch_v3_0.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
nasdaq_phlxoptions_cti_itch_v3_0.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nasdaq_phlxoptions_cti_itch_v3_0.packet_length.dissect(buffer, index, packet, parent)

  -- Server Packet Type: 1 Byte Ascii String Enum with 6 values
  index, server_packet_type = nasdaq_phlxoptions_cti_itch_v3_0.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
nasdaq_phlxoptions_cti_itch_v3_0.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.server_packet_header, buffer(offset, 0))
    local index = nasdaq_phlxoptions_cti_itch_v3_0.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_cti_itch_v3_0.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_cti_itch_v3_0.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the server

nasdaq_phlxoptions_cti_itch_v3_0.server_soup_bin_tcp_packet = {}

-- Display: Server Soup Bin Tcp Packet
nasdaq_phlxoptions_cti_itch_v3_0.server_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Soup Bin Tcp Packet
nasdaq_phlxoptions_cti_itch_v3_0.server_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset

  -- Server Packet Header: Struct of 2 fields
  index, server_packet_header = nasdaq_phlxoptions_cti_itch_v3_0.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 6 branches
  index = nasdaq_phlxoptions_cti_itch_v3_0.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  return index
end

-- Dissect: Server Soup Bin Tcp Packet
nasdaq_phlxoptions_cti_itch_v3_0.server_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset + size_of_server_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.server_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_phlxoptions_cti_itch_v3_0.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_phlxoptions_cti_itch_v3_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_soup_bin_tcp_packet)
    local display = nasdaq_phlxoptions_cti_itch_v3_0.server_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_phlxoptions_cti_itch_v3_0.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_phlxoptions_cti_itch_v3_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Soup Bin Tcp Packet
local server_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nasdaq_phlxoptions_cti_itch_v3_0.server_packet_header.size then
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

nasdaq_phlxoptions_cti_itch_v3_0.server_packet = {}

-- Verify required size of Tcp packet
nasdaq_phlxoptions_cti_itch_v3_0.server_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_phlxoptions_cti_itch_v3_0.server_packet_header.size
end

-- Dissect Server Packet
nasdaq_phlxoptions_cti_itch_v3_0.server_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nasdaq_phlxoptions_cti_itch_v3_0.conversation.data(packet)
  if not packet.visited then
    data.accepted_sequence_number.frames[packet.number] = data.accepted_sequence_number.last
  end
  nasdaq_phlxoptions_cti_itch_v3_0.accepted_sequence_number.current = data.accepted_sequence_number.frames[packet.number]
  nasdaq_phlxoptions_cti_itch_v3_0.conversation.current = data

  local index = 0

  -- Dependency for Server Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Server Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_soup_bin_tcp_packet = server_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nasdaq_phlxoptions_cti_itch_v3_0.experts.packet_length_too_small, "Server Soup Bin Tcp Packet of "..size_of_server_soup_bin_tcp_packet.." bytes ends inside its Server Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_soup_bin_tcp_packet):tvb()
      index = nasdaq_phlxoptions_cti_itch_v3_0.server_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_server_soup_bin_tcp_packet)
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

nasdaq_phlxoptions_cti_itch_v3_0.logout_request = {}

-- Display: Logout Request
nasdaq_phlxoptions_cti_itch_v3_0.logout_request.display = function(packet, parent, length)
  return "Logout Request"
end


-- Dissect: Logout Request
nasdaq_phlxoptions_cti_itch_v3_0.logout_request.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.logout_request.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Client Heartbeat: SoupBinTCP client sends a heartbeat to indicate the connection is alive;
-- carries no payload

nasdaq_phlxoptions_cti_itch_v3_0.client_heartbeat = {}

-- Display: Client Heartbeat
nasdaq_phlxoptions_cti_itch_v3_0.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
nasdaq_phlxoptions_cti_itch_v3_0.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_cti_itch_v3_0.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server

nasdaq_phlxoptions_cti_itch_v3_0.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
nasdaq_phlxoptions_cti_itch_v3_0.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Unsequenced Data Packet
nasdaq_phlxoptions_cti_itch_v3_0.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
nasdaq_phlxoptions_cti_itch_v3_0.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String
  index, unsequenced_message_type = nasdaq_phlxoptions_cti_itch_v3_0.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Unsequenced Message
  local size_of_unsequenced_message = packet_length - 2

  -- Unsequenced Message: 0 Byte
  index, unsequenced_message = nasdaq_phlxoptions_cti_itch_v3_0.unsequenced_message.dissect(buffer, index, packet, parent, size_of_unsequenced_message)

  return index
end

-- Dissect: Unsequenced Data Packet
nasdaq_phlxoptions_cti_itch_v3_0.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = nasdaq_phlxoptions_cti_itch_v3_0.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_phlxoptions_cti_itch_v3_0.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = nasdaq_phlxoptions_cti_itch_v3_0.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_phlxoptions_cti_itch_v3_0.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Request Packet: The SoupBinTCP client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server

nasdaq_phlxoptions_cti_itch_v3_0.login_request_packet = {}

-- Size: Login Request Packet
nasdaq_phlxoptions_cti_itch_v3_0.login_request_packet.size =
  nasdaq_phlxoptions_cti_itch_v3_0.username.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.password.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.requested_session.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.requested_sequence_number.size

-- Display: Login Request Packet
nasdaq_phlxoptions_cti_itch_v3_0.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
nasdaq_phlxoptions_cti_itch_v3_0.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = nasdaq_phlxoptions_cti_itch_v3_0.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = nasdaq_phlxoptions_cti_itch_v3_0.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = nasdaq_phlxoptions_cti_itch_v3_0.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = nasdaq_phlxoptions_cti_itch_v3_0.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
nasdaq_phlxoptions_cti_itch_v3_0.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.login_request_packet, buffer(offset, 0))
    local index = nasdaq_phlxoptions_cti_itch_v3_0.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_cti_itch_v3_0.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_cti_itch_v3_0.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

nasdaq_phlxoptions_cti_itch_v3_0.client_payload = {}

-- Dispatch: Client Payload
nasdaq_phlxoptions_cti_itch_v3_0.client_payload.dispatch = {
  ["+"] = nasdaq_phlxoptions_cti_itch_v3_0.debug_packet.dissect,
  ["L"] = nasdaq_phlxoptions_cti_itch_v3_0.login_request_packet.dissect,
  ["U"] = nasdaq_phlxoptions_cti_itch_v3_0.unsequenced_data_packet.dissect,
  ["R"] = nasdaq_phlxoptions_cti_itch_v3_0.client_heartbeat.dissect,
  ["O"] = nasdaq_phlxoptions_cti_itch_v3_0.logout_request.dissect,
}

-- Dissect: Client Payload
nasdaq_phlxoptions_cti_itch_v3_0.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = nasdaq_phlxoptions_cti_itch_v3_0.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Packet Header: Packet header of a packet sent by the client

nasdaq_phlxoptions_cti_itch_v3_0.client_packet_header = {}

-- Size: Client Packet Header
nasdaq_phlxoptions_cti_itch_v3_0.client_packet_header.size =
  nasdaq_phlxoptions_cti_itch_v3_0.packet_length.size + 
  nasdaq_phlxoptions_cti_itch_v3_0.client_packet_type.size

-- Display: Client Packet Header
nasdaq_phlxoptions_cti_itch_v3_0.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
nasdaq_phlxoptions_cti_itch_v3_0.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nasdaq_phlxoptions_cti_itch_v3_0.packet_length.dissect(buffer, index, packet, parent)

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = nasdaq_phlxoptions_cti_itch_v3_0.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
nasdaq_phlxoptions_cti_itch_v3_0.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.client_packet_header, buffer(offset, 0))
    local index = nasdaq_phlxoptions_cti_itch_v3_0.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_cti_itch_v3_0.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_cti_itch_v3_0.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the client

nasdaq_phlxoptions_cti_itch_v3_0.client_soup_bin_tcp_packet = {}

-- Display: Client Soup Bin Tcp Packet
nasdaq_phlxoptions_cti_itch_v3_0.client_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Soup Bin Tcp Packet
nasdaq_phlxoptions_cti_itch_v3_0.client_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset

  -- Client Packet Header: Struct of 2 fields
  index, client_packet_header = nasdaq_phlxoptions_cti_itch_v3_0.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 5 branches
  index = nasdaq_phlxoptions_cti_itch_v3_0.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  return index
end

-- Dissect: Client Soup Bin Tcp Packet
nasdaq_phlxoptions_cti_itch_v3_0.client_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset + size_of_client_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.fields.client_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_phlxoptions_cti_itch_v3_0.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_phlxoptions_cti_itch_v3_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_soup_bin_tcp_packet)
    local display = nasdaq_phlxoptions_cti_itch_v3_0.client_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_phlxoptions_cti_itch_v3_0.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_phlxoptions_cti_itch_v3_0.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_phlxoptions_cti_itch_v3_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Soup Bin Tcp Packet
local client_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nasdaq_phlxoptions_cti_itch_v3_0.client_packet_header.size then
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

nasdaq_phlxoptions_cti_itch_v3_0.client_packet = {}

-- Verify required size of Tcp packet
nasdaq_phlxoptions_cti_itch_v3_0.client_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_phlxoptions_cti_itch_v3_0.client_packet_header.size
end

-- Dissect Client Packet
nasdaq_phlxoptions_cti_itch_v3_0.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Client Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_soup_bin_tcp_packet = client_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nasdaq_phlxoptions_cti_itch_v3_0.experts.packet_length_too_small, "Client Soup Bin Tcp Packet of "..size_of_client_soup_bin_tcp_packet.." bytes ends inside its Client Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_soup_bin_tcp_packet):tvb()
      index = nasdaq_phlxoptions_cti_itch_v3_0.client_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_client_soup_bin_tcp_packet)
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
function omi_nasdaq_phlxoptions_cti_itch_v3_0.init()
  nasdaq_phlxoptions_cti_itch_v3_0.accepted_sequence_number.current = nil
  nasdaq_phlxoptions_cti_itch_v3_0.conversation.current = nil
  nasdaq_phlxoptions_cti_itch_v3_0.conversation.flows = {}
end

-- Connection roles for Nasdaq PhlxOptions Cti Itch 3.0: Client is the initiator, Server is the acceptor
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
nasdaq_phlxoptions_cti_itch_v3_0.role = function(packet, buffer)
  if omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.acceptor_port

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
    if buffer ~= nil and not nasdaq_phlxoptions_cti_itch_v3_0.client_packet.fingerprint(buffer) and nasdaq_phlxoptions_cti_itch_v3_0.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_nasdaq_phlxoptions_cti_itch_v3_0.prefs.swap_sides then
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
nasdaq_phlxoptions_cti_itch_v3_0.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Nasdaq PhlxOptions Cti Itch 3.0
function omi_nasdaq_phlxoptions_cti_itch_v3_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_phlxoptions_cti_itch_v3_0.name

  local role = nasdaq_phlxoptions_cti_itch_v3_0.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0, buffer(), omi_nasdaq_phlxoptions_cti_itch_v3_0.description, "("..buffer:len().." Bytes)")
    return nasdaq_phlxoptions_cti_itch_v3_0.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_phlxoptions_cti_itch_v3_0, buffer(), omi_nasdaq_phlxoptions_cti_itch_v3_0.description, "("..buffer:len().." Bytes)")
  return nasdaq_phlxoptions_cti_itch_v3_0.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
nasdaq_phlxoptions_cti_itch_v3_0.client_packet.fingerprint = function(buffer)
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
nasdaq_phlxoptions_cti_itch_v3_0.server_packet.fingerprint = function(buffer)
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

-- Dissector Heuristic for Nasdaq PhlxOptions Cti Itch 3.0 (Tcp)
local function omi_nasdaq_phlxoptions_cti_itch_v3_0_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_phlxoptions_cti_itch_v3_0.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not nasdaq_phlxoptions_cti_itch_v3_0.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_phlxoptions_cti_itch_v3_0
  omi_nasdaq_phlxoptions_cti_itch_v3_0.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq PhlxOptions Cti Itch 3.0 (Tcp)
local function omi_nasdaq_phlxoptions_cti_itch_v3_0_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_phlxoptions_cti_itch_v3_0.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not nasdaq_phlxoptions_cti_itch_v3_0.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_phlxoptions_cti_itch_v3_0
  omi_nasdaq_phlxoptions_cti_itch_v3_0.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq PhlxOptions Cti Itch 3.0 (Tcp): apply the heuristic of the sender's connection role
local function omi_nasdaq_phlxoptions_cti_itch_v3_0_tcp_heuristic(buffer, packet, parent)
  local role = nasdaq_phlxoptions_cti_itch_v3_0.role(packet)
  local initiator = omi_nasdaq_phlxoptions_cti_itch_v3_0_tcp_initiator_heuristic
  local acceptor = omi_nasdaq_phlxoptions_cti_itch_v3_0_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  nasdaq_phlxoptions_cti_itch_v3_0.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  nasdaq_phlxoptions_cti_itch_v3_0.swap(packet)

  return false
end

-- Register Heuristics for Nasdaq PhlxOptions Cti Itch 3.0
omi_nasdaq_phlxoptions_cti_itch_v3_0:register_heuristic("tcp", omi_nasdaq_phlxoptions_cti_itch_v3_0_tcp_heuristic)

-- Register Nasdaq PhlxOptions Cti Itch 3.0 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nasdaq_phlxoptions_cti_itch_v3_0)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 3.0
--   Date: Monday, August 3, 2026
--   Specification: Options_CTI.pdf
--   Specification: Options_ETH_CTI (2026-11-28).pdf
--   Specification: soupbintcp.pdf
--   Specification: soupbintcp.pdf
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
