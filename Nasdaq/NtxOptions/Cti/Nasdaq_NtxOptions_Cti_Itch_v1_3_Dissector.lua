-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq NtxOptions Cti Itch 1.3 Protocol
local omi_nasdaq_ntxoptions_cti_itch_v1_3 = Proto("Omi.Nasdaq.NtxOptions.Cti.Itch.v1.3", "Nasdaq NtxOptions Cti Itch 1.3")

-- Protocol table
local nasdaq_ntxoptions_cti_itch_v1_3 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq NtxOptions Cti Itch 1.3 Fields
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "nasdaq.ntxoptions.cti.itch.v1.3.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.accepted_session = ProtoField.new("Accepted Session", "nasdaq.ntxoptions.cti.itch.v1.3.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.account = ProtoField.new("Account", "nasdaq.ntxoptions.cti.itch.v1.3.account", ftypes.STRING, nil, nil, nil, "Account as specified in the order (FIX tag 1 Account)")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.auction_id = ProtoField.new("Auction Id", "nasdaq.ntxoptions.cti.itch.v1.3.auctionid", ftypes.UINT32, nil, nil, nil, "Auction id for trades resulting from an auction (e.g. Complex Order Live Auction (COLA), PIXL/PRISM Auction) or 0 if none")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.auction_type = ProtoField.new("Auction Type", "nasdaq.ntxoptions.cti.itch.v1.3.auctiontype", ftypes.STRING, nil, nil, nil, "Auction Type for trades resulting from an auction. Blank for Manual Trades, Trade Corrections and Cancels.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.broker = ProtoField.new("Broker", "nasdaq.ntxoptions.cti.itch.v1.3.broker", ftypes.UINT32, nil, nil, nil, "Same side: Floor broker number")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.capacity = ProtoField.new("Capacity", "nasdaq.ntxoptions.cti.itch.v1.3.capacity", ftypes.STRING, nil, nil, nil, "Same side capacity")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.clearing_flags = ProtoField.new("Clearing Flags", "nasdaq.ntxoptions.cti.itch.v1.3.clearingflags", ftypes.STRING, nil, nil, nil, "Same side clearing flags (2 bytes). Only Bit 0 is defined; numbered, as in the other 2 byte flag fields of this message, with bit 15 the least significant bit.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.client_packet_type = ProtoField.new("Packet Type", "nasdaq.ntxoptions.cti.itch.v1.3.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the client")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.contra_broker = ProtoField.new("Contra Broker", "nasdaq.ntxoptions.cti.itch.v1.3.contrabroker", ftypes.UINT32, nil, nil, nil, "Contra side: Floor broker number")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.contra_capacity = ProtoField.new("Contra Capacity", "nasdaq.ntxoptions.cti.itch.v1.3.contracapacity", ftypes.STRING, nil, nil, nil, "Contra side capacity")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.contra_exchange_clearing_number = ProtoField.new("Contra Exchange Clearing Number", "nasdaq.ntxoptions.cti.itch.v1.3.contraexchangeclearingnumber", ftypes.UINT32, nil, nil, nil, "Contra side: Exchange assigned clearing number")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.contra_exchange_house = ProtoField.new("Contra Exchange House", "nasdaq.ntxoptions.cti.itch.v1.3.contraexchangehouse", ftypes.UINT32, nil, nil, nil, "Contra side: Exchange assigned house number")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.contra_give_up_occ_clearing_number = ProtoField.new("Contra Give Up Occ Clearing Number", "nasdaq.ntxoptions.cti.itch.v1.3.contragiveupoccclearingnumber", ftypes.UINT32, nil, nil, nil, "Contra side: OCC clearing number of the giving-up firm if OCC clearing number above is CMTA, otherwise 0")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.contra_mpid = ProtoField.new("Contra Mpid", "nasdaq.ntxoptions.cti.itch.v1.3.contrampid", ftypes.STRING, nil, nil, nil, "Contra side: NASDAQ assigned MPID number for a stock leg")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.contra_nscc = ProtoField.new("Contra Nscc", "nasdaq.ntxoptions.cti.itch.v1.3.contranscc", ftypes.UINT32, nil, nil, nil, "Contra side: NSCC clearing number for a stock leg")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.contra_occ_clearing_number = ProtoField.new("Contra Occ Clearing Number", "nasdaq.ntxoptions.cti.itch.v1.3.contraoccclearingnumber", ftypes.UINT32, nil, nil, nil, "Contra side: OCC clearing number or CMTA provided by firm")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.contra_second_broker = ProtoField.new("Contra Second Broker", "nasdaq.ntxoptions.cti.itch.v1.3.contrasecondbroker", ftypes.UINT32, nil, nil, nil, "Contra side: 2nd floor broker number")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.correction_number = ProtoField.new("Correction Number", "nasdaq.ntxoptions.cti.itch.v1.3.correctionnumber", ftypes.UINT16, nil, nil, nil, "Trade correction number. 0 for new trades. Used to identify version of the trade being corrected; increments by 1 for each subsequent correction.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.cross_id = ProtoField.new("Cross Id", "nasdaq.ntxoptions.cti.itch.v1.3.crossid", ftypes.UINT32, nil, nil, nil, "Trade Group Id. Ties together all clearing trades of a given atomic transaction in the matching engine. 0 if cross id is not available.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.current_trading_state = ProtoField.new("Current Trading State", "nasdaq.ntxoptions.cti.itch.v1.3.currenttradingstate", ftypes.STRING, nil, nil, nil, "Current trading state for the option on the exchange: H = Halt in effect, T = Trading resumed")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.customer_strategy_leg = ProtoField.new("Customer Strategy Leg", "nasdaq.ntxoptions.cti.itch.v1.3.customerstrategyleg", ftypes.STRING, nil, nil, nil, "Leg reference id of a complex order as sent by the customer or spaces")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.debug_text = ProtoField.new("Debug Text", "nasdaq.ntxoptions.cti.itch.v1.3.debugtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.directed = ProtoField.new("Directed", "nasdaq.ntxoptions.cti.itch.v1.3.directed", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000, "Bit 1: Directed (0-no, 1-yes)")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.event_code = ProtoField.new("Event Code", "nasdaq.ntxoptions.cti.itch.v1.3.eventcode", ftypes.STRING, nil, nil, nil, "Refer to System Event Codes")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.exchange_clearing_number = ProtoField.new("Exchange Clearing Number", "nasdaq.ntxoptions.cti.itch.v1.3.exchangeclearingnumber", ftypes.UINT32, nil, nil, nil, "Same side: Exchange assigned clearing number")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.exchange_house = ProtoField.new("Exchange House", "nasdaq.ntxoptions.cti.itch.v1.3.exchangehouse", ftypes.UINT32, nil, nil, nil, "Same side: Exchange assigned house number")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.exchange_suffix = ProtoField.new("Exchange Suffix", "nasdaq.ntxoptions.cti.itch.v1.3.exchangesuffix", ftypes.STRING, nil, nil, nil, "Same side: Exchange assigned house suffix for market makers (badge suffix)")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.execution_market = ProtoField.new("Execution Market", "nasdaq.ntxoptions.cti.itch.v1.3.executionmarket", ftypes.STRING, nil, nil, nil, "Away execution market id, space for trades that are not away")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.execution_type = ProtoField.new("Execution Type", "nasdaq.ntxoptions.cti.itch.v1.3.executiontype", ftypes.STRING, nil, nil, nil, "A = automatic, M = manual. A trade is automatic when it is assigned by the electronic matching engine.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.expiration = ProtoField.new("Expiration", "nasdaq.ntxoptions.cti.itch.v1.3.expiration", ftypes.STRING, nil, nil, nil, "Expiration date of the option packed into 2 bytes: Bits 0-6 = Year (0-99), Bits 7-10 = Month (1-12), Bits 11-15 = Day (1-31); bit 15 is the least significant bit")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.expiration_day = ProtoField.new("Expiration Day", "nasdaq.ntxoptions.cti.itch.v1.3.expirationday", ftypes.UINT16, nil, base.DEC, 0x001F, "Day (1-31): document bits 11-15")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.expiration_month = ProtoField.new("Expiration Month", "nasdaq.ntxoptions.cti.itch.v1.3.expirationmonth", ftypes.UINT16, nil, base.DEC, 0x01E0, "Month (1-12): document bits 7-10")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.expiration_year = ProtoField.new("Expiration Year", "nasdaq.ntxoptions.cti.itch.v1.3.expirationyear", ftypes.UINT16, nil, base.DEC, 0xFE00, "Year (0-99): document bits 0-6")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.fbms_order = ProtoField.new("Fbms Order", "nasdaq.ntxoptions.cti.itch.v1.3.fbmsorder", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "Bit 0: FBMS order (0-no, 1-yes)")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.firm = ProtoField.new("Firm", "nasdaq.ntxoptions.cti.itch.v1.3.firm", ftypes.STRING, nil, nil, nil, "Firm for FIX/OTTO orders or spaces")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.give_up_occ_clearing_number = ProtoField.new("Give Up Occ Clearing Number", "nasdaq.ntxoptions.cti.itch.v1.3.giveupoccclearingnumber", ftypes.UINT32, nil, nil, nil, "Same side: OCC clearing number of the giving-up firm if OCC clearing number above is CMTA, otherwise 0")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.liquidity = ProtoField.new("Liquidity", "nasdaq.ntxoptions.cti.itch.v1.3.liquidity", ftypes.STRING, nil, nil, nil, "Liquidity indicator. Additional alphanumeric values may be added in the future and should be considered as potential valid values.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.make_take_program = ProtoField.new("Make Take Program", "nasdaq.ntxoptions.cti.itch.v1.3.maketakeprogram", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000, "Bit 1: Symbol In Make/Take Program (0=no, 1=yes)")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.match_id = ProtoField.new("Match Id", "nasdaq.ntxoptions.cti.itch.v1.3.matchid", ftypes.UINT32, nil, nil, nil, "Execution Id (0 for manual trades). Uniquely identifies an execution for a given day; can be used to match executions sent on SQF or other feeds.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.mkt_order = ProtoField.new("Mkt Order", "nasdaq.ntxoptions.cti.itch.v1.3.mktorder", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000, "Bit 3: MKT Order (0-no, 1-yes)")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.monthly_expiration = ProtoField.new("Monthly Expiration", "nasdaq.ntxoptions.cti.itch.v1.3.monthlyexpiration", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0800, "Bit 4: Monthly Expiration (0=no, 1=yes). Will be available at a future date.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.mpid = ProtoField.new("Mpid", "nasdaq.ntxoptions.cti.itch.v1.3.mpid", ftypes.STRING, nil, nil, nil, "Same side: NASDAQ assigned MPID number for a stock leg")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.mpv = ProtoField.new("Mpv", "nasdaq.ntxoptions.cti.itch.v1.3.mpv", ftypes.STRING, nil, nil, nil, "Minimum Price Variation for this option: E = penny Everywhere, S = Scaled, P = penny Pilot")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.multi_account = ProtoField.new("Multi Account", "nasdaq.ntxoptions.cti.itch.v1.3.multiaccount", ftypes.STRING, nil, nil, nil, "Same side: Sub or multi account if provided in the order (FIX tag 440 Clearing Account)")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.nanoseconds = ProtoField.new("Nanoseconds", "nasdaq.ntxoptions.cti.itch.v1.3.nanoseconds", ftypes.UINT32, nil, nil, nil, "Nanoseconds portion of timestamp (0 to 999999999)")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.nscc = ProtoField.new("Nscc", "nasdaq.ntxoptions.cti.itch.v1.3.nscc", ftypes.UINT32, nil, nil, nil, "Same side: NSCC clearing number for a stock leg")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.occ_clearing_number = ProtoField.new("Occ Clearing Number", "nasdaq.ntxoptions.cti.itch.v1.3.occclearingnumber", ftypes.UINT32, nil, nil, nil, "Same side: OCC clearing number or CMTA provided by firm")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.open_close_indicator = ProtoField.new("Open Close Indicator", "nasdaq.ntxoptions.cti.itch.v1.3.opencloseindicator", ftypes.STRING, nil, nil, nil, "Open/Close indicator from FIX/OTTO orders. Space for stock leg.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.option_closing_type = ProtoField.new("Option Closing Type", "nasdaq.ntxoptions.cti.itch.v1.3.optionclosingtype", ftypes.STRING, nil, nil, nil, "N = Normal hours, L = Late hours, W = WCO Early Closing at 12:00 Noon (PHLX Only)")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.option_id = ProtoField.new("Option Id", "nasdaq.ntxoptions.cti.itch.v1.3.optionid", ftypes.UINT32, nil, nil, nil, "Option id assigned by exchange daily")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.option_kind = ProtoField.new("Option Kind", "nasdaq.ntxoptions.cti.itch.v1.3.optionkind", ftypes.STRING, nil, nil, nil, "C = Call, P = Put")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.order_date = ProtoField.new("Order Date", "nasdaq.ntxoptions.cti.itch.v1.3.orderdate", ftypes.STRING, nil, nil, nil, "Date when a FIX order is received, packed into 2 bytes: Bits 0-6 = Year (0-99), Bits 7-10 = Month (1-12), Bits 11-15 = Day (1-31); bit 15 is the least significant bit. 0 if the order is not a FIX order.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.order_date_day = ProtoField.new("Order Date Day", "nasdaq.ntxoptions.cti.itch.v1.3.orderdateday", ftypes.UINT16, nil, base.DEC, 0x001F, "Day (1-31): document bits 11-15")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.order_date_month = ProtoField.new("Order Date Month", "nasdaq.ntxoptions.cti.itch.v1.3.orderdatemonth", ftypes.UINT16, nil, base.DEC, 0x01E0, "Month (1-12): document bits 7-10")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.order_date_year = ProtoField.new("Order Date Year", "nasdaq.ntxoptions.cti.itch.v1.3.orderdateyear", ftypes.UINT16, nil, base.DEC, 0xFE00, "Year (0-99): document bits 0-6")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.order_id = ProtoField.new("Order Id", "nasdaq.ntxoptions.cti.itch.v1.3.orderid", ftypes.STRING, nil, nil, nil, "Right padded FIX/OTTO order id or spaces")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.order_indicators = ProtoField.new("Order Indicators", "nasdaq.ntxoptions.cti.itch.v1.3.orderindicators", ftypes.STRING, nil, nil, nil, "Same side order indicators (2 bytes); bit 15 is the least significant bit. Directed, Post Only and MKT Order indicators are not available for Manual Trades, Trade Correction and Cancels.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.order_price = ProtoField.new("Order Price", "nasdaq.ntxoptions.cti.itch.v1.3.orderprice", ftypes.DOUBLE, nil, nil, nil, "Price of the order/quote/sweep: fixed point with 4 decimal digits. 0 for MKT Orders (indicated by the MKT bit in Order Indicators) and for manual trades, trade corrections and cancels.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.order_size = ProtoField.new("Order Size", "nasdaq.ntxoptions.cti.itch.v1.3.ordersize", ftypes.UINT32, nil, nil, nil, "Size of the order/quote/sweep or 0 for manual trades, trade corrections and cancels")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.origin_market = ProtoField.new("Origin Market", "nasdaq.ntxoptions.cti.itch.v1.3.originmarket", ftypes.STRING, nil, nil, nil, "Originating market of the order for market makers (FIX tag 207 Security Exchange); space when the capacity of this side of the trade is not O or A")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.origin_type = ProtoField.new("Origin Type", "nasdaq.ntxoptions.cti.itch.v1.3.origintype", ftypes.STRING, nil, nil, nil, "Origin of this side of the trade")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.packet_length = ProtoField.new("Packet Length", "nasdaq.ntxoptions.cti.itch.v1.3.packetlength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.password = ProtoField.new("Password", "nasdaq.ntxoptions.cti.itch.v1.3.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.penny_pilot = ProtoField.new("Penny Pilot", "nasdaq.ntxoptions.cti.itch.v1.3.pennypilot", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "Bit 0: Symbol in Penny Pilot (0=no, 1=yes)")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.post_only = ProtoField.new("Post Only", "nasdaq.ntxoptions.cti.itch.v1.3.postonly", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000, "Bit 2: Post Only (0-no, 1-yes). Will be available at a future date.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.principal_agent = ProtoField.new("Principal Agent", "nasdaq.ntxoptions.cti.itch.v1.3.principalagent", ftypes.STRING, nil, nil, nil, "Capacity for a stock leg: A = Agency Order, P = Principle, R = Riskless Principle, space = Not a stock leg")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.priority_market_maker = ProtoField.new("Priority Market Maker", "nasdaq.ntxoptions.cti.itch.v1.3.prioritymarketmaker", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "Bit 0: Priority Market Maker (0=no, 1=yes)")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.quarterly_expiration = ProtoField.new("Quarterly Expiration", "nasdaq.ntxoptions.cti.itch.v1.3.quarterlyexpiration", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0400, "Bit 5: Quarterly Expiration (0=no, 1=yes). Will be available at a future date.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.quote_id = ProtoField.new("Quote Id", "nasdaq.ntxoptions.cti.itch.v1.3.quoteid", ftypes.UINT64, nil, nil, nil, "Quote id for quotes with ids (from SQF feed v6 and higher). Right padded 1 for quotes without ids, spaces if this side of the trade is not a quote. Binary.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.ref_correction_number = ProtoField.new("Ref Correction Number", "nasdaq.ntxoptions.cti.itch.v1.3.refcorrectionnumber", ftypes.UINT16, nil, nil, nil, "For corrected trades, correction number of prior trade. 0 if never corrected.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.ref_trade_id = ProtoField.new("Ref Trade Id", "nasdaq.ntxoptions.cti.itch.v1.3.reftradeid", ftypes.UINT32, nil, nil, nil, "For corrected trades, trade id of prior trade. 0 if never corrected.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "nasdaq.ntxoptions.cti.itch.v1.3.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "nasdaq.ntxoptions.cti.itch.v1.3.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.requested_session = ProtoField.new("Requested Session", "nasdaq.ntxoptions.cti.itch.v1.3.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.reserved_6 = ProtoField.new("Reserved 6", "nasdaq.ntxoptions.cti.itch.v1.3.reserved6", ftypes.BYTES, nil, nil, nil, "Reserved for future extension")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.reserved_8 = ProtoField.new("Reserved 8", "nasdaq.ntxoptions.cti.itch.v1.3.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future extension")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.reserved_clearing_flags = ProtoField.new("Reserved Clearing Flags", "nasdaq.ntxoptions.cti.itch.v1.3.reservedclearingflags", ftypes.UINT16, nil, base.DEC, 0x7FFF, "Bits 1-15: Not Used")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.reserved_order_indicators = ProtoField.new("Reserved Order Indicators", "nasdaq.ntxoptions.cti.itch.v1.3.reservedorderindicators", ftypes.UINT16, nil, base.DEC, 0x0FFF, "Bits 4-15: not used")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.reserved_trade_flags = ProtoField.new("Reserved Trade Flags", "nasdaq.ntxoptions.cti.itch.v1.3.reservedtradeflags", ftypes.UINT16, nil, base.DEC, 0x03FF, "Bits 6-15: Not Used")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.second_broker = ProtoField.new("Second Broker", "nasdaq.ntxoptions.cti.itch.v1.3.secondbroker", ftypes.UINT32, nil, nil, nil, "Same side: 2nd floor broker number")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.second_reserved_8 = ProtoField.new("Second Reserved 8", "nasdaq.ntxoptions.cti.itch.v1.3.secondreserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future extension")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.seconds = ProtoField.new("Seconds", "nasdaq.ntxoptions.cti.itch.v1.3.seconds", ftypes.UINT32, nil, nil, nil, "Seconds portion of timestamp: whole seconds after midnight US Eastern Time (0 to 86400)")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.security_symbol = ProtoField.new("Security Symbol", "nasdaq.ntxoptions.cti.itch.v1.3.securitysymbol", ftypes.STRING, nil, nil, nil, "Option root symbol")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.send_type = ProtoField.new("Send Type", "nasdaq.ntxoptions.cti.itch.v1.3.sendtype", ftypes.STRING, nil, nil, nil, "S = Send (original transmission), P = Possible duplicate (unsolicited retransmission)")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "nasdaq.ntxoptions.cti.itch.v1.3.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying sequenced message type")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.server_packet_type = ProtoField.new("Packet Type", "nasdaq.ntxoptions.cti.itch.v1.3.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the server")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.short_sell = ProtoField.new("Short Sell", "nasdaq.ntxoptions.cti.itch.v1.3.shortsell", ftypes.STRING, nil, nil, nil, "Short sell for a stock leg: Y = Short Sale, N = Not a Short Sale, E = Short Sale Exempt, space = Not Applicable (Not a Stock Leg)")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.side_changed = ProtoField.new("Side Changed", "nasdaq.ntxoptions.cti.itch.v1.3.sidechanged", ftypes.STRING, nil, nil, nil, "Y = new trades and corrections that affected this side of the trade, N = corrections that affected only contra side")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.single_listed = ProtoField.new("Single Listed", "nasdaq.ntxoptions.cti.itch.v1.3.singlelisted", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000, "Bit 2: Single Listed (0=no, 1=yes). Will be available at a future date.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.source = ProtoField.new("Source", "nasdaq.ntxoptions.cti.itch.v1.3.source", ftypes.UINT8, nil, nil, nil, "Connection source: 0 = Away trade Connection, 1-N = Local trade connection")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.strategy_id = ProtoField.new("Strategy Id", "nasdaq.ntxoptions.cti.itch.v1.3.strategyid", ftypes.UINT32, nil, nil, nil, "Complex order strategy id which this trade is associated with. Populated if either side of the trade involves a Complex Order, otherwise 0.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.strategy_leg = ProtoField.new("Strategy Leg", "nasdaq.ntxoptions.cti.itch.v1.3.strategyleg", ftypes.UINT16, nil, nil, nil, "Leg reference (leg index starting from 0 in the Complex Order Strategy message) if either side of the trade involves a complex order or sweep")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.strike_price = ProtoField.new("Strike Price", "nasdaq.ntxoptions.cti.itch.v1.3.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Strike price of the option: fixed point with 4 decimal digits")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.supplementary_id = ProtoField.new("Supplementary Id", "nasdaq.ntxoptions.cti.itch.v1.3.supplementaryid", ftypes.STRING, nil, nil, nil, "Supplementary Id from FIX orders (FIX tag 58 Text)")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.sweep_id = ProtoField.new("Sweep Id", "nasdaq.ntxoptions.cti.itch.v1.3.sweepid", ftypes.UINT64, nil, nil, nil, "Sweep id for order sweeps with ids (from SQF feed v6 and higher). Right padded 1 for sweeps without ids, spaces if this side of the trade is not a sweep. Binary.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.third_reserved_8 = ProtoField.new("Third Reserved 8", "nasdaq.ntxoptions.cti.itch.v1.3.thirdreserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future extension")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.tif = ProtoField.new("Tif", "nasdaq.ntxoptions.cti.itch.v1.3.tif", ftypes.STRING, nil, nil, nil, "Time In Force for the order/quote/sweep")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.tradable = ProtoField.new("Tradable", "nasdaq.ntxoptions.cti.itch.v1.3.tradable", ftypes.STRING, nil, nil, nil, "Y = Option is tradable, N = Option is not tradable")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.trade_contracts = ProtoField.new("Trade Contracts", "nasdaq.ntxoptions.cti.itch.v1.3.tradecontracts", ftypes.UINT32)
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.trade_flags = ProtoField.new("Trade Flags", "nasdaq.ntxoptions.cti.itch.v1.3.tradeflags", ftypes.STRING, nil, nil, nil, "Trade message symbol flags (2 bytes); bit 15 is the least significant bit. When available, only one of Bits 3, 4 and 5 will be set to 1 for an option.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.trade_id = ProtoField.new("Trade Id", "nasdaq.ntxoptions.cti.itch.v1.3.tradeid", ftypes.UINT32, nil, nil, nil, "Clearing trade Id. Coupled with correction number and trade side uniquely identifies a clearing trade for a given day.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.trade_price = ProtoField.new("Trade Price", "nasdaq.ntxoptions.cti.itch.v1.3.tradeprice", ftypes.DOUBLE, nil, nil, nil, "Trade price: fixed point with 4 decimal digits")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.trade_side = ProtoField.new("Trade Side", "nasdaq.ntxoptions.cti.itch.v1.3.tradeside", ftypes.STRING, nil, nil, nil, "B = Buy, S = Sell")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.transaction_type = ProtoField.new("Transaction Type", "nasdaq.ntxoptions.cti.itch.v1.3.transactiontype", ftypes.STRING, nil, nil, nil, "X = new trade, Y = trade correction, Z = trade cancel (if trade cancel messages are to be sent using this message)")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "nasdaq.ntxoptions.cti.itch.v1.3.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Underlying stock symbol (left justified, space filled)")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.unsequenced_message = ProtoField.new("Unsequenced Message", "nasdaq.ntxoptions.cti.itch.v1.3.unsequencedmessage", ftypes.BYTES, nil, nil, nil, "The unsequenced (client to server) message carried by the packet, opaque bytes unless an application source dispatches it")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "nasdaq.ntxoptions.cti.itch.v1.3.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying unsequenced message type")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.username = ProtoField.new("Username", "nasdaq.ntxoptions.cti.itch.v1.3.username", ftypes.STRING, nil, nil, nil, "Session username")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.version = ProtoField.new("Version", "nasdaq.ntxoptions.cti.itch.v1.3.version", ftypes.UINT8, nil, nil, nil, "CTI version (currently set to 12, as printed)")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.weekly_expiration = ProtoField.new("Weekly Expiration", "nasdaq.ntxoptions.cti.itch.v1.3.weeklyexpiration", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000, "Bit 3: Weekly Expiration (0=no, 1=yes). Will be available at a future date.")

-- Nasdaq NtxOptions Cti Itch 1.3 Framing
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.client_packet = ProtoField.new("Packet", "nasdaq.ntxoptions.cti.itch.v1.3.clientpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the client")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.client_packet_header = ProtoField.new("Packet Header", "nasdaq.ntxoptions.cti.itch.v1.3.clientpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the client")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.client_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nasdaq.ntxoptions.cti.itch.v1.3.clientsoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the client")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.server_packet = ProtoField.new("Packet", "nasdaq.ntxoptions.cti.itch.v1.3.serverpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the server")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.server_packet_header = ProtoField.new("Packet Header", "nasdaq.ntxoptions.cti.itch.v1.3.serverpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the server")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.server_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nasdaq.ntxoptions.cti.itch.v1.3.serversoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the server")

-- Nasdaq NtxOptions Cti 1.3 Application Messages
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.cancel_trade_message = ProtoField.new("Cancel Trade Message", "nasdaq.ntxoptions.cti.itch.v1.3.canceltrademessage", ftypes.STRING, nil, nil, nil, "By default CTI sends trade cancels using this message; alternatively a firm and connection block can be configured to send extended cancels with all the trade information using the Trade message with Transaction Type Z. 50 bytes.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.options_directory_message = ProtoField.new("Options Directory Message", "nasdaq.ntxoptions.cti.itch.v1.3.optionsdirectorymessage", ftypes.STRING, nil, nil, nil, "At the start of each trading day, the exchange disseminates directory messages for all symbols trading on a given ring. Sent once per symbol, typically before the Start of System Hours System Event; intra-day updates are sent as they occur. 42 bytes.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.security_trading_action_message = ProtoField.new("Security Trading Action Message", "nasdaq.ntxoptions.cti.itch.v1.3.securitytradingactionmessage", ftypes.STRING, nil, nil, nil, "Indicates the current trading status of an option within the exchange. A T (Trading resumed) message is sent for all options eligible for trading at the start of system hours; a security absent from the pre-opening spin should be treated as halted. 26 bytes.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.ntxoptions.cti.itch.v1.3.systemeventmessage", ftypes.STRING, nil, nil, nil, "The system event message is used to signal a ring wide event. 11 bytes.")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.trade_message = ProtoField.new("Trade Message", "nasdaq.ntxoptions.cti.itch.v1.3.trademessage", ftypes.STRING, nil, nil, nil, "Clearing trades and trade corrections, with contra side clearing information (trade cancels too when a firm and connection block is configured for extended cancels, Transaction Type Z). 310 bytes. Contra side clearing fields carry a Contra prefix.")

-- Nasdaq NtxOptions Cti 1.3 Session Messages
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "nasdaq.ntxoptions.cti.itch.v1.3.clientheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.debug_packet = ProtoField.new("Debug Packet", "nasdaq.ntxoptions.cti.itch.v1.3.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.ntxoptions.cti.itch.v1.3.endofsession", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server signals end of session; client may now disconnect. Carries no payload")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "nasdaq.ntxoptions.cti.itch.v1.3.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends a Login Accepted Packet in response to receiving a valid Login Request from the client")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "nasdaq.ntxoptions.cti.itch.v1.3.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends this packet in response to an invalid Login Request Packet from the client")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.login_request_packet = ProtoField.new("Login Request Packet", "nasdaq.ntxoptions.cti.itch.v1.3.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.logout_request = ProtoField.new("Logout Request", "nasdaq.ntxoptions.cti.itch.v1.3.logoutrequest", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "nasdaq.ntxoptions.cti.itch.v1.3.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "nasdaq.ntxoptions.cti.itch.v1.3.serverheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "nasdaq.ntxoptions.cti.itch.v1.3.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server")

-- Nasdaq NtxOptions Cti Itch 1.3 Generated Fields
omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.sequenced_data_packet_sequence_number = ProtoField.new("Sequenced Data Packet Sequence Number", "nasdaq.ntxoptions.cti.itch.v1.3.sequenceddatapacketsequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nasdaq_ntxoptions_cti_itch_v1_3.experts.not_a_number = ProtoExpert.new("nasdaq.ntxoptions.cti.itch.v1.3.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_nasdaq_ntxoptions_cti_itch_v1_3.experts.undecoded = ProtoExpert.new("nasdaq.ntxoptions.cti.itch.v1.3.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nasdaq_ntxoptions_cti_itch_v1_3.experts.trailing_bytes = ProtoExpert.new("nasdaq.ntxoptions.cti.itch.v1.3.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nasdaq_ntxoptions_cti_itch_v1_3.experts.packet_length_too_small = ProtoExpert.new("nasdaq.ntxoptions.cti.itch.v1.3.packetlengthtoosmall", "Packet Length too small to reach the end of its Client Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Nasdaq NtxOptions Cti Itch 1.3 Formatting
-----------------------------------------------------------------------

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

-- Nasdaq NtxOptions Cti Itch 1.3 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.session_messages = true
show.padding = false
show.sequences = true

-- Register Nasdaq NtxOptions Cti Itch 1.3 Show Options
omi_nasdaq_ntxoptions_cti_itch_v1_3.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_nasdaq_ntxoptions_cti_itch_v1_3.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_nasdaq_ntxoptions_cti_itch_v1_3.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_nasdaq_ntxoptions_cti_itch_v1_3.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_ntxoptions_cti_itch_v1_3.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_ntxoptions_cti_itch_v1_3.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_ntxoptions_cti_itch_v1_3.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_nasdaq_ntxoptions_cti_itch_v1_3.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nasdaq_ntxoptions_cti_itch_v1_3.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

-- Handle changed preferences
function omi_nasdaq_ntxoptions_cti_itch_v1_3.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_ntxoptions_cti_itch_v1_3.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_ntxoptions_cti_itch_v1_3.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_ntxoptions_cti_itch_v1_3.prefs.show_headers then
    show.headers = omi_nasdaq_ntxoptions_cti_itch_v1_3.prefs.show_headers
  end
  if show.padding ~= omi_nasdaq_ntxoptions_cti_itch_v1_3.prefs.show_padding then
    show.padding = omi_nasdaq_ntxoptions_cti_itch_v1_3.prefs.show_padding
  end
  if show.session_messages ~= omi_nasdaq_ntxoptions_cti_itch_v1_3.prefs.show_session_messages then
    show.session_messages = omi_nasdaq_ntxoptions_cti_itch_v1_3.prefs.show_session_messages
  end
  if show.structs ~= omi_nasdaq_ntxoptions_cti_itch_v1_3.prefs.show_structs then
    show.structs = omi_nasdaq_ntxoptions_cti_itch_v1_3.prefs.show_structs
  end
  if show.sequences ~= omi_nasdaq_ntxoptions_cti_itch_v1_3.prefs.show_sequences then
    show.sequences = omi_nasdaq_ntxoptions_cti_itch_v1_3.prefs.show_sequences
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
nasdaq_ntxoptions_cti_itch_v1_3.conversation = {}
nasdaq_ntxoptions_cti_itch_v1_3.conversation.flows = {}

-- Revisit replay cursor for stream sequences: which frame is being
-- re-dissected and which memoized occurrence within it is next
nasdaq_ntxoptions_cti_itch_v1_3.stream_frame = nil
nasdaq_ntxoptions_cti_itch_v1_3.stream_occurrence = 0

-- Conversation key for the current packet (src/dst tuple)
nasdaq_ntxoptions_cti_itch_v1_3.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nasdaq_ntxoptions_cti_itch_v1_3.conversation.data = function(packet)
  local key = nasdaq_ntxoptions_cti_itch_v1_3.conversation.key(packet)
  local data = nasdaq_ntxoptions_cti_itch_v1_3.conversation.flows[key]
  if data == nil then
    data = { accepted_sequence_number = { last = nil, frames = {} }, sequence = { next = nil, frames = {} } }
    nasdaq_ntxoptions_cti_itch_v1_3.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nasdaq_ntxoptions_cti_itch_v1_3.conversation.current = nil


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
-- Nasdaq NtxOptions Cti Itch 1.3 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

nasdaq_ntxoptions_cti_itch_v1_3.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
nasdaq_ntxoptions_cti_itch_v1_3.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
nasdaq_ntxoptions_cti_itch_v1_3.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
nasdaq_ntxoptions_cti_itch_v1_3.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_ntxoptions_cti_itch_v1_3.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_ntxoptions_cti_itch_v1_3.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

nasdaq_ntxoptions_cti_itch_v1_3.accepted_session = {}

-- Size: Accepted Session
nasdaq_ntxoptions_cti_itch_v1_3.accepted_session.size = 10

-- Display: Accepted Session
nasdaq_ntxoptions_cti_itch_v1_3.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
nasdaq_ntxoptions_cti_itch_v1_3.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_ntxoptions_cti_itch_v1_3.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.accepted_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Account: Account as specified in the order (FIX tag 1 Account)

nasdaq_ntxoptions_cti_itch_v1_3.account = {}

-- Size: Account
nasdaq_ntxoptions_cti_itch_v1_3.account.size = 32

-- Display: Account
nasdaq_ntxoptions_cti_itch_v1_3.account.display = function(value)
  return "Account: "..value
end

-- Dissect: Account
nasdaq_ntxoptions_cti_itch_v1_3.account.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.account.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_cti_itch_v1_3.account.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.account, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Id: Auction id for trades resulting from an auction (e.g. Complex Order Live Auction
-- (COLA), PIXL/PRISM Auction) or 0 if none

nasdaq_ntxoptions_cti_itch_v1_3.auction_id = {}

-- Size: Auction Id
nasdaq_ntxoptions_cti_itch_v1_3.auction_id.size = 4

-- Parse: Auction Id
nasdaq_ntxoptions_cti_itch_v1_3.auction_id.parse = TvbRange.uint

-- Display: Auction Id
nasdaq_ntxoptions_cti_itch_v1_3.auction_id.display = function(value)
  return "Auction Id: "..value
end

-- Dissect: Auction Id
nasdaq_ntxoptions_cti_itch_v1_3.auction_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.auction_id.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.auction_id.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.auction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.auction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type: Auction Type for trades resulting from an auction. Blank for Manual Trades, Trade
-- Corrections and Cancels.

nasdaq_ntxoptions_cti_itch_v1_3.auction_type = {}

-- Size: Auction Type
nasdaq_ntxoptions_cti_itch_v1_3.auction_type.size = 1

-- Parse: Auction Type
nasdaq_ntxoptions_cti_itch_v1_3.auction_type.parse = TvbRange.string

-- Display: Auction Type
nasdaq_ntxoptions_cti_itch_v1_3.auction_type.display = function(value)
  if value == "P" then
    return "Auction Type: Simple Order Pixl Prism (P)"
  end
  if value == "O" then
    return "Auction Type: Opening (O)"
  end
  if value == "E" then
    return "Auction Type: Market Exhaust (E)"
  end
  if value == " " then
    return "Auction Type: No Auction (<whitespace>)"
  end

  return "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
nasdaq_ntxoptions_cti_itch_v1_3.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.auction_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.auction_type.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Broker: Same side: Floor broker number

nasdaq_ntxoptions_cti_itch_v1_3.broker = {}

-- Size: Broker
nasdaq_ntxoptions_cti_itch_v1_3.broker.size = 4

-- Parse: Broker
nasdaq_ntxoptions_cti_itch_v1_3.broker.parse = TvbRange.uint

-- Display: Broker
nasdaq_ntxoptions_cti_itch_v1_3.broker.display = function(value)
  return "Broker: "..value
end

-- Dissect: Broker
nasdaq_ntxoptions_cti_itch_v1_3.broker.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.broker.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.broker.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.broker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Capacity: Same side capacity

nasdaq_ntxoptions_cti_itch_v1_3.capacity = {}

-- Size: Capacity
nasdaq_ntxoptions_cti_itch_v1_3.capacity.size = 1

-- Parse: Capacity
nasdaq_ntxoptions_cti_itch_v1_3.capacity.parse = TvbRange.string

-- Display: Capacity
nasdaq_ntxoptions_cti_itch_v1_3.capacity.labels = {
  ["C"] = "Capacity: Customer (C)",
  ["Y"] = "Capacity: Broker Dealer (Y)",
  ["P"] = "Capacity: Professional Customer (P)",
  ["F"] = "Capacity: Firm (F)",
  ["M"] = "Capacity: Market Maker (M)",
  ["O"] = "Capacity: Non Registered Market Maker (O)",
  ["J"] = "Capacity: Joint Back Office (J)",
}

nasdaq_ntxoptions_cti_itch_v1_3.capacity.display = function(value)
  return nasdaq_ntxoptions_cti_itch_v1_3.capacity.labels[value] or "Capacity: Unknown("..value..")"
end

-- Dissect: Capacity
nasdaq_ntxoptions_cti_itch_v1_3.capacity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.capacity.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.capacity.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Packet Type: Code identifying this packet type sent by the client

nasdaq_ntxoptions_cti_itch_v1_3.client_packet_type = {}

-- Size: Client Packet Type
nasdaq_ntxoptions_cti_itch_v1_3.client_packet_type.size = 1

-- Parse: Client Packet Type
nasdaq_ntxoptions_cti_itch_v1_3.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
nasdaq_ntxoptions_cti_itch_v1_3.client_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["L"] = "Packet Type: Login Request Packet (L)",
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Packet Type: Logout Request Packet (O)",
}

nasdaq_ntxoptions_cti_itch_v1_3.client_packet_type.display = function(value)
  return nasdaq_ntxoptions_cti_itch_v1_3.client_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
nasdaq_ntxoptions_cti_itch_v1_3.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.client_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.client_packet_type.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Broker: Contra side: Floor broker number

nasdaq_ntxoptions_cti_itch_v1_3.contra_broker = {}

-- Size: Contra Broker
nasdaq_ntxoptions_cti_itch_v1_3.contra_broker.size = 4

-- Parse: Contra Broker
nasdaq_ntxoptions_cti_itch_v1_3.contra_broker.parse = TvbRange.uint

-- Display: Contra Broker
nasdaq_ntxoptions_cti_itch_v1_3.contra_broker.display = function(value)
  return "Contra Broker: "..value
end

-- Dissect: Contra Broker
nasdaq_ntxoptions_cti_itch_v1_3.contra_broker.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.contra_broker.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.contra_broker.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.contra_broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.contra_broker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Capacity: Contra side capacity

nasdaq_ntxoptions_cti_itch_v1_3.contra_capacity = {}

-- Size: Contra Capacity
nasdaq_ntxoptions_cti_itch_v1_3.contra_capacity.size = 1

-- Parse: Contra Capacity
nasdaq_ntxoptions_cti_itch_v1_3.contra_capacity.parse = TvbRange.string

-- Display: Contra Capacity
nasdaq_ntxoptions_cti_itch_v1_3.contra_capacity.display = function(value)
  if value == "C" then
    return "Contra Capacity: Customer (C)"
  end
  if value == "Y" then
    return "Contra Capacity: Broker Dealer (Y)"
  end
  if value == "P" then
    return "Contra Capacity: Professional Customer (P)"
  end
  if value == "F" then
    return "Contra Capacity: Firm (F)"
  end
  if value == "M" then
    return "Contra Capacity: Market Maker (M)"
  end
  if value == "O" then
    return "Contra Capacity: Non Registered Market Maker (O)"
  end
  if value == " " then
    return "Contra Capacity: Not Applicable (<whitespace>)"
  end
  if value == "J" then
    return "Contra Capacity: Joint Back Office (J)"
  end

  return "Contra Capacity: Unknown("..value..")"
end

-- Dissect: Contra Capacity
nasdaq_ntxoptions_cti_itch_v1_3.contra_capacity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.contra_capacity.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.contra_capacity.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.contra_capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.contra_capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Exchange Clearing Number: Contra side: Exchange assigned clearing number

nasdaq_ntxoptions_cti_itch_v1_3.contra_exchange_clearing_number = {}

-- Size: Contra Exchange Clearing Number
nasdaq_ntxoptions_cti_itch_v1_3.contra_exchange_clearing_number.size = 4

-- Parse: Contra Exchange Clearing Number
nasdaq_ntxoptions_cti_itch_v1_3.contra_exchange_clearing_number.parse = TvbRange.uint

-- Display: Contra Exchange Clearing Number
nasdaq_ntxoptions_cti_itch_v1_3.contra_exchange_clearing_number.display = function(value)
  return "Contra Exchange Clearing Number: "..value
end

-- Dissect: Contra Exchange Clearing Number
nasdaq_ntxoptions_cti_itch_v1_3.contra_exchange_clearing_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.contra_exchange_clearing_number.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.contra_exchange_clearing_number.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.contra_exchange_clearing_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.contra_exchange_clearing_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Exchange House: Contra side: Exchange assigned house number

nasdaq_ntxoptions_cti_itch_v1_3.contra_exchange_house = {}

-- Size: Contra Exchange House
nasdaq_ntxoptions_cti_itch_v1_3.contra_exchange_house.size = 4

-- Parse: Contra Exchange House
nasdaq_ntxoptions_cti_itch_v1_3.contra_exchange_house.parse = TvbRange.uint

-- Display: Contra Exchange House
nasdaq_ntxoptions_cti_itch_v1_3.contra_exchange_house.display = function(value)
  return "Contra Exchange House: "..value
end

-- Dissect: Contra Exchange House
nasdaq_ntxoptions_cti_itch_v1_3.contra_exchange_house.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.contra_exchange_house.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.contra_exchange_house.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.contra_exchange_house.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.contra_exchange_house, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Give Up Occ Clearing Number: Contra side: OCC clearing number of the giving-up firm if OCC
-- clearing number above is CMTA, otherwise 0

nasdaq_ntxoptions_cti_itch_v1_3.contra_give_up_occ_clearing_number = {}

-- Size: Contra Give Up Occ Clearing Number
nasdaq_ntxoptions_cti_itch_v1_3.contra_give_up_occ_clearing_number.size = 4

-- Parse: Contra Give Up Occ Clearing Number
nasdaq_ntxoptions_cti_itch_v1_3.contra_give_up_occ_clearing_number.parse = TvbRange.uint

-- Display: Contra Give Up Occ Clearing Number
nasdaq_ntxoptions_cti_itch_v1_3.contra_give_up_occ_clearing_number.display = function(value)
  return "Contra Give Up Occ Clearing Number: "..value
end

-- Dissect: Contra Give Up Occ Clearing Number
nasdaq_ntxoptions_cti_itch_v1_3.contra_give_up_occ_clearing_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.contra_give_up_occ_clearing_number.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.contra_give_up_occ_clearing_number.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.contra_give_up_occ_clearing_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.contra_give_up_occ_clearing_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Mpid: Contra side: NASDAQ assigned MPID number for a stock leg

nasdaq_ntxoptions_cti_itch_v1_3.contra_mpid = {}

-- Size: Contra Mpid
nasdaq_ntxoptions_cti_itch_v1_3.contra_mpid.size = 5

-- Display: Contra Mpid
nasdaq_ntxoptions_cti_itch_v1_3.contra_mpid.display = function(value)
  return "Contra Mpid: "..value
end

-- Dissect: Contra Mpid
nasdaq_ntxoptions_cti_itch_v1_3.contra_mpid.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.contra_mpid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_cti_itch_v1_3.contra_mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.contra_mpid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Nscc: Contra side: NSCC clearing number for a stock leg

nasdaq_ntxoptions_cti_itch_v1_3.contra_nscc = {}

-- Size: Contra Nscc
nasdaq_ntxoptions_cti_itch_v1_3.contra_nscc.size = 4

-- Parse: Contra Nscc
nasdaq_ntxoptions_cti_itch_v1_3.contra_nscc.parse = TvbRange.uint

-- Display: Contra Nscc
nasdaq_ntxoptions_cti_itch_v1_3.contra_nscc.display = function(value)
  return "Contra Nscc: "..value
end

-- Dissect: Contra Nscc
nasdaq_ntxoptions_cti_itch_v1_3.contra_nscc.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.contra_nscc.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.contra_nscc.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.contra_nscc.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.contra_nscc, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Occ Clearing Number: Contra side: OCC clearing number or CMTA provided by firm

nasdaq_ntxoptions_cti_itch_v1_3.contra_occ_clearing_number = {}

-- Size: Contra Occ Clearing Number
nasdaq_ntxoptions_cti_itch_v1_3.contra_occ_clearing_number.size = 4

-- Parse: Contra Occ Clearing Number
nasdaq_ntxoptions_cti_itch_v1_3.contra_occ_clearing_number.parse = TvbRange.uint

-- Display: Contra Occ Clearing Number
nasdaq_ntxoptions_cti_itch_v1_3.contra_occ_clearing_number.display = function(value)
  return "Contra Occ Clearing Number: "..value
end

-- Dissect: Contra Occ Clearing Number
nasdaq_ntxoptions_cti_itch_v1_3.contra_occ_clearing_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.contra_occ_clearing_number.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.contra_occ_clearing_number.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.contra_occ_clearing_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.contra_occ_clearing_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Second Broker: Contra side: 2nd floor broker number

nasdaq_ntxoptions_cti_itch_v1_3.contra_second_broker = {}

-- Size: Contra Second Broker
nasdaq_ntxoptions_cti_itch_v1_3.contra_second_broker.size = 4

-- Parse: Contra Second Broker
nasdaq_ntxoptions_cti_itch_v1_3.contra_second_broker.parse = TvbRange.uint

-- Display: Contra Second Broker
nasdaq_ntxoptions_cti_itch_v1_3.contra_second_broker.display = function(value)
  return "Contra Second Broker: "..value
end

-- Dissect: Contra Second Broker
nasdaq_ntxoptions_cti_itch_v1_3.contra_second_broker.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.contra_second_broker.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.contra_second_broker.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.contra_second_broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.contra_second_broker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Correction Number: Trade correction number. 0 for new trades. Used to identify version of the
-- trade being corrected; increments by 1 for each subsequent correction.

nasdaq_ntxoptions_cti_itch_v1_3.correction_number = {}

-- Size: Correction Number
nasdaq_ntxoptions_cti_itch_v1_3.correction_number.size = 2

-- Parse: Correction Number
nasdaq_ntxoptions_cti_itch_v1_3.correction_number.parse = TvbRange.uint

-- Display: Correction Number
nasdaq_ntxoptions_cti_itch_v1_3.correction_number.display = function(value)
  return "Correction Number: "..value
end

-- Dissect: Correction Number
nasdaq_ntxoptions_cti_itch_v1_3.correction_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.correction_number.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.correction_number.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.correction_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.correction_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Id: Trade Group Id. Ties together all clearing trades of a given atomic transaction in the
-- matching engine. 0 if cross id is not available.

nasdaq_ntxoptions_cti_itch_v1_3.cross_id = {}

-- Size: Cross Id
nasdaq_ntxoptions_cti_itch_v1_3.cross_id.size = 4

-- Parse: Cross Id
nasdaq_ntxoptions_cti_itch_v1_3.cross_id.parse = TvbRange.uint

-- Display: Cross Id
nasdaq_ntxoptions_cti_itch_v1_3.cross_id.display = function(value)
  return "Cross Id: "..value
end

-- Dissect: Cross Id
nasdaq_ntxoptions_cti_itch_v1_3.cross_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.cross_id.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.cross_id.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.cross_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.cross_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Trading State: Current trading state for the option on the exchange: H = Halt in effect,
-- T = Trading resumed

nasdaq_ntxoptions_cti_itch_v1_3.current_trading_state = {}

-- Size: Current Trading State
nasdaq_ntxoptions_cti_itch_v1_3.current_trading_state.size = 1

-- Parse: Current Trading State
nasdaq_ntxoptions_cti_itch_v1_3.current_trading_state.parse = TvbRange.string

-- Display: Current Trading State
nasdaq_ntxoptions_cti_itch_v1_3.current_trading_state.labels = {
  ["H"] = "Current Trading State: Halt In Effect (H)",
  ["T"] = "Current Trading State: Trading Resumed (T)",
}

nasdaq_ntxoptions_cti_itch_v1_3.current_trading_state.display = function(value)
  return nasdaq_ntxoptions_cti_itch_v1_3.current_trading_state.labels[value] or "Current Trading State: Unknown("..value..")"
end

-- Dissect: Current Trading State
nasdaq_ntxoptions_cti_itch_v1_3.current_trading_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.current_trading_state.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.current_trading_state.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.current_trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.current_trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Customer Strategy Leg: Leg reference id of a complex order as sent by the customer or spaces

nasdaq_ntxoptions_cti_itch_v1_3.customer_strategy_leg = {}

-- Size: Customer Strategy Leg
nasdaq_ntxoptions_cti_itch_v1_3.customer_strategy_leg.size = 5

-- Display: Customer Strategy Leg
nasdaq_ntxoptions_cti_itch_v1_3.customer_strategy_leg.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Customer Strategy Leg: No Value"
  end

  return "Customer Strategy Leg: "..value
end

-- Dissect: Customer Strategy Leg
nasdaq_ntxoptions_cti_itch_v1_3.customer_strategy_leg.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.customer_strategy_leg.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_cti_itch_v1_3.customer_strategy_leg.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Customer Strategy Leg: No Value"
  end

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.customer_strategy_leg, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Debug Text: Free form human readable text

nasdaq_ntxoptions_cti_itch_v1_3.debug_text = {}

-- Display: Debug Text
nasdaq_ntxoptions_cti_itch_v1_3.debug_text.display = function(value)
  return "Debug Text: "..value
end

-- Dissect runtime sized field: Debug Text
nasdaq_ntxoptions_cti_itch_v1_3.debug_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = nasdaq_ntxoptions_cti_itch_v1_3.debug_text.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.debug_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Event Code: Refer to System Event Codes

nasdaq_ntxoptions_cti_itch_v1_3.event_code = {}

-- Size: Event Code
nasdaq_ntxoptions_cti_itch_v1_3.event_code.size = 1

-- Parse: Event Code
nasdaq_ntxoptions_cti_itch_v1_3.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_ntxoptions_cti_itch_v1_3.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Opening Process (Q)",
  ["N"] = "Event Code: End Of Normal Hours Processing (N)",
  ["L"] = "Event Code: End Of Late Hours Processing (L)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Messages (C)",
}

nasdaq_ntxoptions_cti_itch_v1_3.event_code.display = function(value)
  return nasdaq_ntxoptions_cti_itch_v1_3.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_ntxoptions_cti_itch_v1_3.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.event_code.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exchange Clearing Number: Same side: Exchange assigned clearing number

nasdaq_ntxoptions_cti_itch_v1_3.exchange_clearing_number = {}

-- Size: Exchange Clearing Number
nasdaq_ntxoptions_cti_itch_v1_3.exchange_clearing_number.size = 4

-- Parse: Exchange Clearing Number
nasdaq_ntxoptions_cti_itch_v1_3.exchange_clearing_number.parse = TvbRange.uint

-- Display: Exchange Clearing Number
nasdaq_ntxoptions_cti_itch_v1_3.exchange_clearing_number.display = function(value)
  return "Exchange Clearing Number: "..value
end

-- Dissect: Exchange Clearing Number
nasdaq_ntxoptions_cti_itch_v1_3.exchange_clearing_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.exchange_clearing_number.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.exchange_clearing_number.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.exchange_clearing_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.exchange_clearing_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exchange House: Same side: Exchange assigned house number

nasdaq_ntxoptions_cti_itch_v1_3.exchange_house = {}

-- Size: Exchange House
nasdaq_ntxoptions_cti_itch_v1_3.exchange_house.size = 4

-- Parse: Exchange House
nasdaq_ntxoptions_cti_itch_v1_3.exchange_house.parse = TvbRange.uint

-- Display: Exchange House
nasdaq_ntxoptions_cti_itch_v1_3.exchange_house.display = function(value)
  return "Exchange House: "..value
end

-- Dissect: Exchange House
nasdaq_ntxoptions_cti_itch_v1_3.exchange_house.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.exchange_house.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.exchange_house.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.exchange_house.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.exchange_house, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exchange Suffix: Same side: Exchange assigned house suffix for market makers (badge suffix)

nasdaq_ntxoptions_cti_itch_v1_3.exchange_suffix = {}

-- Size: Exchange Suffix
nasdaq_ntxoptions_cti_itch_v1_3.exchange_suffix.size = 1

-- Parse: Exchange Suffix
nasdaq_ntxoptions_cti_itch_v1_3.exchange_suffix.parse = TvbRange.string

-- Display: Exchange Suffix
nasdaq_ntxoptions_cti_itch_v1_3.exchange_suffix.display = function(value)
  return "Exchange Suffix: "..value
end

-- Dissect: Exchange Suffix
nasdaq_ntxoptions_cti_itch_v1_3.exchange_suffix.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.exchange_suffix.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.exchange_suffix.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.exchange_suffix.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.exchange_suffix, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Market: Away execution market id, space for trades that are not away

nasdaq_ntxoptions_cti_itch_v1_3.execution_market = {}

-- Size: Execution Market
nasdaq_ntxoptions_cti_itch_v1_3.execution_market.size = 1

-- Parse: Execution Market
nasdaq_ntxoptions_cti_itch_v1_3.execution_market.parse = TvbRange.string

-- Display: Execution Market
nasdaq_ntxoptions_cti_itch_v1_3.execution_market.display = function(value)
  if value == "A" then
    return "Execution Market: Amex (A)"
  end
  if value == "B" then
    return "Execution Market: Box (B)"
  end
  if value == "C" then
    return "Execution Market: Cboe (C)"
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
    return "Execution Market: Bx Options (T)"
  end
  if value == "M" then
    return "Execution Market: Miax (M)"
  end
  if value == "H" then
    return "Execution Market: Ise Gemini (H)"
  end
  if value == "E" then
    return "Execution Market: Bats Edgx (E)"
  end
  if value == "J" then
    return "Execution Market: Ise Mercury (J)"
  end
  if value == "P" then
    return "Execution Market: Miax Pearl (P)"
  end
  if value == " " then
    return "Execution Market: Not Away Trade (<whitespace>)"
  end

  return "Execution Market: Unknown("..value..")"
end

-- Dissect: Execution Market
nasdaq_ntxoptions_cti_itch_v1_3.execution_market.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.execution_market.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.execution_market.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.execution_market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.execution_market, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Type: A = automatic, M = manual. A trade is automatic when it is assigned by the
-- electronic matching engine.

nasdaq_ntxoptions_cti_itch_v1_3.execution_type = {}

-- Size: Execution Type
nasdaq_ntxoptions_cti_itch_v1_3.execution_type.size = 1

-- Parse: Execution Type
nasdaq_ntxoptions_cti_itch_v1_3.execution_type.parse = TvbRange.string

-- Display: Execution Type
nasdaq_ntxoptions_cti_itch_v1_3.execution_type.labels = {
  ["A"] = "Execution Type: Automatic (A)",
  ["M"] = "Execution Type: Manual (M)",
}

nasdaq_ntxoptions_cti_itch_v1_3.execution_type.display = function(value)
  return nasdaq_ntxoptions_cti_itch_v1_3.execution_type.labels[value] or "Execution Type: Unknown("..value..")"
end

-- Dissect: Execution Type
nasdaq_ntxoptions_cti_itch_v1_3.execution_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.execution_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.execution_type.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.execution_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.execution_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Firm: Firm for FIX/OTTO orders or spaces

nasdaq_ntxoptions_cti_itch_v1_3.firm = {}

-- Size: Firm
nasdaq_ntxoptions_cti_itch_v1_3.firm.size = 4

-- Display: Firm
nasdaq_ntxoptions_cti_itch_v1_3.firm.display = function(value)
  return "Firm: "..value
end

-- Dissect: Firm
nasdaq_ntxoptions_cti_itch_v1_3.firm.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.firm.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_cti_itch_v1_3.firm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.firm, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Give Up Occ Clearing Number: Same side: OCC clearing number of the giving-up firm if OCC clearing
-- number above is CMTA, otherwise 0

nasdaq_ntxoptions_cti_itch_v1_3.give_up_occ_clearing_number = {}

-- Size: Give Up Occ Clearing Number
nasdaq_ntxoptions_cti_itch_v1_3.give_up_occ_clearing_number.size = 4

-- Parse: Give Up Occ Clearing Number
nasdaq_ntxoptions_cti_itch_v1_3.give_up_occ_clearing_number.parse = TvbRange.uint

-- Display: Give Up Occ Clearing Number
nasdaq_ntxoptions_cti_itch_v1_3.give_up_occ_clearing_number.display = function(value)
  return "Give Up Occ Clearing Number: "..value
end

-- Dissect: Give Up Occ Clearing Number
nasdaq_ntxoptions_cti_itch_v1_3.give_up_occ_clearing_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.give_up_occ_clearing_number.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.give_up_occ_clearing_number.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.give_up_occ_clearing_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.give_up_occ_clearing_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquidity: Liquidity indicator. Additional alphanumeric values may be added in the future and
-- should be considered as potential valid values.

nasdaq_ntxoptions_cti_itch_v1_3.liquidity = {}

-- Size: Liquidity
nasdaq_ntxoptions_cti_itch_v1_3.liquidity.size = 1

-- Parse: Liquidity
nasdaq_ntxoptions_cti_itch_v1_3.liquidity.parse = TvbRange.string

-- Display: Liquidity
nasdaq_ntxoptions_cti_itch_v1_3.liquidity.labels = {
  ["A"] = "Liquidity: Add (A)",
  ["R"] = "Liquidity: Remove (R)",
  ["J"] = "Liquidity: Order Exposure Alerted (J)",
  ["K"] = "Liquidity: Executed Against A Flash Order (K)",
  ["F"] = "Liquidity: Opening Trade Customer To Customer (F)",
  ["O"] = "Liquidity: Opening Trade (O)",
  ["N"] = "Liquidity: None (N)",
}

nasdaq_ntxoptions_cti_itch_v1_3.liquidity.display = function(value)
  return nasdaq_ntxoptions_cti_itch_v1_3.liquidity.labels[value] or "Liquidity: Unknown("..value..")"
end

-- Dissect: Liquidity
nasdaq_ntxoptions_cti_itch_v1_3.liquidity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.liquidity.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.liquidity.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.liquidity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.liquidity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Id: Execution Id (0 for manual trades). Uniquely identifies an execution for a given day;
-- can be used to match executions sent on SQF or other feeds.

nasdaq_ntxoptions_cti_itch_v1_3.match_id = {}

-- Size: Match Id
nasdaq_ntxoptions_cti_itch_v1_3.match_id.size = 4

-- Parse: Match Id
nasdaq_ntxoptions_cti_itch_v1_3.match_id.parse = TvbRange.uint

-- Display: Match Id
nasdaq_ntxoptions_cti_itch_v1_3.match_id.display = function(value)
  return "Match Id: "..value
end

-- Dissect: Match Id
nasdaq_ntxoptions_cti_itch_v1_3.match_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.match_id.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.match_id.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.match_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpid: Same side: NASDAQ assigned MPID number for a stock leg

nasdaq_ntxoptions_cti_itch_v1_3.mpid = {}

-- Size: Mpid
nasdaq_ntxoptions_cti_itch_v1_3.mpid.size = 5

-- Display: Mpid
nasdaq_ntxoptions_cti_itch_v1_3.mpid.display = function(value)
  return "Mpid: "..value
end

-- Dissect: Mpid
nasdaq_ntxoptions_cti_itch_v1_3.mpid.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.mpid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_cti_itch_v1_3.mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.mpid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpv: Minimum Price Variation for this option: E = penny Everywhere, S = Scaled, P = penny Pilot

nasdaq_ntxoptions_cti_itch_v1_3.mpv = {}

-- Size: Mpv
nasdaq_ntxoptions_cti_itch_v1_3.mpv.size = 1

-- Parse: Mpv
nasdaq_ntxoptions_cti_itch_v1_3.mpv.parse = TvbRange.string

-- Display: Mpv
nasdaq_ntxoptions_cti_itch_v1_3.mpv.labels = {
  ["E"] = "Mpv: Penny Everywhere (E)",
  ["S"] = "Mpv: Scaled (S)",
  ["P"] = "Mpv: Penny Pilot (P)",
}

nasdaq_ntxoptions_cti_itch_v1_3.mpv.display = function(value)
  return nasdaq_ntxoptions_cti_itch_v1_3.mpv.labels[value] or "Mpv: Unknown("..value..")"
end

-- Dissect: Mpv
nasdaq_ntxoptions_cti_itch_v1_3.mpv.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.mpv.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.mpv.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.mpv.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.mpv, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Multi Account: Same side: Sub or multi account if provided in the order (FIX tag 440 Clearing
-- Account)

nasdaq_ntxoptions_cti_itch_v1_3.multi_account = {}

-- Size: Multi Account
nasdaq_ntxoptions_cti_itch_v1_3.multi_account.size = 5

-- Display: Multi Account
nasdaq_ntxoptions_cti_itch_v1_3.multi_account.display = function(value)
  return "Multi Account: "..value
end

-- Dissect: Multi Account
nasdaq_ntxoptions_cti_itch_v1_3.multi_account.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.multi_account.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_cti_itch_v1_3.multi_account.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.multi_account, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: Nanoseconds portion of timestamp (0 to 999999999)

nasdaq_ntxoptions_cti_itch_v1_3.nanoseconds = {}

-- Size: Nanoseconds
nasdaq_ntxoptions_cti_itch_v1_3.nanoseconds.size = 4

-- Parse: Nanoseconds
nasdaq_ntxoptions_cti_itch_v1_3.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
nasdaq_ntxoptions_cti_itch_v1_3.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
nasdaq_ntxoptions_cti_itch_v1_3.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.nanoseconds.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.nanoseconds.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nscc: Same side: NSCC clearing number for a stock leg

nasdaq_ntxoptions_cti_itch_v1_3.nscc = {}

-- Size: Nscc
nasdaq_ntxoptions_cti_itch_v1_3.nscc.size = 4

-- Parse: Nscc
nasdaq_ntxoptions_cti_itch_v1_3.nscc.parse = TvbRange.uint

-- Display: Nscc
nasdaq_ntxoptions_cti_itch_v1_3.nscc.display = function(value)
  return "Nscc: "..value
end

-- Dissect: Nscc
nasdaq_ntxoptions_cti_itch_v1_3.nscc.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.nscc.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.nscc.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.nscc.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.nscc, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Occ Clearing Number: Same side: OCC clearing number or CMTA provided by firm

nasdaq_ntxoptions_cti_itch_v1_3.occ_clearing_number = {}

-- Size: Occ Clearing Number
nasdaq_ntxoptions_cti_itch_v1_3.occ_clearing_number.size = 4

-- Parse: Occ Clearing Number
nasdaq_ntxoptions_cti_itch_v1_3.occ_clearing_number.parse = TvbRange.uint

-- Display: Occ Clearing Number
nasdaq_ntxoptions_cti_itch_v1_3.occ_clearing_number.display = function(value)
  return "Occ Clearing Number: "..value
end

-- Dissect: Occ Clearing Number
nasdaq_ntxoptions_cti_itch_v1_3.occ_clearing_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.occ_clearing_number.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.occ_clearing_number.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.occ_clearing_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.occ_clearing_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Close Indicator: Open/Close indicator from FIX/OTTO orders. Space for stock leg.

nasdaq_ntxoptions_cti_itch_v1_3.open_close_indicator = {}

-- Size: Open Close Indicator
nasdaq_ntxoptions_cti_itch_v1_3.open_close_indicator.size = 1

-- Parse: Open Close Indicator
nasdaq_ntxoptions_cti_itch_v1_3.open_close_indicator.parse = TvbRange.string

-- Display: Open Close Indicator
nasdaq_ntxoptions_cti_itch_v1_3.open_close_indicator.display = function(value)
  return "Open Close Indicator: "..value
end

-- Dissect: Open Close Indicator
nasdaq_ntxoptions_cti_itch_v1_3.open_close_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.open_close_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.open_close_indicator.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.open_close_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.open_close_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Closing Type: N = Normal hours, L = Late hours, W = WCO Early Closing at 12:00 Noon (PHLX
-- Only)

nasdaq_ntxoptions_cti_itch_v1_3.option_closing_type = {}

-- Size: Option Closing Type
nasdaq_ntxoptions_cti_itch_v1_3.option_closing_type.size = 1

-- Parse: Option Closing Type
nasdaq_ntxoptions_cti_itch_v1_3.option_closing_type.parse = TvbRange.string

-- Display: Option Closing Type
nasdaq_ntxoptions_cti_itch_v1_3.option_closing_type.labels = {
  ["N"] = "Option Closing Type: Normal Hours (N)",
  ["L"] = "Option Closing Type: Late Hours (L)",
}

nasdaq_ntxoptions_cti_itch_v1_3.option_closing_type.display = function(value)
  return nasdaq_ntxoptions_cti_itch_v1_3.option_closing_type.labels[value] or "Option Closing Type: Unknown("..value..")"
end

-- Dissect: Option Closing Type
nasdaq_ntxoptions_cti_itch_v1_3.option_closing_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.option_closing_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.option_closing_type.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.option_closing_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.option_closing_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Id: Option id assigned by exchange daily

nasdaq_ntxoptions_cti_itch_v1_3.option_id = {}

-- Size: Option Id
nasdaq_ntxoptions_cti_itch_v1_3.option_id.size = 4

-- Parse: Option Id
nasdaq_ntxoptions_cti_itch_v1_3.option_id.parse = TvbRange.uint

-- Display: Option Id
nasdaq_ntxoptions_cti_itch_v1_3.option_id.display = function(value)
  return "Option Id: "..value
end

-- Dissect: Option Id
nasdaq_ntxoptions_cti_itch_v1_3.option_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.option_id.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.option_id.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.option_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.option_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Kind: C = Call, P = Put

nasdaq_ntxoptions_cti_itch_v1_3.option_kind = {}

-- Size: Option Kind
nasdaq_ntxoptions_cti_itch_v1_3.option_kind.size = 1

-- Parse: Option Kind
nasdaq_ntxoptions_cti_itch_v1_3.option_kind.parse = TvbRange.string

-- Display: Option Kind
nasdaq_ntxoptions_cti_itch_v1_3.option_kind.display = function(value)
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
nasdaq_ntxoptions_cti_itch_v1_3.option_kind.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.option_kind.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.option_kind.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.option_kind.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.option_kind, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Right padded FIX/OTTO order id or spaces

nasdaq_ntxoptions_cti_itch_v1_3.order_id = {}

-- Size: Order Id
nasdaq_ntxoptions_cti_itch_v1_3.order_id.size = 30

-- Display: Order Id
nasdaq_ntxoptions_cti_itch_v1_3.order_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Order Id: No Value"
  end

  return "Order Id: "..value
end

-- Dissect: Order Id
nasdaq_ntxoptions_cti_itch_v1_3.order_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.order_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_cti_itch_v1_3.order_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Order Id: No Value"
  end

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Price: Price of the order/quote/sweep: fixed point with 4 decimal digits. 0 for MKT Orders
-- (indicated by the MKT bit in Order Indicators) and for manual trades, trade corrections and
-- cancels.

nasdaq_ntxoptions_cti_itch_v1_3.order_price = {}

-- Size: Order Price
nasdaq_ntxoptions_cti_itch_v1_3.order_price.size = 4

-- Parse: Order Price
nasdaq_ntxoptions_cti_itch_v1_3.order_price.parse = TvbRange.uint

-- Display: Order Price
nasdaq_ntxoptions_cti_itch_v1_3.order_price.display = function(value)
  return "Order Price: "..value
end

-- Translate: Order Price
nasdaq_ntxoptions_cti_itch_v1_3.order_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Order Price
nasdaq_ntxoptions_cti_itch_v1_3.order_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.order_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_cti_itch_v1_3.order_price.parse(range)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.order_price.translate(raw)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.order_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.order_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Size: Size of the order/quote/sweep or 0 for manual trades, trade corrections and cancels

nasdaq_ntxoptions_cti_itch_v1_3.order_size = {}

-- Size: Order Size
nasdaq_ntxoptions_cti_itch_v1_3.order_size.size = 4

-- Parse: Order Size
nasdaq_ntxoptions_cti_itch_v1_3.order_size.parse = TvbRange.uint

-- Display: Order Size
nasdaq_ntxoptions_cti_itch_v1_3.order_size.display = function(value)
  return "Order Size: "..value
end

-- Dissect: Order Size
nasdaq_ntxoptions_cti_itch_v1_3.order_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.order_size.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.order_size.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.order_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.order_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Origin Market: Originating market of the order for market makers (FIX tag 207 Security Exchange);
-- space when the capacity of this side of the trade is not O or A

nasdaq_ntxoptions_cti_itch_v1_3.origin_market = {}

-- Size: Origin Market
nasdaq_ntxoptions_cti_itch_v1_3.origin_market.size = 1

-- Parse: Origin Market
nasdaq_ntxoptions_cti_itch_v1_3.origin_market.parse = TvbRange.string

-- Display: Origin Market
nasdaq_ntxoptions_cti_itch_v1_3.origin_market.display = function(value)
  if value == "A" then
    return "Origin Market: Amex (A)"
  end
  if value == "B" then
    return "Origin Market: Box (B)"
  end
  if value == "C" then
    return "Origin Market: Cboe (C)"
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
  if value == "Z" then
    return "Origin Market: Bats (Z)"
  end
  if value == "X" then
    return "Origin Market: Phlx (X)"
  end
  if value == "T" then
    return "Origin Market: Bx Options (T)"
  end
  if value == "M" then
    return "Origin Market: Miax (M)"
  end
  if value == "H" then
    return "Origin Market: Ise Gemini (H)"
  end
  if value == "E" then
    return "Origin Market: Bats Edgx (E)"
  end
  if value == "J" then
    return "Origin Market: Ise Mercury (J)"
  end
  if value == "P" then
    return "Origin Market: Miax Pearl (P)"
  end
  if value == " " then
    return "Origin Market: Not Applicable (<whitespace>)"
  end

  return "Origin Market: Unknown("..value..")"
end

-- Dissect: Origin Market
nasdaq_ntxoptions_cti_itch_v1_3.origin_market.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.origin_market.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.origin_market.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.origin_market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.origin_market, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Origin Type: Origin of this side of the trade

nasdaq_ntxoptions_cti_itch_v1_3.origin_type = {}

-- Size: Origin Type
nasdaq_ntxoptions_cti_itch_v1_3.origin_type.size = 1

-- Parse: Origin Type
nasdaq_ntxoptions_cti_itch_v1_3.origin_type.parse = TvbRange.string

-- Display: Origin Type
nasdaq_ntxoptions_cti_itch_v1_3.origin_type.display = function(value)
  if value == "O" then
    return "Origin Type: Fix Order (O)"
  end
  if value == "T" then
    return "Origin Type: Otto Quo Order (T)"
  end
  if value == "E" then
    return "Origin Type: Otto Sweep (E)"
  end
  if value == "Q" then
    return "Origin Type: Sqf Quote (Q)"
  end
  if value == "W" then
    return "Origin Type: Sqf Sweep (W)"
  end
  if value == "G" then
    return "Origin Type: Pixl Prism Primary Fix Order (G)"
  end
  if value == "H" then
    return "Origin Type: Pixl Prism Contra Fix Order (H)"
  end
  if value == "I" then
    return "Origin Type: Pixl Prism Response Fix Order (I)"
  end
  if value == "J" then
    return "Origin Type: Pixl Prism Response Sqf Sweep (J)"
  end
  if value == " " then
    return "Origin Type: Others (<whitespace>)"
  end

  return "Origin Type: Unknown("..value..")"
end

-- Dissect: Origin Type
nasdaq_ntxoptions_cti_itch_v1_3.origin_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.origin_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.origin_type.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.origin_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.origin_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of data message not including this field

nasdaq_ntxoptions_cti_itch_v1_3.packet_length = {}

-- Size: Packet Length
nasdaq_ntxoptions_cti_itch_v1_3.packet_length.size = 2

-- Parse: Packet Length
nasdaq_ntxoptions_cti_itch_v1_3.packet_length.parse = TvbRange.uint

-- Display: Packet Length
nasdaq_ntxoptions_cti_itch_v1_3.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
nasdaq_ntxoptions_cti_itch_v1_3.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.packet_length.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.packet_length.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Login password

nasdaq_ntxoptions_cti_itch_v1_3.password = {}

-- Size: Password
nasdaq_ntxoptions_cti_itch_v1_3.password.size = 10

-- Display: Password
nasdaq_ntxoptions_cti_itch_v1_3.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
nasdaq_ntxoptions_cti_itch_v1_3.password.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_cti_itch_v1_3.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Principal Agent: Capacity for a stock leg: A = Agency Order, P = Principle, R = Riskless
-- Principle, space = Not a stock leg

nasdaq_ntxoptions_cti_itch_v1_3.principal_agent = {}

-- Size: Principal Agent
nasdaq_ntxoptions_cti_itch_v1_3.principal_agent.size = 1

-- Parse: Principal Agent
nasdaq_ntxoptions_cti_itch_v1_3.principal_agent.parse = TvbRange.string

-- Display: Principal Agent
nasdaq_ntxoptions_cti_itch_v1_3.principal_agent.display = function(value)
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
nasdaq_ntxoptions_cti_itch_v1_3.principal_agent.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.principal_agent.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.principal_agent.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.principal_agent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.principal_agent, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Id: Quote id for quotes with ids (from SQF feed v6 and higher). Right padded 1 for quotes
-- without ids, spaces if this side of the trade is not a quote. Binary.

nasdaq_ntxoptions_cti_itch_v1_3.quote_id = {}

-- Size: Quote Id
nasdaq_ntxoptions_cti_itch_v1_3.quote_id.size = 8

-- Parse: Quote Id
nasdaq_ntxoptions_cti_itch_v1_3.quote_id.parse = TvbRange.uint64

-- Display: Quote Id
nasdaq_ntxoptions_cti_itch_v1_3.quote_id.display = function(value)
  return "Quote Id: "..value
end

-- Dissect: Quote Id
nasdaq_ntxoptions_cti_itch_v1_3.quote_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.quote_id.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.quote_id.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.quote_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.quote_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ref Correction Number: For corrected trades, correction number of prior trade. 0 if never
-- corrected.

nasdaq_ntxoptions_cti_itch_v1_3.ref_correction_number = {}

-- Size: Ref Correction Number
nasdaq_ntxoptions_cti_itch_v1_3.ref_correction_number.size = 2

-- Parse: Ref Correction Number
nasdaq_ntxoptions_cti_itch_v1_3.ref_correction_number.parse = TvbRange.uint

-- Display: Ref Correction Number
nasdaq_ntxoptions_cti_itch_v1_3.ref_correction_number.display = function(value)
  return "Ref Correction Number: "..value
end

-- Dissect: Ref Correction Number
nasdaq_ntxoptions_cti_itch_v1_3.ref_correction_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.ref_correction_number.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.ref_correction_number.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.ref_correction_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.ref_correction_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ref Trade Id: For corrected trades, trade id of prior trade. 0 if never corrected.

nasdaq_ntxoptions_cti_itch_v1_3.ref_trade_id = {}

-- Size: Ref Trade Id
nasdaq_ntxoptions_cti_itch_v1_3.ref_trade_id.size = 4

-- Parse: Ref Trade Id
nasdaq_ntxoptions_cti_itch_v1_3.ref_trade_id.parse = TvbRange.uint

-- Display: Ref Trade Id
nasdaq_ntxoptions_cti_itch_v1_3.ref_trade_id.display = function(value)
  return "Ref Trade Id: "..value
end

-- Dissect: Ref Trade Id
nasdaq_ntxoptions_cti_itch_v1_3.ref_trade_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.ref_trade_id.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.ref_trade_id.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.ref_trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.ref_trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Login Reject Codes

nasdaq_ntxoptions_cti_itch_v1_3.reject_reason_code = {}

-- Size: Reject Reason Code
nasdaq_ntxoptions_cti_itch_v1_3.reject_reason_code.size = 1

-- Parse: Reject Reason Code
nasdaq_ntxoptions_cti_itch_v1_3.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
nasdaq_ntxoptions_cti_itch_v1_3.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Not Authorized (A)",
  ["S"] = "Reject Reason Code: Session Not Available (S)",
}

nasdaq_ntxoptions_cti_itch_v1_3.reject_reason_code.display = function(value)
  return nasdaq_ntxoptions_cti_itch_v1_3.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
nasdaq_ntxoptions_cti_itch_v1_3.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.reject_reason_code.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.reject_reason_code.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

nasdaq_ntxoptions_cti_itch_v1_3.requested_sequence_number = {}

-- Size: Requested Sequence Number
nasdaq_ntxoptions_cti_itch_v1_3.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
nasdaq_ntxoptions_cti_itch_v1_3.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
nasdaq_ntxoptions_cti_itch_v1_3.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_ntxoptions_cti_itch_v1_3.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_ntxoptions_cti_itch_v1_3.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

nasdaq_ntxoptions_cti_itch_v1_3.requested_session = {}

-- Size: Requested Session
nasdaq_ntxoptions_cti_itch_v1_3.requested_session.size = 10

-- Display: Requested Session
nasdaq_ntxoptions_cti_itch_v1_3.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
nasdaq_ntxoptions_cti_itch_v1_3.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_ntxoptions_cti_itch_v1_3.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 6: Reserved for future extension

nasdaq_ntxoptions_cti_itch_v1_3.reserved_6 = {}

-- Size: Reserved 6
nasdaq_ntxoptions_cti_itch_v1_3.reserved_6.size = 6

-- Parse: Reserved 6
nasdaq_ntxoptions_cti_itch_v1_3.reserved_6.parse = TvbRange.bytes

-- Display: Reserved 6
nasdaq_ntxoptions_cti_itch_v1_3.reserved_6.display = function(value)
  return "Reserved 6: "..value
end

-- Dissect: Reserved 6
nasdaq_ntxoptions_cti_itch_v1_3.reserved_6.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.reserved_6.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.reserved_6.parse(range):tohex(false, " ")
  local display = nasdaq_ntxoptions_cti_itch_v1_3.reserved_6.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.reserved_6, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 8: Reserved for future extension

nasdaq_ntxoptions_cti_itch_v1_3.reserved_8 = {}

-- Size: Reserved 8
nasdaq_ntxoptions_cti_itch_v1_3.reserved_8.size = 8

-- Parse: Reserved 8
nasdaq_ntxoptions_cti_itch_v1_3.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
nasdaq_ntxoptions_cti_itch_v1_3.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
nasdaq_ntxoptions_cti_itch_v1_3.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.reserved_8.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.reserved_8.parse(range):tohex(false, " ")
  local display = nasdaq_ntxoptions_cti_itch_v1_3.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Broker: Same side: 2nd floor broker number

nasdaq_ntxoptions_cti_itch_v1_3.second_broker = {}

-- Size: Second Broker
nasdaq_ntxoptions_cti_itch_v1_3.second_broker.size = 4

-- Parse: Second Broker
nasdaq_ntxoptions_cti_itch_v1_3.second_broker.parse = TvbRange.uint

-- Display: Second Broker
nasdaq_ntxoptions_cti_itch_v1_3.second_broker.display = function(value)
  return "Second Broker: "..value
end

-- Dissect: Second Broker
nasdaq_ntxoptions_cti_itch_v1_3.second_broker.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.second_broker.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.second_broker.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.second_broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.second_broker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved 8: Reserved for future extension

nasdaq_ntxoptions_cti_itch_v1_3.second_reserved_8 = {}

-- Size: Second Reserved 8
nasdaq_ntxoptions_cti_itch_v1_3.second_reserved_8.size = 8

-- Parse: Second Reserved 8
nasdaq_ntxoptions_cti_itch_v1_3.second_reserved_8.parse = TvbRange.bytes

-- Display: Second Reserved 8
nasdaq_ntxoptions_cti_itch_v1_3.second_reserved_8.display = function(value)
  return "Second Reserved 8: "..value
end

-- Dissect: Second Reserved 8
nasdaq_ntxoptions_cti_itch_v1_3.second_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.second_reserved_8.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.second_reserved_8.parse(range):tohex(false, " ")
  local display = nasdaq_ntxoptions_cti_itch_v1_3.second_reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.second_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Seconds: Seconds portion of timestamp: whole seconds after midnight US Eastern Time (0 to 86400)

nasdaq_ntxoptions_cti_itch_v1_3.seconds = {}

-- Size: Seconds
nasdaq_ntxoptions_cti_itch_v1_3.seconds.size = 4

-- Parse: Seconds
nasdaq_ntxoptions_cti_itch_v1_3.seconds.parse = TvbRange.uint

-- Display: Seconds
nasdaq_ntxoptions_cti_itch_v1_3.seconds.display = function(value)
  return "Seconds: "..value
end

-- Dissect: Seconds
nasdaq_ntxoptions_cti_itch_v1_3.seconds.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.seconds.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.seconds.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.seconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.seconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: Option root symbol

nasdaq_ntxoptions_cti_itch_v1_3.security_symbol = {}

-- Size: Security Symbol
nasdaq_ntxoptions_cti_itch_v1_3.security_symbol.size = 5

-- Display: Security Symbol
nasdaq_ntxoptions_cti_itch_v1_3.security_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Symbol: No Value"
  end

  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
nasdaq_ntxoptions_cti_itch_v1_3.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_cti_itch_v1_3.security_symbol.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Security Symbol: No Value"
  end

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Send Type: S = Send (original transmission), P = Possible duplicate (unsolicited retransmission)

nasdaq_ntxoptions_cti_itch_v1_3.send_type = {}

-- Size: Send Type
nasdaq_ntxoptions_cti_itch_v1_3.send_type.size = 1

-- Parse: Send Type
nasdaq_ntxoptions_cti_itch_v1_3.send_type.parse = TvbRange.string

-- Display: Send Type
nasdaq_ntxoptions_cti_itch_v1_3.send_type.labels = {
  ["S"] = "Send Type: Send (S)",
  ["P"] = "Send Type: Possible Duplicate (P)",
}

nasdaq_ntxoptions_cti_itch_v1_3.send_type.display = function(value)
  return nasdaq_ntxoptions_cti_itch_v1_3.send_type.labels[value] or "Send Type: Unknown("..value..")"
end

-- Dissect: Send Type
nasdaq_ntxoptions_cti_itch_v1_3.send_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.send_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.send_type.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.send_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.send_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequenced Message Type: Value identifying sequenced message type

nasdaq_ntxoptions_cti_itch_v1_3.sequenced_message_type = {}

-- Size: Sequenced Message Type
nasdaq_ntxoptions_cti_itch_v1_3.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
nasdaq_ntxoptions_cti_itch_v1_3.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
nasdaq_ntxoptions_cti_itch_v1_3.sequenced_message_type.labels = {
  ["S"] = "Sequenced Message Type: System Event Message (S)",
  ["D"] = "Sequenced Message Type: Options Directory Message (D)",
  ["H"] = "Sequenced Message Type: Security Trading Action Message (H)",
  ["T"] = "Sequenced Message Type: Trade Message (T)",
  ["V"] = "Sequenced Message Type: Cancel Trade Message (V)",
}

nasdaq_ntxoptions_cti_itch_v1_3.sequenced_message_type.display = function(value)
  return nasdaq_ntxoptions_cti_itch_v1_3.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
nasdaq_ntxoptions_cti_itch_v1_3.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.sequenced_message_type.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Packet Type: Code identifying this packet type sent by the server

nasdaq_ntxoptions_cti_itch_v1_3.server_packet_type = {}

-- Size: Server Packet Type
nasdaq_ntxoptions_cti_itch_v1_3.server_packet_type.size = 1

-- Parse: Server Packet Type
nasdaq_ntxoptions_cti_itch_v1_3.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
nasdaq_ntxoptions_cti_itch_v1_3.server_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["A"] = "Packet Type: Login Accepted Packet (A)",
  ["J"] = "Packet Type: Login Rejected Packet (J)",
  ["S"] = "Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Packet Type: Server Heartbeat Packet (H)",
  ["Z"] = "Packet Type: End Of Session Packet (Z)",
}

nasdaq_ntxoptions_cti_itch_v1_3.server_packet_type.display = function(value)
  return nasdaq_ntxoptions_cti_itch_v1_3.server_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
nasdaq_ntxoptions_cti_itch_v1_3.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.server_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.server_packet_type.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Sell: Short sell for a stock leg: Y = Short Sale, N = Not a Short Sale, E = Short Sale
-- Exempt, space = Not Applicable (Not a Stock Leg)

nasdaq_ntxoptions_cti_itch_v1_3.short_sell = {}

-- Size: Short Sell
nasdaq_ntxoptions_cti_itch_v1_3.short_sell.size = 1

-- Parse: Short Sell
nasdaq_ntxoptions_cti_itch_v1_3.short_sell.parse = TvbRange.string

-- Display: Short Sell
nasdaq_ntxoptions_cti_itch_v1_3.short_sell.display = function(value)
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
nasdaq_ntxoptions_cti_itch_v1_3.short_sell.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.short_sell.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.short_sell.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.short_sell.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.short_sell, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side Changed: Y = new trades and corrections that affected this side of the trade, N =
-- corrections that affected only contra side

nasdaq_ntxoptions_cti_itch_v1_3.side_changed = {}

-- Size: Side Changed
nasdaq_ntxoptions_cti_itch_v1_3.side_changed.size = 1

-- Parse: Side Changed
nasdaq_ntxoptions_cti_itch_v1_3.side_changed.parse = TvbRange.string

-- Display: Side Changed
nasdaq_ntxoptions_cti_itch_v1_3.side_changed.labels = {
  ["Y"] = "Side Changed: Yes (Y)",
  ["N"] = "Side Changed: No (N)",
}

nasdaq_ntxoptions_cti_itch_v1_3.side_changed.display = function(value)
  return nasdaq_ntxoptions_cti_itch_v1_3.side_changed.labels[value] or "Side Changed: Unknown("..value..")"
end

-- Dissect: Side Changed
nasdaq_ntxoptions_cti_itch_v1_3.side_changed.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.side_changed.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.side_changed.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.side_changed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.side_changed, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Source: Connection source: 0 = Away trade Connection, 1-N = Local trade connection

nasdaq_ntxoptions_cti_itch_v1_3.source = {}

-- Size: Source
nasdaq_ntxoptions_cti_itch_v1_3.source.size = 1

-- Parse: Source
nasdaq_ntxoptions_cti_itch_v1_3.source.parse = TvbRange.uint

-- Display: Source
nasdaq_ntxoptions_cti_itch_v1_3.source.display = function(value)
  return "Source: "..value
end

-- Dissect: Source
nasdaq_ntxoptions_cti_itch_v1_3.source.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.source.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.source.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Id: Complex order strategy id which this trade is associated with. Populated if either
-- side of the trade involves a Complex Order, otherwise 0.

nasdaq_ntxoptions_cti_itch_v1_3.strategy_id = {}

-- Size: Strategy Id
nasdaq_ntxoptions_cti_itch_v1_3.strategy_id.size = 4

-- Parse: Strategy Id
nasdaq_ntxoptions_cti_itch_v1_3.strategy_id.parse = TvbRange.uint

-- Display: Strategy Id
nasdaq_ntxoptions_cti_itch_v1_3.strategy_id.display = function(value)
  return "Strategy Id: "..value
end

-- Dissect: Strategy Id
nasdaq_ntxoptions_cti_itch_v1_3.strategy_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.strategy_id.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.strategy_id.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.strategy_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.strategy_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strategy Leg: Leg reference (leg index starting from 0 in the Complex Order Strategy message) if
-- either side of the trade involves a complex order or sweep

nasdaq_ntxoptions_cti_itch_v1_3.strategy_leg = {}

-- Size: Strategy Leg
nasdaq_ntxoptions_cti_itch_v1_3.strategy_leg.size = 2

-- Parse: Strategy Leg
nasdaq_ntxoptions_cti_itch_v1_3.strategy_leg.parse = TvbRange.uint

-- Display: Strategy Leg
nasdaq_ntxoptions_cti_itch_v1_3.strategy_leg.display = function(value)
  return "Strategy Leg: "..value
end

-- Dissect: Strategy Leg
nasdaq_ntxoptions_cti_itch_v1_3.strategy_leg.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.strategy_leg.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.strategy_leg.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.strategy_leg.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.strategy_leg, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: Strike price of the option: fixed point with 4 decimal digits

nasdaq_ntxoptions_cti_itch_v1_3.strike_price = {}

-- Size: Strike Price
nasdaq_ntxoptions_cti_itch_v1_3.strike_price.size = 4

-- Parse: Strike Price
nasdaq_ntxoptions_cti_itch_v1_3.strike_price.parse = TvbRange.uint

-- Display: Strike Price
nasdaq_ntxoptions_cti_itch_v1_3.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
nasdaq_ntxoptions_cti_itch_v1_3.strike_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Strike Price
nasdaq_ntxoptions_cti_itch_v1_3.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.strike_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_cti_itch_v1_3.strike_price.parse(range)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.strike_price.translate(raw)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Supplementary Id: Supplementary Id from FIX orders (FIX tag 58 Text)

nasdaq_ntxoptions_cti_itch_v1_3.supplementary_id = {}

-- Size: Supplementary Id
nasdaq_ntxoptions_cti_itch_v1_3.supplementary_id.size = 13

-- Display: Supplementary Id
nasdaq_ntxoptions_cti_itch_v1_3.supplementary_id.display = function(value)
  return "Supplementary Id: "..value
end

-- Dissect: Supplementary Id
nasdaq_ntxoptions_cti_itch_v1_3.supplementary_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.supplementary_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_cti_itch_v1_3.supplementary_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.supplementary_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sweep Id: Sweep id for order sweeps with ids (from SQF feed v6 and higher). Right padded 1 for
-- sweeps without ids, spaces if this side of the trade is not a sweep. Binary.

nasdaq_ntxoptions_cti_itch_v1_3.sweep_id = {}

-- Size: Sweep Id
nasdaq_ntxoptions_cti_itch_v1_3.sweep_id.size = 8

-- Parse: Sweep Id
nasdaq_ntxoptions_cti_itch_v1_3.sweep_id.parse = TvbRange.uint64

-- Display: Sweep Id
nasdaq_ntxoptions_cti_itch_v1_3.sweep_id.display = function(value)
  return "Sweep Id: "..value
end

-- Dissect: Sweep Id
nasdaq_ntxoptions_cti_itch_v1_3.sweep_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.sweep_id.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.sweep_id.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.sweep_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.sweep_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Third Reserved 8: Reserved for future extension

nasdaq_ntxoptions_cti_itch_v1_3.third_reserved_8 = {}

-- Size: Third Reserved 8
nasdaq_ntxoptions_cti_itch_v1_3.third_reserved_8.size = 8

-- Parse: Third Reserved 8
nasdaq_ntxoptions_cti_itch_v1_3.third_reserved_8.parse = TvbRange.bytes

-- Display: Third Reserved 8
nasdaq_ntxoptions_cti_itch_v1_3.third_reserved_8.display = function(value)
  return "Third Reserved 8: "..value
end

-- Dissect: Third Reserved 8
nasdaq_ntxoptions_cti_itch_v1_3.third_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.third_reserved_8.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.third_reserved_8.parse(range):tohex(false, " ")
  local display = nasdaq_ntxoptions_cti_itch_v1_3.third_reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.third_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Tif: Time In Force for the order/quote/sweep

nasdaq_ntxoptions_cti_itch_v1_3.tif = {}

-- Size: Tif
nasdaq_ntxoptions_cti_itch_v1_3.tif.size = 1

-- Parse: Tif
nasdaq_ntxoptions_cti_itch_v1_3.tif.parse = TvbRange.string

-- Display: Tif
nasdaq_ntxoptions_cti_itch_v1_3.tif.display = function(value)
  if value == "I" then
    return "Tif: Ioc (I)"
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
  if value == " " then
    return "Tif: Not Applicable (<whitespace>)"
  end

  return "Tif: Unknown("..value..")"
end

-- Dissect: Tif
nasdaq_ntxoptions_cti_itch_v1_3.tif.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.tif.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.tif.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.tif.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.tif, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tradable: Y = Option is tradable, N = Option is not tradable

nasdaq_ntxoptions_cti_itch_v1_3.tradable = {}

-- Size: Tradable
nasdaq_ntxoptions_cti_itch_v1_3.tradable.size = 1

-- Parse: Tradable
nasdaq_ntxoptions_cti_itch_v1_3.tradable.parse = TvbRange.string

-- Display: Tradable
nasdaq_ntxoptions_cti_itch_v1_3.tradable.labels = {
  ["Y"] = "Tradable: Tradable (Y)",
  ["N"] = "Tradable: Not Tradable (N)",
}

nasdaq_ntxoptions_cti_itch_v1_3.tradable.display = function(value)
  return nasdaq_ntxoptions_cti_itch_v1_3.tradable.labels[value] or "Tradable: Unknown("..value..")"
end

-- Dissect: Tradable
nasdaq_ntxoptions_cti_itch_v1_3.tradable.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.tradable.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.tradable.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.tradable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.tradable, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Contracts

nasdaq_ntxoptions_cti_itch_v1_3.trade_contracts = {}

-- Size: Trade Contracts
nasdaq_ntxoptions_cti_itch_v1_3.trade_contracts.size = 4

-- Parse: Trade Contracts
nasdaq_ntxoptions_cti_itch_v1_3.trade_contracts.parse = TvbRange.uint

-- Display: Trade Contracts
nasdaq_ntxoptions_cti_itch_v1_3.trade_contracts.display = function(value)
  return "Trade Contracts: "..value
end

-- Dissect: Trade Contracts
nasdaq_ntxoptions_cti_itch_v1_3.trade_contracts.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.trade_contracts.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.trade_contracts.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.trade_contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.trade_contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id: Clearing trade Id. Coupled with correction number and trade side uniquely identifies a
-- clearing trade for a given day.

nasdaq_ntxoptions_cti_itch_v1_3.trade_id = {}

-- Size: Trade Id
nasdaq_ntxoptions_cti_itch_v1_3.trade_id.size = 4

-- Parse: Trade Id
nasdaq_ntxoptions_cti_itch_v1_3.trade_id.parse = TvbRange.uint

-- Display: Trade Id
nasdaq_ntxoptions_cti_itch_v1_3.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
nasdaq_ntxoptions_cti_itch_v1_3.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.trade_id.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.trade_id.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price: Trade price: fixed point with 4 decimal digits

nasdaq_ntxoptions_cti_itch_v1_3.trade_price = {}

-- Size: Trade Price
nasdaq_ntxoptions_cti_itch_v1_3.trade_price.size = 4

-- Parse: Trade Price
nasdaq_ntxoptions_cti_itch_v1_3.trade_price.parse = TvbRange.uint

-- Display: Trade Price
nasdaq_ntxoptions_cti_itch_v1_3.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Translate: Trade Price
nasdaq_ntxoptions_cti_itch_v1_3.trade_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Trade Price
nasdaq_ntxoptions_cti_itch_v1_3.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.trade_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_cti_itch_v1_3.trade_price.parse(range)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.trade_price.translate(raw)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Side: B = Buy, S = Sell

nasdaq_ntxoptions_cti_itch_v1_3.trade_side = {}

-- Size: Trade Side
nasdaq_ntxoptions_cti_itch_v1_3.trade_side.size = 1

-- Parse: Trade Side
nasdaq_ntxoptions_cti_itch_v1_3.trade_side.parse = TvbRange.string

-- Display: Trade Side
nasdaq_ntxoptions_cti_itch_v1_3.trade_side.labels = {
  ["B"] = "Trade Side: Buy (B)",
  ["S"] = "Trade Side: Sell (S)",
}

nasdaq_ntxoptions_cti_itch_v1_3.trade_side.display = function(value)
  return nasdaq_ntxoptions_cti_itch_v1_3.trade_side.labels[value] or "Trade Side: Unknown("..value..")"
end

-- Dissect: Trade Side
nasdaq_ntxoptions_cti_itch_v1_3.trade_side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.trade_side.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.trade_side.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.trade_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.trade_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transaction Type: X = new trade, Y = trade correction, Z = trade cancel (if trade cancel messages
-- are to be sent using this message)

nasdaq_ntxoptions_cti_itch_v1_3.transaction_type = {}

-- Size: Transaction Type
nasdaq_ntxoptions_cti_itch_v1_3.transaction_type.size = 1

-- Parse: Transaction Type
nasdaq_ntxoptions_cti_itch_v1_3.transaction_type.parse = TvbRange.string

-- Display: Transaction Type
nasdaq_ntxoptions_cti_itch_v1_3.transaction_type.labels = {
  ["X"] = "Transaction Type: New Trade (X)",
  ["Y"] = "Transaction Type: Trade Correction (Y)",
  ["Z"] = "Transaction Type: Trade Cancel (Z)",
}

nasdaq_ntxoptions_cti_itch_v1_3.transaction_type.display = function(value)
  return nasdaq_ntxoptions_cti_itch_v1_3.transaction_type.labels[value] or "Transaction Type: Unknown("..value..")"
end

-- Dissect: Transaction Type
nasdaq_ntxoptions_cti_itch_v1_3.transaction_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.transaction_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.transaction_type.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.transaction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.transaction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol: Underlying stock symbol (left justified, space filled)

nasdaq_ntxoptions_cti_itch_v1_3.underlying_symbol = {}

-- Size: Underlying Symbol
nasdaq_ntxoptions_cti_itch_v1_3.underlying_symbol.size = 13

-- Display: Underlying Symbol
nasdaq_ntxoptions_cti_itch_v1_3.underlying_symbol.display = function(value)
  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
nasdaq_ntxoptions_cti_itch_v1_3.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.underlying_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_cti_itch_v1_3.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message: The unsequenced (client to server) message carried by the packet, opaque
-- bytes unless an application source dispatches it

nasdaq_ntxoptions_cti_itch_v1_3.unsequenced_message = {}

-- Display: Unsequenced Message
nasdaq_ntxoptions_cti_itch_v1_3.unsequenced_message.display = function(value)
  return "Unsequenced Message: "..value
end

-- Dissect runtime sized field: Unsequenced Message
nasdaq_ntxoptions_cti_itch_v1_3.unsequenced_message.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = nasdaq_ntxoptions_cti_itch_v1_3.unsequenced_message.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.unsequenced_message, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Unsequenced Message Type: Value identifying unsequenced message type

nasdaq_ntxoptions_cti_itch_v1_3.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
nasdaq_ntxoptions_cti_itch_v1_3.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
nasdaq_ntxoptions_cti_itch_v1_3.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
nasdaq_ntxoptions_cti_itch_v1_3.unsequenced_message_type.display = function(value)
  return "Unsequenced Message Type: "..value
end

-- Dissect: Unsequenced Message Type
nasdaq_ntxoptions_cti_itch_v1_3.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.unsequenced_message_type.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Session username

nasdaq_ntxoptions_cti_itch_v1_3.username = {}

-- Size: Username
nasdaq_ntxoptions_cti_itch_v1_3.username.size = 6

-- Display: Username
nasdaq_ntxoptions_cti_itch_v1_3.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
nasdaq_ntxoptions_cti_itch_v1_3.username.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_cti_itch_v1_3.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: CTI version (currently set to 12, as printed)

nasdaq_ntxoptions_cti_itch_v1_3.version = {}

-- Size: Version
nasdaq_ntxoptions_cti_itch_v1_3.version.size = 1

-- Parse: Version
nasdaq_ntxoptions_cti_itch_v1_3.version.parse = TvbRange.uint

-- Display: Version
nasdaq_ntxoptions_cti_itch_v1_3.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
nasdaq_ntxoptions_cti_itch_v1_3.version.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_cti_itch_v1_3.version.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.version.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq NtxOptions Cti Itch 1.3
-----------------------------------------------------------------------

-- ***********************************************************************
-- End Of Session: SoupBinTCP server signals end of session; client may now disconnect. Carries no
-- payload

nasdaq_ntxoptions_cti_itch_v1_3.end_of_session = {}

-- Display: End Of Session
nasdaq_ntxoptions_cti_itch_v1_3.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_ntxoptions_cti_itch_v1_3.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Server Heartbeat: SoupBinTCP server sends a heartbeat to indicate the connection is alive;
-- carries no payload

nasdaq_ntxoptions_cti_itch_v1_3.server_heartbeat = {}

-- Display: Server Heartbeat
nasdaq_ntxoptions_cti_itch_v1_3.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
nasdaq_ntxoptions_cti_itch_v1_3.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Expiration: Expiration date of the option packed into 2 bytes: Bits 0-6 = Year (0-99), Bits 7-10
-- = Month (1-12), Bits 11-15 = Day (1-31); bit 15 is the least significant bit

nasdaq_ntxoptions_cti_itch_v1_3.expiration = {}

-- Size: Expiration
nasdaq_ntxoptions_cti_itch_v1_3.expiration.size = 2

-- Parse: Expiration
nasdaq_ntxoptions_cti_itch_v1_3.expiration.parse = TvbRange.uint

-- Display: Expiration
nasdaq_ntxoptions_cti_itch_v1_3.expiration.display = function(range, value, packet, parent)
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
nasdaq_ntxoptions_cti_itch_v1_3.expiration.bits = function(range, value, packet, parent)

  -- Expiration Day: 5 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.expiration_day, range, value)

  -- Expiration Month: 4 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.expiration_month, range, value)

  -- Expiration Year: 7 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.expiration_year, range, value)
end

-- Dissect: Expiration
nasdaq_ntxoptions_cti_itch_v1_3.expiration.dissect = function(buffer, offset, packet, parent)
  local size = nasdaq_ntxoptions_cti_itch_v1_3.expiration.size
  local range = buffer(offset, size)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.expiration.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.expiration.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.expiration, range, display)

  if show.structs then
    nasdaq_ntxoptions_cti_itch_v1_3.expiration.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Cancel Trade Message: By default CTI sends trade cancels using this message; alternatively a firm
-- and connection block can be configured to send extended cancels with all the trade information
-- using the Trade message with Transaction Type Z. 50 bytes.

nasdaq_ntxoptions_cti_itch_v1_3.cancel_trade_message = {}

-- Size: Cancel Trade Message
nasdaq_ntxoptions_cti_itch_v1_3.cancel_trade_message.size =
  nasdaq_ntxoptions_cti_itch_v1_3.seconds.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.send_type.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.option_id.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.underlying_symbol.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.security_symbol.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.expiration.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.strike_price.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.option_kind.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.trade_id.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.correction_number.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.cross_id.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.trade_side.size

-- Display: Cancel Trade Message
nasdaq_ntxoptions_cti_itch_v1_3.cancel_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Trade Message
nasdaq_ntxoptions_cti_itch_v1_3.cancel_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_ntxoptions_cti_itch_v1_3.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_cti_itch_v1_3.nanoseconds.dissect(buffer, index, packet, parent)

  -- Send Type: Alpha
  index, send_type = nasdaq_ntxoptions_cti_itch_v1_3.send_type.dissect(buffer, index, packet, parent)

  -- Option Id: Integer
  index, option_id = nasdaq_ntxoptions_cti_itch_v1_3.option_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alpha
  index, underlying_symbol = nasdaq_ntxoptions_cti_itch_v1_3.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = nasdaq_ntxoptions_cti_itch_v1_3.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration: Struct of 3 fields
  index, expiration = nasdaq_ntxoptions_cti_itch_v1_3.expiration.dissect(buffer, index, packet, parent)

  -- Strike Price: Integer
  index, strike_price = nasdaq_ntxoptions_cti_itch_v1_3.strike_price.dissect(buffer, index, packet, parent)

  -- Option Kind: Alpha
  index, option_kind = nasdaq_ntxoptions_cti_itch_v1_3.option_kind.dissect(buffer, index, packet, parent)

  -- Trade Id: Integer
  index, trade_id = nasdaq_ntxoptions_cti_itch_v1_3.trade_id.dissect(buffer, index, packet, parent)

  -- Correction Number: Integer
  index, correction_number = nasdaq_ntxoptions_cti_itch_v1_3.correction_number.dissect(buffer, index, packet, parent)

  -- Cross Id: Integer
  index, cross_id = nasdaq_ntxoptions_cti_itch_v1_3.cross_id.dissect(buffer, index, packet, parent)

  -- Trade Side: Alpha
  index, trade_side = nasdaq_ntxoptions_cti_itch_v1_3.trade_side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Trade Message
nasdaq_ntxoptions_cti_itch_v1_3.cancel_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.cancel_trade_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_cti_itch_v1_3.cancel_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_cti_itch_v1_3.cancel_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_cti_itch_v1_3.cancel_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Indicators: Same side order indicators (2 bytes); bit 15 is the least significant bit.
-- Directed, Post Only and MKT Order indicators are not available for Manual Trades, Trade
-- Correction and Cancels.

nasdaq_ntxoptions_cti_itch_v1_3.order_indicators = {}

-- Size: Order Indicators
nasdaq_ntxoptions_cti_itch_v1_3.order_indicators.size = 2

-- Parse: Order Indicators
nasdaq_ntxoptions_cti_itch_v1_3.order_indicators.parse = TvbRange.uint

-- Display: Order Indicators
nasdaq_ntxoptions_cti_itch_v1_3.order_indicators.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Mkt Order flag set?
  if bit.band(value, 0x1000) ~= 0 then
    flags[#flags + 1] = "Mkt Order"
  end
  -- Is Post Only flag set?
  if bit.band(value, 0x2000) ~= 0 then
    flags[#flags + 1] = "Post Only"
  end
  -- Is Directed flag set?
  if bit.band(value, 0x4000) ~= 0 then
    flags[#flags + 1] = "Directed"
  end
  -- Is Fbms Order flag set?
  if bit.band(value, 0x8000) ~= 0 then
    flags[#flags + 1] = "Fbms Order"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Order Indicators
nasdaq_ntxoptions_cti_itch_v1_3.order_indicators.bits = function(range, value, packet, parent)

  -- Reserved Order Indicators: 12 Bit
  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.reserved_order_indicators, range, value)

  -- Mkt Order: 1 Bit
  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.mkt_order, range, value)

  -- Post Only: 1 Bit
  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.post_only, range, value)

  -- Directed: 1 Bit
  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.directed, range, value)

  -- Fbms Order: 1 Bit
  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.fbms_order, range, value)
end

-- Dissect: Order Indicators
nasdaq_ntxoptions_cti_itch_v1_3.order_indicators.dissect = function(buffer, offset, packet, parent)
  local size = nasdaq_ntxoptions_cti_itch_v1_3.order_indicators.size
  local range = buffer(offset, size)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.order_indicators.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.order_indicators.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.order_indicators, range, display)

  if show.structs then
    nasdaq_ntxoptions_cti_itch_v1_3.order_indicators.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Order Date: Date when a FIX order is received, packed into 2 bytes: Bits 0-6 = Year (0-99), Bits
-- 7-10 = Month (1-12), Bits 11-15 = Day (1-31); bit 15 is the least significant bit. 0 if the order
-- is not a FIX order.

nasdaq_ntxoptions_cti_itch_v1_3.order_date = {}

-- Size: Order Date
nasdaq_ntxoptions_cti_itch_v1_3.order_date.size = 2

-- Parse: Order Date
nasdaq_ntxoptions_cti_itch_v1_3.order_date.parse = TvbRange.uint

-- Display: Order Date
nasdaq_ntxoptions_cti_itch_v1_3.order_date.display = function(range, value, packet, parent)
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
nasdaq_ntxoptions_cti_itch_v1_3.order_date.bits = function(range, value, packet, parent)

  -- Order Date Day: 5 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.order_date_day, range, value)

  -- Order Date Month: 4 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.order_date_month, range, value)

  -- Order Date Year: 7 Bit Unsigned Fixed Width Integer
  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.order_date_year, range, value)
end

-- Dissect: Order Date
nasdaq_ntxoptions_cti_itch_v1_3.order_date.dissect = function(buffer, offset, packet, parent)
  local size = nasdaq_ntxoptions_cti_itch_v1_3.order_date.size
  local range = buffer(offset, size)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.order_date.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.order_date.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.order_date, range, display)

  if show.structs then
    nasdaq_ntxoptions_cti_itch_v1_3.order_date.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Clearing Flags: Same side clearing flags (2 bytes). Only Bit 0 is defined; numbered, as in the
-- other 2 byte flag fields of this message, with bit 15 the least significant bit.

nasdaq_ntxoptions_cti_itch_v1_3.clearing_flags = {}

-- Size: Clearing Flags
nasdaq_ntxoptions_cti_itch_v1_3.clearing_flags.size = 2

-- Parse: Clearing Flags
nasdaq_ntxoptions_cti_itch_v1_3.clearing_flags.parse = TvbRange.uint

-- Display: Clearing Flags
nasdaq_ntxoptions_cti_itch_v1_3.clearing_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Priority Market Maker flag set?
  if bit.band(value, 0x8000) ~= 0 then
    flags[#flags + 1] = "Priority Market Maker"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Clearing Flags
nasdaq_ntxoptions_cti_itch_v1_3.clearing_flags.bits = function(range, value, packet, parent)

  -- Reserved Clearing Flags: 15 Bit
  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.reserved_clearing_flags, range, value)

  -- Priority Market Maker: 1 Bit
  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.priority_market_maker, range, value)
end

-- Dissect: Clearing Flags
nasdaq_ntxoptions_cti_itch_v1_3.clearing_flags.dissect = function(buffer, offset, packet, parent)
  local size = nasdaq_ntxoptions_cti_itch_v1_3.clearing_flags.size
  local range = buffer(offset, size)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.clearing_flags.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.clearing_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.clearing_flags, range, display)

  if show.structs then
    nasdaq_ntxoptions_cti_itch_v1_3.clearing_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Trade Flags: Trade message symbol flags (2 bytes); bit 15 is the least significant bit. When
-- available, only one of Bits 3, 4 and 5 will be set to 1 for an option.

nasdaq_ntxoptions_cti_itch_v1_3.trade_flags = {}

-- Size: Trade Flags
nasdaq_ntxoptions_cti_itch_v1_3.trade_flags.size = 2

-- Parse: Trade Flags
nasdaq_ntxoptions_cti_itch_v1_3.trade_flags.parse = TvbRange.uint

-- Display: Trade Flags
nasdaq_ntxoptions_cti_itch_v1_3.trade_flags.display = function(range, value, packet, parent)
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
nasdaq_ntxoptions_cti_itch_v1_3.trade_flags.bits = function(range, value, packet, parent)

  -- Reserved Trade Flags: 10 Bit
  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.reserved_trade_flags, range, value)

  -- Quarterly Expiration: 1 Bit
  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.quarterly_expiration, range, value)

  -- Monthly Expiration: 1 Bit
  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.monthly_expiration, range, value)

  -- Weekly Expiration: 1 Bit
  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.weekly_expiration, range, value)

  -- Single Listed: 1 Bit
  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.single_listed, range, value)

  -- Make Take Program: 1 Bit
  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.make_take_program, range, value)

  -- Penny Pilot: 1 Bit
  tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.penny_pilot, range, value)
end

-- Dissect: Trade Flags
nasdaq_ntxoptions_cti_itch_v1_3.trade_flags.dissect = function(buffer, offset, packet, parent)
  local size = nasdaq_ntxoptions_cti_itch_v1_3.trade_flags.size
  local range = buffer(offset, size)
  local value = nasdaq_ntxoptions_cti_itch_v1_3.trade_flags.parse(range)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.trade_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.trade_flags, range, display)

  if show.structs then
    nasdaq_ntxoptions_cti_itch_v1_3.trade_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Trade Message: Clearing trades and trade corrections, with contra side clearing information
-- (trade cancels too when a firm and connection block is configured for extended cancels,
-- Transaction Type Z). 310 bytes. Contra side clearing fields carry a Contra prefix.

nasdaq_ntxoptions_cti_itch_v1_3.trade_message = {}

-- Size: Trade Message
nasdaq_ntxoptions_cti_itch_v1_3.trade_message.size =
  nasdaq_ntxoptions_cti_itch_v1_3.seconds.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.send_type.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.option_id.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.underlying_symbol.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.security_symbol.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.expiration.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.strike_price.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.option_kind.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.trade_flags.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.transaction_type.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.liquidity.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.trade_id.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.correction_number.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.cross_id.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.match_id.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.auction_id.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.auction_type.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.ref_trade_id.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.ref_correction_number.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.execution_type.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.execution_market.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.trade_side.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.trade_price.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.trade_contracts.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.side_changed.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.strategy_id.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.strategy_leg.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.reserved_8.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.occ_clearing_number.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.give_up_occ_clearing_number.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.exchange_clearing_number.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.exchange_house.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.exchange_suffix.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.capacity.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.multi_account.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.broker.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.second_broker.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.origin_market.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.account.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.nscc.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.mpid.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.clearing_flags.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.reserved_6.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.contra_occ_clearing_number.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.contra_give_up_occ_clearing_number.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.contra_exchange_clearing_number.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.contra_exchange_house.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.contra_capacity.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.contra_broker.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.contra_second_broker.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.contra_nscc.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.contra_mpid.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.second_reserved_8.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.firm.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.order_date.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.order_id.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.quote_id.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.sweep_id.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.open_close_indicator.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.customer_strategy_leg.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.short_sell.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.principal_agent.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.supplementary_id.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.order_indicators.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.origin_type.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.order_size.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.order_price.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.tif.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.third_reserved_8.size

-- Display: Trade Message
nasdaq_ntxoptions_cti_itch_v1_3.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
nasdaq_ntxoptions_cti_itch_v1_3.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_ntxoptions_cti_itch_v1_3.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_cti_itch_v1_3.nanoseconds.dissect(buffer, index, packet, parent)

  -- Send Type: Alpha
  index, send_type = nasdaq_ntxoptions_cti_itch_v1_3.send_type.dissect(buffer, index, packet, parent)

  -- Option Id: Integer
  index, option_id = nasdaq_ntxoptions_cti_itch_v1_3.option_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alpha
  index, underlying_symbol = nasdaq_ntxoptions_cti_itch_v1_3.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = nasdaq_ntxoptions_cti_itch_v1_3.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration: Struct of 3 fields
  index, expiration = nasdaq_ntxoptions_cti_itch_v1_3.expiration.dissect(buffer, index, packet, parent)

  -- Strike Price: Integer
  index, strike_price = nasdaq_ntxoptions_cti_itch_v1_3.strike_price.dissect(buffer, index, packet, parent)

  -- Option Kind: Alpha
  index, option_kind = nasdaq_ntxoptions_cti_itch_v1_3.option_kind.dissect(buffer, index, packet, parent)

  -- Trade Flags: Struct of 7 fields
  index, trade_flags = nasdaq_ntxoptions_cti_itch_v1_3.trade_flags.dissect(buffer, index, packet, parent)

  -- Transaction Type: Alpha
  index, transaction_type = nasdaq_ntxoptions_cti_itch_v1_3.transaction_type.dissect(buffer, index, packet, parent)

  -- Liquidity: Alpha
  index, liquidity = nasdaq_ntxoptions_cti_itch_v1_3.liquidity.dissect(buffer, index, packet, parent)

  -- Trade Id: Integer
  index, trade_id = nasdaq_ntxoptions_cti_itch_v1_3.trade_id.dissect(buffer, index, packet, parent)

  -- Correction Number: Integer
  index, correction_number = nasdaq_ntxoptions_cti_itch_v1_3.correction_number.dissect(buffer, index, packet, parent)

  -- Cross Id: Integer
  index, cross_id = nasdaq_ntxoptions_cti_itch_v1_3.cross_id.dissect(buffer, index, packet, parent)

  -- Match Id: Integer
  index, match_id = nasdaq_ntxoptions_cti_itch_v1_3.match_id.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_ntxoptions_cti_itch_v1_3.auction_id.dissect(buffer, index, packet, parent)

  -- Auction Type: Alpha
  index, auction_type = nasdaq_ntxoptions_cti_itch_v1_3.auction_type.dissect(buffer, index, packet, parent)

  -- Ref Trade Id: Integer
  index, ref_trade_id = nasdaq_ntxoptions_cti_itch_v1_3.ref_trade_id.dissect(buffer, index, packet, parent)

  -- Ref Correction Number: Integer
  index, ref_correction_number = nasdaq_ntxoptions_cti_itch_v1_3.ref_correction_number.dissect(buffer, index, packet, parent)

  -- Execution Type: Alpha
  index, execution_type = nasdaq_ntxoptions_cti_itch_v1_3.execution_type.dissect(buffer, index, packet, parent)

  -- Execution Market: Alpha
  index, execution_market = nasdaq_ntxoptions_cti_itch_v1_3.execution_market.dissect(buffer, index, packet, parent)

  -- Trade Side: Alpha
  index, trade_side = nasdaq_ntxoptions_cti_itch_v1_3.trade_side.dissect(buffer, index, packet, parent)

  -- Trade Price: Integer
  index, trade_price = nasdaq_ntxoptions_cti_itch_v1_3.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Contracts: Integer
  index, trade_contracts = nasdaq_ntxoptions_cti_itch_v1_3.trade_contracts.dissect(buffer, index, packet, parent)

  -- Side Changed: Alpha
  index, side_changed = nasdaq_ntxoptions_cti_itch_v1_3.side_changed.dissect(buffer, index, packet, parent)

  -- Strategy Id: Integer
  index, strategy_id = nasdaq_ntxoptions_cti_itch_v1_3.strategy_id.dissect(buffer, index, packet, parent)

  -- Strategy Leg: Integer
  index, strategy_leg = nasdaq_ntxoptions_cti_itch_v1_3.strategy_leg.dissect(buffer, index, packet, parent)

  -- Reserved 8: Alpha
  if show.padding then
    index, reserved_8 = nasdaq_ntxoptions_cti_itch_v1_3.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_ntxoptions_cti_itch_v1_3.reserved_8.size
  end

  -- Occ Clearing Number: Integer
  index, occ_clearing_number = nasdaq_ntxoptions_cti_itch_v1_3.occ_clearing_number.dissect(buffer, index, packet, parent)

  -- Give Up Occ Clearing Number: Integer
  index, give_up_occ_clearing_number = nasdaq_ntxoptions_cti_itch_v1_3.give_up_occ_clearing_number.dissect(buffer, index, packet, parent)

  -- Exchange Clearing Number: Integer
  index, exchange_clearing_number = nasdaq_ntxoptions_cti_itch_v1_3.exchange_clearing_number.dissect(buffer, index, packet, parent)

  -- Exchange House: Integer
  index, exchange_house = nasdaq_ntxoptions_cti_itch_v1_3.exchange_house.dissect(buffer, index, packet, parent)

  -- Exchange Suffix: Alpha
  index, exchange_suffix = nasdaq_ntxoptions_cti_itch_v1_3.exchange_suffix.dissect(buffer, index, packet, parent)

  -- Capacity: Alpha
  index, capacity = nasdaq_ntxoptions_cti_itch_v1_3.capacity.dissect(buffer, index, packet, parent)

  -- Multi Account: Alphanumeric
  index, multi_account = nasdaq_ntxoptions_cti_itch_v1_3.multi_account.dissect(buffer, index, packet, parent)

  -- Broker: Integer
  index, broker = nasdaq_ntxoptions_cti_itch_v1_3.broker.dissect(buffer, index, packet, parent)

  -- Second Broker: Integer
  index, second_broker = nasdaq_ntxoptions_cti_itch_v1_3.second_broker.dissect(buffer, index, packet, parent)

  -- Origin Market: Alpha
  index, origin_market = nasdaq_ntxoptions_cti_itch_v1_3.origin_market.dissect(buffer, index, packet, parent)

  -- Account: Alphanumeric
  index, account = nasdaq_ntxoptions_cti_itch_v1_3.account.dissect(buffer, index, packet, parent)

  -- Nscc: Integer
  index, nscc = nasdaq_ntxoptions_cti_itch_v1_3.nscc.dissect(buffer, index, packet, parent)

  -- Mpid: Alphanumeric
  index, mpid = nasdaq_ntxoptions_cti_itch_v1_3.mpid.dissect(buffer, index, packet, parent)

  -- Clearing Flags: Struct of 2 fields
  index, clearing_flags = nasdaq_ntxoptions_cti_itch_v1_3.clearing_flags.dissect(buffer, index, packet, parent)

  -- Reserved 6: Alpha
  if show.padding then
    index, reserved_6 = nasdaq_ntxoptions_cti_itch_v1_3.reserved_6.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_ntxoptions_cti_itch_v1_3.reserved_6.size
  end

  -- Contra Occ Clearing Number: Integer
  index, contra_occ_clearing_number = nasdaq_ntxoptions_cti_itch_v1_3.contra_occ_clearing_number.dissect(buffer, index, packet, parent)

  -- Contra Give Up Occ Clearing Number: Integer
  index, contra_give_up_occ_clearing_number = nasdaq_ntxoptions_cti_itch_v1_3.contra_give_up_occ_clearing_number.dissect(buffer, index, packet, parent)

  -- Contra Exchange Clearing Number: Integer
  index, contra_exchange_clearing_number = nasdaq_ntxoptions_cti_itch_v1_3.contra_exchange_clearing_number.dissect(buffer, index, packet, parent)

  -- Contra Exchange House: Integer
  index, contra_exchange_house = nasdaq_ntxoptions_cti_itch_v1_3.contra_exchange_house.dissect(buffer, index, packet, parent)

  -- Contra Capacity: Alpha
  index, contra_capacity = nasdaq_ntxoptions_cti_itch_v1_3.contra_capacity.dissect(buffer, index, packet, parent)

  -- Contra Broker: Integer
  index, contra_broker = nasdaq_ntxoptions_cti_itch_v1_3.contra_broker.dissect(buffer, index, packet, parent)

  -- Contra Second Broker: Integer
  index, contra_second_broker = nasdaq_ntxoptions_cti_itch_v1_3.contra_second_broker.dissect(buffer, index, packet, parent)

  -- Contra Nscc: Integer
  index, contra_nscc = nasdaq_ntxoptions_cti_itch_v1_3.contra_nscc.dissect(buffer, index, packet, parent)

  -- Contra Mpid: Alphanumeric
  index, contra_mpid = nasdaq_ntxoptions_cti_itch_v1_3.contra_mpid.dissect(buffer, index, packet, parent)

  -- Second Reserved 8: Alpha
  if show.padding then
    index, second_reserved_8 = nasdaq_ntxoptions_cti_itch_v1_3.second_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_ntxoptions_cti_itch_v1_3.second_reserved_8.size
  end

  -- Firm: Alphanumeric
  index, firm = nasdaq_ntxoptions_cti_itch_v1_3.firm.dissect(buffer, index, packet, parent)

  -- Order Date: Struct of 3 fields
  index, order_date = nasdaq_ntxoptions_cti_itch_v1_3.order_date.dissect(buffer, index, packet, parent)

  -- Order Id: Alphanumeric
  index, order_id = nasdaq_ntxoptions_cti_itch_v1_3.order_id.dissect(buffer, index, packet, parent)

  -- Quote Id: Integer
  index, quote_id = nasdaq_ntxoptions_cti_itch_v1_3.quote_id.dissect(buffer, index, packet, parent)

  -- Sweep Id: Integer
  index, sweep_id = nasdaq_ntxoptions_cti_itch_v1_3.sweep_id.dissect(buffer, index, packet, parent)

  -- Open Close Indicator: Alphanumeric
  index, open_close_indicator = nasdaq_ntxoptions_cti_itch_v1_3.open_close_indicator.dissect(buffer, index, packet, parent)

  -- Customer Strategy Leg: Alphanumeric
  index, customer_strategy_leg = nasdaq_ntxoptions_cti_itch_v1_3.customer_strategy_leg.dissect(buffer, index, packet, parent)

  -- Short Sell: Alpha
  index, short_sell = nasdaq_ntxoptions_cti_itch_v1_3.short_sell.dissect(buffer, index, packet, parent)

  -- Principal Agent: Alpha
  index, principal_agent = nasdaq_ntxoptions_cti_itch_v1_3.principal_agent.dissect(buffer, index, packet, parent)

  -- Supplementary Id: Alphanumeric
  index, supplementary_id = nasdaq_ntxoptions_cti_itch_v1_3.supplementary_id.dissect(buffer, index, packet, parent)

  -- Order Indicators: Struct of 5 fields
  index, order_indicators = nasdaq_ntxoptions_cti_itch_v1_3.order_indicators.dissect(buffer, index, packet, parent)

  -- Origin Type: Alpha
  index, origin_type = nasdaq_ntxoptions_cti_itch_v1_3.origin_type.dissect(buffer, index, packet, parent)

  -- Order Size: Integer
  index, order_size = nasdaq_ntxoptions_cti_itch_v1_3.order_size.dissect(buffer, index, packet, parent)

  -- Order Price: Integer
  index, order_price = nasdaq_ntxoptions_cti_itch_v1_3.order_price.dissect(buffer, index, packet, parent)

  -- Tif: Alpha
  index, tif = nasdaq_ntxoptions_cti_itch_v1_3.tif.dissect(buffer, index, packet, parent)

  -- Third Reserved 8: Alpha
  if show.padding then
    index, third_reserved_8 = nasdaq_ntxoptions_cti_itch_v1_3.third_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_ntxoptions_cti_itch_v1_3.third_reserved_8.size
  end

  return index
end

-- Dissect: Trade Message
nasdaq_ntxoptions_cti_itch_v1_3.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.trade_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_cti_itch_v1_3.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_cti_itch_v1_3.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_cti_itch_v1_3.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Trading Action Message: Indicates the current trading status of an option within the
-- exchange. A T (Trading resumed) message is sent for all options eligible for trading at the start
-- of system hours; a security absent from the pre-opening spin should be treated as halted. 26
-- bytes.

nasdaq_ntxoptions_cti_itch_v1_3.security_trading_action_message = {}

-- Size: Security Trading Action Message
nasdaq_ntxoptions_cti_itch_v1_3.security_trading_action_message.size =
  nasdaq_ntxoptions_cti_itch_v1_3.seconds.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.option_id.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.security_symbol.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.expiration.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.strike_price.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.option_kind.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.current_trading_state.size

-- Display: Security Trading Action Message
nasdaq_ntxoptions_cti_itch_v1_3.security_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Trading Action Message
nasdaq_ntxoptions_cti_itch_v1_3.security_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_ntxoptions_cti_itch_v1_3.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_cti_itch_v1_3.nanoseconds.dissect(buffer, index, packet, parent)

  -- Option Id: Integer
  index, option_id = nasdaq_ntxoptions_cti_itch_v1_3.option_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = nasdaq_ntxoptions_cti_itch_v1_3.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration: Struct of 3 fields
  index, expiration = nasdaq_ntxoptions_cti_itch_v1_3.expiration.dissect(buffer, index, packet, parent)

  -- Strike Price: Integer
  index, strike_price = nasdaq_ntxoptions_cti_itch_v1_3.strike_price.dissect(buffer, index, packet, parent)

  -- Option Kind: Alpha
  index, option_kind = nasdaq_ntxoptions_cti_itch_v1_3.option_kind.dissect(buffer, index, packet, parent)

  -- Current Trading State: Alpha
  index, current_trading_state = nasdaq_ntxoptions_cti_itch_v1_3.current_trading_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Trading Action Message
nasdaq_ntxoptions_cti_itch_v1_3.security_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.security_trading_action_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_cti_itch_v1_3.security_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_cti_itch_v1_3.security_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_cti_itch_v1_3.security_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Options Directory Message: At the start of each trading day, the exchange disseminates directory
-- messages for all symbols trading on a given ring. Sent once per symbol, typically before the
-- Start of System Hours System Event; intra-day updates are sent as they occur. 42 bytes.

nasdaq_ntxoptions_cti_itch_v1_3.options_directory_message = {}

-- Size: Options Directory Message
nasdaq_ntxoptions_cti_itch_v1_3.options_directory_message.size =
  nasdaq_ntxoptions_cti_itch_v1_3.seconds.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.option_id.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.security_symbol.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.expiration.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.strike_price.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.option_kind.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.source.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.underlying_symbol.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.option_closing_type.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.tradable.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.mpv.size

-- Display: Options Directory Message
nasdaq_ntxoptions_cti_itch_v1_3.options_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Options Directory Message
nasdaq_ntxoptions_cti_itch_v1_3.options_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_ntxoptions_cti_itch_v1_3.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_cti_itch_v1_3.nanoseconds.dissect(buffer, index, packet, parent)

  -- Option Id: Integer
  index, option_id = nasdaq_ntxoptions_cti_itch_v1_3.option_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = nasdaq_ntxoptions_cti_itch_v1_3.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration: Struct of 3 fields
  index, expiration = nasdaq_ntxoptions_cti_itch_v1_3.expiration.dissect(buffer, index, packet, parent)

  -- Strike Price: Integer
  index, strike_price = nasdaq_ntxoptions_cti_itch_v1_3.strike_price.dissect(buffer, index, packet, parent)

  -- Option Kind: Alpha
  index, option_kind = nasdaq_ntxoptions_cti_itch_v1_3.option_kind.dissect(buffer, index, packet, parent)

  -- Source: Integer
  index, source = nasdaq_ntxoptions_cti_itch_v1_3.source.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alpha
  index, underlying_symbol = nasdaq_ntxoptions_cti_itch_v1_3.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Option Closing Type: Alpha
  index, option_closing_type = nasdaq_ntxoptions_cti_itch_v1_3.option_closing_type.dissect(buffer, index, packet, parent)

  -- Tradable: Alpha
  index, tradable = nasdaq_ntxoptions_cti_itch_v1_3.tradable.dissect(buffer, index, packet, parent)

  -- Mpv: Alpha
  index, mpv = nasdaq_ntxoptions_cti_itch_v1_3.mpv.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Options Directory Message
nasdaq_ntxoptions_cti_itch_v1_3.options_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.options_directory_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_cti_itch_v1_3.options_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_cti_itch_v1_3.options_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_cti_itch_v1_3.options_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: The system event message is used to signal a ring wide event. 11 bytes.

nasdaq_ntxoptions_cti_itch_v1_3.system_event_message = {}

-- Size: System Event Message
nasdaq_ntxoptions_cti_itch_v1_3.system_event_message.size =
  nasdaq_ntxoptions_cti_itch_v1_3.seconds.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.event_code.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.version.size

-- Display: System Event Message
nasdaq_ntxoptions_cti_itch_v1_3.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_ntxoptions_cti_itch_v1_3.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: Integer
  index, seconds = nasdaq_ntxoptions_cti_itch_v1_3.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_cti_itch_v1_3.nanoseconds.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = nasdaq_ntxoptions_cti_itch_v1_3.event_code.dissect(buffer, index, packet, parent)

  -- Version: Integer
  index, version = nasdaq_ntxoptions_cti_itch_v1_3.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_ntxoptions_cti_itch_v1_3.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_cti_itch_v1_3.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_cti_itch_v1_3.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_cti_itch_v1_3.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Message: The sequenced (server to client) message carried by the packet, opaque bytes
-- unless an application source dispatches it

nasdaq_ntxoptions_cti_itch_v1_3.sequenced_message = {}

-- Dispatch: Sequenced Message
nasdaq_ntxoptions_cti_itch_v1_3.sequenced_message.dispatch = {
  ["S"] = nasdaq_ntxoptions_cti_itch_v1_3.system_event_message.dissect,
  ["D"] = nasdaq_ntxoptions_cti_itch_v1_3.options_directory_message.dissect,
  ["H"] = nasdaq_ntxoptions_cti_itch_v1_3.security_trading_action_message.dissect,
  ["T"] = nasdaq_ntxoptions_cti_itch_v1_3.trade_message.dissect,
  ["V"] = nasdaq_ntxoptions_cti_itch_v1_3.cancel_trade_message.dissect,
}

-- Dissect: Sequenced Message
nasdaq_ntxoptions_cti_itch_v1_3.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = nasdaq_ntxoptions_cti_itch_v1_3.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol

nasdaq_ntxoptions_cti_itch_v1_3.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
nasdaq_ntxoptions_cti_itch_v1_3.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Sequenced Data Packet
nasdaq_ntxoptions_cti_itch_v1_3.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
nasdaq_ntxoptions_cti_itch_v1_3.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Implicit Sequenced Data Packet Sequence Number
  local flow = nasdaq_ntxoptions_cti_itch_v1_3.conversation.current
  if flow ~= nil then
    local memo = flow.sequence.frames[packet.number]
    if not packet.visited then
      if flow.sequence.next == nil then
        flow.sequence.next = tonumber(nasdaq_ntxoptions_cti_itch_v1_3.accepted_sequence_number.current)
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
          local sequence = tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    else
      if memo ~= nil and #memo > 0 then
        if nasdaq_ntxoptions_cti_itch_v1_3.stream_frame ~= packet.number or nasdaq_ntxoptions_cti_itch_v1_3.stream_occurrence >= #memo then
          nasdaq_ntxoptions_cti_itch_v1_3.stream_frame = packet.number
          nasdaq_ntxoptions_cti_itch_v1_3.stream_occurrence = 0
        end
        nasdaq_ntxoptions_cti_itch_v1_3.stream_occurrence = nasdaq_ntxoptions_cti_itch_v1_3.stream_occurrence + 1
        local value = memo[nasdaq_ntxoptions_cti_itch_v1_3.stream_occurrence]
        if show.sequences and value ~= nil then
          local sequence = tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    end
  end

  -- Sequenced Message Type: 1 Byte Ascii String Enum with 5 values
  index, sequenced_message_type = nasdaq_ntxoptions_cti_itch_v1_3.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 5 branches
  index = nasdaq_ntxoptions_cti_itch_v1_3.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
nasdaq_ntxoptions_cti_itch_v1_3.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = nasdaq_ntxoptions_cti_itch_v1_3.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.sequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_ntxoptions_cti_itch_v1_3.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = nasdaq_ntxoptions_cti_itch_v1_3.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_ntxoptions_cti_itch_v1_3.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Rejected Packet: The SoupBinTCP server sends this packet in response to an invalid Login
-- Request Packet from the client

nasdaq_ntxoptions_cti_itch_v1_3.login_rejected_packet = {}

-- Size: Login Rejected Packet
nasdaq_ntxoptions_cti_itch_v1_3.login_rejected_packet.size =
  nasdaq_ntxoptions_cti_itch_v1_3.reject_reason_code.size

-- Display: Login Rejected Packet
nasdaq_ntxoptions_cti_itch_v1_3.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
nasdaq_ntxoptions_cti_itch_v1_3.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String Enum with 2 values
  index, reject_reason_code = nasdaq_ntxoptions_cti_itch_v1_3.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
nasdaq_ntxoptions_cti_itch_v1_3.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.login_rejected_packet, buffer(offset, 0))
    local index = nasdaq_ntxoptions_cti_itch_v1_3.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_cti_itch_v1_3.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_cti_itch_v1_3.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: The SoupBinTCP server sends a Login Accepted Packet in response to
-- receiving a valid Login Request from the client

nasdaq_ntxoptions_cti_itch_v1_3.login_accepted_packet = {}

-- Size: Login Accepted Packet
nasdaq_ntxoptions_cti_itch_v1_3.login_accepted_packet.size =
  nasdaq_ntxoptions_cti_itch_v1_3.accepted_session.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.accepted_sequence_number.size

-- Display: Login Accepted Packet
nasdaq_ntxoptions_cti_itch_v1_3.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
nasdaq_ntxoptions_cti_itch_v1_3.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = nasdaq_ntxoptions_cti_itch_v1_3.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = nasdaq_ntxoptions_cti_itch_v1_3.accepted_sequence_number.dissect(buffer, index, packet, parent)

  -- Store Accepted Sequence Number Value
  nasdaq_ntxoptions_cti_itch_v1_3.accepted_sequence_number.current = accepted_sequence_number

  if not packet.visited then
    nasdaq_ntxoptions_cti_itch_v1_3.conversation.current.accepted_sequence_number.last = accepted_sequence_number
  end

  return index
end

-- Dissect: Login Accepted Packet
nasdaq_ntxoptions_cti_itch_v1_3.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.login_accepted_packet, buffer(offset, 0))
    local index = nasdaq_ntxoptions_cti_itch_v1_3.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_cti_itch_v1_3.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_cti_itch_v1_3.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems

nasdaq_ntxoptions_cti_itch_v1_3.debug_packet = {}

-- Calculate size of: Debug Packet
nasdaq_ntxoptions_cti_itch_v1_3.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Debug Text
  local packet_length = buffer(offset + index - 3, 2):uint()
  index = index + packet_length - 1

  return index
end

-- Display: Debug Packet
nasdaq_ntxoptions_cti_itch_v1_3.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
nasdaq_ntxoptions_cti_itch_v1_3.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Debug Text
  local size_of_debug_text = packet_length - 1

  -- Debug Text: 0 Byte Ascii String
  index, debug_text = nasdaq_ntxoptions_cti_itch_v1_3.debug_text.dissect(buffer, index, packet, parent, size_of_debug_text)

  return index
end

-- Dissect: Debug Packet
nasdaq_ntxoptions_cti_itch_v1_3.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.debug_packet, buffer(offset, 0))
    local index = nasdaq_ntxoptions_cti_itch_v1_3.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_cti_itch_v1_3.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_cti_itch_v1_3.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

nasdaq_ntxoptions_cti_itch_v1_3.server_payload = {}

-- Dispatch: Server Payload
nasdaq_ntxoptions_cti_itch_v1_3.server_payload.dispatch = {
  ["+"] = nasdaq_ntxoptions_cti_itch_v1_3.debug_packet.dissect,
  ["A"] = nasdaq_ntxoptions_cti_itch_v1_3.login_accepted_packet.dissect,
  ["J"] = nasdaq_ntxoptions_cti_itch_v1_3.login_rejected_packet.dissect,
  ["S"] = nasdaq_ntxoptions_cti_itch_v1_3.sequenced_data_packet.dissect,
  ["H"] = nasdaq_ntxoptions_cti_itch_v1_3.server_heartbeat.dissect,
  ["Z"] = nasdaq_ntxoptions_cti_itch_v1_3.end_of_session.dissect,
}

-- Dissect: Server Payload
nasdaq_ntxoptions_cti_itch_v1_3.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = nasdaq_ntxoptions_cti_itch_v1_3.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Packet Header: Packet header of a packet sent by the server

nasdaq_ntxoptions_cti_itch_v1_3.server_packet_header = {}

-- Size: Server Packet Header
nasdaq_ntxoptions_cti_itch_v1_3.server_packet_header.size =
  nasdaq_ntxoptions_cti_itch_v1_3.packet_length.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.server_packet_type.size

-- Display: Server Packet Header
nasdaq_ntxoptions_cti_itch_v1_3.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
nasdaq_ntxoptions_cti_itch_v1_3.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nasdaq_ntxoptions_cti_itch_v1_3.packet_length.dissect(buffer, index, packet, parent)

  -- Server Packet Type: 1 Byte Ascii String Enum with 6 values
  index, server_packet_type = nasdaq_ntxoptions_cti_itch_v1_3.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
nasdaq_ntxoptions_cti_itch_v1_3.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.server_packet_header, buffer(offset, 0))
    local index = nasdaq_ntxoptions_cti_itch_v1_3.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_cti_itch_v1_3.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_cti_itch_v1_3.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the server

nasdaq_ntxoptions_cti_itch_v1_3.server_soup_bin_tcp_packet = {}

-- Display: Server Soup Bin Tcp Packet
nasdaq_ntxoptions_cti_itch_v1_3.server_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Soup Bin Tcp Packet
nasdaq_ntxoptions_cti_itch_v1_3.server_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset

  -- Server Packet Header: Struct of 2 fields
  index, server_packet_header = nasdaq_ntxoptions_cti_itch_v1_3.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 6 branches
  index = nasdaq_ntxoptions_cti_itch_v1_3.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  return index
end

-- Dissect: Server Soup Bin Tcp Packet
nasdaq_ntxoptions_cti_itch_v1_3.server_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset + size_of_server_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.server_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_ntxoptions_cti_itch_v1_3.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_ntxoptions_cti_itch_v1_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_soup_bin_tcp_packet)
    local display = nasdaq_ntxoptions_cti_itch_v1_3.server_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_ntxoptions_cti_itch_v1_3.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_ntxoptions_cti_itch_v1_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Soup Bin Tcp Packet
local server_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nasdaq_ntxoptions_cti_itch_v1_3.server_packet_header.size then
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

nasdaq_ntxoptions_cti_itch_v1_3.server_packet = {}

-- Verify required size of Tcp packet
nasdaq_ntxoptions_cti_itch_v1_3.server_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_ntxoptions_cti_itch_v1_3.server_packet_header.size
end

-- Dissect Server Packet
nasdaq_ntxoptions_cti_itch_v1_3.server_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nasdaq_ntxoptions_cti_itch_v1_3.conversation.data(packet)
  if not packet.visited then
    data.accepted_sequence_number.frames[packet.number] = data.accepted_sequence_number.last
  end
  nasdaq_ntxoptions_cti_itch_v1_3.accepted_sequence_number.current = data.accepted_sequence_number.frames[packet.number]
  nasdaq_ntxoptions_cti_itch_v1_3.conversation.current = data

  local index = 0

  -- Dependency for Server Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Server Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_soup_bin_tcp_packet = server_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nasdaq_ntxoptions_cti_itch_v1_3.experts.packet_length_too_small, "Server Soup Bin Tcp Packet of "..size_of_server_soup_bin_tcp_packet.." bytes ends inside its Server Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_soup_bin_tcp_packet):tvb()
      index = nasdaq_ntxoptions_cti_itch_v1_3.server_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_server_soup_bin_tcp_packet)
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

nasdaq_ntxoptions_cti_itch_v1_3.logout_request = {}

-- Display: Logout Request
nasdaq_ntxoptions_cti_itch_v1_3.logout_request.display = function(packet, parent, length)
  return "Logout Request"
end


-- Dissect: Logout Request
nasdaq_ntxoptions_cti_itch_v1_3.logout_request.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.logout_request.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Client Heartbeat: SoupBinTCP client sends a heartbeat to indicate the connection is alive;
-- carries no payload

nasdaq_ntxoptions_cti_itch_v1_3.client_heartbeat = {}

-- Display: Client Heartbeat
nasdaq_ntxoptions_cti_itch_v1_3.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
nasdaq_ntxoptions_cti_itch_v1_3.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_ntxoptions_cti_itch_v1_3.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server

nasdaq_ntxoptions_cti_itch_v1_3.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
nasdaq_ntxoptions_cti_itch_v1_3.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Unsequenced Data Packet
nasdaq_ntxoptions_cti_itch_v1_3.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
nasdaq_ntxoptions_cti_itch_v1_3.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String
  index, unsequenced_message_type = nasdaq_ntxoptions_cti_itch_v1_3.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Unsequenced Message
  local size_of_unsequenced_message = packet_length - 2

  -- Unsequenced Message: 0 Byte
  index, unsequenced_message = nasdaq_ntxoptions_cti_itch_v1_3.unsequenced_message.dissect(buffer, index, packet, parent, size_of_unsequenced_message)

  return index
end

-- Dissect: Unsequenced Data Packet
nasdaq_ntxoptions_cti_itch_v1_3.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = nasdaq_ntxoptions_cti_itch_v1_3.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_ntxoptions_cti_itch_v1_3.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = nasdaq_ntxoptions_cti_itch_v1_3.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_ntxoptions_cti_itch_v1_3.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Request Packet: The SoupBinTCP client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server

nasdaq_ntxoptions_cti_itch_v1_3.login_request_packet = {}

-- Size: Login Request Packet
nasdaq_ntxoptions_cti_itch_v1_3.login_request_packet.size =
  nasdaq_ntxoptions_cti_itch_v1_3.username.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.password.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.requested_session.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.requested_sequence_number.size

-- Display: Login Request Packet
nasdaq_ntxoptions_cti_itch_v1_3.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
nasdaq_ntxoptions_cti_itch_v1_3.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = nasdaq_ntxoptions_cti_itch_v1_3.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = nasdaq_ntxoptions_cti_itch_v1_3.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = nasdaq_ntxoptions_cti_itch_v1_3.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = nasdaq_ntxoptions_cti_itch_v1_3.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
nasdaq_ntxoptions_cti_itch_v1_3.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.login_request_packet, buffer(offset, 0))
    local index = nasdaq_ntxoptions_cti_itch_v1_3.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_cti_itch_v1_3.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_cti_itch_v1_3.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

nasdaq_ntxoptions_cti_itch_v1_3.client_payload = {}

-- Dispatch: Client Payload
nasdaq_ntxoptions_cti_itch_v1_3.client_payload.dispatch = {
  ["+"] = nasdaq_ntxoptions_cti_itch_v1_3.debug_packet.dissect,
  ["L"] = nasdaq_ntxoptions_cti_itch_v1_3.login_request_packet.dissect,
  ["U"] = nasdaq_ntxoptions_cti_itch_v1_3.unsequenced_data_packet.dissect,
  ["R"] = nasdaq_ntxoptions_cti_itch_v1_3.client_heartbeat.dissect,
  ["O"] = nasdaq_ntxoptions_cti_itch_v1_3.logout_request.dissect,
}

-- Dissect: Client Payload
nasdaq_ntxoptions_cti_itch_v1_3.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = nasdaq_ntxoptions_cti_itch_v1_3.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Packet Header: Packet header of a packet sent by the client

nasdaq_ntxoptions_cti_itch_v1_3.client_packet_header = {}

-- Size: Client Packet Header
nasdaq_ntxoptions_cti_itch_v1_3.client_packet_header.size =
  nasdaq_ntxoptions_cti_itch_v1_3.packet_length.size + 
  nasdaq_ntxoptions_cti_itch_v1_3.client_packet_type.size

-- Display: Client Packet Header
nasdaq_ntxoptions_cti_itch_v1_3.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
nasdaq_ntxoptions_cti_itch_v1_3.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nasdaq_ntxoptions_cti_itch_v1_3.packet_length.dissect(buffer, index, packet, parent)

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = nasdaq_ntxoptions_cti_itch_v1_3.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
nasdaq_ntxoptions_cti_itch_v1_3.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.client_packet_header, buffer(offset, 0))
    local index = nasdaq_ntxoptions_cti_itch_v1_3.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_cti_itch_v1_3.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_cti_itch_v1_3.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the client

nasdaq_ntxoptions_cti_itch_v1_3.client_soup_bin_tcp_packet = {}

-- Display: Client Soup Bin Tcp Packet
nasdaq_ntxoptions_cti_itch_v1_3.client_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Soup Bin Tcp Packet
nasdaq_ntxoptions_cti_itch_v1_3.client_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset

  -- Client Packet Header: Struct of 2 fields
  index, client_packet_header = nasdaq_ntxoptions_cti_itch_v1_3.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 5 branches
  index = nasdaq_ntxoptions_cti_itch_v1_3.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  return index
end

-- Dissect: Client Soup Bin Tcp Packet
nasdaq_ntxoptions_cti_itch_v1_3.client_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset + size_of_client_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.fields.client_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_ntxoptions_cti_itch_v1_3.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_ntxoptions_cti_itch_v1_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_soup_bin_tcp_packet)
    local display = nasdaq_ntxoptions_cti_itch_v1_3.client_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_ntxoptions_cti_itch_v1_3.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_ntxoptions_cti_itch_v1_3.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_ntxoptions_cti_itch_v1_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Soup Bin Tcp Packet
local client_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nasdaq_ntxoptions_cti_itch_v1_3.client_packet_header.size then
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

nasdaq_ntxoptions_cti_itch_v1_3.client_packet = {}

-- Verify required size of Tcp packet
nasdaq_ntxoptions_cti_itch_v1_3.client_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_ntxoptions_cti_itch_v1_3.client_packet_header.size
end

-- Dissect Client Packet
nasdaq_ntxoptions_cti_itch_v1_3.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Client Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_soup_bin_tcp_packet = client_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nasdaq_ntxoptions_cti_itch_v1_3.experts.packet_length_too_small, "Client Soup Bin Tcp Packet of "..size_of_client_soup_bin_tcp_packet.." bytes ends inside its Client Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_soup_bin_tcp_packet):tvb()
      index = nasdaq_ntxoptions_cti_itch_v1_3.client_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_client_soup_bin_tcp_packet)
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
function omi_nasdaq_ntxoptions_cti_itch_v1_3.init()
  nasdaq_ntxoptions_cti_itch_v1_3.accepted_sequence_number.current = nil
  nasdaq_ntxoptions_cti_itch_v1_3.conversation.current = nil
  nasdaq_ntxoptions_cti_itch_v1_3.conversation.flows = {}
end

-- Connection roles for Nasdaq NtxOptions Cti Itch 1.3: Client is the initiator, Server is the acceptor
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
nasdaq_ntxoptions_cti_itch_v1_3.role = function(packet, buffer)
  if omi_nasdaq_ntxoptions_cti_itch_v1_3.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_nasdaq_ntxoptions_cti_itch_v1_3.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_nasdaq_ntxoptions_cti_itch_v1_3.prefs.acceptor_port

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
    if buffer ~= nil and not nasdaq_ntxoptions_cti_itch_v1_3.client_packet.fingerprint(buffer) and nasdaq_ntxoptions_cti_itch_v1_3.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_nasdaq_ntxoptions_cti_itch_v1_3.prefs.swap_sides then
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
nasdaq_ntxoptions_cti_itch_v1_3.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Nasdaq NtxOptions Cti Itch 1.3
function omi_nasdaq_ntxoptions_cti_itch_v1_3.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_ntxoptions_cti_itch_v1_3.name

  local role = nasdaq_ntxoptions_cti_itch_v1_3.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3, buffer(), omi_nasdaq_ntxoptions_cti_itch_v1_3.description, "("..buffer:len().." Bytes)")
    return nasdaq_ntxoptions_cti_itch_v1_3.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_ntxoptions_cti_itch_v1_3, buffer(), omi_nasdaq_ntxoptions_cti_itch_v1_3.description, "("..buffer:len().." Bytes)")
  return nasdaq_ntxoptions_cti_itch_v1_3.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
nasdaq_ntxoptions_cti_itch_v1_3.client_packet.fingerprint = function(buffer)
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
nasdaq_ntxoptions_cti_itch_v1_3.server_packet.fingerprint = function(buffer)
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

-- Dissector Heuristic for Nasdaq NtxOptions Cti Itch 1.3 (Tcp)
local function omi_nasdaq_ntxoptions_cti_itch_v1_3_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_ntxoptions_cti_itch_v1_3.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not nasdaq_ntxoptions_cti_itch_v1_3.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_ntxoptions_cti_itch_v1_3
  omi_nasdaq_ntxoptions_cti_itch_v1_3.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NtxOptions Cti Itch 1.3 (Tcp)
local function omi_nasdaq_ntxoptions_cti_itch_v1_3_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_ntxoptions_cti_itch_v1_3.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not nasdaq_ntxoptions_cti_itch_v1_3.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_ntxoptions_cti_itch_v1_3
  omi_nasdaq_ntxoptions_cti_itch_v1_3.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NtxOptions Cti Itch 1.3 (Tcp): apply the heuristic of the sender's connection role
local function omi_nasdaq_ntxoptions_cti_itch_v1_3_tcp_heuristic(buffer, packet, parent)
  local role = nasdaq_ntxoptions_cti_itch_v1_3.role(packet)
  local initiator = omi_nasdaq_ntxoptions_cti_itch_v1_3_tcp_initiator_heuristic
  local acceptor = omi_nasdaq_ntxoptions_cti_itch_v1_3_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  nasdaq_ntxoptions_cti_itch_v1_3.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  nasdaq_ntxoptions_cti_itch_v1_3.swap(packet)

  return false
end

-- Register Heuristics for Nasdaq NtxOptions Cti Itch 1.3
omi_nasdaq_ntxoptions_cti_itch_v1_3:register_heuristic("tcp", omi_nasdaq_ntxoptions_cti_itch_v1_3_tcp_heuristic)

-- Register Nasdaq NtxOptions Cti Itch 1.3 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nasdaq_ntxoptions_cti_itch_v1_3)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 1.3
--   Date: Monday, November 19, 2018
--   Specification: Options_CTI.pdf
--   Specification: ClearingTradeInterface.pdf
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
