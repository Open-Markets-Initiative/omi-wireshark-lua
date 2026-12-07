-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq PhlxOptions Otto Ouch 3.0.0 Protocol
local omi_nasdaq_phlxoptions_otto_ouch_v3_0_0 = Proto("Omi.Nasdaq.PhlxOptions.Otto.Ouch.v3.0.0", "Nasdaq PhlxOptions Otto Ouch 3.0.0")

-- Protocol table
local nasdaq_phlxoptions_otto_ouch_v3_0_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq PhlxOptions Otto Ouch 3.0.0 Fields
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "nasdaq.phlxoptions.otto.ouch.v3.0.0.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.accepted_session = ProtoField.new("Accepted Session", "nasdaq.phlxoptions.otto.ouch.v3.0.0.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.alloc_qty = ProtoField.new("Alloc Qty", "nasdaq.phlxoptions.otto.ouch.v3.0.0.allocqty", ftypes.UINT32, nil, nil, nil, "Quantity being allocated to the specified clearing configuration")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.alo_inst = ProtoField.new("Alo Inst", "nasdaq.phlxoptions.otto.ouch.v3.0.0.aloinst", ftypes.STRING, nil, nil, nil, "N=Not ALO, Y=ALO")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.auction_alloc_pct = ProtoField.new("Auction Alloc Pct", "nasdaq.phlxoptions.otto.ouch.v3.0.0.auctionallocpct", ftypes.UINT8, nil, nil, nil, "Order Allocation percentage 0 <= n <= 40. 0 for Simple and Complex Solicitation.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.auction_duration = ProtoField.new("Auction Duration", "nasdaq.phlxoptions.otto.ouch.v3.0.0.auctionduration", ftypes.UINT32, nil, nil, nil, "User defined field for Auction Duration. In milliseconds between 3,000 and 300,000. Only required for Flex auctions. Must be 0 for Non-Flex Auctions.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.auction_event = ProtoField.new("Auction Event", "nasdaq.phlxoptions.otto.ouch.v3.0.0.auctionevent", ftypes.STRING, nil, nil, nil, "S=Start, U=Auction Update, E=End of Auction")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.auction_id = ProtoField.new("Auction Id", "nasdaq.phlxoptions.otto.ouch.v3.0.0.auctionid", ftypes.UINT32, nil, nil, nil, "Identifies the Auction being responded. 0 if this order is not an auction response.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.auction_type = ProtoField.new("Auction Type", "nasdaq.phlxoptions.otto.ouch.v3.0.0.auctiontype", ftypes.STRING, nil, nil, nil, "See Auction Type Field")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.best_response_price = ProtoField.new("Best Response Price", "nasdaq.phlxoptions.otto.ouch.v3.0.0.bestresponseprice", ftypes.DOUBLE, nil, nil, nil, "Best response price; 0 if not disclosed. BestResponsePrice of 0 is valid for Exposure auctions if BestResponseSize is not 0")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.best_response_size = ProtoField.new("Best Response Size", "nasdaq.phlxoptions.otto.ouch.v3.0.0.bestresponsesize", ftypes.UINT32, nil, nil, nil, "Aggregated quantity at Best response price; 0 if not disclosed")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.cancel_reason = ProtoField.new("Cancel Reason", "nasdaq.phlxoptions.otto.ouch.v3.0.0.cancelreason", ftypes.STRING, nil, nil, nil, "See Cancel Reason")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.capacity = ProtoField.new("Capacity", "nasdaq.phlxoptions.otto.ouch.v3.0.0.capacity", ftypes.STRING, nil, nil, nil, "See Order Capacity Field")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.cl_ord_id = ProtoField.new("Cl Ord Id", "nasdaq.phlxoptions.otto.ouch.v3.0.0.clordid", ftypes.STRING, nil, nil, nil, "See Client Order Id")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.cl_request_id = ProtoField.new("Cl Request Id", "nasdaq.phlxoptions.otto.ouch.v3.0.0.clrequestid", ftypes.STRING, nil, nil, nil, "Client identifier of the request. It is echoed back with either Mass Cancel Response or Reject")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.clearing_account = ProtoField.new("Clearing Account", "nasdaq.phlxoptions.otto.ouch.v3.0.0.clearingaccount", ftypes.STRING, nil, nil, nil, "Sub-account/MM Identifier at the registered exchange; all four characters will be provided to OCC")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.client_packet_type = ProtoField.new("Packet Type", "nasdaq.phlxoptions.otto.ouch.v3.0.0.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the client")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.closing_only = ProtoField.new("Closing Only", "nasdaq.phlxoptions.otto.ouch.v3.0.0.closingonly", ftypes.STRING, nil, nil, nil, "N=Unrestricted, Y=Option is Closing Position Only. Only MM origin orders can have open position in the series")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.closing_type = ProtoField.new("Closing Type", "nasdaq.phlxoptions.otto.ouch.v3.0.0.closingtype", ftypes.STRING, nil, nil, nil, "N=Normal Hours, L=Late Hours, W=WCO Early Closing at 12:00 Noon, E=Extended Close (extended trading hours edition)")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.cmta = ProtoField.new("Cmta", "nasdaq.phlxoptions.otto.ouch.v3.0.0.cmta", ftypes.UINT32)
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.complex_directory_legs = ProtoField.new("Complex Directory Legs", "nasdaq.phlxoptions.otto.ouch.v3.0.0.complexdirectorylegs", ftypes.STRING, nil, nil, nil, "Leg Definitions (2-10) of Complex Instrument Directory")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.complex_instrument_legs = ProtoField.new("Complex Instrument Legs", "nasdaq.phlxoptions.otto.ouch.v3.0.0.complexinstrumentlegs", ftypes.STRING, nil, nil, nil, "Leg Definitions (2-10) of Add Complex Instrument")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_capacity = ProtoField.new("Contra Capacity", "nasdaq.phlxoptions.otto.ouch.v3.0.0.contracapacity", ftypes.STRING, nil, nil, nil, "See Order Capacity Field")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_cl_ord_id = ProtoField.new("Contra Cl Ord Id", "nasdaq.phlxoptions.otto.ouch.v3.0.0.contraclordid", ftypes.STRING, nil, nil, nil, "See Client Order Id")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_clearing_account = ProtoField.new("Contra Clearing Account", "nasdaq.phlxoptions.otto.ouch.v3.0.0.contraclearingaccount", ftypes.STRING, nil, nil, nil, "Sub-account/MM Identifier at the registered exchange; all four characters will be provided to OCC")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_cmta = ProtoField.new("Contra Cmta", "nasdaq.phlxoptions.otto.ouch.v3.0.0.contracmta", ftypes.UINT32, nil, nil, nil, "CMTA")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_cust_acct = ProtoField.new("Contra Cust Acct", "nasdaq.phlxoptions.otto.ouch.v3.0.0.contracustacct", ftypes.STRING, nil, nil, nil, "Account on the customer system (pass-through)")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_occ_account = ProtoField.new("Contra Occ Account", "nasdaq.phlxoptions.otto.ouch.v3.0.0.contraoccaccount", ftypes.UINT32, nil, nil, nil, "OCC # to use for clearing (give up)")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_order_id = ProtoField.new("Contra Order Id", "nasdaq.phlxoptions.otto.ouch.v3.0.0.contraorderid", ftypes.UINT64, nil, nil, nil, "Day-unique Order identifier assigned by exchange")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_order_type = ProtoField.new("Contra Order Type", "nasdaq.phlxoptions.otto.ouch.v3.0.0.contraordertype", ftypes.STRING, nil, nil, nil, "L=Limit, M=Market")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_position_effect_mask = ProtoField.new("Contra Position Effect Mask", "nasdaq.phlxoptions.otto.ouch.v3.0.0.contrapositioneffectmask", ftypes.UINT16, nil, nil, nil, "See Position Effect Mask Field")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_price = ProtoField.new("Contra Price", "nasdaq.phlxoptions.otto.ouch.v3.0.0.contraprice", ftypes.DOUBLE, nil, nil, nil, "Limit price. Should be set to 0 if Order Type = M.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_quantity = ProtoField.new("Contra Quantity", "nasdaq.phlxoptions.otto.ouch.v3.0.0.contraquantity", ftypes.UINT32, nil, nil, nil, "Number of contracts")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_stock_capacity = ProtoField.new("Contra Stock Capacity", "nasdaq.phlxoptions.otto.ouch.v3.0.0.contrastockcapacity", ftypes.STRING, nil, nil, nil, "P=Principal, A=Agency, R=Riskless Principal, space=Not Applicable")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_stock_leg_mpid = ProtoField.new("Contra Stock Leg Mpid", "nasdaq.phlxoptions.otto.ouch.v3.0.0.contrastocklegmpid", ftypes.STRING, nil, nil, nil, "Give-up for the stock leg")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_stock_leg_short_sale = ProtoField.new("Contra Stock Leg Short Sale", "nasdaq.phlxoptions.otto.ouch.v3.0.0.contrastocklegshortsale", ftypes.STRING, nil, nil, nil, "N=Not Applicable, H=Sell Short, E=Sell Short Exempt. If this is a multi-leg order for a stock combo where stock leg is on the Sell side StockLegShortSale may be set to H or E. In all other cases value N should be used.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contract_size = ProtoField.new("Contract Size", "nasdaq.phlxoptions.otto.ouch.v3.0.0.contractsize", ftypes.UINT16, nil, nil, nil, "Underlying Deliverable size")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.cross_id = ProtoField.new("Cross Id", "nasdaq.phlxoptions.otto.ouch.v3.0.0.crossid", ftypes.UINT32, nil, nil, nil, "CrossId of the trade being modified")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.cross_type = ProtoField.new("Cross Type", "nasdaq.phlxoptions.otto.ouch.v3.0.0.crosstype", ftypes.STRING, nil, nil, nil, "A=Auction, Q=QCC, C=CCC")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.cust_acct = ProtoField.new("Cust Acct", "nasdaq.phlxoptions.otto.ouch.v3.0.0.custacct", ftypes.STRING, nil, nil, nil, "Account on the customer system (pass-through)")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.debug_text = ProtoField.new("Debug Text", "nasdaq.phlxoptions.otto.ouch.v3.0.0.debugtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.disclosure_mask = ProtoField.new("Disclosure Mask", "nasdaq.phlxoptions.otto.ouch.v3.0.0.disclosuremask", ftypes.UINT8, nil, nil, nil, "See Disclosure Mask Field (bits 0-5: Firm, Clearing Account, CMTA Account, Side, Price, Quantity; a set bit makes the attribute visible)")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.display_high_qty = ProtoField.new("Display High Qty", "nasdaq.phlxoptions.otto.ouch.v3.0.0.displayhighqty", ftypes.UINT16, nil, nil, nil, "If DisplayMethod = Random")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.display_low_qty = ProtoField.new("Display Low Qty", "nasdaq.phlxoptions.otto.ouch.v3.0.0.displaylowqty", ftypes.UINT16, nil, nil, nil, "If DisplayMethod = Random")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.display_method = ProtoField.new("Display Method", "nasdaq.phlxoptions.otto.ouch.v3.0.0.displaymethod", ftypes.STRING, nil, nil, nil, "I=Initial, R=Random, N=None")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.display_qty = ProtoField.new("Display Qty", "nasdaq.phlxoptions.otto.ouch.v3.0.0.displayqty", ftypes.UINT16, nil, nil, nil, "Initial Display Quantity")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.display_when = ProtoField.new("Display When", "nasdaq.phlxoptions.otto.ouch.v3.0.0.displaywhen", ftypes.STRING, nil, nil, nil, "I=Immediate, E=Exhaust, N=N/A")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.effective_time = ProtoField.new("Effective Time", "nasdaq.phlxoptions.otto.ouch.v3.0.0.effectivetime", ftypes.UINT64, nil, nil, nil, "Agreed upon time for the stopped price. UTC time in milliseconds.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.event_code = ProtoField.new("Event Code", "nasdaq.phlxoptions.otto.ouch.v3.0.0.eventcode", ftypes.STRING, nil, nil, nil, "See System Event Codes")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.event_source = ProtoField.new("Event Source", "nasdaq.phlxoptions.otto.ouch.v3.0.0.eventsource", ftypes.STRING, nil, nil, nil, "A=Matching Engine, M=Manual Trade Entry, U=Trade Modification (user), C=Trade Modification (contra-side user), E=Trade Modification (exchange), B=Trade Bust (exchange)")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.exec_flag = ProtoField.new("Exec Flag", "nasdaq.phlxoptions.otto.ouch.v3.0.0.execflag", ftypes.STRING, nil, nil, nil, "0=None, 1=AON")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.expir_day = ProtoField.new("Expir Day", "nasdaq.phlxoptions.otto.ouch.v3.0.0.expirday", ftypes.UINT8, nil, nil, nil, "Expiration Day (1-31)")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.expir_mon = ProtoField.new("Expir Mon", "nasdaq.phlxoptions.otto.ouch.v3.0.0.expirmon", ftypes.UINT8, nil, nil, nil, "Expiration Month (1-12)")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.expir_year = ProtoField.new("Expir Year", "nasdaq.phlxoptions.otto.ouch.v3.0.0.expiryear", ftypes.UINT8, nil, nil, nil, "Expiration Year (less 2000)")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.firm_id = ProtoField.new("Firm Id", "nasdaq.phlxoptions.otto.ouch.v3.0.0.firmid", ftypes.STRING, nil, nil, nil, "Firm ID (e.g. ABCD, 123A)")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.flex_dac_legs = ProtoField.new("Flex Dac Legs", "nasdaq.phlxoptions.otto.ouch.v3.0.0.flexdaclegs", ftypes.STRING, nil, nil, nil, "Leg Definitions (1-10) of Auction Notification, to be used in future to support Delta-Adjusted at Close functionality on Flex")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.flex_leg_prices = ProtoField.new("Flex Leg Prices", "nasdaq.phlxoptions.otto.ouch.v3.0.0.flexlegprices", ftypes.STRING, nil, nil, nil, "Leg Definitions (1-10) of New Order (Long Form) and New Cross Order: Leg Prices on Flex instruments, to be used for Leg Deltas on the Delta-Adjusted At Close feature")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.flex_legs = ProtoField.new("Flex Legs", "nasdaq.phlxoptions.otto.ouch.v3.0.0.flexlegs", ftypes.STRING, nil, nil, nil, "Leg Definitions (1-10) of Order Accepted (Long Form); leg prices are not echoed")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.instrument_id = ProtoField.new("Instrument Id", "nasdaq.phlxoptions.otto.ouch.v3.0.0.instrumentid", ftypes.UINT32, nil, nil, nil, "Instrument ID, as specified by Option Directory notifications")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.instrument_type = ProtoField.new("Instrument Type", "nasdaq.phlxoptions.otto.ouch.v3.0.0.instrumenttype", ftypes.STRING, nil, nil, nil, "A=All, O=Simple Instrument, C=Standard Combination, S=Stock Combination")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.iso = ProtoField.new("Iso", "nasdaq.phlxoptions.otto.ouch.v3.0.0.iso", ftypes.STRING, nil, nil, nil, "N=Not ISO, I=ISO")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.kill_action = ProtoField.new("Kill Action", "nasdaq.phlxoptions.otto.ouch.v3.0.0.killaction", ftypes.STRING, nil, nil, nil, "A=Block Entry of new requests and delete all open orders")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.leg_id = ProtoField.new("Leg Id", "nasdaq.phlxoptions.otto.ouch.v3.0.0.legid", ftypes.UINT8, nil, nil, nil, "0-based LegId within complex instrument identified by the InstrumentId field. Only meaningful for OrdExecType C or D.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.leg_instrument_id = ProtoField.new("Leg Instrument Id", "nasdaq.phlxoptions.otto.ouch.v3.0.0.leginstrumentid", ftypes.UINT32, nil, nil, nil, "Leg Instrument ID. Only populated for OrdExecType=C. Zero otherwise.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.leg_prices = ProtoField.new("Leg Prices", "nasdaq.phlxoptions.otto.ouch.v3.0.0.legprices", ftypes.DOUBLE, nil, nil, nil, "Price of the individual leg")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.leg_ratio = ProtoField.new("Leg Ratio", "nasdaq.phlxoptions.otto.ouch.v3.0.0.legratio", ftypes.UINT16, nil, nil, nil, "1 <= n <= 9,999")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.leg_side = ProtoField.new("Leg Side", "nasdaq.phlxoptions.otto.ouch.v3.0.0.legside", ftypes.STRING, nil, nil, nil, "B=Buy, S=Sell")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.leg_type = ProtoField.new("Leg Type", "nasdaq.phlxoptions.otto.ouch.v3.0.0.legtype", ftypes.STRING, nil, nil, nil, "O=Option, S=Stock")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.liquidity_ind = ProtoField.new("Liquidity Ind", "nasdaq.phlxoptions.otto.ouch.v3.0.0.liquidityind", ftypes.UINT8, nil, nil, nil, "See Liquidity (Maker/Taker) Field Codes")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.match_id = ProtoField.new("Match Id", "nasdaq.phlxoptions.otto.ouch.v3.0.0.matchid", ftypes.UINT32, nil, nil, nil, "MatchId of the trade to be modified")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.min_qty = ProtoField.new("Min Qty", "nasdaq.phlxoptions.otto.ouch.v3.0.0.minqty", ftypes.UINT32, nil, nil, nil, "0 or Quantity")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.mpv = ProtoField.new("Mpv", "nasdaq.phlxoptions.otto.ouch.v3.0.0.mpv", ftypes.STRING, nil, nil, nil, "E=Penny Everywhere, S=Scaled, P=Penny Pilot")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.num_canceled = ProtoField.new("Num Canceled", "nasdaq.phlxoptions.otto.ouch.v3.0.0.numcanceled", ftypes.UINT32, nil, nil, nil, "Number of orders canceled")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.num_legs = ProtoField.new("Num Legs", "nasdaq.phlxoptions.otto.ouch.v3.0.0.numlegs", ftypes.UINT8, nil, nil, nil, "Number of legs (2-10)")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.num_pending = ProtoField.new("Num Pending", "nasdaq.phlxoptions.otto.ouch.v3.0.0.numpending", ftypes.UINT32, nil, nil, nil, "Number of orders where cancelation is pending due to paused instrument state")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.num_splits = ProtoField.new("Num Splits", "nasdaq.phlxoptions.otto.ouch.v3.0.0.numsplits", ftypes.UINT16, nil, nil, nil, "Number of parties this trade is being split into (1 <= n <= 10)")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.number_of_flex_dac_legs = ProtoField.new("Number Of Flex Dac Legs", "nasdaq.phlxoptions.otto.ouch.v3.0.0.numberofflexdaclegs", ftypes.UINT8, nil, nil, nil, "To be used in future to support Delta-Adjusted at Close functionality on Flex.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.number_of_flex_legs = ProtoField.new("Number Of Flex Legs", "nasdaq.phlxoptions.otto.ouch.v3.0.0.numberofflexlegs", ftypes.UINT8, nil, nil, nil, "To be used for notifying Leg Deltas on Delta-Adjusted At Close feature as well as Leg Prices on Flex instruments. It will be 0 for non-Flex instruments.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.occ_account = ProtoField.new("Occ Account", "nasdaq.phlxoptions.otto.ouch.v3.0.0.occaccount", ftypes.UINT32, nil, nil, nil, "OCC # to use for clearing (give up)")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.open_close = ProtoField.new("Open Close", "nasdaq.phlxoptions.otto.ouch.v3.0.0.openclose", ftypes.STRING, nil, nil, nil, "O=Open, C=Closed, space=Carry Forward")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.option_type = ProtoField.new("Option Type", "nasdaq.phlxoptions.otto.ouch.v3.0.0.optiontype", ftypes.STRING, nil, nil, nil, "C=Call, P=Put")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.ord_exec_type = ProtoField.new("Ord Exec Type", "nasdaq.phlxoptions.otto.ouch.v3.0.0.ordexectype", ftypes.STRING, nil, nil, nil, "Type of the execution being reported: A=Execution of an order for a simple instrument (option), B=Execution of an order for a complex instrument, C=Execution of an option leg of a complex order, D=Execution of a stock leg of a complex order")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.order_capacity = ProtoField.new("Order Capacity", "nasdaq.phlxoptions.otto.ouch.v3.0.0.ordercapacity", ftypes.STRING, nil, nil, nil, "See Order Capacity Field")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.order_id = ProtoField.new("Order Id", "nasdaq.phlxoptions.otto.ouch.v3.0.0.orderid", ftypes.UINT64, nil, nil, nil, "Day-unique Order identifier assigned by exchange")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.order_type = ProtoField.new("Order Type", "nasdaq.phlxoptions.otto.ouch.v3.0.0.ordertype", ftypes.STRING, nil, nil, nil, "L=Limit, M=Market")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.orig_cl_ord_id = ProtoField.new("Orig Cl Ord Id", "nasdaq.phlxoptions.otto.ouch.v3.0.0.origclordid", ftypes.STRING, nil, nil, nil, "Client Order Identifier of the order to be replaced. If no open order with such identifier is found, request is rejected.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.orig_order_id = ProtoField.new("Orig Order Id", "nasdaq.phlxoptions.otto.ouch.v3.0.0.origorderid", ftypes.UINT64, nil, nil, nil, "Exchange ID of the replaced order")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.packet_length = ProtoField.new("Packet Length", "nasdaq.phlxoptions.otto.ouch.v3.0.0.packetlength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.password = ProtoField.new("Password", "nasdaq.phlxoptions.otto.ouch.v3.0.0.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.pending_msg_type = ProtoField.new("Pending Msg Type", "nasdaq.phlxoptions.otto.ouch.v3.0.0.pendingmsgtype", ftypes.STRING, nil, nil, nil, "Type of the message placed in pending state")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.pending_reason = ProtoField.new("Pending Reason", "nasdaq.phlxoptions.otto.ouch.v3.0.0.pendingreason", ftypes.STRING, nil, nil, nil, "A=Request In Progress")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.position_effect_mask = ProtoField.new("Position Effect Mask", "nasdaq.phlxoptions.otto.ouch.v3.0.0.positioneffectmask", ftypes.UINT16, nil, nil, nil, "See Position Effect Mask Field (bit n = leg n; set bit = Open, cleared bit = Close)")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.preferred_party = ProtoField.new("Preferred Party", "nasdaq.phlxoptions.otto.ouch.v3.0.0.preferredparty", ftypes.STRING, nil, nil, nil, "IFI of the preferred Market Maker. Blank if none.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.price = ProtoField.new("Price", "nasdaq.phlxoptions.otto.ouch.v3.0.0.price", ftypes.DOUBLE, nil, nil, nil, "Limit price. Should be set to 0 if Order Type = M.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.price_protection = ProtoField.new("Price Protection", "nasdaq.phlxoptions.otto.ouch.v3.0.0.priceprotection", ftypes.STRING, nil, nil, nil, "L=Local Market, N=National Market")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.primary_capacity = ProtoField.new("Primary Capacity", "nasdaq.phlxoptions.otto.ouch.v3.0.0.primarycapacity", ftypes.STRING, nil, nil, nil, "See Order Capacity Field")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.primary_cl_ord_id = ProtoField.new("Primary Cl Ord Id", "nasdaq.phlxoptions.otto.ouch.v3.0.0.primaryclordid", ftypes.STRING, nil, nil, nil, "See Client Order Id")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.primary_clearing_account = ProtoField.new("Primary Clearing Account", "nasdaq.phlxoptions.otto.ouch.v3.0.0.primaryclearingaccount", ftypes.STRING, nil, nil, nil, "Sub-account/MM Identifier at the registered exchange; all four characters will be provided to OCC")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.primary_cmta = ProtoField.new("Primary Cmta", "nasdaq.phlxoptions.otto.ouch.v3.0.0.primarycmta", ftypes.UINT32, nil, nil, nil, "CMTA")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.primary_cust_acct = ProtoField.new("Primary Cust Acct", "nasdaq.phlxoptions.otto.ouch.v3.0.0.primarycustacct", ftypes.STRING, nil, nil, nil, "Account on the customer system (pass-through)")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.primary_occ_account = ProtoField.new("Primary Occ Account", "nasdaq.phlxoptions.otto.ouch.v3.0.0.primaryoccaccount", ftypes.UINT32, nil, nil, nil, "OCC # to use for clearing (give up)")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.primary_order_id = ProtoField.new("Primary Order Id", "nasdaq.phlxoptions.otto.ouch.v3.0.0.primaryorderid", ftypes.UINT64, nil, nil, nil, "Day-unique Order identifier assigned by exchange")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.primary_position_effect_mask = ProtoField.new("Primary Position Effect Mask", "nasdaq.phlxoptions.otto.ouch.v3.0.0.primarypositioneffectmask", ftypes.UINT16, nil, nil, nil, "See Position Effect Mask Field")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.primary_price = ProtoField.new("Primary Price", "nasdaq.phlxoptions.otto.ouch.v3.0.0.primaryprice", ftypes.DOUBLE, nil, nil, nil, "Limit price. Primary Side of a Cross order cannot be Market.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.primary_quantity = ProtoField.new("Primary Quantity", "nasdaq.phlxoptions.otto.ouch.v3.0.0.primaryquantity", ftypes.UINT32, nil, nil, nil, "Number of contracts")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.primary_stock_capacity = ProtoField.new("Primary Stock Capacity", "nasdaq.phlxoptions.otto.ouch.v3.0.0.primarystockcapacity", ftypes.STRING, nil, nil, nil, "P=Principal, A=Agency, R=Riskless Principal, space=Not Applicable")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.primary_stock_leg_mpid = ProtoField.new("Primary Stock Leg Mpid", "nasdaq.phlxoptions.otto.ouch.v3.0.0.primarystocklegmpid", ftypes.STRING, nil, nil, nil, "Give-up for the stock leg")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.primary_stock_leg_short_sale = ProtoField.new("Primary Stock Leg Short Sale", "nasdaq.phlxoptions.otto.ouch.v3.0.0.primarystocklegshortsale", ftypes.STRING, nil, nil, nil, "N=Not Applicable, H=Sell Short, E=Sell Short Exempt. If this is a multi-leg order for a stock combo where stock leg is on the Sell side StockLegShortSale may be set to H or E. In all other cases value N should be used.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.product_id = ProtoField.new("Product Id", "nasdaq.phlxoptions.otto.ouch.v3.0.0.productid", ftypes.UINT16, nil, nil, nil, "Product (Underlying) ID, as specified by Option Directory notifications. Must be populated if Scope=P and UnderlyingSymbol not populated.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.product_name = ProtoField.new("Product Name", "nasdaq.phlxoptions.otto.ouch.v3.0.0.productname", ftypes.STRING, nil, nil, nil, "Product (Underlying) name; must be provided if ProductID = 0")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.quantity = ProtoField.new("Quantity", "nasdaq.phlxoptions.otto.ouch.v3.0.0.quantity", ftypes.UINT32, nil, nil, nil, "Number of contracts")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.quantity_short = ProtoField.new("Quantity Short", "nasdaq.phlxoptions.otto.ouch.v3.0.0.quantityshort", ftypes.UINT16, nil, nil, nil, "Number of contracts")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.ref_match_id = ProtoField.new("Ref Match Id", "nasdaq.phlxoptions.otto.ouch.v3.0.0.refmatchid", ftypes.UINT32, nil, nil, nil, "For TransType=C indicates MatchId of the original trade. 0 (zero) for TransType=A, B")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.reject_code = ProtoField.new("Reject Code", "nasdaq.phlxoptions.otto.ouch.v3.0.0.rejectcode", ftypes.UINT16, nil, nil, nil, "Reason for the reject. See Reject Codes")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.reject_msg_type = ProtoField.new("Reject Msg Type", "nasdaq.phlxoptions.otto.ouch.v3.0.0.rejectmsgtype", ftypes.STRING, nil, nil, nil, "Type of the message being rejected")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "nasdaq.phlxoptions.otto.ouch.v3.0.0.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "nasdaq.phlxoptions.otto.ouch.v3.0.0.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.requested_session = ProtoField.new("Requested Session", "nasdaq.phlxoptions.otto.ouch.v3.0.0.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.reserved_1 = ProtoField.new("Reserved 1", "nasdaq.phlxoptions.otto.ouch.v3.0.0.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.reserved_16 = ProtoField.new("Reserved 16", "nasdaq.phlxoptions.otto.ouch.v3.0.0.reserved16", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.reserved_8 = ProtoField.new("Reserved 8", "nasdaq.phlxoptions.otto.ouch.v3.0.0.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.reserved_9 = ProtoField.new("Reserved 9", "nasdaq.phlxoptions.otto.ouch.v3.0.0.reserved9", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.scope = ProtoField.new("Scope", "nasdaq.phlxoptions.otto.ouch.v3.0.0.scope", ftypes.STRING, nil, nil, nil, "Scope of the deletion request: P=Product (requires ProductID, InstrumentID must be 0), I=Instrument (requires InstrumentID, ProductID must be 0), F=Firm (ProductId and InstrumentId must be set to zero)")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.security_symbol = ProtoField.new("Security Symbol", "nasdaq.phlxoptions.otto.ouch.v3.0.0.securitysymbol", ftypes.STRING, nil, nil, nil, "Industry assigned security symbol for the option contract")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "nasdaq.phlxoptions.otto.ouch.v3.0.0.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying sequenced message type")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.server_packet_type = ProtoField.new("Packet Type", "nasdaq.phlxoptions.otto.ouch.v3.0.0.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the server")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.side = ProtoField.new("Side", "nasdaq.phlxoptions.otto.ouch.v3.0.0.side", ftypes.STRING, nil, nil, nil, "B=Buy, S=Sell")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.stock_capacity = ProtoField.new("Stock Capacity", "nasdaq.phlxoptions.otto.ouch.v3.0.0.stockcapacity", ftypes.STRING, nil, nil, nil, "P=Principal, A=Agency, R=Riskless Principal, space=Not Applicable")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.stock_leg_mpid = ProtoField.new("Stock Leg Mpid", "nasdaq.phlxoptions.otto.ouch.v3.0.0.stocklegmpid", ftypes.STRING, nil, nil, nil, "Give-up for the stock leg")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.stock_leg_short_sale = ProtoField.new("Stock Leg Short Sale", "nasdaq.phlxoptions.otto.ouch.v3.0.0.stocklegshortsale", ftypes.STRING, nil, nil, nil, "N=Not Applicable, H=Sell Short, E=Sell Short Exempt. If this is a multi-leg order for a stock combo where stock leg is on the Sell side StockLegShortSale may be set to H or E. In all other cases value N should be used.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.stock_venue = ProtoField.new("Stock Venue", "nasdaq.phlxoptions.otto.ouch.v3.0.0.stockvenue", ftypes.STRING, nil, nil, nil, "See Stock Execution Venues")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.strike_price = ProtoField.new("Strike Price", "nasdaq.phlxoptions.otto.ouch.v3.0.0.strikeprice", ftypes.DOUBLE)
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.sub_version = ProtoField.new("Sub Version", "nasdaq.phlxoptions.otto.ouch.v3.0.0.subversion", ftypes.UINT8, nil, nil, nil, "Sub-version of the interface. Currently set to 0.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.subscription = ProtoField.new("Subscription", "nasdaq.phlxoptions.otto.ouch.v3.0.0.subscription", ftypes.STRING, nil, nil, nil, "A list of notification types to be included in the current session, 0 or more types padded with spaces on the right: S=Simple Instrument Directory, s=Complex Instrument Directory, H=Instrument Trading Action, A=Auction Notification, T=Trade Details (only for the OTTO connection the subscription request was sent)")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.target_firm_id = ProtoField.new("Target Firm Id", "nasdaq.phlxoptions.otto.ouch.v3.0.0.targetfirmid", ftypes.STRING, nil, nil, nil, "Firm ID being targeted by the Kill Switch Request")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.tif = ProtoField.new("Tif", "nasdaq.phlxoptions.otto.ouch.v3.0.0.tif", ftypes.STRING, nil, nil, nil, "See Time in Force Field (TIF)")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.phlxoptions.otto.ouch.v3.0.0.timestamp", ftypes.UINT64, nil, nil, nil, "Nanoseconds since midnight")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.tradable = ProtoField.new("Tradable", "nasdaq.phlxoptions.otto.ouch.v3.0.0.tradable", ftypes.STRING, nil, nil, nil, "Y=Tradable, N=Not Tradable")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.trade_splits = ProtoField.new("Trade Splits", "nasdaq.phlxoptions.otto.ouch.v3.0.0.tradesplits", ftypes.STRING, nil, nil, nil, "Trade Splits [1..10] of Modify Trade: clearing configuration for each party the trade is being split into")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.trading_state = ProtoField.new("Trading State", "nasdaq.phlxoptions.otto.ouch.v3.0.0.tradingstate", ftypes.STRING, nil, nil, nil, "H=Halted, T=Trading. At the start of day all instruments are assumed to be Trading unless notified as Halted by this message.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.trans_type = ProtoField.new("Trans Type", "nasdaq.phlxoptions.otto.ouch.v3.0.0.transtype", ftypes.STRING, nil, nil, nil, "A=New Trade, B=Trade Busted, C=Modified Trade")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "nasdaq.phlxoptions.otto.ouch.v3.0.0.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Denotes the unique underlying stock symbol for the option symbol. Must be populated if Scope = P and ProductID not populated.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "nasdaq.phlxoptions.otto.ouch.v3.0.0.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying unsequenced message type")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.username = ProtoField.new("Username", "nasdaq.phlxoptions.otto.ouch.v3.0.0.username", ftypes.STRING, nil, nil, nil, "Session username")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.version = ProtoField.new("Version", "nasdaq.phlxoptions.otto.ouch.v3.0.0.version", ftypes.UINT8, nil, nil, nil, "Version of OTTO Interface. Currently set to 3")

-- Nasdaq PhlxOptions Otto Ouch 3.0.0 Framing
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.client_packet = ProtoField.new("Tcp Packet", "nasdaq.phlxoptions.otto.ouch.v3.0.0.clientpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the client")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.client_packet_header = ProtoField.new("Tcp Packet Header", "nasdaq.phlxoptions.otto.ouch.v3.0.0.clientpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the client")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.client_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nasdaq.phlxoptions.otto.ouch.v3.0.0.clientsoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the client")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.server_packet = ProtoField.new("Tcp Packet", "nasdaq.phlxoptions.otto.ouch.v3.0.0.serverpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the server")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.server_packet_header = ProtoField.new("Tcp Packet Header", "nasdaq.phlxoptions.otto.ouch.v3.0.0.serverpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the server")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.server_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nasdaq.phlxoptions.otto.ouch.v3.0.0.serversoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the server")

-- Nasdaq PhlxOptions Otto 3.0.0 Application Messages
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.add_complex_instrument_message = ProtoField.new("Add Complex Instrument Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.addcomplexinstrumentmessage", ftypes.STRING, nil, nil, nil, "This is a variable length message where length is controlled by the number of legs in the instrument. Results in Add Complex Instrument Response and Complex Instrument Directory messages, or a Reject.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.add_complex_instrument_response_message = ProtoField.new("Add Complex Instrument Response Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.addcomplexinstrumentresponsemessage", ftypes.STRING, nil, nil, nil, "Add Complex Instrument Response indicates successful creation of new Complex Instrument using Add Complex Instrument Request.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.auction_notification_message = ProtoField.new("Auction Notification Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.auctionnotificationmessage", ftypes.STRING, nil, nil, nil, "Auction Notification message announces that a new Auction has started in the market for Nasdaq PHLX, ISE, GEMX and MRX. Auction orders include Block, Complex Exposure, Simple Exposed order, Facilitation, Solicitation, and PIM.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.cancel_order_message = ProtoField.new("Cancel Order Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.cancelordermessage", ftypes.STRING, nil, nil, nil, "Cancel Order by Client ID. Deletes a single simple order, a single complex order, or a Cross Order (terminating an ongoing auction). The order to be deleted is identified by the ClOrdId field.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.complex_instrument_directory_message = ProtoField.new("Complex Instrument Directory Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.complexinstrumentdirectorymessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever new complex strategy is created on the system. InstrumentId of a complex strategy is unique for the trading day across both simple and complex instruments.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.cross_order_accepted_message = ProtoField.new("Cross Order Accepted Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.crossorderacceptedmessage", ftypes.STRING, nil, nil, nil, "Acknowledges a valid New Cross Order. The Primary Side and Contra Side blocks of the document are carried as Primary and Contra prefixed fields.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.instrument_trading_action_message = ProtoField.new("Instrument Trading Action Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.instrumenttradingactionmessage", ftypes.STRING, nil, nil, nil, "This message notifies of changes to the trading status of an instrument.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.mass_cancel_message = ProtoField.new("Mass Cancel Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.masscancelmessage", ftypes.STRING, nil, nil, nil, "This message is used to mass-delete multiple open orders based on the specified Scope. The sequence of Order Canceled messages is terminated with a single Mass Cancel Response.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.mass_cancel_response_message = ProtoField.new("Mass Cancel Response Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.masscancelresponsemessage", ftypes.STRING, nil, nil, nil, "Mass Cancel Response is sent out upon completion of processing of a valid Mass Cancel Request.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.member_kill_switch_notification_message = ProtoField.new("Member Kill Switch Notification Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.memberkillswitchnotificationmessage", ftypes.STRING, nil, nil, nil, "The Member Kill Switch Notification informs of a Member Kill Switch Request issued by this OTTO account, or a Kill Switch Action (User or System initiated) targeting Firm ID(s) associated with this OTTO account.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.member_kill_switch_request_message = ProtoField.new("Member Kill Switch Request Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.memberkillswitchrequestmessage", ftypes.STRING, nil, nil, nil, "The Member Kill Switch Request is used to block ability to enter new orders, alter existing orders, delete orders, and create complex instruments. Scope of the Kill Switch Request is one firm per request. Answered by Member Kill Switch Notification or Reject.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.modify_trade_message = ProtoField.new("Modify Trade Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.modifytrademessage", ftypes.STRING, nil, nil, nil, "The Modify Trade request is used to change clearing information on an existing trade as well as split a trade into multiple components with different clearing assignments. The trade to be changed is identified by the MatchId field. Acknowledged by Modify Trade Response.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.modify_trade_response_message = ProtoField.new("Modify Trade Response Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.modifytraderesponsemessage", ftypes.STRING, nil, nil, nil, "Modify Trade Response is sent when a valid Modify Trade Request is accepted.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.new_cross_order_message = ProtoField.new("New Cross Order Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.newcrossordermessage", ftypes.STRING, nil, nil, nil, "Cross Order message allows specifying two opposite sides to trade against each other. The primary side of the order is exposed in an auction if CrossType is set to A (Auction). Other cross types (QCC and CCC) trade the two sides without market exposure. The Primary Side and Contra Side blocks of the document are carried as Primary and Contra prefixed fields.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.new_order_long_form_message = ProtoField.new("New Order Long Form Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.neworderlongformmessage", ftypes.STRING, nil, nil, nil, "Long form of the New Order request provides full flexibility of configuring order attributes: simple and multi-leg instruments (up to 10 legs), clearing overrides, preferenced, AON/FOK, reserve and attributable orders, one-sided auction initiation (Block, Exposure and Flex auctions), auction responses and Do Not Trade Through orders. Acknowledged by Order Accepted (Long Form).")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.new_order_short_form_message = ProtoField.new("New Order Short Form Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.newordershortformmessage", ftypes.STRING, nil, nil, nil, "Short format of the New Order request is a compact message (50 bytes) with limited flexibility: simple and multi-leg instruments, quantity up to 65535, auction responses, default clearing configuration for the Firm. Acknowledged by Order Accepted (Short Form).")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.order_accepted_long_form_message = ProtoField.new("Order Accepted Long Form Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.orderacceptedlongformmessage", ftypes.STRING, nil, nil, nil, "Acknowledges the receipt and acceptance of a valid New Order (Long Form). The data fields from the New Order Message are echoed back. Order Accepted messages always come before any Order Executed or Order Canceled Messages for an order. Does not include Leg Prices or Auction Duration.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.order_accepted_short_form_message = ProtoField.new("Order Accepted Short Form Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.orderacceptedshortformmessage", ftypes.STRING, nil, nil, nil, "This message is used to acknowledge a valid order submitted via New Order (Short Form).")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.order_canceled_message = ProtoField.new("Order Canceled Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.ordercanceledmessage", ftypes.STRING, nil, nil, nil, "An Order Canceled Message informs you that an order has been fully canceled. This could be acknowledging a Cancel Order Message, or it could be the result of the order being canceled automatically by the system.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.order_executed_message = ProtoField.new("Order Executed Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "Order Executed message reports an execution of an order for a simple instrument, a complex instrument, or an option or stock leg of a complex order.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.order_replaced_message = ProtoField.new("Order Replaced Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.orderreplacedmessage", ftypes.STRING, nil, nil, nil, "Acknowledges a Replace Order request.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.pending_response_message = ProtoField.new("Pending Response Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.pendingresponsemessage", ftypes.STRING, nil, nil, nil, "A Pending Response is sent by OTTO when a Request cannot be immediately, fully processed or validated, and indicates that the final status of the Request is not yet known (typically, any Request for a pending instrument). It is eventually followed by the Notification associated with the Request or a Reject.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.reject_message = ProtoField.new("Reject Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.rejectmessage", ftypes.STRING, nil, nil, nil, "Reject is sent in response to a Request that is deemed invalid. Reject message contains error code explaining the reason for rejection.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.replace_order_message = ProtoField.new("Replace Order Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.replaceordermessage", ftypes.STRING, nil, nil, nil, "Replace Order message is used to modify an existing order for both simple and complex instruments. It can also be used to alter price of the contra side of Cross Orders. The order to be replaced is identified by OrigClOrdId.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.simple_instrument_directory_message = ProtoField.new("Simple Instrument Directory Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.simpleinstrumentdirectorymessage", ftypes.STRING, nil, nil, nil, "At the start of each trading day and during intra-day market state changes, the system disseminates directory messages for all symbols trading on the system.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.subscription_request_message = ProtoField.new("Subscription Request Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.subscriptionrequestmessage", ftypes.STRING, nil, nil, nil, "Subscription Request message allows client to modify the set of optional notification types it receives on the OTTO connection for the current session. Supported on PHLX, ISE, GEMX and MRX. Answered by Subscription Response or Reject.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.subscription_response_message = ProtoField.new("Subscription Response Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.subscriptionresponsemessage", ftypes.STRING, nil, nil, nil, "Subscription Response is sent after a valid Subscription Request has been processed.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.systemeventmessage", ftypes.STRING, nil, nil, nil, "System Event message informs of a market or a session-level event.")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.trade_details_message = ProtoField.new("Trade Details Message", "nasdaq.phlxoptions.otto.ouch.v3.0.0.tradedetailsmessage", ftypes.STRING, nil, nil, nil, "A Trade Details message contains additional details, specifically clearing information. This message is sent out with a nominal delay after Order Executed message. Trade Busts and Adjustments are made against individual MatchIds; Modify Trade results are reported with TransType B for the original trade and C for the new trades.")

-- Nasdaq PhlxOptions Otto 3.0.0 Session Messages
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.client_heartbeat_packet = ProtoField.new("Client Heartbeat Packet", "nasdaq.phlxoptions.otto.ouch.v3.0.0.clientheartbeatpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.debug_packet = ProtoField.new("Debug Packet", "nasdaq.phlxoptions.otto.ouch.v3.0.0.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.end_of_session_packet = ProtoField.new("End Of Session Packet", "nasdaq.phlxoptions.otto.ouch.v3.0.0.endofsessionpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server signals end of session; client may now disconnect. Carries no payload")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "nasdaq.phlxoptions.otto.ouch.v3.0.0.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends a Login Accepted Packet in response to receiving a valid Login Request from the client")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "nasdaq.phlxoptions.otto.ouch.v3.0.0.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends this packet in response to an invalid Login Request Packet from the client")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.login_request_packet = ProtoField.new("Login Request Packet", "nasdaq.phlxoptions.otto.ouch.v3.0.0.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.logout_request_packet = ProtoField.new("Logout Request Packet", "nasdaq.phlxoptions.otto.ouch.v3.0.0.logoutrequestpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "nasdaq.phlxoptions.otto.ouch.v3.0.0.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.server_heartbeat_packet = ProtoField.new("Server Heartbeat Packet", "nasdaq.phlxoptions.otto.ouch.v3.0.0.serverheartbeatpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "nasdaq.phlxoptions.otto.ouch.v3.0.0.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server")

-- Nasdaq PhlxOptions Otto Ouch 3.0.0 Generated Fields
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.complex_directory_legs_index = ProtoField.new("Complex Directory Legs Index", "nasdaq.phlxoptions.otto.ouch.v3.0.0.complexdirectorylegsindex", ftypes.UINT16)
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.complex_instrument_legs_index = ProtoField.new("Complex Instrument Legs Index", "nasdaq.phlxoptions.otto.ouch.v3.0.0.complexinstrumentlegsindex", ftypes.UINT16)
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.flex_dac_legs_index = ProtoField.new("Flex Dac Legs Index", "nasdaq.phlxoptions.otto.ouch.v3.0.0.flexdaclegsindex", ftypes.UINT16)
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.flex_leg_prices_index = ProtoField.new("Flex Leg Prices Index", "nasdaq.phlxoptions.otto.ouch.v3.0.0.flexlegpricesindex", ftypes.UINT16)
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.flex_legs_index = ProtoField.new("Flex Legs Index", "nasdaq.phlxoptions.otto.ouch.v3.0.0.flexlegsindex", ftypes.UINT16)
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.trade_splits_index = ProtoField.new("Trade Splits Index", "nasdaq.phlxoptions.otto.ouch.v3.0.0.tradesplitsindex", ftypes.UINT16)
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.sequenced_data_packet_sequence_number = ProtoField.new("Sequenced Data Packet Sequence Number", "nasdaq.phlxoptions.otto.ouch.v3.0.0.sequenceddatapacketsequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.experts.not_a_number = ProtoExpert.new("nasdaq.phlxoptions.otto.ouch.v3.0.0.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.experts.undecoded = ProtoExpert.new("nasdaq.phlxoptions.otto.ouch.v3.0.0.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.experts.trailing_bytes = ProtoExpert.new("nasdaq.phlxoptions.otto.ouch.v3.0.0.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.experts.packet_length_too_small = ProtoExpert.new("nasdaq.phlxoptions.otto.ouch.v3.0.0.packetlengthtoosmall", "Packet Length too small to reach the end of its Client Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Nasdaq PhlxOptions Otto Ouch 3.0.0 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 },
  { 5, "DateTime America/New York", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp_format = 3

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

-- Nasdaq PhlxOptions Otto Ouch 3.0.0 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.repeating_groups = true
show.session_messages = true
show.padding = false
show.indexes = true
show.sequences = true

-- Register Nasdaq PhlxOptions Otto Ouch 3.0.0 Show Options
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.show_headers then
    show.headers = omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.show_headers
  end
  if show.padding ~= omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.show_padding then
    show.padding = omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.show_padding
  end
  if show.repeating_groups ~= omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.show_repeating_groups then
    show.repeating_groups = omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.show_repeating_groups
  end
  if show.session_messages ~= omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.show_session_messages then
    show.session_messages = omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.show_session_messages
  end
  if show.structs ~= omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.show_structs then
    show.structs = omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.show_indexes then
    show.indexes = omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.show_indexes
  end
  if show.sequences ~= omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.show_sequences then
    show.sequences = omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.show_sequences
  end
  if nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp_format ~= omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.timestamp_format then
    nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp_format = omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.timestamp_format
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
nasdaq_phlxoptions_otto_ouch_v3_0_0.conversation = {}
nasdaq_phlxoptions_otto_ouch_v3_0_0.conversation.flows = {}

-- Revisit replay cursor for stream sequences: which frame is being
-- re-dissected and which memoized occurrence within it is next
nasdaq_phlxoptions_otto_ouch_v3_0_0.stream_frame = nil
nasdaq_phlxoptions_otto_ouch_v3_0_0.stream_occurrence = 0

-- Conversation key for the current packet (src/dst tuple)
nasdaq_phlxoptions_otto_ouch_v3_0_0.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nasdaq_phlxoptions_otto_ouch_v3_0_0.conversation.data = function(packet)
  local key = nasdaq_phlxoptions_otto_ouch_v3_0_0.conversation.key(packet)
  local data = nasdaq_phlxoptions_otto_ouch_v3_0_0.conversation.flows[key]
  if data == nil then
    data = { accepted_sequence_number = { last = nil, frames = {} }, sequence = { next = nil, frames = {} } }
    nasdaq_phlxoptions_otto_ouch_v3_0_0.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nasdaq_phlxoptions_otto_ouch_v3_0_0.conversation.current = nil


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
-- Nasdaq PhlxOptions Otto Ouch 3.0.0 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

nasdaq_phlxoptions_otto_ouch_v3_0_0.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
nasdaq_phlxoptions_otto_ouch_v3_0_0.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
nasdaq_phlxoptions_otto_ouch_v3_0_0.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
nasdaq_phlxoptions_otto_ouch_v3_0_0.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

nasdaq_phlxoptions_otto_ouch_v3_0_0.accepted_session = {}

-- Size: Accepted Session
nasdaq_phlxoptions_otto_ouch_v3_0_0.accepted_session.size = 10

-- Display: Accepted Session
nasdaq_phlxoptions_otto_ouch_v3_0_0.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
nasdaq_phlxoptions_otto_ouch_v3_0_0.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.accepted_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Alloc Qty: Quantity being allocated to the specified clearing configuration

nasdaq_phlxoptions_otto_ouch_v3_0_0.alloc_qty = {}

-- Size: Alloc Qty
nasdaq_phlxoptions_otto_ouch_v3_0_0.alloc_qty.size = 4

-- Parse: Alloc Qty
nasdaq_phlxoptions_otto_ouch_v3_0_0.alloc_qty.parse = TvbRange.uint

-- Display: Alloc Qty
nasdaq_phlxoptions_otto_ouch_v3_0_0.alloc_qty.display = function(value)
  return "Alloc Qty: "..value
end

-- Dissect: Alloc Qty
nasdaq_phlxoptions_otto_ouch_v3_0_0.alloc_qty.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.alloc_qty.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.alloc_qty.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.alloc_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.alloc_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Alo Inst: N=Not ALO, Y=ALO

nasdaq_phlxoptions_otto_ouch_v3_0_0.alo_inst = {}

-- Size: Alo Inst
nasdaq_phlxoptions_otto_ouch_v3_0_0.alo_inst.size = 1

-- Parse: Alo Inst
nasdaq_phlxoptions_otto_ouch_v3_0_0.alo_inst.parse = TvbRange.string

-- Display: Alo Inst
nasdaq_phlxoptions_otto_ouch_v3_0_0.alo_inst.labels = {
  ["N"] = "Alo Inst: Not Alo (N)",
  ["Y"] = "Alo Inst: Alo (Y)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.alo_inst.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.alo_inst.labels[value] or "Alo Inst: Unknown("..value..")"
end

-- Dissect: Alo Inst
nasdaq_phlxoptions_otto_ouch_v3_0_0.alo_inst.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.alo_inst.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.alo_inst.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.alo_inst.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.alo_inst, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Alloc Pct: Order Allocation percentage 0 <= n <= 40. 0 for Simple and Complex
-- Solicitation.

nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_alloc_pct = {}

-- Size: Auction Alloc Pct
nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_alloc_pct.size = 1

-- Parse: Auction Alloc Pct
nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_alloc_pct.parse = TvbRange.uint

-- Display: Auction Alloc Pct
nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_alloc_pct.display = function(value)
  return "Auction Alloc Pct: "..value
end

-- Dissect: Auction Alloc Pct
nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_alloc_pct.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_alloc_pct.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_alloc_pct.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_alloc_pct.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.auction_alloc_pct, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Duration: User defined field for Auction Duration. In milliseconds between 3,000 and
-- 300,000. Only required for Flex auctions. Must be 0 for Non-Flex Auctions.

nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_duration = {}

-- Size: Auction Duration
nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_duration.size = 4

-- Parse: Auction Duration
nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_duration.parse = TvbRange.uint

-- Display: Auction Duration
nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_duration.display = function(value)
  return "Auction Duration: "..value
end

-- Dissect: Auction Duration
nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_duration.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_duration.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_duration.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_duration.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.auction_duration, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Event: S=Start, U=Auction Update, E=End of Auction

nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_event = {}

-- Size: Auction Event
nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_event.size = 1

-- Parse: Auction Event
nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_event.parse = TvbRange.string

-- Display: Auction Event
nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_event.labels = {
  ["S"] = "Auction Event: Start (S)",
  ["U"] = "Auction Event: Auction Update (U)",
  ["E"] = "Auction Event: End Of Auction (E)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_event.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_event.labels[value] or "Auction Event: Unknown("..value..")"
end

-- Dissect: Auction Event
nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_event.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_event.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_event.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.auction_event, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Id: Identifies the Auction being responded. 0 if this order is not an auction response.

nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_id = {}

-- Size: Auction Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_id.size = 4

-- Parse: Auction Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_id.parse = TvbRange.uint

-- Display: Auction Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_id.display = function(value)
  return "Auction Id: "..value
end

-- Dissect: Auction Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_id.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.auction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type: See Auction Type Field

nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type = {}

-- Size: Auction Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.size = 1

-- Parse: Auction Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.parse = TvbRange.string

-- Display: Auction Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.labels = {
  ["B"] = "Auction Type: Block Order Auction (B)",
  ["E"] = "Auction Type: Complex Exposure Auction (E)",
  ["F"] = "Auction Type: Simple Exposure Order (F)",
  ["O"] = "Auction Type: Opening Auction (O)",
  ["X"] = "Auction Type: Flex Auction (X)",
  ["P"] = "Auction Type: Pim Pixl Auction (P)",
  ["H"] = "Auction Type: Facilitation Auction (H)",
  ["S"] = "Auction Type: Solicitation Auction (S)",
  ["N"] = "Auction Type: None (N)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.labels[value] or "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Response Price: Best response price; 0 if not disclosed. BestResponsePrice of 0 is valid for
-- Exposure auctions if BestResponseSize is not 0

nasdaq_phlxoptions_otto_ouch_v3_0_0.best_response_price = {}

-- Size: Best Response Price
nasdaq_phlxoptions_otto_ouch_v3_0_0.best_response_price.size = 8

-- Parse: Best Response Price
nasdaq_phlxoptions_otto_ouch_v3_0_0.best_response_price.parse = TvbRange.int64

-- Display: Best Response Price
nasdaq_phlxoptions_otto_ouch_v3_0_0.best_response_price.display = function(value)
  return "Best Response Price: "..value
end

-- Translate: Best Response Price
nasdaq_phlxoptions_otto_ouch_v3_0_0.best_response_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Best Response Price
nasdaq_phlxoptions_otto_ouch_v3_0_0.best_response_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.best_response_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_otto_ouch_v3_0_0.best_response_price.parse(range)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.best_response_price.translate(raw)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.best_response_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.best_response_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Response Size: Aggregated quantity at Best response price; 0 if not disclosed

nasdaq_phlxoptions_otto_ouch_v3_0_0.best_response_size = {}

-- Size: Best Response Size
nasdaq_phlxoptions_otto_ouch_v3_0_0.best_response_size.size = 4

-- Parse: Best Response Size
nasdaq_phlxoptions_otto_ouch_v3_0_0.best_response_size.parse = TvbRange.uint

-- Display: Best Response Size
nasdaq_phlxoptions_otto_ouch_v3_0_0.best_response_size.display = function(value)
  return "Best Response Size: "..value
end

-- Dissect: Best Response Size
nasdaq_phlxoptions_otto_ouch_v3_0_0.best_response_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.best_response_size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.best_response_size.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.best_response_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.best_response_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancel Reason: See Cancel Reason

nasdaq_phlxoptions_otto_ouch_v3_0_0.cancel_reason = {}

-- Size: Cancel Reason
nasdaq_phlxoptions_otto_ouch_v3_0_0.cancel_reason.size = 1

-- Parse: Cancel Reason
nasdaq_phlxoptions_otto_ouch_v3_0_0.cancel_reason.parse = TvbRange.string

-- Display: Cancel Reason
nasdaq_phlxoptions_otto_ouch_v3_0_0.cancel_reason.labels = {
  ["U"] = "Cancel Reason: User Requested (U)",
  ["I"] = "Cancel Reason: Immediate Or Cancel (I)",
  ["S"] = "Cancel Reason: Supervisory (S)",
  ["D"] = "Cancel Reason: Regulatory Restriction (D)",
  ["Q"] = "Cancel Reason: Anti Internalize (Q)",
  ["B"] = "Cancel Reason: Alo Not Displayable (B)",
  ["A"] = "Cancel Reason: Unexecuted Auction Response (A)",
  ["K"] = "Cancel Reason: Kill Switch (K)",
  ["C"] = "Cancel Reason: Cancel On Disconnect (C)",
  ["O"] = "Cancel Reason: Open Delay Timer (O)",
  ["P"] = "Cancel Reason: Atr Limit (P)",
  ["Z"] = "Cancel Reason: Rejected Cancel Replace (Z)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.cancel_reason.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.cancel_reason.labels[value] or "Cancel Reason: Unknown("..value..")"
end

-- Dissect: Cancel Reason
nasdaq_phlxoptions_otto_ouch_v3_0_0.cancel_reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.cancel_reason.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.cancel_reason.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.cancel_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.cancel_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Capacity: See Order Capacity Field

nasdaq_phlxoptions_otto_ouch_v3_0_0.capacity = {}

-- Size: Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.capacity.size = 1

-- Parse: Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.capacity.parse = TvbRange.string

-- Display: Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.capacity.display = function(value)
  if value == "C" then
    return "Capacity: Customer (C)"
  end
  if value == "F" then
    return "Capacity: Firm (F)"
  end
  if value == "M" then
    return "Capacity: Market Maker (M)"
  end
  if value == "O" then
    return "Capacity: Other Exchange Registered Market Maker (O)"
  end
  if value == "P" then
    return "Capacity: Professional Customer (P)"
  end
  if value == "B" then
    return "Capacity: Broker Dealer (B)"
  end
  if value == "J" then
    return "Capacity: Joint Back Office (J)"
  end
  if value == "R" then
    return "Capacity: Retail (R)"
  end
  if value == " " then
    return "Capacity: Not Applicable (<whitespace>)"
  end

  return "Capacity: Unknown("..value..")"
end

-- Dissect: Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.capacity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.capacity.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.capacity.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cl Ord Id: See Client Order Id

nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id = {}

-- Size: Cl Ord Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.size = 16

-- Display: Cl Ord Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.display = function(value)
  return "Cl Ord Id: "..value
end

-- Dissect: Cl Ord Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.cl_ord_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cl Request Id: Client identifier of the request. It is echoed back with either Mass Cancel
-- Response or Reject

nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_request_id = {}

-- Size: Cl Request Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_request_id.size = 16

-- Display: Cl Request Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_request_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cl Request Id: No Value"
  end

  return "Cl Request Id: "..value
end

-- Dissect: Cl Request Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_request_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_request_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_request_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Cl Request Id: No Value"
  end

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.cl_request_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Clearing Account: Sub-account/MM Identifier at the registered exchange; all four characters will
-- be provided to OCC

nasdaq_phlxoptions_otto_ouch_v3_0_0.clearing_account = {}

-- Size: Clearing Account
nasdaq_phlxoptions_otto_ouch_v3_0_0.clearing_account.size = 4

-- Display: Clearing Account
nasdaq_phlxoptions_otto_ouch_v3_0_0.clearing_account.display = function(value)
  return "Clearing Account: "..value
end

-- Dissect: Clearing Account
nasdaq_phlxoptions_otto_ouch_v3_0_0.clearing_account.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.clearing_account.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.clearing_account.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.clearing_account, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Packet Type: Code identifying this packet type sent by the client

nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet_type = {}

-- Size: Client Packet Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet_type.size = 1

-- Parse: Client Packet Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["L"] = "Packet Type: Login Request Packet (L)",
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Packet Type: Logout Request Packet (O)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet_type.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet_type.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Only: N=Unrestricted, Y=Option is Closing Position Only. Only MM origin orders can have
-- open position in the series

nasdaq_phlxoptions_otto_ouch_v3_0_0.closing_only = {}

-- Size: Closing Only
nasdaq_phlxoptions_otto_ouch_v3_0_0.closing_only.size = 1

-- Parse: Closing Only
nasdaq_phlxoptions_otto_ouch_v3_0_0.closing_only.parse = TvbRange.string

-- Display: Closing Only
nasdaq_phlxoptions_otto_ouch_v3_0_0.closing_only.labels = {
  ["N"] = "Closing Only: Unrestricted (N)",
  ["Y"] = "Closing Only: Closing Position Only (Y)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.closing_only.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.closing_only.labels[value] or "Closing Only: Unknown("..value..")"
end

-- Dissect: Closing Only
nasdaq_phlxoptions_otto_ouch_v3_0_0.closing_only.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.closing_only.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.closing_only.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.closing_only.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.closing_only, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Type: N=Normal Hours, L=Late Hours, W=WCO Early Closing at 12:00 Noon, E=Extended Close
-- (extended trading hours edition)

nasdaq_phlxoptions_otto_ouch_v3_0_0.closing_type = {}

-- Size: Closing Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.closing_type.size = 1

-- Parse: Closing Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.closing_type.parse = TvbRange.string

-- Display: Closing Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.closing_type.labels = {
  ["N"] = "Closing Type: Normal Hours (N)",
  ["L"] = "Closing Type: Late Hours (L)",
  ["W"] = "Closing Type: Wco Early Closing (W)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.closing_type.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.closing_type.labels[value] or "Closing Type: Unknown("..value..")"
end

-- Dissect: Closing Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.closing_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.closing_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.closing_type.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.closing_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.closing_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cmta

nasdaq_phlxoptions_otto_ouch_v3_0_0.cmta = {}

-- Size: Cmta
nasdaq_phlxoptions_otto_ouch_v3_0_0.cmta.size = 4

-- Parse: Cmta
nasdaq_phlxoptions_otto_ouch_v3_0_0.cmta.parse = TvbRange.uint

-- Display: Cmta
nasdaq_phlxoptions_otto_ouch_v3_0_0.cmta.display = function(value)
  return "Cmta: "..value
end

-- Dissect: Cmta
nasdaq_phlxoptions_otto_ouch_v3_0_0.cmta.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.cmta.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.cmta.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.cmta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.cmta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Capacity: See Order Capacity Field

nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_capacity = {}

-- Size: Contra Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_capacity.size = 1

-- Parse: Contra Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_capacity.parse = TvbRange.string

-- Display: Contra Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_capacity.display = function(value)
  if value == "C" then
    return "Contra Capacity: Customer (C)"
  end
  if value == "F" then
    return "Contra Capacity: Firm (F)"
  end
  if value == "M" then
    return "Contra Capacity: Market Maker (M)"
  end
  if value == "O" then
    return "Contra Capacity: Other Exchange Registered Market Maker (O)"
  end
  if value == "P" then
    return "Contra Capacity: Professional Customer (P)"
  end
  if value == "B" then
    return "Contra Capacity: Broker Dealer (B)"
  end
  if value == "J" then
    return "Contra Capacity: Joint Back Office (J)"
  end
  if value == "R" then
    return "Contra Capacity: Retail (R)"
  end
  if value == " " then
    return "Contra Capacity: Not Applicable (<whitespace>)"
  end

  return "Contra Capacity: Unknown("..value..")"
end

-- Dissect: Contra Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_capacity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_capacity.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_capacity.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Cl Ord Id: See Client Order Id

nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cl_ord_id = {}

-- Size: Contra Cl Ord Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cl_ord_id.size = 16

-- Display: Contra Cl Ord Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cl_ord_id.display = function(value)
  return "Contra Cl Ord Id: "..value
end

-- Dissect: Contra Cl Ord Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cl_ord_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cl_ord_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_cl_ord_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Clearing Account: Sub-account/MM Identifier at the registered exchange; all four
-- characters will be provided to OCC

nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_clearing_account = {}

-- Size: Contra Clearing Account
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_clearing_account.size = 4

-- Display: Contra Clearing Account
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_clearing_account.display = function(value)
  return "Contra Clearing Account: "..value
end

-- Dissect: Contra Clearing Account
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_clearing_account.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_clearing_account.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_clearing_account.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_clearing_account, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Cmta: CMTA

nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cmta = {}

-- Size: Contra Cmta
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cmta.size = 4

-- Parse: Contra Cmta
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cmta.parse = TvbRange.uint

-- Display: Contra Cmta
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cmta.display = function(value)
  return "Contra Cmta: "..value
end

-- Dissect: Contra Cmta
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cmta.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cmta.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cmta.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cmta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_cmta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Cust Acct: Account on the customer system (pass-through)

nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cust_acct = {}

-- Size: Contra Cust Acct
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cust_acct.size = 10

-- Display: Contra Cust Acct
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cust_acct.display = function(value)
  return "Contra Cust Acct: "..value
end

-- Dissect: Contra Cust Acct
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cust_acct.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cust_acct.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cust_acct.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_cust_acct, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Occ Account: OCC # to use for clearing (give up)

nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_occ_account = {}

-- Size: Contra Occ Account
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_occ_account.size = 4

-- Parse: Contra Occ Account
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_occ_account.parse = TvbRange.uint

-- Display: Contra Occ Account
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_occ_account.display = function(value)
  return "Contra Occ Account: "..value
end

-- Dissect: Contra Occ Account
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_occ_account.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_occ_account.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_occ_account.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_occ_account.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_occ_account, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Order Id: Day-unique Order identifier assigned by exchange

nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_order_id = {}

-- Size: Contra Order Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_order_id.size = 8

-- Parse: Contra Order Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_order_id.parse = TvbRange.uint64

-- Display: Contra Order Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_order_id.display = function(value)
  return "Contra Order Id: "..value
end

-- Dissect: Contra Order Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_order_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_order_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_order_id.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Order Type: L=Limit, M=Market

nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_order_type = {}

-- Size: Contra Order Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_order_type.size = 1

-- Parse: Contra Order Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_order_type.parse = TvbRange.string

-- Display: Contra Order Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_order_type.labels = {
  ["L"] = "Contra Order Type: Limit (L)",
  ["M"] = "Contra Order Type: Market (M)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_order_type.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_order_type.labels[value] or "Contra Order Type: Unknown("..value..")"
end

-- Dissect: Contra Order Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_order_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_order_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_order_type.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_order_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_order_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Position Effect Mask: See Position Effect Mask Field

nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_position_effect_mask = {}

-- Size: Contra Position Effect Mask
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_position_effect_mask.size = 2

-- Parse: Contra Position Effect Mask
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_position_effect_mask.parse = TvbRange.uint

-- Display: Contra Position Effect Mask
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_position_effect_mask.display = function(value)
  return "Contra Position Effect Mask: "..value
end

-- Dissect: Contra Position Effect Mask
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_position_effect_mask.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_position_effect_mask.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_position_effect_mask.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_position_effect_mask.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_position_effect_mask, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Price: Limit price. Should be set to 0 if Order Type = M.

nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_price = {}

-- Size: Contra Price
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_price.size = 8

-- Parse: Contra Price
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_price.parse = TvbRange.int64

-- Display: Contra Price
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_price.display = function(value)
  return "Contra Price: "..value
end

-- Translate: Contra Price
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Contra Price
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_price.parse(range)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_price.translate(raw)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Quantity: Number of contracts

nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_quantity = {}

-- Size: Contra Quantity
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_quantity.size = 4

-- Parse: Contra Quantity
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_quantity.parse = TvbRange.uint

-- Display: Contra Quantity
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_quantity.display = function(value)
  return "Contra Quantity: "..value
end

-- Dissect: Contra Quantity
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_quantity.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_quantity.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Stock Capacity: P=Principal, A=Agency, R=Riskless Principal, space=Not Applicable

nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_capacity = {}

-- Size: Contra Stock Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_capacity.size = 1

-- Parse: Contra Stock Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_capacity.parse = TvbRange.string

-- Display: Contra Stock Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_capacity.display = function(value)
  if value == "P" then
    return "Contra Stock Capacity: Principal (P)"
  end
  if value == "A" then
    return "Contra Stock Capacity: Agency (A)"
  end
  if value == "R" then
    return "Contra Stock Capacity: Riskless Principal (R)"
  end
  if value == " " then
    return "Contra Stock Capacity: Not Applicable (<whitespace>)"
  end

  return "Contra Stock Capacity: Unknown("..value..")"
end

-- Dissect: Contra Stock Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_capacity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_capacity.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_capacity.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_stock_capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Stock Leg Mpid: Give-up for the stock leg

nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_leg_mpid = {}

-- Size: Contra Stock Leg Mpid
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_leg_mpid.size = 4

-- Display: Contra Stock Leg Mpid
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_leg_mpid.display = function(value)
  return "Contra Stock Leg Mpid: "..value
end

-- Dissect: Contra Stock Leg Mpid
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_leg_mpid.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_leg_mpid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_leg_mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_stock_leg_mpid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Stock Leg Short Sale: N=Not Applicable, H=Sell Short, E=Sell Short Exempt. If this is a
-- multi-leg order for a stock combo where stock leg is on the Sell side StockLegShortSale may be
-- set to H or E. In all other cases value N should be used.

nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_leg_short_sale = {}

-- Size: Contra Stock Leg Short Sale
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_leg_short_sale.size = 1

-- Parse: Contra Stock Leg Short Sale
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_leg_short_sale.parse = TvbRange.string

-- Display: Contra Stock Leg Short Sale
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_leg_short_sale.labels = {
  ["N"] = "Contra Stock Leg Short Sale: Not Applicable (N)",
  ["H"] = "Contra Stock Leg Short Sale: Sell Short (H)",
  ["E"] = "Contra Stock Leg Short Sale: Sell Short Exempt (E)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_leg_short_sale.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_leg_short_sale.labels[value] or "Contra Stock Leg Short Sale: Unknown("..value..")"
end

-- Dissect: Contra Stock Leg Short Sale
nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_leg_short_sale.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_leg_short_sale.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_leg_short_sale.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_leg_short_sale.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contra_stock_leg_short_sale, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contract Size: Underlying Deliverable size

nasdaq_phlxoptions_otto_ouch_v3_0_0.contract_size = {}

-- Size: Contract Size
nasdaq_phlxoptions_otto_ouch_v3_0_0.contract_size.size = 2

-- Parse: Contract Size
nasdaq_phlxoptions_otto_ouch_v3_0_0.contract_size.parse = TvbRange.uint

-- Display: Contract Size
nasdaq_phlxoptions_otto_ouch_v3_0_0.contract_size.display = function(value)
  return "Contract Size: "..value
end

-- Dissect: Contract Size
nasdaq_phlxoptions_otto_ouch_v3_0_0.contract_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.contract_size.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.contract_size.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.contract_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.contract_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Id: CrossId of the trade being modified

nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_id = {}

-- Size: Cross Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_id.size = 4

-- Parse: Cross Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_id.parse = TvbRange.uint

-- Display: Cross Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_id.display = function(value)
  return "Cross Id: "..value
end

-- Dissect: Cross Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_id.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.cross_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Type: A=Auction, Q=QCC, C=CCC

nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_type = {}

-- Size: Cross Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_type.size = 1

-- Parse: Cross Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_type.parse = TvbRange.string

-- Display: Cross Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_type.labels = {
  ["A"] = "Cross Type: Auction (A)",
  ["Q"] = "Cross Type: Qcc (Q)",
  ["C"] = "Cross Type: Ccc (C)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_type.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_type.labels[value] or "Cross Type: Unknown("..value..")"
end

-- Dissect: Cross Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_type.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.cross_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cust Acct: Account on the customer system (pass-through)

nasdaq_phlxoptions_otto_ouch_v3_0_0.cust_acct = {}

-- Size: Cust Acct
nasdaq_phlxoptions_otto_ouch_v3_0_0.cust_acct.size = 10

-- Display: Cust Acct
nasdaq_phlxoptions_otto_ouch_v3_0_0.cust_acct.display = function(value)
  return "Cust Acct: "..value
end

-- Dissect: Cust Acct
nasdaq_phlxoptions_otto_ouch_v3_0_0.cust_acct.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.cust_acct.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.cust_acct.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.cust_acct, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Debug Text: Free form human readable text

nasdaq_phlxoptions_otto_ouch_v3_0_0.debug_text = {}

-- Display: Debug Text
nasdaq_phlxoptions_otto_ouch_v3_0_0.debug_text.display = function(value)
  return "Debug Text: "..value
end

-- Dissect runtime sized field: Debug Text
nasdaq_phlxoptions_otto_ouch_v3_0_0.debug_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.debug_text.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.debug_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Disclosure Mask: See Disclosure Mask Field (bits 0-5: Firm, Clearing Account, CMTA Account, Side,
-- Price, Quantity; a set bit makes the attribute visible)

nasdaq_phlxoptions_otto_ouch_v3_0_0.disclosure_mask = {}

-- Size: Disclosure Mask
nasdaq_phlxoptions_otto_ouch_v3_0_0.disclosure_mask.size = 1

-- Parse: Disclosure Mask
nasdaq_phlxoptions_otto_ouch_v3_0_0.disclosure_mask.parse = TvbRange.uint

-- Display: Disclosure Mask
nasdaq_phlxoptions_otto_ouch_v3_0_0.disclosure_mask.display = function(value)
  return "Disclosure Mask: "..value
end

-- Dissect: Disclosure Mask
nasdaq_phlxoptions_otto_ouch_v3_0_0.disclosure_mask.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.disclosure_mask.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.disclosure_mask.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.disclosure_mask.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.disclosure_mask, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Display High Qty: If DisplayMethod = Random

nasdaq_phlxoptions_otto_ouch_v3_0_0.display_high_qty = {}

-- Size: Display High Qty
nasdaq_phlxoptions_otto_ouch_v3_0_0.display_high_qty.size = 2

-- Parse: Display High Qty
nasdaq_phlxoptions_otto_ouch_v3_0_0.display_high_qty.parse = TvbRange.uint

-- Display: Display High Qty
nasdaq_phlxoptions_otto_ouch_v3_0_0.display_high_qty.display = function(value)
  return "Display High Qty: "..value
end

-- Dissect: Display High Qty
nasdaq_phlxoptions_otto_ouch_v3_0_0.display_high_qty.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.display_high_qty.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.display_high_qty.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.display_high_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.display_high_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Display Low Qty: If DisplayMethod = Random

nasdaq_phlxoptions_otto_ouch_v3_0_0.display_low_qty = {}

-- Size: Display Low Qty
nasdaq_phlxoptions_otto_ouch_v3_0_0.display_low_qty.size = 2

-- Parse: Display Low Qty
nasdaq_phlxoptions_otto_ouch_v3_0_0.display_low_qty.parse = TvbRange.uint

-- Display: Display Low Qty
nasdaq_phlxoptions_otto_ouch_v3_0_0.display_low_qty.display = function(value)
  return "Display Low Qty: "..value
end

-- Dissect: Display Low Qty
nasdaq_phlxoptions_otto_ouch_v3_0_0.display_low_qty.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.display_low_qty.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.display_low_qty.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.display_low_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.display_low_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Display Method: I=Initial, R=Random, N=None

nasdaq_phlxoptions_otto_ouch_v3_0_0.display_method = {}

-- Size: Display Method
nasdaq_phlxoptions_otto_ouch_v3_0_0.display_method.size = 1

-- Parse: Display Method
nasdaq_phlxoptions_otto_ouch_v3_0_0.display_method.parse = TvbRange.string

-- Display: Display Method
nasdaq_phlxoptions_otto_ouch_v3_0_0.display_method.labels = {
  ["I"] = "Display Method: Initial (I)",
  ["R"] = "Display Method: Random (R)",
  ["N"] = "Display Method: None (N)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.display_method.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.display_method.labels[value] or "Display Method: Unknown("..value..")"
end

-- Dissect: Display Method
nasdaq_phlxoptions_otto_ouch_v3_0_0.display_method.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.display_method.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.display_method.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.display_method.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.display_method, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Display Qty: Initial Display Quantity

nasdaq_phlxoptions_otto_ouch_v3_0_0.display_qty = {}

-- Size: Display Qty
nasdaq_phlxoptions_otto_ouch_v3_0_0.display_qty.size = 2

-- Parse: Display Qty
nasdaq_phlxoptions_otto_ouch_v3_0_0.display_qty.parse = TvbRange.uint

-- Display: Display Qty
nasdaq_phlxoptions_otto_ouch_v3_0_0.display_qty.display = function(value)
  return "Display Qty: "..value
end

-- Dissect: Display Qty
nasdaq_phlxoptions_otto_ouch_v3_0_0.display_qty.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.display_qty.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.display_qty.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.display_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.display_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Display When: I=Immediate, E=Exhaust, N=N/A

nasdaq_phlxoptions_otto_ouch_v3_0_0.display_when = {}

-- Size: Display When
nasdaq_phlxoptions_otto_ouch_v3_0_0.display_when.size = 1

-- Parse: Display When
nasdaq_phlxoptions_otto_ouch_v3_0_0.display_when.parse = TvbRange.string

-- Display: Display When
nasdaq_phlxoptions_otto_ouch_v3_0_0.display_when.labels = {
  ["I"] = "Display When: Immediate (I)",
  ["E"] = "Display When: Exhaust (E)",
  ["N"] = "Display When: Not Applicable (N)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.display_when.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.display_when.labels[value] or "Display When: Unknown("..value..")"
end

-- Dissect: Display When
nasdaq_phlxoptions_otto_ouch_v3_0_0.display_when.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.display_when.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.display_when.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.display_when.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.display_when, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Effective Time: Agreed upon time for the stopped price. UTC time in milliseconds.

nasdaq_phlxoptions_otto_ouch_v3_0_0.effective_time = {}

-- Size: Effective Time
nasdaq_phlxoptions_otto_ouch_v3_0_0.effective_time.size = 8

-- Parse: Effective Time
nasdaq_phlxoptions_otto_ouch_v3_0_0.effective_time.parse = TvbRange.uint64

-- Display: Effective Time
nasdaq_phlxoptions_otto_ouch_v3_0_0.effective_time.display = function(value)
  return "Effective Time: "..value
end

-- Dissect: Effective Time
nasdaq_phlxoptions_otto_ouch_v3_0_0.effective_time.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.effective_time.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.effective_time.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.effective_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.effective_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: See System Event Codes

nasdaq_phlxoptions_otto_ouch_v3_0_0.event_code = {}

-- Size: Event Code
nasdaq_phlxoptions_otto_ouch_v3_0_0.event_code.size = 1

-- Parse: Event Code
nasdaq_phlxoptions_otto_ouch_v3_0_0.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_phlxoptions_otto_ouch_v3_0_0.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Opening Process (Q)",
  ["W"] = "Event Code: End Of Wco Early Closing (W)",
  ["N"] = "Event Code: End Of Normal Hours Processing (N)",
  ["L"] = "Event Code: End Of Late Hours Processing (L)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Messages (C)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.event_code.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_phlxoptions_otto_ouch_v3_0_0.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.event_code.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Source: A=Matching Engine, M=Manual Trade Entry, U=Trade Modification (user), C=Trade
-- Modification (contra-side user), E=Trade Modification (exchange), B=Trade Bust (exchange)

nasdaq_phlxoptions_otto_ouch_v3_0_0.event_source = {}

-- Size: Event Source
nasdaq_phlxoptions_otto_ouch_v3_0_0.event_source.size = 1

-- Parse: Event Source
nasdaq_phlxoptions_otto_ouch_v3_0_0.event_source.parse = TvbRange.string

-- Display: Event Source
nasdaq_phlxoptions_otto_ouch_v3_0_0.event_source.labels = {
  ["A"] = "Event Source: Matching Engine (A)",
  ["M"] = "Event Source: Manual Trade Entry (M)",
  ["U"] = "Event Source: Trade Modification User (U)",
  ["C"] = "Event Source: Trade Modification Contra Side User (C)",
  ["E"] = "Event Source: Trade Modification Exchange (E)",
  ["B"] = "Event Source: Trade Bust Exchange (B)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.event_source.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.event_source.labels[value] or "Event Source: Unknown("..value..")"
end

-- Dissect: Event Source
nasdaq_phlxoptions_otto_ouch_v3_0_0.event_source.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.event_source.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.event_source.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.event_source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.event_source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Flag: 0=None, 1=AON

nasdaq_phlxoptions_otto_ouch_v3_0_0.exec_flag = {}

-- Size: Exec Flag
nasdaq_phlxoptions_otto_ouch_v3_0_0.exec_flag.size = 1

-- Parse: Exec Flag
nasdaq_phlxoptions_otto_ouch_v3_0_0.exec_flag.parse = TvbRange.string

-- Display: Exec Flag
nasdaq_phlxoptions_otto_ouch_v3_0_0.exec_flag.labels = {
  ["0"] = "Exec Flag: None (0)",
  ["1"] = "Exec Flag: Aon (1)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.exec_flag.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.exec_flag.labels[value] or "Exec Flag: Unknown("..value..")"
end

-- Dissect: Exec Flag
nasdaq_phlxoptions_otto_ouch_v3_0_0.exec_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.exec_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.exec_flag.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.exec_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.exec_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expir Day: Expiration Day (1-31)

nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_day = {}

-- Size: Expir Day
nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_day.size = 1

-- Parse: Expir Day
nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_day.parse = TvbRange.uint

-- Display: Expir Day
nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_day.display = function(value)
  return "Expir Day: "..value
end

-- Dissect: Expir Day
nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_day.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_day.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_day.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_day.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.expir_day, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expir Mon: Expiration Month (1-12)

nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_mon = {}

-- Size: Expir Mon
nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_mon.size = 1

-- Parse: Expir Mon
nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_mon.parse = TvbRange.uint

-- Display: Expir Mon
nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_mon.display = function(value)
  return "Expir Mon: "..value
end

-- Dissect: Expir Mon
nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_mon.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_mon.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_mon.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_mon.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.expir_mon, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expir Year: Expiration Year (less 2000)

nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_year = {}

-- Size: Expir Year
nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_year.size = 1

-- Parse: Expir Year
nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_year.parse = TvbRange.uint

-- Display: Expir Year
nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_year.display = function(value)
  return "Expir Year: "..value
end

-- Dissect: Expir Year
nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_year.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_year.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_year.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.expir_year, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Firm Id: Firm ID (e.g. ABCD, 123A)

nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id = {}

-- Size: Firm Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.size = 4

-- Display: Firm Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Firm Id: No Value"
  end

  return "Firm Id: "..value
end

-- Dissect: Firm Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Firm Id: No Value"
  end

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.firm_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Id: Instrument ID, as specified by Option Directory notifications

nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id = {}

-- Size: Instrument Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.size = 4

-- Parse: Instrument Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.parse = TvbRange.uint

-- Display: Instrument Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.display = function(value)
  return "Instrument Id: "..value
end

-- Dissect: Instrument Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Type: A=All, O=Simple Instrument, C=Standard Combination, S=Stock Combination

nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_type = {}

-- Size: Instrument Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_type.size = 1

-- Parse: Instrument Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_type.parse = TvbRange.string

-- Display: Instrument Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_type.labels = {
  ["A"] = "Instrument Type: All (A)",
  ["O"] = "Instrument Type: Simple Instrument (O)",
  ["C"] = "Instrument Type: Standard Combination (C)",
  ["S"] = "Instrument Type: Stock Combination (S)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_type.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_type.labels[value] or "Instrument Type: Unknown("..value..")"
end

-- Dissect: Instrument Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_type.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.instrument_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Iso: N=Not ISO, I=ISO

nasdaq_phlxoptions_otto_ouch_v3_0_0.iso = {}

-- Size: Iso
nasdaq_phlxoptions_otto_ouch_v3_0_0.iso.size = 1

-- Parse: Iso
nasdaq_phlxoptions_otto_ouch_v3_0_0.iso.parse = TvbRange.string

-- Display: Iso
nasdaq_phlxoptions_otto_ouch_v3_0_0.iso.labels = {
  ["N"] = "Iso: Not Iso (N)",
  ["I"] = "Iso: Iso (I)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.iso.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.iso.labels[value] or "Iso: Unknown("..value..")"
end

-- Dissect: Iso
nasdaq_phlxoptions_otto_ouch_v3_0_0.iso.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.iso.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.iso.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.iso.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.iso, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Kill Action: A=Block Entry of new requests and delete all open orders

nasdaq_phlxoptions_otto_ouch_v3_0_0.kill_action = {}

-- Size: Kill Action
nasdaq_phlxoptions_otto_ouch_v3_0_0.kill_action.size = 1

-- Parse: Kill Action
nasdaq_phlxoptions_otto_ouch_v3_0_0.kill_action.parse = TvbRange.string

-- Display: Kill Action
nasdaq_phlxoptions_otto_ouch_v3_0_0.kill_action.labels = {
  ["A"] = "Kill Action: Block And Delete (A)",
  ["R"] = "Kill Action: Block Removed (R)",
  ["B"] = "Kill Action: Block (B)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.kill_action.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.kill_action.labels[value] or "Kill Action: Unknown("..value..")"
end

-- Dissect: Kill Action
nasdaq_phlxoptions_otto_ouch_v3_0_0.kill_action.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.kill_action.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.kill_action.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.kill_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.kill_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Id: 0-based LegId within complex instrument identified by the InstrumentId field. Only
-- meaningful for OrdExecType C or D.

nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_id = {}

-- Size: Leg Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_id.size = 1

-- Parse: Leg Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_id.parse = TvbRange.uint

-- Display: Leg Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_id.display = function(value)
  return "Leg Id: "..value
end

-- Dissect: Leg Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_id.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.leg_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Instrument Id: Leg Instrument ID. Only populated for OrdExecType=C. Zero otherwise.

nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_instrument_id = {}

-- Size: Leg Instrument Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_instrument_id.size = 4

-- Parse: Leg Instrument Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_instrument_id.parse = TvbRange.uint

-- Display: Leg Instrument Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_instrument_id.display = function(value)
  return "Leg Instrument Id: "..value
end

-- Dissect: Leg Instrument Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_instrument_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_instrument_id.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.leg_instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Prices: Price of the individual leg

nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_prices = {}

-- Size: Leg Prices
nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_prices.size = 8

-- Parse: Leg Prices
nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_prices.parse = TvbRange.int64

-- Display: Leg Prices
nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_prices.display = function(value)
  return "Leg Prices: "..value
end

-- Translate: Leg Prices
nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_prices.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Leg Prices
nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_prices.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_prices.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_prices.parse(range)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_prices.translate(raw)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_prices.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.leg_prices, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio: 1 <= n <= 9,999

nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_ratio = {}

-- Size: Leg Ratio
nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_ratio.size = 2

-- Parse: Leg Ratio
nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_ratio.parse = TvbRange.uint

-- Display: Leg Ratio
nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_ratio.display = function(value)
  return "Leg Ratio: "..value
end

-- Dissect: Leg Ratio
nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_ratio.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_ratio.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_ratio.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.leg_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Side: B=Buy, S=Sell

nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_side = {}

-- Size: Leg Side
nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_side.size = 1

-- Parse: Leg Side
nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_side.parse = TvbRange.string

-- Display: Leg Side
nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_side.labels = {
  ["B"] = "Leg Side: Buy (B)",
  ["S"] = "Leg Side: Sell (S)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_side.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_side.labels[value] or "Leg Side: Unknown("..value..")"
end

-- Dissect: Leg Side
nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_side.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_side.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.leg_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Type: O=Option, S=Stock

nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_type = {}

-- Size: Leg Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_type.size = 1

-- Parse: Leg Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_type.parse = TvbRange.string

-- Display: Leg Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_type.labels = {
  ["O"] = "Leg Type: Option (O)",
  ["S"] = "Leg Type: Stock (S)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_type.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_type.labels[value] or "Leg Type: Unknown("..value..")"
end

-- Dissect: Leg Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_type.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.leg_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquidity Ind: See Liquidity (Maker/Taker) Field Codes

nasdaq_phlxoptions_otto_ouch_v3_0_0.liquidity_ind = {}

-- Size: Liquidity Ind
nasdaq_phlxoptions_otto_ouch_v3_0_0.liquidity_ind.size = 1

-- Parse: Liquidity Ind
nasdaq_phlxoptions_otto_ouch_v3_0_0.liquidity_ind.parse = TvbRange.uint

-- Display: Liquidity Ind
nasdaq_phlxoptions_otto_ouch_v3_0_0.liquidity_ind.labels = {
  [0] = "Liquidity Ind: None (0)",
  [1] = "Liquidity Ind: Maker (1)",
  [2] = "Liquidity Ind: Taker (2)",
  [4] = "Liquidity Ind: Response (4)",
  [5] = "Liquidity Ind: Hidden (5)",
  [6] = "Liquidity Ind: Opening Rotation (6)",
  [7] = "Liquidity Ind: Cross (7)",
  [8] = "Liquidity Ind: Flashed Order (8)",
  [9] = "Liquidity Ind: Flash Response (9)",
  [10] = "Liquidity Ind: Routed Out (10)",
  [11] = "Liquidity Ind: Trade Report (11)",
  [12] = "Liquidity Ind: Combo Maker Against Combo (12)",
  [13] = "Liquidity Ind: Combo Taker Against Combo (13)",
  [14] = "Liquidity Ind: Combo Response Against Combo (14)",
  [15] = "Liquidity Ind: Combo Hidden Against Combo (15)",
  [16] = "Liquidity Ind: Combo Opening Rotation (16)",
  [17] = "Liquidity Ind: Combo Cross (17)",
  [18] = "Liquidity Ind: Combo Taker Against Regular (18)",
  [19] = "Liquidity Ind: Regular Maker Against Combo (19)",
  [20] = "Liquidity Ind: Combo Taker Against Io (20)",
  [21] = "Liquidity Ind: Regular Incl Pim Taker Against Io (21)",
  [22] = "Liquidity Ind: Io Maker Against Combo (22)",
  [23] = "Liquidity Ind: Io Maker Against Regular (23)",
  [24] = "Liquidity Ind: Regular Maker Against Io Participant (24)",
  [25] = "Liquidity Ind: Io Participant Taker Against Regular (25)",
  [26] = "Liquidity Ind: Broken Price Improvement (26)",
  [27] = "Liquidity Ind: Broken Facilitation (27)",
  [28] = "Liquidity Ind: Broken Solicitation (28)",
  [29] = "Liquidity Ind: Combo Broken Price Improvement (29)",
  [30] = "Liquidity Ind: Combo Broken Facilitation (30)",
  [31] = "Liquidity Ind: Combo Broken Solicitation (31)",
  [32] = "Liquidity Ind: Block (32)",
  [33] = "Liquidity Ind: Block Response (33)",
  [34] = "Liquidity Ind: Directed Response (34)",
  [35] = "Liquidity Ind: Facilitation (35)",
  [36] = "Liquidity Ind: Facilitation Response (36)",
  [37] = "Liquidity Ind: Price Improvement (37)",
  [38] = "Liquidity Ind: Price Improvement Response (38)",
  [39] = "Liquidity Ind: Solicitation (39)",
  [40] = "Liquidity Ind: Solicitation Response (40)",
  [41] = "Liquidity Ind: Qualified Contingent Cross (41)",
  [42] = "Liquidity Ind: Customer To Customer (42)",
  [43] = "Liquidity Ind: Combo Facilitation (43)",
  [44] = "Liquidity Ind: Combo Facilitation Response (44)",
  [45] = "Liquidity Ind: Combo Price Improvement (45)",
  [46] = "Liquidity Ind: Combo Price Improvement Response (46)",
  [47] = "Liquidity Ind: Combo Solicitation (47)",
  [48] = "Liquidity Ind: Combo Solicitation Response (48)",
  [49] = "Liquidity Ind: Combo Qualified Contingent Cross (49)",
  [50] = "Liquidity Ind: Combo Customer To Customer (50)",
  [51] = "Liquidity Ind: Sweep Routed Out (51)",
  [52] = "Liquidity Ind: Sweep Trade Report (52)",
  [53] = "Liquidity Ind: Combo Taker Against Regular Thru Nbbo (53)",
  [54] = "Liquidity Ind: Combo Taker Against Io Thru Nbbo (54)",
  [55] = "Liquidity Ind: Simple Exposure Order Initiator Upon Receipt (55)",
  [56] = "Liquidity Ind: Simple Exposure Order Initiator (56)",
  [57] = "Liquidity Ind: Simple Exposure Order Responder (57)",
  [58] = "Liquidity Ind: Flex Auction (58)",
  [59] = "Liquidity Ind: Flex Auction Responder (59)",
  [60] = "Liquidity Ind: Flex Price Improvement (60)",
  [61] = "Liquidity Ind: Flex Price Improvement Responder (61)",
  [62] = "Liquidity Ind: Flex Broken Price Improvement (62)",
  [63] = "Liquidity Ind: Flex Solicitation (63)",
  [64] = "Liquidity Ind: Flex Solicitation Responder (64)",
  [65] = "Liquidity Ind: Flex Broken Solicitation (65)",
  [66] = "Liquidity Ind: Combo Flex Auction (66)",
  [67] = "Liquidity Ind: Combo Flex Auction Responder (67)",
  [68] = "Liquidity Ind: Combo Flex Price Improvement (68)",
  [69] = "Liquidity Ind: Combo Flex Price Improvement Responder (69)",
  [70] = "Liquidity Ind: Combo Flex Broken Price Improvement (70)",
  [71] = "Liquidity Ind: Combo Flex Solicitation (71)",
  [72] = "Liquidity Ind: Combo Flex Solicitation Responder (72)",
  [73] = "Liquidity Ind: Combo Flex Broken Solicitation (73)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.liquidity_ind.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.liquidity_ind.labels[value] or "Liquidity Ind: Unknown("..value..")"
end

-- Dissect: Liquidity Ind
nasdaq_phlxoptions_otto_ouch_v3_0_0.liquidity_ind.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.liquidity_ind.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.liquidity_ind.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.liquidity_ind.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.liquidity_ind, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Id: MatchId of the trade to be modified

nasdaq_phlxoptions_otto_ouch_v3_0_0.match_id = {}

-- Size: Match Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.match_id.size = 4

-- Parse: Match Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.match_id.parse = TvbRange.uint

-- Display: Match Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.match_id.display = function(value)
  return "Match Id: "..value
end

-- Dissect: Match Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.match_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.match_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.match_id.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.match_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Qty: 0 or Quantity

nasdaq_phlxoptions_otto_ouch_v3_0_0.min_qty = {}

-- Size: Min Qty
nasdaq_phlxoptions_otto_ouch_v3_0_0.min_qty.size = 4

-- Parse: Min Qty
nasdaq_phlxoptions_otto_ouch_v3_0_0.min_qty.parse = TvbRange.uint

-- Display: Min Qty
nasdaq_phlxoptions_otto_ouch_v3_0_0.min_qty.display = function(value)
  return "Min Qty: "..value
end

-- Dissect: Min Qty
nasdaq_phlxoptions_otto_ouch_v3_0_0.min_qty.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.min_qty.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.min_qty.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.min_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.min_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpv: E=Penny Everywhere, S=Scaled, P=Penny Pilot

nasdaq_phlxoptions_otto_ouch_v3_0_0.mpv = {}

-- Size: Mpv
nasdaq_phlxoptions_otto_ouch_v3_0_0.mpv.size = 1

-- Parse: Mpv
nasdaq_phlxoptions_otto_ouch_v3_0_0.mpv.parse = TvbRange.string

-- Display: Mpv
nasdaq_phlxoptions_otto_ouch_v3_0_0.mpv.labels = {
  ["E"] = "Mpv: Penny Everywhere (E)",
  ["S"] = "Mpv: Scaled (S)",
  ["P"] = "Mpv: Penny Pilot (P)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.mpv.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.mpv.labels[value] or "Mpv: Unknown("..value..")"
end

-- Dissect: Mpv
nasdaq_phlxoptions_otto_ouch_v3_0_0.mpv.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.mpv.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.mpv.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.mpv.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.mpv, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num Canceled: Number of orders canceled

nasdaq_phlxoptions_otto_ouch_v3_0_0.num_canceled = {}

-- Size: Num Canceled
nasdaq_phlxoptions_otto_ouch_v3_0_0.num_canceled.size = 4

-- Parse: Num Canceled
nasdaq_phlxoptions_otto_ouch_v3_0_0.num_canceled.parse = TvbRange.uint

-- Display: Num Canceled
nasdaq_phlxoptions_otto_ouch_v3_0_0.num_canceled.display = function(value)
  return "Num Canceled: "..value
end

-- Dissect: Num Canceled
nasdaq_phlxoptions_otto_ouch_v3_0_0.num_canceled.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.num_canceled.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.num_canceled.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.num_canceled.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.num_canceled, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num Legs: Number of legs (2-10)

nasdaq_phlxoptions_otto_ouch_v3_0_0.num_legs = {}

-- Size: Num Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.num_legs.size = 1

-- Parse: Num Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.num_legs.parse = TvbRange.uint

-- Display: Num Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.num_legs.display = function(value)
  return "Num Legs: "..value
end

-- Dissect: Num Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.num_legs.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.num_legs.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.num_legs.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.num_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.num_legs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num Pending: Number of orders where cancelation is pending due to paused instrument state

nasdaq_phlxoptions_otto_ouch_v3_0_0.num_pending = {}

-- Size: Num Pending
nasdaq_phlxoptions_otto_ouch_v3_0_0.num_pending.size = 4

-- Parse: Num Pending
nasdaq_phlxoptions_otto_ouch_v3_0_0.num_pending.parse = TvbRange.uint

-- Display: Num Pending
nasdaq_phlxoptions_otto_ouch_v3_0_0.num_pending.display = function(value)
  return "Num Pending: "..value
end

-- Dissect: Num Pending
nasdaq_phlxoptions_otto_ouch_v3_0_0.num_pending.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.num_pending.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.num_pending.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.num_pending.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.num_pending, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num Splits: Number of parties this trade is being split into (1 <= n <= 10)

nasdaq_phlxoptions_otto_ouch_v3_0_0.num_splits = {}

-- Size: Num Splits
nasdaq_phlxoptions_otto_ouch_v3_0_0.num_splits.size = 2

-- Parse: Num Splits
nasdaq_phlxoptions_otto_ouch_v3_0_0.num_splits.parse = TvbRange.uint

-- Display: Num Splits
nasdaq_phlxoptions_otto_ouch_v3_0_0.num_splits.display = function(value)
  return "Num Splits: "..value
end

-- Dissect: Num Splits
nasdaq_phlxoptions_otto_ouch_v3_0_0.num_splits.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.num_splits.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.num_splits.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.num_splits.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.num_splits, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Flex Dac Legs: To be used in future to support Delta-Adjusted at Close functionality on
-- Flex.

nasdaq_phlxoptions_otto_ouch_v3_0_0.number_of_flex_dac_legs = {}

-- Size: Number Of Flex Dac Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.number_of_flex_dac_legs.size = 1

-- Parse: Number Of Flex Dac Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.number_of_flex_dac_legs.parse = TvbRange.uint

-- Display: Number Of Flex Dac Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.number_of_flex_dac_legs.display = function(value)
  return "Number Of Flex Dac Legs: "..value
end

-- Dissect: Number Of Flex Dac Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.number_of_flex_dac_legs.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.number_of_flex_dac_legs.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.number_of_flex_dac_legs.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.number_of_flex_dac_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.number_of_flex_dac_legs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Flex Legs: To be used for notifying Leg Deltas on Delta-Adjusted At Close feature as
-- well as Leg Prices on Flex instruments. It will be 0 for non-Flex instruments.

nasdaq_phlxoptions_otto_ouch_v3_0_0.number_of_flex_legs = {}

-- Size: Number Of Flex Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.number_of_flex_legs.size = 1

-- Parse: Number Of Flex Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.number_of_flex_legs.parse = TvbRange.uint

-- Display: Number Of Flex Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.number_of_flex_legs.display = function(value)
  return "Number Of Flex Legs: "..value
end

-- Dissect: Number Of Flex Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.number_of_flex_legs.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.number_of_flex_legs.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.number_of_flex_legs.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.number_of_flex_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.number_of_flex_legs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Occ Account: OCC # to use for clearing (give up)

nasdaq_phlxoptions_otto_ouch_v3_0_0.occ_account = {}

-- Size: Occ Account
nasdaq_phlxoptions_otto_ouch_v3_0_0.occ_account.size = 4

-- Parse: Occ Account
nasdaq_phlxoptions_otto_ouch_v3_0_0.occ_account.parse = TvbRange.uint

-- Display: Occ Account
nasdaq_phlxoptions_otto_ouch_v3_0_0.occ_account.display = function(value)
  return "Occ Account: "..value
end

-- Dissect: Occ Account
nasdaq_phlxoptions_otto_ouch_v3_0_0.occ_account.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.occ_account.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.occ_account.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.occ_account.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.occ_account, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Close: O=Open, C=Closed, space=Carry Forward

nasdaq_phlxoptions_otto_ouch_v3_0_0.open_close = {}

-- Size: Open Close
nasdaq_phlxoptions_otto_ouch_v3_0_0.open_close.size = 1

-- Parse: Open Close
nasdaq_phlxoptions_otto_ouch_v3_0_0.open_close.parse = TvbRange.string

-- Display: Open Close
nasdaq_phlxoptions_otto_ouch_v3_0_0.open_close.display = function(value)
  if value == "O" then
    return "Open Close: Open (O)"
  end
  if value == "C" then
    return "Open Close: Closed (C)"
  end
  if value == " " then
    return "Open Close: Carry Forward (<whitespace>)"
  end

  return "Open Close: Unknown("..value..")"
end

-- Dissect: Open Close
nasdaq_phlxoptions_otto_ouch_v3_0_0.open_close.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.open_close.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.open_close.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.open_close.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.open_close, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Type: C=Call, P=Put

nasdaq_phlxoptions_otto_ouch_v3_0_0.option_type = {}

-- Size: Option Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.option_type.size = 1

-- Parse: Option Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.option_type.parse = TvbRange.string

-- Display: Option Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.option_type.labels = {
  ["C"] = "Option Type: Call (C)",
  ["P"] = "Option Type: Put (P)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.option_type.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.option_type.labels[value] or "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.option_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.option_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.option_type.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.option_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.option_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ord Exec Type: Type of the execution being reported: A=Execution of an order for a simple
-- instrument (option), B=Execution of an order for a complex instrument, C=Execution of an option
-- leg of a complex order, D=Execution of a stock leg of a complex order

nasdaq_phlxoptions_otto_ouch_v3_0_0.ord_exec_type = {}

-- Size: Ord Exec Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.ord_exec_type.size = 1

-- Parse: Ord Exec Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.ord_exec_type.parse = TvbRange.string

-- Display: Ord Exec Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.ord_exec_type.labels = {
  ["A"] = "Ord Exec Type: Simple Instrument (A)",
  ["B"] = "Ord Exec Type: Complex Instrument (B)",
  ["C"] = "Ord Exec Type: Complex Option Leg (C)",
  ["D"] = "Ord Exec Type: Complex Stock Leg (D)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.ord_exec_type.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.ord_exec_type.labels[value] or "Ord Exec Type: Unknown("..value..")"
end

-- Dissect: Ord Exec Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.ord_exec_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.ord_exec_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.ord_exec_type.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.ord_exec_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.ord_exec_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Capacity: See Order Capacity Field

nasdaq_phlxoptions_otto_ouch_v3_0_0.order_capacity = {}

-- Size: Order Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_capacity.size = 1

-- Parse: Order Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_capacity.parse = TvbRange.string

-- Display: Order Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_capacity.display = function(value)
  if value == "C" then
    return "Order Capacity: Customer (C)"
  end
  if value == "F" then
    return "Order Capacity: Firm (F)"
  end
  if value == "M" then
    return "Order Capacity: Market Maker (M)"
  end
  if value == "O" then
    return "Order Capacity: Other Exchange Registered Market Maker (O)"
  end
  if value == "P" then
    return "Order Capacity: Professional Customer (P)"
  end
  if value == "B" then
    return "Order Capacity: Broker Dealer (B)"
  end
  if value == "J" then
    return "Order Capacity: Joint Back Office (J)"
  end
  if value == "R" then
    return "Order Capacity: Retail (R)"
  end
  if value == " " then
    return "Order Capacity: Not Applicable (<whitespace>)"
  end

  return "Order Capacity: Unknown("..value..")"
end

-- Dissect: Order Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_capacity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_capacity.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_capacity.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.order_capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Day-unique Order identifier assigned by exchange

nasdaq_phlxoptions_otto_ouch_v3_0_0.order_id = {}

-- Size: Order Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_id.size = 8

-- Parse: Order Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_id.parse = TvbRange.uint64

-- Display: Order Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_id.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Type: L=Limit, M=Market

nasdaq_phlxoptions_otto_ouch_v3_0_0.order_type = {}

-- Size: Order Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_type.size = 1

-- Parse: Order Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_type.parse = TvbRange.string

-- Display: Order Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_type.labels = {
  ["L"] = "Order Type: Limit (L)",
  ["M"] = "Order Type: Market (M)",
  ["N"] = "Order Type: Not Disclosed (N)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.order_type.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.order_type.labels[value] or "Order Type: Unknown("..value..")"
end

-- Dissect: Order Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_type.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.order_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orig Cl Ord Id: Client Order Identifier of the order to be replaced. If no open order with such
-- identifier is found, request is rejected.

nasdaq_phlxoptions_otto_ouch_v3_0_0.orig_cl_ord_id = {}

-- Size: Orig Cl Ord Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.orig_cl_ord_id.size = 16

-- Display: Orig Cl Ord Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.orig_cl_ord_id.display = function(value)
  return "Orig Cl Ord Id: "..value
end

-- Dissect: Orig Cl Ord Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.orig_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.orig_cl_ord_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.orig_cl_ord_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.orig_cl_ord_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orig Order Id: Exchange ID of the replaced order

nasdaq_phlxoptions_otto_ouch_v3_0_0.orig_order_id = {}

-- Size: Orig Order Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.orig_order_id.size = 8

-- Parse: Orig Order Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.orig_order_id.parse = TvbRange.uint64

-- Display: Orig Order Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.orig_order_id.display = function(value)
  return "Orig Order Id: "..value
end

-- Dissect: Orig Order Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.orig_order_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.orig_order_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.orig_order_id.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.orig_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.orig_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of data message not including this field

nasdaq_phlxoptions_otto_ouch_v3_0_0.packet_length = {}

-- Size: Packet Length
nasdaq_phlxoptions_otto_ouch_v3_0_0.packet_length.size = 2

-- Parse: Packet Length
nasdaq_phlxoptions_otto_ouch_v3_0_0.packet_length.parse = TvbRange.uint

-- Display: Packet Length
nasdaq_phlxoptions_otto_ouch_v3_0_0.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
nasdaq_phlxoptions_otto_ouch_v3_0_0.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.packet_length.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.packet_length.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Login password

nasdaq_phlxoptions_otto_ouch_v3_0_0.password = {}

-- Size: Password
nasdaq_phlxoptions_otto_ouch_v3_0_0.password.size = 10

-- Display: Password
nasdaq_phlxoptions_otto_ouch_v3_0_0.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
nasdaq_phlxoptions_otto_ouch_v3_0_0.password.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pending Msg Type: Type of the message placed in pending state

nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_msg_type = {}

-- Size: Pending Msg Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_msg_type.size = 1

-- Parse: Pending Msg Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_msg_type.parse = TvbRange.string

-- Display: Pending Msg Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_msg_type.display = function(value)
  return "Pending Msg Type: "..value
end

-- Dissect: Pending Msg Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_msg_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_msg_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_msg_type.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_msg_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.pending_msg_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pending Reason: A=Request In Progress

nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_reason = {}

-- Size: Pending Reason
nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_reason.size = 1

-- Parse: Pending Reason
nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_reason.parse = TvbRange.string

-- Display: Pending Reason
nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_reason.labels = {
  ["A"] = "Pending Reason: Request In Progress (A)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_reason.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_reason.labels[value] or "Pending Reason: Unknown("..value..")"
end

-- Dissect: Pending Reason
nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_reason.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_reason.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.pending_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Position Effect Mask: See Position Effect Mask Field (bit n = leg n; set bit = Open, cleared bit
-- = Close)

nasdaq_phlxoptions_otto_ouch_v3_0_0.position_effect_mask = {}

-- Size: Position Effect Mask
nasdaq_phlxoptions_otto_ouch_v3_0_0.position_effect_mask.size = 2

-- Parse: Position Effect Mask
nasdaq_phlxoptions_otto_ouch_v3_0_0.position_effect_mask.parse = TvbRange.uint

-- Display: Position Effect Mask
nasdaq_phlxoptions_otto_ouch_v3_0_0.position_effect_mask.display = function(value)
  return "Position Effect Mask: "..value
end

-- Dissect: Position Effect Mask
nasdaq_phlxoptions_otto_ouch_v3_0_0.position_effect_mask.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.position_effect_mask.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.position_effect_mask.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.position_effect_mask.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.position_effect_mask, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Preferred Party: IFI of the preferred Market Maker. Blank if none.

nasdaq_phlxoptions_otto_ouch_v3_0_0.preferred_party = {}

-- Size: Preferred Party
nasdaq_phlxoptions_otto_ouch_v3_0_0.preferred_party.size = 3

-- Display: Preferred Party
nasdaq_phlxoptions_otto_ouch_v3_0_0.preferred_party.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Preferred Party: No Value"
  end

  return "Preferred Party: "..value
end

-- Dissect: Preferred Party
nasdaq_phlxoptions_otto_ouch_v3_0_0.preferred_party.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.preferred_party.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.preferred_party.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Preferred Party: No Value"
  end

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.preferred_party, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Limit price. Should be set to 0 if Order Type = M.

nasdaq_phlxoptions_otto_ouch_v3_0_0.price = {}

-- Size: Price
nasdaq_phlxoptions_otto_ouch_v3_0_0.price.size = 8

-- Parse: Price
nasdaq_phlxoptions_otto_ouch_v3_0_0.price.parse = TvbRange.int64

-- Display: Price
nasdaq_phlxoptions_otto_ouch_v3_0_0.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nasdaq_phlxoptions_otto_ouch_v3_0_0.price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Price
nasdaq_phlxoptions_otto_ouch_v3_0_0.price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.price.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_otto_ouch_v3_0_0.price.parse(range)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.price.translate(raw)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Protection: L=Local Market, N=National Market

nasdaq_phlxoptions_otto_ouch_v3_0_0.price_protection = {}

-- Size: Price Protection
nasdaq_phlxoptions_otto_ouch_v3_0_0.price_protection.size = 1

-- Parse: Price Protection
nasdaq_phlxoptions_otto_ouch_v3_0_0.price_protection.parse = TvbRange.string

-- Display: Price Protection
nasdaq_phlxoptions_otto_ouch_v3_0_0.price_protection.labels = {
  ["L"] = "Price Protection: Local (L)",
  ["N"] = "Price Protection: National (N)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.price_protection.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.price_protection.labels[value] or "Price Protection: Unknown("..value..")"
end

-- Dissect: Price Protection
nasdaq_phlxoptions_otto_ouch_v3_0_0.price_protection.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.price_protection.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.price_protection.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.price_protection.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.price_protection, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Capacity: See Order Capacity Field

nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_capacity = {}

-- Size: Primary Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_capacity.size = 1

-- Parse: Primary Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_capacity.parse = TvbRange.string

-- Display: Primary Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_capacity.display = function(value)
  if value == "C" then
    return "Primary Capacity: Customer (C)"
  end
  if value == "F" then
    return "Primary Capacity: Firm (F)"
  end
  if value == "M" then
    return "Primary Capacity: Market Maker (M)"
  end
  if value == "O" then
    return "Primary Capacity: Other Exchange Registered Market Maker (O)"
  end
  if value == "P" then
    return "Primary Capacity: Professional Customer (P)"
  end
  if value == "B" then
    return "Primary Capacity: Broker Dealer (B)"
  end
  if value == "J" then
    return "Primary Capacity: Joint Back Office (J)"
  end
  if value == "R" then
    return "Primary Capacity: Retail (R)"
  end
  if value == " " then
    return "Primary Capacity: Not Applicable (<whitespace>)"
  end

  return "Primary Capacity: Unknown("..value..")"
end

-- Dissect: Primary Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_capacity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_capacity.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_capacity.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.primary_capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Cl Ord Id: See Client Order Id

nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cl_ord_id = {}

-- Size: Primary Cl Ord Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cl_ord_id.size = 16

-- Display: Primary Cl Ord Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cl_ord_id.display = function(value)
  return "Primary Cl Ord Id: "..value
end

-- Dissect: Primary Cl Ord Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cl_ord_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cl_ord_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.primary_cl_ord_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Clearing Account: Sub-account/MM Identifier at the registered exchange; all four
-- characters will be provided to OCC

nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_clearing_account = {}

-- Size: Primary Clearing Account
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_clearing_account.size = 4

-- Display: Primary Clearing Account
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_clearing_account.display = function(value)
  return "Primary Clearing Account: "..value
end

-- Dissect: Primary Clearing Account
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_clearing_account.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_clearing_account.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_clearing_account.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.primary_clearing_account, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Cmta: CMTA

nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cmta = {}

-- Size: Primary Cmta
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cmta.size = 4

-- Parse: Primary Cmta
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cmta.parse = TvbRange.uint

-- Display: Primary Cmta
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cmta.display = function(value)
  return "Primary Cmta: "..value
end

-- Dissect: Primary Cmta
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cmta.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cmta.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cmta.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cmta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.primary_cmta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Cust Acct: Account on the customer system (pass-through)

nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cust_acct = {}

-- Size: Primary Cust Acct
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cust_acct.size = 10

-- Display: Primary Cust Acct
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cust_acct.display = function(value)
  return "Primary Cust Acct: "..value
end

-- Dissect: Primary Cust Acct
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cust_acct.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cust_acct.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cust_acct.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.primary_cust_acct, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Occ Account: OCC # to use for clearing (give up)

nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_occ_account = {}

-- Size: Primary Occ Account
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_occ_account.size = 4

-- Parse: Primary Occ Account
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_occ_account.parse = TvbRange.uint

-- Display: Primary Occ Account
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_occ_account.display = function(value)
  return "Primary Occ Account: "..value
end

-- Dissect: Primary Occ Account
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_occ_account.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_occ_account.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_occ_account.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_occ_account.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.primary_occ_account, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Order Id: Day-unique Order identifier assigned by exchange

nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_order_id = {}

-- Size: Primary Order Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_order_id.size = 8

-- Parse: Primary Order Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_order_id.parse = TvbRange.uint64

-- Display: Primary Order Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_order_id.display = function(value)
  return "Primary Order Id: "..value
end

-- Dissect: Primary Order Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_order_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_order_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_order_id.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.primary_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Position Effect Mask: See Position Effect Mask Field

nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_position_effect_mask = {}

-- Size: Primary Position Effect Mask
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_position_effect_mask.size = 2

-- Parse: Primary Position Effect Mask
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_position_effect_mask.parse = TvbRange.uint

-- Display: Primary Position Effect Mask
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_position_effect_mask.display = function(value)
  return "Primary Position Effect Mask: "..value
end

-- Dissect: Primary Position Effect Mask
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_position_effect_mask.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_position_effect_mask.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_position_effect_mask.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_position_effect_mask.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.primary_position_effect_mask, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Price: Limit price. Primary Side of a Cross order cannot be Market.

nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_price = {}

-- Size: Primary Price
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_price.size = 8

-- Parse: Primary Price
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_price.parse = TvbRange.int64

-- Display: Primary Price
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_price.display = function(value)
  return "Primary Price: "..value
end

-- Translate: Primary Price
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Primary Price
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_price.parse(range)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_price.translate(raw)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.primary_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Quantity: Number of contracts

nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_quantity = {}

-- Size: Primary Quantity
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_quantity.size = 4

-- Parse: Primary Quantity
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_quantity.parse = TvbRange.uint

-- Display: Primary Quantity
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_quantity.display = function(value)
  return "Primary Quantity: "..value
end

-- Dissect: Primary Quantity
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_quantity.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_quantity.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.primary_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Stock Capacity: P=Principal, A=Agency, R=Riskless Principal, space=Not Applicable

nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_capacity = {}

-- Size: Primary Stock Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_capacity.size = 1

-- Parse: Primary Stock Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_capacity.parse = TvbRange.string

-- Display: Primary Stock Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_capacity.display = function(value)
  if value == "P" then
    return "Primary Stock Capacity: Principal (P)"
  end
  if value == "A" then
    return "Primary Stock Capacity: Agency (A)"
  end
  if value == "R" then
    return "Primary Stock Capacity: Riskless Principal (R)"
  end
  if value == " " then
    return "Primary Stock Capacity: Not Applicable (<whitespace>)"
  end

  return "Primary Stock Capacity: Unknown("..value..")"
end

-- Dissect: Primary Stock Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_capacity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_capacity.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_capacity.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.primary_stock_capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Stock Leg Mpid: Give-up for the stock leg

nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_leg_mpid = {}

-- Size: Primary Stock Leg Mpid
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_leg_mpid.size = 4

-- Display: Primary Stock Leg Mpid
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_leg_mpid.display = function(value)
  return "Primary Stock Leg Mpid: "..value
end

-- Dissect: Primary Stock Leg Mpid
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_leg_mpid.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_leg_mpid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_leg_mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.primary_stock_leg_mpid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Stock Leg Short Sale: N=Not Applicable, H=Sell Short, E=Sell Short Exempt. If this is a
-- multi-leg order for a stock combo where stock leg is on the Sell side StockLegShortSale may be
-- set to H or E. In all other cases value N should be used.

nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_leg_short_sale = {}

-- Size: Primary Stock Leg Short Sale
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_leg_short_sale.size = 1

-- Parse: Primary Stock Leg Short Sale
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_leg_short_sale.parse = TvbRange.string

-- Display: Primary Stock Leg Short Sale
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_leg_short_sale.labels = {
  ["N"] = "Primary Stock Leg Short Sale: Not Applicable (N)",
  ["H"] = "Primary Stock Leg Short Sale: Sell Short (H)",
  ["E"] = "Primary Stock Leg Short Sale: Sell Short Exempt (E)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_leg_short_sale.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_leg_short_sale.labels[value] or "Primary Stock Leg Short Sale: Unknown("..value..")"
end

-- Dissect: Primary Stock Leg Short Sale
nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_leg_short_sale.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_leg_short_sale.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_leg_short_sale.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_leg_short_sale.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.primary_stock_leg_short_sale, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Id: Product (Underlying) ID, as specified by Option Directory notifications. Must be
-- populated if Scope=P and UnderlyingSymbol not populated.

nasdaq_phlxoptions_otto_ouch_v3_0_0.product_id = {}

-- Size: Product Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.product_id.size = 2

-- Parse: Product Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.product_id.parse = TvbRange.uint

-- Display: Product Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.product_id.display = function(value)
  return "Product Id: "..value
end

-- Dissect: Product Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.product_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.product_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.product_id.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.product_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Name: Product (Underlying) name; must be provided if ProductID = 0

nasdaq_phlxoptions_otto_ouch_v3_0_0.product_name = {}

-- Size: Product Name
nasdaq_phlxoptions_otto_ouch_v3_0_0.product_name.size = 13

-- Display: Product Name
nasdaq_phlxoptions_otto_ouch_v3_0_0.product_name.display = function(value)
  return "Product Name: "..value
end

-- Dissect: Product Name
nasdaq_phlxoptions_otto_ouch_v3_0_0.product_name.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.product_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.product_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.product_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Number of contracts

nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity = {}

-- Size: Quantity
nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity.size = 4

-- Parse: Quantity
nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity.parse = TvbRange.uint

-- Display: Quantity
nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Short: Number of contracts

nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity_short = {}

-- Size: Quantity Short
nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity_short.size = 2

-- Parse: Quantity Short
nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity_short.parse = TvbRange.uint

-- Display: Quantity Short
nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity_short.display = function(value)
  return "Quantity Short: "..value
end

-- Dissect: Quantity Short
nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity_short.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity_short.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.quantity_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ref Match Id: For TransType=C indicates MatchId of the original trade. 0 (zero) for TransType=A,
-- B

nasdaq_phlxoptions_otto_ouch_v3_0_0.ref_match_id = {}

-- Size: Ref Match Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.ref_match_id.size = 4

-- Parse: Ref Match Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.ref_match_id.parse = TvbRange.uint

-- Display: Ref Match Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.ref_match_id.display = function(value)
  return "Ref Match Id: "..value
end

-- Dissect: Ref Match Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.ref_match_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.ref_match_id.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.ref_match_id.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.ref_match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.ref_match_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Code: Reason for the reject. See Reject Codes

nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_code = {}

-- Size: Reject Code
nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_code.size = 2

-- Parse: Reject Code
nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_code.parse = TvbRange.uint

-- Display: Reject Code
nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_code.labels = {
  [10] = "Reject Code: Invalid Firm (10)",
  [11] = "Reject Code: Invalid Instrument (11)",
  [12] = "Reject Code: Invalid Instrument Type (12)",
  [13] = "Reject Code: Invalid Quantity (13)",
  [14] = "Reject Code: Invalid Price (14)",
  [15] = "Reject Code: Invalid Side (15)",
  [16] = "Reject Code: Invalid Tif (16)",
  [17] = "Reject Code: Invalid Iso (17)",
  [18] = "Reject Code: Invalid Auction Type (18)",
  [19] = "Reject Code: Invalid Auction Id (19)",
  [20] = "Reject Code: Invalid Order Type (20)",
  [21] = "Reject Code: Invalid Pref Party (21)",
  [22] = "Reject Code: Invalid Alo (22)",
  [23] = "Reject Code: Invalid Capacity (23)",
  [24] = "Reject Code: Invalid Reserved Inst (24)",
  [25] = "Reject Code: Invalid Trade (25)",
  [26] = "Reject Code: Invalid Format (26)",
  [27] = "Reject Code: Invalid Cross Type (27)",
  [28] = "Reject Code: Invalid Min Quantity (28)",
  [29] = "Reject Code: Invalid Price Protection (29)",
  [30] = "Reject Code: Invalid Reserve (30)",
  [31] = "Reject Code: Invalid Persist (31)",
  [32] = "Reject Code: Invalid Short Sale Ind (32)",
  [33] = "Reject Code: Invalid Product (33)",
  [34] = "Reject Code: Invalid Scope (34)",
  [35] = "Reject Code: Invalid Clearing Info (35)",
  [36] = "Reject Code: Invalid Position Effect (36)",
  [37] = "Reject Code: Invalid Cross Id (37)",
  [38] = "Reject Code: Invalid Match Id (38)",
  [39] = "Reject Code: Invalid Client Order Id (39)",
  [40] = "Reject Code: Invalid Killswitch Action (40)",
  [41] = "Reject Code: Invalid Leg Count (41)",
  [42] = "Reject Code: Invalid Leg Type (42)",
  [43] = "Reject Code: Invalid Leg Ratio (43)",
  [44] = "Reject Code: Invalid Mpid (44)",
  [45] = "Reject Code: Invalid Time (45)",
  [46] = "Reject Code: Invalid Msg Type (46)",
  [47] = "Reject Code: Invalid Disclosure Mask (47)",
  [48] = "Reject Code: Post Only Reprice (48)",
  [49] = "Reject Code: Un Authorized Give Up (49)",
  [50] = "Reject Code: Invalid Session (50)",
  [101] = "Reject Code: Not Free Trading (101)",
  [102] = "Reject Code: Pref Not Allowed (102)",
  [103] = "Reject Code: Stock Combo Not Allowed (103)",
  [104] = "Reject Code: Instrument Halted (104)",
  [105] = "Reject Code: Kill Switch In Effect (105)",
  [106] = "Reject Code: System Closed (106)",
  [107] = "Reject Code: Test Mode (107)",
  [108] = "Reject Code: Order Not Found (108)",
  [109] = "Reject Code: Too Late To Act (109)",
  [110] = "Reject Code: Instrument Closed (110)",
  [111] = "Reject Code: Instrument State (111)",
  [112] = "Reject Code: Action Not Allowed (112)",
  [113] = "Reject Code: Luld In Effect (113)",
  [114] = "Reject Code: Too Many Combos (114)",
  [115] = "Reject Code: Request Cancelled (115)",
  [116] = "Reject Code: Below Minimum Reserve (116)",
  [117] = "Reject Code: Port Rate Breached (117)",
  [118] = "Reject Code: Invalid Trader Id (118)",
  [119] = "Reject Code: Stop Price Not Allowed (119)",
  [120] = "Reject Code: Stop Price (120)",
  [121] = "Reject Code: Firm Suspended (121)",
  [122] = "Reject Code: Trader Suspended (122)",
  [123] = "Reject Code: Port Suspended (123)",
  [124] = "Reject Code: Invalid Investment Decision (124)",
  [125] = "Reject Code: Invalid Execution Decision (125)",
  [126] = "Reject Code: Invalid Dea (126)",
  [127] = "Reject Code: Invalid Client Id (127)",
  [128] = "Reject Code: Invalid Party Role Qualifier (128)",
  [129] = "Reject Code: Order Expired (129)",
  [130] = "Reject Code: Invalid Good Til Date (130)",
  [131] = "Reject Code: Instrument Expired (131)",
  [132] = "Reject Code: Invalid Self Match Prev Id (132)",
  [133] = "Reject Code: Spread (133)",
  [134] = "Reject Code: Not Permitted (134)",
  [135] = "Reject Code: Size (135)",
  [136] = "Reject Code: Attribute (136)",
  [137] = "Reject Code: Reentry Required (137)",
  [138] = "Reject Code: Opening Rotation (138)",
  [139] = "Reject Code: Kill Switch Reentry Required (139)",
  [140] = "Reject Code: Auction (140)",
  [141] = "Reject Code: Market Closed (141)",
  [142] = "Reject Code: Pending (142)",
  [143] = "Reject Code: System Error (143)",
  [144] = "Reject Code: Cancel On Disconnect (144)",
  [145] = "Reject Code: Auction Duration (145)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_code.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_code.labels[value] or "Reject Code: Unknown("..value..")"
end

-- Dissect: Reject Code
nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_code.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_code.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.reject_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Msg Type: Type of the message being rejected

nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_msg_type = {}

-- Size: Reject Msg Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_msg_type.size = 1

-- Parse: Reject Msg Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_msg_type.parse = TvbRange.string

-- Display: Reject Msg Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_msg_type.display = function(value)
  return "Reject Msg Type: "..value
end

-- Dissect: Reject Msg Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_msg_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_msg_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_msg_type.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_msg_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.reject_msg_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Login Reject Codes

nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_reason_code = {}

-- Size: Reject Reason Code
nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_reason_code.size = 1

-- Parse: Reject Reason Code
nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Not Authorized (A)",
  ["S"] = "Reject Reason Code: Session Not Available (S)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_reason_code.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_reason_code.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_reason_code.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

nasdaq_phlxoptions_otto_ouch_v3_0_0.requested_sequence_number = {}

-- Size: Requested Sequence Number
nasdaq_phlxoptions_otto_ouch_v3_0_0.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
nasdaq_phlxoptions_otto_ouch_v3_0_0.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
nasdaq_phlxoptions_otto_ouch_v3_0_0.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

nasdaq_phlxoptions_otto_ouch_v3_0_0.requested_session = {}

-- Size: Requested Session
nasdaq_phlxoptions_otto_ouch_v3_0_0.requested_session.size = 10

-- Display: Requested Session
nasdaq_phlxoptions_otto_ouch_v3_0_0.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
nasdaq_phlxoptions_otto_ouch_v3_0_0.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved for future use

nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_1 = {}

-- Size: Reserved 1
nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_1.size = 1

-- Parse: Reserved 1
nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_1.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_1.parse(range):tohex(false, " ")
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 16: Reserved for future use

nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_16 = {}

-- Size: Reserved 16
nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_16.size = 16

-- Parse: Reserved 16
nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_16.parse = TvbRange.bytes

-- Display: Reserved 16
nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_16.display = function(value)
  return "Reserved 16: "..value
end

-- Dissect: Reserved 16
nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_16.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_16.parse(range):tohex(false, " ")
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.reserved_16, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 8: Reserved for future use.

nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_8 = {}

-- Size: Reserved 8
nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_8.size = 8

-- Parse: Reserved 8
nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_8.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_8.parse(range):tohex(false, " ")
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 9: Reserved for future use

nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_9 = {}

-- Size: Reserved 9
nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_9.size = 9

-- Parse: Reserved 9
nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_9.parse = TvbRange.bytes

-- Display: Reserved 9
nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_9.display = function(value)
  return "Reserved 9: "..value
end

-- Dissect: Reserved 9
nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_9.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_9.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_9.parse(range):tohex(false, " ")
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_9.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.reserved_9, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Scope: Scope of the deletion request: P=Product (requires ProductID, InstrumentID must be 0),
-- I=Instrument (requires InstrumentID, ProductID must be 0), F=Firm (ProductId and InstrumentId
-- must be set to zero)

nasdaq_phlxoptions_otto_ouch_v3_0_0.scope = {}

-- Size: Scope
nasdaq_phlxoptions_otto_ouch_v3_0_0.scope.size = 1

-- Parse: Scope
nasdaq_phlxoptions_otto_ouch_v3_0_0.scope.parse = TvbRange.string

-- Display: Scope
nasdaq_phlxoptions_otto_ouch_v3_0_0.scope.labels = {
  ["P"] = "Scope: Product (P)",
  ["I"] = "Scope: Instrument (I)",
  ["F"] = "Scope: Firm (F)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.scope.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.scope.labels[value] or "Scope: Unknown("..value..")"
end

-- Dissect: Scope
nasdaq_phlxoptions_otto_ouch_v3_0_0.scope.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.scope.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.scope.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.scope.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.scope, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: Industry assigned security symbol for the option contract

nasdaq_phlxoptions_otto_ouch_v3_0_0.security_symbol = {}

-- Size: Security Symbol
nasdaq_phlxoptions_otto_ouch_v3_0_0.security_symbol.size = 8

-- Display: Security Symbol
nasdaq_phlxoptions_otto_ouch_v3_0_0.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
nasdaq_phlxoptions_otto_ouch_v3_0_0.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequenced Message Type: Value identifying sequenced message type

nasdaq_phlxoptions_otto_ouch_v3_0_0.sequenced_message_type = {}

-- Size: Sequenced Message Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.sequenced_message_type.labels = {
  ["z"] = "Sequenced Message Type: System Event Message (z)",
  ["o"] = "Sequenced Message Type: Simple Instrument Directory Message (o)",
  ["s"] = "Sequenced Message Type: Complex Instrument Directory Message (s)",
  ["i"] = "Sequenced Message Type: Instrument Trading Action Message (i)",
  ["n"] = "Sequenced Message Type: Auction Notification Message (n)",
  ["a"] = "Sequenced Message Type: Order Accepted Long Form Message (a)",
  ["b"] = "Sequenced Message Type: Order Accepted Short Form Message (b)",
  ["r"] = "Sequenced Message Type: Order Replaced Message (r)",
  ["c"] = "Sequenced Message Type: Order Canceled Message (c)",
  ["e"] = "Sequenced Message Type: Order Executed Message (e)",
  ["t"] = "Sequenced Message Type: Trade Details Message (t)",
  ["x"] = "Sequenced Message Type: Cross Order Accepted Message (x)",
  ["k"] = "Sequenced Message Type: Member Kill Switch Notification Message (k)",
  ["u"] = "Sequenced Message Type: Mass Cancel Response Message (u)",
  ["d"] = "Sequenced Message Type: Add Complex Instrument Response Message (d)",
  ["m"] = "Sequenced Message Type: Modify Trade Response Message (m)",
  ["f"] = "Sequenced Message Type: Subscription Response Message (f)",
  ["j"] = "Sequenced Message Type: Reject Message (j)",
  ["p"] = "Sequenced Message Type: Pending Response Message (p)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.sequenced_message_type.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.sequenced_message_type.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Packet Type: Code identifying this packet type sent by the server

nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet_type = {}

-- Size: Server Packet Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet_type.size = 1

-- Parse: Server Packet Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["A"] = "Packet Type: Login Accepted Packet (A)",
  ["J"] = "Packet Type: Login Rejected Packet (J)",
  ["S"] = "Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Packet Type: Server Heartbeat Packet (H)",
  ["Z"] = "Packet Type: End Of Session Packet (Z)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet_type.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet_type.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: B=Buy, S=Sell

nasdaq_phlxoptions_otto_ouch_v3_0_0.side = {}

-- Size: Side
nasdaq_phlxoptions_otto_ouch_v3_0_0.side.size = 1

-- Parse: Side
nasdaq_phlxoptions_otto_ouch_v3_0_0.side.parse = TvbRange.string

-- Display: Side
nasdaq_phlxoptions_otto_ouch_v3_0_0.side.labels = {
  ["B"] = "Side: Buy (B)",
  ["S"] = "Side: Sell (S)",
  ["O"] = "Side: Offer (O)",
  ["N"] = "Side: Not Disclosed (N)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.side.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
nasdaq_phlxoptions_otto_ouch_v3_0_0.side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.side.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.side.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock Capacity: P=Principal, A=Agency, R=Riskless Principal, space=Not Applicable

nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_capacity = {}

-- Size: Stock Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_capacity.size = 1

-- Parse: Stock Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_capacity.parse = TvbRange.string

-- Display: Stock Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_capacity.display = function(value)
  if value == "P" then
    return "Stock Capacity: Principal (P)"
  end
  if value == "A" then
    return "Stock Capacity: Agency (A)"
  end
  if value == "R" then
    return "Stock Capacity: Riskless Principal (R)"
  end
  if value == " " then
    return "Stock Capacity: Not Applicable (<whitespace>)"
  end

  return "Stock Capacity: Unknown("..value..")"
end

-- Dissect: Stock Capacity
nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_capacity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_capacity.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_capacity.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.stock_capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock Leg Mpid: Give-up for the stock leg

nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_mpid = {}

-- Size: Stock Leg Mpid
nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_mpid.size = 4

-- Display: Stock Leg Mpid
nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_mpid.display = function(value)
  return "Stock Leg Mpid: "..value
end

-- Dissect: Stock Leg Mpid
nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_mpid.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_mpid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.stock_leg_mpid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock Leg Short Sale: N=Not Applicable, H=Sell Short, E=Sell Short Exempt. If this is a multi-leg
-- order for a stock combo where stock leg is on the Sell side StockLegShortSale may be set to H or
-- E. In all other cases value N should be used.

nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_short_sale = {}

-- Size: Stock Leg Short Sale
nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_short_sale.size = 1

-- Parse: Stock Leg Short Sale
nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_short_sale.parse = TvbRange.string

-- Display: Stock Leg Short Sale
nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_short_sale.labels = {
  ["N"] = "Stock Leg Short Sale: Not Applicable (N)",
  ["H"] = "Stock Leg Short Sale: Sell Short (H)",
  ["E"] = "Stock Leg Short Sale: Sell Short Exempt (E)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_short_sale.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_short_sale.labels[value] or "Stock Leg Short Sale: Unknown("..value..")"
end

-- Dissect: Stock Leg Short Sale
nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_short_sale.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_short_sale.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_short_sale.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_short_sale.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.stock_leg_short_sale, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stock Venue: See Stock Execution Venues

nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_venue = {}

-- Size: Stock Venue
nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_venue.size = 1

-- Parse: Stock Venue
nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_venue.parse = TvbRange.string

-- Display: Stock Venue
nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_venue.labels = {
  ["X"] = "Stock Venue: Not Applicable (X)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_venue.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_venue.labels[value] or "Stock Venue: Unknown("..value..")"
end

-- Dissect: Stock Venue
nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_venue.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_venue.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_venue.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_venue.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.stock_venue, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price

nasdaq_phlxoptions_otto_ouch_v3_0_0.strike_price = {}

-- Size: Strike Price
nasdaq_phlxoptions_otto_ouch_v3_0_0.strike_price.size = 8

-- Parse: Strike Price
nasdaq_phlxoptions_otto_ouch_v3_0_0.strike_price.parse = TvbRange.int64

-- Display: Strike Price
nasdaq_phlxoptions_otto_ouch_v3_0_0.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
nasdaq_phlxoptions_otto_ouch_v3_0_0.strike_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Strike Price
nasdaq_phlxoptions_otto_ouch_v3_0_0.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.strike_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_phlxoptions_otto_ouch_v3_0_0.strike_price.parse(range)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.strike_price.translate(raw)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sub Version: Sub-version of the interface. Currently set to 0.

nasdaq_phlxoptions_otto_ouch_v3_0_0.sub_version = {}

-- Size: Sub Version
nasdaq_phlxoptions_otto_ouch_v3_0_0.sub_version.size = 1

-- Parse: Sub Version
nasdaq_phlxoptions_otto_ouch_v3_0_0.sub_version.parse = TvbRange.uint

-- Display: Sub Version
nasdaq_phlxoptions_otto_ouch_v3_0_0.sub_version.display = function(value)
  return "Sub Version: "..value
end

-- Dissect: Sub Version
nasdaq_phlxoptions_otto_ouch_v3_0_0.sub_version.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.sub_version.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.sub_version.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.sub_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.sub_version, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Subscription: A list of notification types to be included in the current session, 0 or more types
-- padded with spaces on the right: S=Simple Instrument Directory, s=Complex Instrument Directory,
-- H=Instrument Trading Action, A=Auction Notification, T=Trade Details (only for the OTTO
-- connection the subscription request was sent)

nasdaq_phlxoptions_otto_ouch_v3_0_0.subscription = {}

-- Size: Subscription
nasdaq_phlxoptions_otto_ouch_v3_0_0.subscription.size = 16

-- Display: Subscription
nasdaq_phlxoptions_otto_ouch_v3_0_0.subscription.display = function(value)
  return "Subscription: "..value
end

-- Dissect: Subscription
nasdaq_phlxoptions_otto_ouch_v3_0_0.subscription.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.subscription.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.subscription.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.subscription, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Target Firm Id: Firm ID being targeted by the Kill Switch Request

nasdaq_phlxoptions_otto_ouch_v3_0_0.target_firm_id = {}

-- Size: Target Firm Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.target_firm_id.size = 4

-- Display: Target Firm Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.target_firm_id.display = function(value)
  return "Target Firm Id: "..value
end

-- Dissect: Target Firm Id
nasdaq_phlxoptions_otto_ouch_v3_0_0.target_firm_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.target_firm_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.target_firm_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.target_firm_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tif: See Time in Force Field (TIF)

nasdaq_phlxoptions_otto_ouch_v3_0_0.tif = {}

-- Size: Tif
nasdaq_phlxoptions_otto_ouch_v3_0_0.tif.size = 1

-- Parse: Tif
nasdaq_phlxoptions_otto_ouch_v3_0_0.tif.parse = TvbRange.string

-- Display: Tif
nasdaq_phlxoptions_otto_ouch_v3_0_0.tif.labels = {
  ["D"] = "Tif: Day (D)",
  ["F"] = "Tif: Fok (F)",
  ["I"] = "Tif: Ioc (I)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.tif.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.tif.labels[value] or "Tif: Unknown("..value..")"
end

-- Dissect: Tif
nasdaq_phlxoptions_otto_ouch_v3_0_0.tif.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.tif.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.tif.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.tif.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.tif, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Nanoseconds since midnight

nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp = {}

-- Size: Timestamp
nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.size = 8

-- Parse: Timestamp
nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.parse = TvbRange.uint64

-- Display: Timestamp
nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Timestamp
nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tradable: Y=Tradable, N=Not Tradable

nasdaq_phlxoptions_otto_ouch_v3_0_0.tradable = {}

-- Size: Tradable
nasdaq_phlxoptions_otto_ouch_v3_0_0.tradable.size = 1

-- Parse: Tradable
nasdaq_phlxoptions_otto_ouch_v3_0_0.tradable.parse = TvbRange.string

-- Display: Tradable
nasdaq_phlxoptions_otto_ouch_v3_0_0.tradable.labels = {
  ["Y"] = "Tradable: Tradable (Y)",
  ["N"] = "Tradable: Not Tradable (N)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.tradable.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.tradable.labels[value] or "Tradable: Unknown("..value..")"
end

-- Dissect: Tradable
nasdaq_phlxoptions_otto_ouch_v3_0_0.tradable.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.tradable.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.tradable.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.tradable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.tradable, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading State: H=Halted, T=Trading. At the start of day all instruments are assumed to be Trading
-- unless notified as Halted by this message.

nasdaq_phlxoptions_otto_ouch_v3_0_0.trading_state = {}

-- Size: Trading State
nasdaq_phlxoptions_otto_ouch_v3_0_0.trading_state.size = 1

-- Parse: Trading State
nasdaq_phlxoptions_otto_ouch_v3_0_0.trading_state.parse = TvbRange.string

-- Display: Trading State
nasdaq_phlxoptions_otto_ouch_v3_0_0.trading_state.labels = {
  ["H"] = "Trading State: Halted (H)",
  ["T"] = "Trading State: Trading (T)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.trading_state.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.trading_state.labels[value] or "Trading State: Unknown("..value..")"
end

-- Dissect: Trading State
nasdaq_phlxoptions_otto_ouch_v3_0_0.trading_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.trading_state.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.trading_state.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trans Type: A=New Trade, B=Trade Busted, C=Modified Trade

nasdaq_phlxoptions_otto_ouch_v3_0_0.trans_type = {}

-- Size: Trans Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.trans_type.size = 1

-- Parse: Trans Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.trans_type.parse = TvbRange.string

-- Display: Trans Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.trans_type.labels = {
  ["A"] = "Trans Type: New Trade (A)",
  ["B"] = "Trans Type: Trade Busted (B)",
  ["C"] = "Trans Type: Modified Trade (C)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.trans_type.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.trans_type.labels[value] or "Trans Type: Unknown("..value..")"
end

-- Dissect: Trans Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.trans_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.trans_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.trans_type.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.trans_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.trans_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol: Denotes the unique underlying stock symbol for the option symbol. Must be
-- populated if Scope = P and ProductID not populated.

nasdaq_phlxoptions_otto_ouch_v3_0_0.underlying_symbol = {}

-- Size: Underlying Symbol
nasdaq_phlxoptions_otto_ouch_v3_0_0.underlying_symbol.size = 13

-- Display: Underlying Symbol
nasdaq_phlxoptions_otto_ouch_v3_0_0.underlying_symbol.display = function(value)
  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
nasdaq_phlxoptions_otto_ouch_v3_0_0.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.underlying_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message Type: Value identifying unsequenced message type

nasdaq_phlxoptions_otto_ouch_v3_0_0.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.unsequenced_message_type.labels = {
  ["A"] = "Unsequenced Message Type: New Order Long Form Message (A)",
  ["B"] = "Unsequenced Message Type: New Order Short Form Message (B)",
  ["R"] = "Unsequenced Message Type: Replace Order Message (R)",
  ["C"] = "Unsequenced Message Type: Cancel Order Message (C)",
  ["U"] = "Unsequenced Message Type: Mass Cancel Message (U)",
  ["X"] = "Unsequenced Message Type: New Cross Order Message (X)",
  ["S"] = "Unsequenced Message Type: Add Complex Instrument Message (S)",
  ["M"] = "Unsequenced Message Type: Modify Trade Message (M)",
  ["K"] = "Unsequenced Message Type: Member Kill Switch Request Message (K)",
  ["F"] = "Unsequenced Message Type: Subscription Request Message (F)",
}

nasdaq_phlxoptions_otto_ouch_v3_0_0.unsequenced_message_type.display = function(value)
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.unsequenced_message_type.labels[value] or "Unsequenced Message Type: Unknown("..value..")"
end

-- Dissect: Unsequenced Message Type
nasdaq_phlxoptions_otto_ouch_v3_0_0.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.unsequenced_message_type.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Session username

nasdaq_phlxoptions_otto_ouch_v3_0_0.username = {}

-- Size: Username
nasdaq_phlxoptions_otto_ouch_v3_0_0.username.size = 6

-- Display: Username
nasdaq_phlxoptions_otto_ouch_v3_0_0.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
nasdaq_phlxoptions_otto_ouch_v3_0_0.username.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Version of OTTO Interface. Currently set to 3

nasdaq_phlxoptions_otto_ouch_v3_0_0.version = {}

-- Size: Version
nasdaq_phlxoptions_otto_ouch_v3_0_0.version.size = 1

-- Parse: Version
nasdaq_phlxoptions_otto_ouch_v3_0_0.version.parse = TvbRange.uint

-- Display: Version
nasdaq_phlxoptions_otto_ouch_v3_0_0.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
nasdaq_phlxoptions_otto_ouch_v3_0_0.version.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_phlxoptions_otto_ouch_v3_0_0.version.size
  local range = buffer(offset, length)
  local value = nasdaq_phlxoptions_otto_ouch_v3_0_0.version.parse(range)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq PhlxOptions Otto Ouch 3.0.0
-----------------------------------------------------------------------

-- ***********************************************************************
-- End Of Session Packet: SoupBinTCP server signals end of session; client may now disconnect.
-- Carries no payload

nasdaq_phlxoptions_otto_ouch_v3_0_0.end_of_session_packet = {}

-- Display: End Of Session Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.end_of_session_packet.display = function(packet, parent, length)
  return "End Of Session Packet"
end


-- Dissect: End Of Session Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.end_of_session_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.end_of_session_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Server Heartbeat Packet: SoupBinTCP server sends a heartbeat to indicate the connection is alive;
-- carries no payload

nasdaq_phlxoptions_otto_ouch_v3_0_0.server_heartbeat_packet = {}

-- Display: Server Heartbeat Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.server_heartbeat_packet.display = function(packet, parent, length)
  return "Server Heartbeat Packet"
end


-- Dissect: Server Heartbeat Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.server_heartbeat_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.server_heartbeat_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Pending Response Message: A Pending Response is sent by OTTO when a Request cannot be
-- immediately, fully processed or validated, and indicates that the final status of the Request is
-- not yet known (typically, any Request for a pending instrument). It is eventually followed by the
-- Notification associated with the Request or a Reject.

nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_response_message = {}

-- Size: Pending Response Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_response_message.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_msg_type.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_reason.size

-- Display: Pending Response Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Pending Response Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.dissect(buffer, index, packet, parent)

  -- Firm Id: Alphanumeric
  index, firm_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Pending Msg Type: Alpha
  index, pending_msg_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_msg_type.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Alphanumeric
  index, cl_ord_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Pending Reason: Alpha
  index, pending_reason = nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Pending Response Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.pending_response_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reject Message: Reject is sent in response to a Request that is deemed invalid. Reject message
-- contains error code explaining the reason for rejection.

nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_message = {}

-- Size: Reject Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_message.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_msg_type.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_code.size

-- Display: Reject Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reject Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.dissect(buffer, index, packet, parent)

  -- Reject Msg Type: Alpha
  index, reject_msg_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_msg_type.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Alphanumeric
  index, cl_ord_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Reject Code: Integer
  index, reject_code = nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reject Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.reject_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Subscription Response Message: Subscription Response is sent after a valid Subscription Request
-- has been processed.

nasdaq_phlxoptions_otto_ouch_v3_0_0.subscription_response_message = {}

-- Size: Subscription Response Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.subscription_response_message.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_request_id.size

-- Display: Subscription Response Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.subscription_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Subscription Response Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.subscription_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.dissect(buffer, index, packet, parent)

  -- Firm Id: Alphanumeric
  index, firm_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.dissect(buffer, index, packet, parent)

  -- Cl Request Id: Alphanumeric
  index, cl_request_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_request_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Subscription Response Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.subscription_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.subscription_response_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.subscription_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.subscription_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.subscription_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Trade Response Message: Modify Trade Response is sent when a valid Modify Trade Request is
-- accepted.

nasdaq_phlxoptions_otto_ouch_v3_0_0.modify_trade_response_message = {}

-- Size: Modify Trade Response Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.modify_trade_response_message.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_request_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.match_id.size

-- Display: Modify Trade Response Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.modify_trade_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Trade Response Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.modify_trade_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.dissect(buffer, index, packet, parent)

  -- Firm Id: Alphanumeric
  index, firm_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Cl Request Id: Alphanumeric
  index, cl_request_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_request_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Alphanumeric
  index, cl_ord_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Cross Id: Integer
  index, cross_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_id.dissect(buffer, index, packet, parent)

  -- Match Id: Integer
  index, match_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.match_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Trade Response Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.modify_trade_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.modify_trade_response_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.modify_trade_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.modify_trade_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.modify_trade_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Complex Instrument Response Message: Add Complex Instrument Response indicates successful
-- creation of new Complex Instrument using Add Complex Instrument Request.

nasdaq_phlxoptions_otto_ouch_v3_0_0.add_complex_instrument_response_message = {}

-- Size: Add Complex Instrument Response Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.add_complex_instrument_response_message.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_request_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.size

-- Display: Add Complex Instrument Response Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.add_complex_instrument_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Complex Instrument Response Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.add_complex_instrument_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.dissect(buffer, index, packet, parent)

  -- Firm Id: Alphanumeric
  index, firm_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.dissect(buffer, index, packet, parent)

  -- Cl Request Id: Alphanumeric
  index, cl_request_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_request_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Complex Instrument Response Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.add_complex_instrument_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.add_complex_instrument_response_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.add_complex_instrument_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.add_complex_instrument_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.add_complex_instrument_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mass Cancel Response Message: Mass Cancel Response is sent out upon completion of processing of a
-- valid Mass Cancel Request.

nasdaq_phlxoptions_otto_ouch_v3_0_0.mass_cancel_response_message = {}

-- Size: Mass Cancel Response Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.mass_cancel_response_message.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_request_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.num_canceled.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.num_pending.size

-- Display: Mass Cancel Response Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.mass_cancel_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Response Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.mass_cancel_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.dissect(buffer, index, packet, parent)

  -- Firm Id: Alphanumeric
  index, firm_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.dissect(buffer, index, packet, parent)

  -- Cl Request Id: Alphanumeric
  index, cl_request_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_request_id.dissect(buffer, index, packet, parent)

  -- Num Canceled: Integer
  index, num_canceled = nasdaq_phlxoptions_otto_ouch_v3_0_0.num_canceled.dissect(buffer, index, packet, parent)

  -- Num Pending: Integer
  index, num_pending = nasdaq_phlxoptions_otto_ouch_v3_0_0.num_pending.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Response Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.mass_cancel_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.mass_cancel_response_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.mass_cancel_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.mass_cancel_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.mass_cancel_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Member Kill Switch Notification Message: The Member Kill Switch Notification informs of a Member
-- Kill Switch Request issued by this OTTO account, or a Kill Switch Action (User or System
-- initiated) targeting Firm ID(s) associated with this OTTO account.

nasdaq_phlxoptions_otto_ouch_v3_0_0.member_kill_switch_notification_message = {}

-- Size: Member Kill Switch Notification Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.member_kill_switch_notification_message.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_request_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.target_firm_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.kill_action.size

-- Display: Member Kill Switch Notification Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.member_kill_switch_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Member Kill Switch Notification Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.member_kill_switch_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.dissect(buffer, index, packet, parent)

  -- Firm Id: Alphanumeric
  index, firm_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.dissect(buffer, index, packet, parent)

  -- Cl Request Id: Alphanumeric
  index, cl_request_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_request_id.dissect(buffer, index, packet, parent)

  -- Target Firm Id: Alphanumeric
  index, target_firm_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.target_firm_id.dissect(buffer, index, packet, parent)

  -- Kill Action: Alpha
  index, kill_action = nasdaq_phlxoptions_otto_ouch_v3_0_0.kill_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Member Kill Switch Notification Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.member_kill_switch_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.member_kill_switch_notification_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.member_kill_switch_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.member_kill_switch_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.member_kill_switch_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cross Order Accepted Message: Acknowledges a valid New Cross Order. The Primary Side and Contra
-- Side blocks of the document are carried as Primary and Contra prefixed fields.

nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_order_accepted_message = {}

-- Size: Cross Order Accepted Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_order_accepted_message.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_type.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_alloc_pct.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.side.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.iso.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.price_protection.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.effective_time.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.disclosure_mask.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_order_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cl_ord_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cmta.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_clearing_account.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_occ_account.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cust_acct.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_price.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_quantity.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_capacity.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_position_effect_mask.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_leg_short_sale.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_leg_mpid.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_order_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cl_ord_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cmta.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_clearing_account.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_occ_account.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cust_acct.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_order_type.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_price.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_quantity.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_capacity.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_position_effect_mask.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_leg_short_sale.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_leg_mpid.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_1.size

-- Display: Cross Order Accepted Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_order_accepted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cross Order Accepted Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_order_accepted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.dissect(buffer, index, packet, parent)

  -- Firm Id: Alphanumeric
  index, firm_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Cross Type: Alpha
  index, cross_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_type.dissect(buffer, index, packet, parent)

  -- Auction Type: Alpha
  index, auction_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_id.dissect(buffer, index, packet, parent)

  -- Auction Alloc Pct: Integer
  index, auction_alloc_pct = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_alloc_pct.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_otto_ouch_v3_0_0.side.dissect(buffer, index, packet, parent)

  -- Iso: Alpha
  index, iso = nasdaq_phlxoptions_otto_ouch_v3_0_0.iso.dissect(buffer, index, packet, parent)

  -- Price Protection: Alpha
  index, price_protection = nasdaq_phlxoptions_otto_ouch_v3_0_0.price_protection.dissect(buffer, index, packet, parent)

  -- Effective Time: Integer
  index, effective_time = nasdaq_phlxoptions_otto_ouch_v3_0_0.effective_time.dissect(buffer, index, packet, parent)

  -- Disclosure Mask: Integer
  index, disclosure_mask = nasdaq_phlxoptions_otto_ouch_v3_0_0.disclosure_mask.dissect(buffer, index, packet, parent)

  -- Primary Order Id: Integer
  index, primary_order_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_order_id.dissect(buffer, index, packet, parent)

  -- Primary Cl Ord Id: Alphanumeric
  index, primary_cl_ord_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Primary Cmta: Integer
  index, primary_cmta = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cmta.dissect(buffer, index, packet, parent)

  -- Primary Clearing Account: Alphanumeric
  index, primary_clearing_account = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_clearing_account.dissect(buffer, index, packet, parent)

  -- Primary Occ Account: Integer
  index, primary_occ_account = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_occ_account.dissect(buffer, index, packet, parent)

  -- Primary Cust Acct: Alphanumeric
  index, primary_cust_acct = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cust_acct.dissect(buffer, index, packet, parent)

  -- Primary Price: Integer
  index, primary_price = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_price.dissect(buffer, index, packet, parent)

  -- Primary Quantity: Integer
  index, primary_quantity = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_quantity.dissect(buffer, index, packet, parent)

  -- Primary Capacity: Alpha
  index, primary_capacity = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_capacity.dissect(buffer, index, packet, parent)

  -- Primary Position Effect Mask: Integer
  index, primary_position_effect_mask = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_position_effect_mask.dissect(buffer, index, packet, parent)

  -- Primary Stock Leg Short Sale: Alpha
  index, primary_stock_leg_short_sale = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_leg_short_sale.dissect(buffer, index, packet, parent)

  -- Primary Stock Leg Mpid: Alphanumeric
  index, primary_stock_leg_mpid = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_leg_mpid.dissect(buffer, index, packet, parent)

  -- Contra Order Id: Integer
  index, contra_order_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_order_id.dissect(buffer, index, packet, parent)

  -- Contra Cl Ord Id: Alphanumeric
  index, contra_cl_ord_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Contra Cmta: Integer
  index, contra_cmta = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cmta.dissect(buffer, index, packet, parent)

  -- Contra Clearing Account: Alphanumeric
  index, contra_clearing_account = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_clearing_account.dissect(buffer, index, packet, parent)

  -- Contra Occ Account: Integer
  index, contra_occ_account = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_occ_account.dissect(buffer, index, packet, parent)

  -- Contra Cust Acct: Alphanumeric
  index, contra_cust_acct = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cust_acct.dissect(buffer, index, packet, parent)

  -- Contra Order Type: Alpha
  index, contra_order_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_order_type.dissect(buffer, index, packet, parent)

  -- Contra Price: Integer
  index, contra_price = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_price.dissect(buffer, index, packet, parent)

  -- Contra Quantity: Integer
  index, contra_quantity = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_quantity.dissect(buffer, index, packet, parent)

  -- Contra Capacity: Alpha
  index, contra_capacity = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_capacity.dissect(buffer, index, packet, parent)

  -- Contra Position Effect Mask: Integer
  index, contra_position_effect_mask = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_position_effect_mask.dissect(buffer, index, packet, parent)

  -- Contra Stock Leg Short Sale: Alpha
  index, contra_stock_leg_short_sale = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_leg_short_sale.dissect(buffer, index, packet, parent)

  -- Contra Stock Leg Mpid: Alphanumeric
  index, contra_stock_leg_mpid = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_leg_mpid.dissect(buffer, index, packet, parent)

  -- Reserved 1: Alpha
  if show.padding then
    index, reserved_1 = nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_1.size
  end

  return index
end

-- Dissect: Cross Order Accepted Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_order_accepted_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.cross_order_accepted_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_order_accepted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_order_accepted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_order_accepted_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Details Message: A Trade Details message contains additional details, specifically clearing
-- information. This message is sent out with a nominal delay after Order Executed message. Trade
-- Busts and Adjustments are made against individual MatchIds; Modify Trade results are reported
-- with TransType B for the original trade and C for the new trades.

nasdaq_phlxoptions_otto_ouch_v3_0_0.trade_details_message = {}

-- Size: Trade Details Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.trade_details_message.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.product_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.ord_exec_type.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_instrument_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.trans_type.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.event_source.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.order_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.match_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.ref_match_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.side.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_short_sale.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.price.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.liquidity_ind.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cmta.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.clearing_account.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.occ_account.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cust_acct.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_venue.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_mpid.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.capacity.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.open_close.size

-- Display: Trade Details Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.trade_details_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Details Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.trade_details_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.dissect(buffer, index, packet, parent)

  -- Firm Id: Alphanumeric
  index, firm_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.dissect(buffer, index, packet, parent)

  -- Product Id: Integer
  index, product_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.product_id.dissect(buffer, index, packet, parent)

  -- Ord Exec Type: Alpha
  index, ord_exec_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.ord_exec_type.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Leg Instrument Id: Integer
  index, leg_instrument_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_instrument_id.dissect(buffer, index, packet, parent)

  -- Leg Id: Integer
  index, leg_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_id.dissect(buffer, index, packet, parent)

  -- Trans Type: Alpha
  index, trans_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.trans_type.dissect(buffer, index, packet, parent)

  -- Event Source: Alpha
  index, event_source = nasdaq_phlxoptions_otto_ouch_v3_0_0.event_source.dissect(buffer, index, packet, parent)

  -- Auction Type: Alpha
  index, auction_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.dissect(buffer, index, packet, parent)

  -- Order Id: Integer
  index, order_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Alphanumeric
  index, cl_ord_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Cross Id: Integer
  index, cross_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_id.dissect(buffer, index, packet, parent)

  -- Match Id: Integer
  index, match_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.match_id.dissect(buffer, index, packet, parent)

  -- Ref Match Id: Integer
  index, ref_match_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.ref_match_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_otto_ouch_v3_0_0.side.dissect(buffer, index, packet, parent)

  -- Stock Leg Short Sale: Alpha
  index, stock_leg_short_sale = nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_short_sale.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = nasdaq_phlxoptions_otto_ouch_v3_0_0.price.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity.dissect(buffer, index, packet, parent)

  -- Liquidity Ind: Integer
  index, liquidity_ind = nasdaq_phlxoptions_otto_ouch_v3_0_0.liquidity_ind.dissect(buffer, index, packet, parent)

  -- Cmta: Integer
  index, cmta = nasdaq_phlxoptions_otto_ouch_v3_0_0.cmta.dissect(buffer, index, packet, parent)

  -- Clearing Account: Alphanumeric
  index, clearing_account = nasdaq_phlxoptions_otto_ouch_v3_0_0.clearing_account.dissect(buffer, index, packet, parent)

  -- Occ Account: Integer
  index, occ_account = nasdaq_phlxoptions_otto_ouch_v3_0_0.occ_account.dissect(buffer, index, packet, parent)

  -- Cust Acct: Alphanumeric
  index, cust_acct = nasdaq_phlxoptions_otto_ouch_v3_0_0.cust_acct.dissect(buffer, index, packet, parent)

  -- Stock Venue: Alpha
  index, stock_venue = nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_venue.dissect(buffer, index, packet, parent)

  -- Stock Leg Mpid: Alphanumeric
  index, stock_leg_mpid = nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_mpid.dissect(buffer, index, packet, parent)

  -- Capacity: Alpha
  index, capacity = nasdaq_phlxoptions_otto_ouch_v3_0_0.capacity.dissect(buffer, index, packet, parent)

  -- Open Close: Alpha
  index, open_close = nasdaq_phlxoptions_otto_ouch_v3_0_0.open_close.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Details Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.trade_details_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.trade_details_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.trade_details_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.trade_details_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.trade_details_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message: Order Executed message reports an execution of an order for a simple
-- instrument, a complex instrument, or an option or stock leg of a complex order.

nasdaq_phlxoptions_otto_ouch_v3_0_0.order_executed_message = {}

-- Size: Order Executed Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_executed_message.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.product_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.ord_exec_type.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_instrument_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.order_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.match_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.side.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_short_sale.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.price.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.liquidity_ind.size

-- Display: Order Executed Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.dissect(buffer, index, packet, parent)

  -- Firm Id: Alphanumeric
  index, firm_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.dissect(buffer, index, packet, parent)

  -- Product Id: Integer
  index, product_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.product_id.dissect(buffer, index, packet, parent)

  -- Ord Exec Type: Alpha
  index, ord_exec_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.ord_exec_type.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Leg Instrument Id: Integer
  index, leg_instrument_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_instrument_id.dissect(buffer, index, packet, parent)

  -- Leg Id: Integer
  index, leg_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_id.dissect(buffer, index, packet, parent)

  -- Auction Type: Alpha
  index, auction_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.dissect(buffer, index, packet, parent)

  -- Order Id: Integer
  index, order_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Alphanumeric
  index, cl_ord_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Cross Id: Integer
  index, cross_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_id.dissect(buffer, index, packet, parent)

  -- Match Id: Integer
  index, match_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.match_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_otto_ouch_v3_0_0.side.dissect(buffer, index, packet, parent)

  -- Stock Leg Short Sale: Alpha
  index, stock_leg_short_sale = nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_short_sale.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = nasdaq_phlxoptions_otto_ouch_v3_0_0.price.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity.dissect(buffer, index, packet, parent)

  -- Liquidity Ind: Integer
  index, liquidity_ind = nasdaq_phlxoptions_otto_ouch_v3_0_0.liquidity_ind.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.order_executed_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Canceled Message: An Order Canceled Message informs you that an order has been fully
-- canceled. This could be acknowledging a Cancel Order Message, or it could be the result of the
-- order being canceled automatically by the system.

nasdaq_phlxoptions_otto_ouch_v3_0_0.order_canceled_message = {}

-- Size: Order Canceled Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_canceled_message.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.order_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cancel_reason.size

-- Display: Order Canceled Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_canceled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Canceled Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_canceled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.dissect(buffer, index, packet, parent)

  -- Firm Id: Alphanumeric
  index, firm_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Order Id: Integer
  index, order_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Alphanumeric
  index, cl_ord_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Cancel Reason: Alpha
  index, cancel_reason = nasdaq_phlxoptions_otto_ouch_v3_0_0.cancel_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Canceled Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_canceled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.order_canceled_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_canceled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_canceled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.order_canceled_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Replaced Message: Acknowledges a Replace Order request.

nasdaq_phlxoptions_otto_ouch_v3_0_0.order_replaced_message = {}

-- Size: Order Replaced Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_replaced_message.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.orig_order_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.order_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.orig_cl_ord_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.alo_inst.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.iso.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.side.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.order_type.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.price.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.tif.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cust_acct.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.capacity.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.position_effect_mask.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.price_protection.size

-- Display: Order Replaced Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_replaced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Replaced Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_replaced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.dissect(buffer, index, packet, parent)

  -- Firm Id: Alphanumeric
  index, firm_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Orig Order Id: Integer
  index, orig_order_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.orig_order_id.dissect(buffer, index, packet, parent)

  -- Order Id: Integer
  index, order_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Alphanumeric
  index, orig_cl_ord_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Alphanumeric
  index, cl_ord_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Alo Inst: Alpha
  index, alo_inst = nasdaq_phlxoptions_otto_ouch_v3_0_0.alo_inst.dissect(buffer, index, packet, parent)

  -- Iso: Alpha
  index, iso = nasdaq_phlxoptions_otto_ouch_v3_0_0.iso.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_otto_ouch_v3_0_0.side.dissect(buffer, index, packet, parent)

  -- Order Type: Alpha
  index, order_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_type.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = nasdaq_phlxoptions_otto_ouch_v3_0_0.price.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity.dissect(buffer, index, packet, parent)

  -- Tif: Alpha
  index, tif = nasdaq_phlxoptions_otto_ouch_v3_0_0.tif.dissect(buffer, index, packet, parent)

  -- Cust Acct: Alphanumeric
  index, cust_acct = nasdaq_phlxoptions_otto_ouch_v3_0_0.cust_acct.dissect(buffer, index, packet, parent)

  -- Capacity: Alpha
  index, capacity = nasdaq_phlxoptions_otto_ouch_v3_0_0.capacity.dissect(buffer, index, packet, parent)

  -- Auction Type: Alpha
  index, auction_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_id.dissect(buffer, index, packet, parent)

  -- Position Effect Mask: Integer
  index, position_effect_mask = nasdaq_phlxoptions_otto_ouch_v3_0_0.position_effect_mask.dissect(buffer, index, packet, parent)

  -- Price Protection: Alpha
  index, price_protection = nasdaq_phlxoptions_otto_ouch_v3_0_0.price_protection.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Replaced Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_replaced_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.order_replaced_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_replaced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_replaced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.order_replaced_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Accepted Short Form Message: This message is used to acknowledge a valid order submitted
-- via New Order (Short Form).

nasdaq_phlxoptions_otto_ouch_v3_0_0.order_accepted_short_form_message = {}

-- Size: Order Accepted Short Form Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_accepted_short_form_message.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.order_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.alo_inst.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.iso.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.side.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.order_type.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.price.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity_short.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.tif.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.capacity.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.price_protection.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.position_effect_mask.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_capacity.size

-- Display: Order Accepted Short Form Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_accepted_short_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Accepted Short Form Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_accepted_short_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.dissect(buffer, index, packet, parent)

  -- Firm Id: Alphanumeric
  index, firm_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Order Id: Integer
  index, order_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Alphanumeric
  index, cl_ord_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Alo Inst: Alpha
  index, alo_inst = nasdaq_phlxoptions_otto_ouch_v3_0_0.alo_inst.dissect(buffer, index, packet, parent)

  -- Iso: Alpha
  index, iso = nasdaq_phlxoptions_otto_ouch_v3_0_0.iso.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_otto_ouch_v3_0_0.side.dissect(buffer, index, packet, parent)

  -- Order Type: Alpha
  index, order_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_type.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = nasdaq_phlxoptions_otto_ouch_v3_0_0.price.dissect(buffer, index, packet, parent)

  -- Quantity Short: Integer
  index, quantity_short = nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity_short.dissect(buffer, index, packet, parent)

  -- Tif: Alpha
  index, tif = nasdaq_phlxoptions_otto_ouch_v3_0_0.tif.dissect(buffer, index, packet, parent)

  -- Capacity: Alpha
  index, capacity = nasdaq_phlxoptions_otto_ouch_v3_0_0.capacity.dissect(buffer, index, packet, parent)

  -- Auction Type: Alpha
  index, auction_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_id.dissect(buffer, index, packet, parent)

  -- Price Protection: Alpha
  index, price_protection = nasdaq_phlxoptions_otto_ouch_v3_0_0.price_protection.dissect(buffer, index, packet, parent)

  -- Position Effect Mask: Integer
  index, position_effect_mask = nasdaq_phlxoptions_otto_ouch_v3_0_0.position_effect_mask.dissect(buffer, index, packet, parent)

  -- Stock Capacity: Alpha
  index, stock_capacity = nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_capacity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Accepted Short Form Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_accepted_short_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.order_accepted_short_form_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_accepted_short_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_accepted_short_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.order_accepted_short_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Flex Legs: Leg Definitions (1-10) of Order Accepted (Long Form); leg prices are not echoed

nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_legs = {}

-- Size: Flex Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_legs.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_8.size

-- Display: Flex Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_legs.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Flex Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_legs.fields = function(buffer, offset, packet, parent, flex_legs_index)
  local index = offset

  -- Implicit Flex Legs Index
  if flex_legs_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.flex_legs_index, flex_legs_index)
    tree.set_generated(iteration)
  end

  -- Reserved 8: Integer
  if show.padding then
    index, reserved_8 = nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_8.size
  end

  return index
end

-- Dissect: Flex Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_legs.dissect = function(buffer, offset, packet, parent, flex_legs_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.flex_legs, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_legs.fields(buffer, offset, packet, parent, flex_legs_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_legs.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_legs.fields(buffer, offset, packet, parent, flex_legs_index)
  end
end

-- ***********************************************************************
-- Order Accepted Long Form Message: Acknowledges the receipt and acceptance of a valid New Order
-- (Long Form). The data fields from the New Order Message are echoed back. Order Accepted messages
-- always come before any Order Executed or Order Canceled Messages for an order. Does not include
-- Leg Prices or Auction Duration.

nasdaq_phlxoptions_otto_ouch_v3_0_0.order_accepted_long_form_message = {}

-- Calculate size of: Order Accepted Long Form Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_accepted_long_form_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.order_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.cmta.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.clearing_account.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.occ_account.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.cust_acct.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.preferred_party.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.alo_inst.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.iso.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.side.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.order_type.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.price.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.min_qty.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.tif.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.capacity.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.disclosure_mask.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.price_protection.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.display_qty.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.display_when.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.display_method.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.display_low_qty.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.display_high_qty.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.position_effect_mask.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_short_sale.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_mpid.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_capacity.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_9.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.number_of_flex_legs.size

  -- Calculate field size from count
  local flex_legs_count = buffer(offset + index - 1, 1):uint()
  index = index + flex_legs_count * 8

  return index
end

-- Display: Order Accepted Long Form Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_accepted_long_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Accepted Long Form Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_accepted_long_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.dissect(buffer, index, packet, parent)

  -- Firm Id: Alphanumeric
  index, firm_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Order Id: Integer
  index, order_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Alphanumeric
  index, cl_ord_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Cmta: Integer
  index, cmta = nasdaq_phlxoptions_otto_ouch_v3_0_0.cmta.dissect(buffer, index, packet, parent)

  -- Clearing Account: Alphanumeric
  index, clearing_account = nasdaq_phlxoptions_otto_ouch_v3_0_0.clearing_account.dissect(buffer, index, packet, parent)

  -- Occ Account: Integer
  index, occ_account = nasdaq_phlxoptions_otto_ouch_v3_0_0.occ_account.dissect(buffer, index, packet, parent)

  -- Cust Acct: Alphanumeric
  index, cust_acct = nasdaq_phlxoptions_otto_ouch_v3_0_0.cust_acct.dissect(buffer, index, packet, parent)

  -- Preferred Party: Alpha
  index, preferred_party = nasdaq_phlxoptions_otto_ouch_v3_0_0.preferred_party.dissect(buffer, index, packet, parent)

  -- Alo Inst: Alpha
  index, alo_inst = nasdaq_phlxoptions_otto_ouch_v3_0_0.alo_inst.dissect(buffer, index, packet, parent)

  -- Iso: Alpha
  index, iso = nasdaq_phlxoptions_otto_ouch_v3_0_0.iso.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_otto_ouch_v3_0_0.side.dissect(buffer, index, packet, parent)

  -- Order Type: Alpha
  index, order_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_type.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = nasdaq_phlxoptions_otto_ouch_v3_0_0.price.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity.dissect(buffer, index, packet, parent)

  -- Min Qty: Integer
  index, min_qty = nasdaq_phlxoptions_otto_ouch_v3_0_0.min_qty.dissect(buffer, index, packet, parent)

  -- Tif: Alpha
  index, tif = nasdaq_phlxoptions_otto_ouch_v3_0_0.tif.dissect(buffer, index, packet, parent)

  -- Capacity: Alpha
  index, capacity = nasdaq_phlxoptions_otto_ouch_v3_0_0.capacity.dissect(buffer, index, packet, parent)

  -- Auction Type: Alpha
  index, auction_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_id.dissect(buffer, index, packet, parent)

  -- Disclosure Mask: Integer
  index, disclosure_mask = nasdaq_phlxoptions_otto_ouch_v3_0_0.disclosure_mask.dissect(buffer, index, packet, parent)

  -- Price Protection: Alpha
  index, price_protection = nasdaq_phlxoptions_otto_ouch_v3_0_0.price_protection.dissect(buffer, index, packet, parent)

  -- Display Qty: Integer
  index, display_qty = nasdaq_phlxoptions_otto_ouch_v3_0_0.display_qty.dissect(buffer, index, packet, parent)

  -- Display When: Alpha
  index, display_when = nasdaq_phlxoptions_otto_ouch_v3_0_0.display_when.dissect(buffer, index, packet, parent)

  -- Display Method: Alpha
  index, display_method = nasdaq_phlxoptions_otto_ouch_v3_0_0.display_method.dissect(buffer, index, packet, parent)

  -- Display Low Qty: Integer
  index, display_low_qty = nasdaq_phlxoptions_otto_ouch_v3_0_0.display_low_qty.dissect(buffer, index, packet, parent)

  -- Display High Qty: Integer
  index, display_high_qty = nasdaq_phlxoptions_otto_ouch_v3_0_0.display_high_qty.dissect(buffer, index, packet, parent)

  -- Position Effect Mask: Integer
  index, position_effect_mask = nasdaq_phlxoptions_otto_ouch_v3_0_0.position_effect_mask.dissect(buffer, index, packet, parent)

  -- Stock Leg Short Sale: Alpha
  index, stock_leg_short_sale = nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_short_sale.dissect(buffer, index, packet, parent)

  -- Stock Leg Mpid: Alphanumeric
  index, stock_leg_mpid = nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_mpid.dissect(buffer, index, packet, parent)

  -- Stock Capacity: Alpha
  index, stock_capacity = nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_capacity.dissect(buffer, index, packet, parent)

  -- Reserved 9: Integer
  if show.padding then
    index, reserved_9 = nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_9.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_9.size
  end

  -- Number Of Flex Legs: Integer
  index, number_of_flex_legs = nasdaq_phlxoptions_otto_ouch_v3_0_0.number_of_flex_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Flex Legs
  for flex_legs_index = 1, number_of_flex_legs do
    index, flex_legs = nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_legs.dissect(buffer, index, packet, parent, flex_legs_index)
  end

  return index
end

-- Dissect: Order Accepted Long Form Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.order_accepted_long_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.order_accepted_long_form_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_accepted_long_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_accepted_long_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.order_accepted_long_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Flex Dac Legs: Leg Definitions (1-10) of Auction Notification, to be used in future to support
-- Delta-Adjusted at Close functionality on Flex

nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_dac_legs = {}

-- Size: Flex Dac Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_dac_legs.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_8.size

-- Display: Flex Dac Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_dac_legs.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Flex Dac Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_dac_legs.fields = function(buffer, offset, packet, parent, flex_dac_legs_index)
  local index = offset

  -- Implicit Flex Dac Legs Index
  if flex_dac_legs_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.flex_dac_legs_index, flex_dac_legs_index)
    tree.set_generated(iteration)
  end

  -- Reserved 8: Integer
  if show.padding then
    index, reserved_8 = nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_8.size
  end

  return index
end

-- Dissect: Flex Dac Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_dac_legs.dissect = function(buffer, offset, packet, parent, flex_dac_legs_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.flex_dac_legs, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_dac_legs.fields(buffer, offset, packet, parent, flex_dac_legs_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_dac_legs.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_dac_legs.fields(buffer, offset, packet, parent, flex_dac_legs_index)
  end
end

-- ***********************************************************************
-- Auction Notification Message: Auction Notification message announces that a new Auction has
-- started in the market for Nasdaq PHLX, ISE, GEMX and MRX. Auction orders include Block, Complex
-- Exposure, Simple Exposed order, Facilitation, Solicitation, and PIM.

nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_notification_message = {}

-- Calculate size of: Auction Notification Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_notification_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_type.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.order_type.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.side.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.price.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.exec_flag.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.order_capacity.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.occ_account.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.cmta.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_event.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_duration.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.best_response_price.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.best_response_size.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_9.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.number_of_flex_dac_legs.size

  -- Calculate field size from count
  local flex_dac_legs_count = buffer(offset + index - 1, 1):uint()
  index = index + flex_dac_legs_count * 8

  return index
end

-- Display: Auction Notification Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Notification Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Type: Alpha
  index, instrument_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_type.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_id.dissect(buffer, index, packet, parent)

  -- Order Type: Alpha
  index, order_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_type.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_otto_ouch_v3_0_0.side.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = nasdaq_phlxoptions_otto_ouch_v3_0_0.price.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity.dissect(buffer, index, packet, parent)

  -- Exec Flag: Alpha
  index, exec_flag = nasdaq_phlxoptions_otto_ouch_v3_0_0.exec_flag.dissect(buffer, index, packet, parent)

  -- Order Capacity: Alpha
  index, order_capacity = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_capacity.dissect(buffer, index, packet, parent)

  -- Firm Id: Alphanumeric
  index, firm_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.dissect(buffer, index, packet, parent)

  -- Occ Account: Integer
  index, occ_account = nasdaq_phlxoptions_otto_ouch_v3_0_0.occ_account.dissect(buffer, index, packet, parent)

  -- Cmta: Integer
  index, cmta = nasdaq_phlxoptions_otto_ouch_v3_0_0.cmta.dissect(buffer, index, packet, parent)

  -- Auction Event: Alpha
  index, auction_event = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_event.dissect(buffer, index, packet, parent)

  -- Auction Type: Alpha
  index, auction_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.dissect(buffer, index, packet, parent)

  -- Auction Duration: Integer
  index, auction_duration = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_duration.dissect(buffer, index, packet, parent)

  -- Best Response Price: Integer
  index, best_response_price = nasdaq_phlxoptions_otto_ouch_v3_0_0.best_response_price.dissect(buffer, index, packet, parent)

  -- Best Response Size: Integer
  index, best_response_size = nasdaq_phlxoptions_otto_ouch_v3_0_0.best_response_size.dissect(buffer, index, packet, parent)

  -- Reserved 9: Integer
  if show.padding then
    index, reserved_9 = nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_9.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_9.size
  end

  -- Number Of Flex Dac Legs: Integer
  index, number_of_flex_dac_legs = nasdaq_phlxoptions_otto_ouch_v3_0_0.number_of_flex_dac_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Flex Dac Legs
  for flex_dac_legs_index = 1, number_of_flex_dac_legs do
    index, flex_dac_legs = nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_dac_legs.dissect(buffer, index, packet, parent, flex_dac_legs_index)
  end

  return index
end

-- Dissect: Auction Notification Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.auction_notification_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Trading Action Message: This message notifies of changes to the trading status of an
-- instrument.

nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_trading_action_message = {}

-- Size: Instrument Trading Action Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_trading_action_message.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.product_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.trading_state.size

-- Display: Instrument Trading Action Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Trading Action Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: Integer
  index, product_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.product_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Trading State: Alpha
  index, trading_state = nasdaq_phlxoptions_otto_ouch_v3_0_0.trading_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Trading Action Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.instrument_trading_action_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Directory Legs: Leg Definitions (2-10) of Complex Instrument Directory

nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_directory_legs = {}

-- Size: Complex Directory Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_directory_legs.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_type.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_instrument_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_side.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_ratio.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_id.size

-- Display: Complex Directory Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_directory_legs.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Directory Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_directory_legs.fields = function(buffer, offset, packet, parent, complex_directory_legs_index)
  local index = offset

  -- Implicit Complex Directory Legs Index
  if complex_directory_legs_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.complex_directory_legs_index, complex_directory_legs_index)
    tree.set_generated(iteration)
  end

  -- Leg Type: Alpha
  index, leg_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_type.dissect(buffer, index, packet, parent)

  -- Leg Instrument Id: Integer
  index, leg_instrument_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_instrument_id.dissect(buffer, index, packet, parent)

  -- Leg Side: Alpha
  index, leg_side = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_side.dissect(buffer, index, packet, parent)

  -- Leg Ratio: Integer
  index, leg_ratio = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_ratio.dissect(buffer, index, packet, parent)

  -- Leg Id: Integer
  index, leg_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Directory Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_directory_legs.dissect = function(buffer, offset, packet, parent, complex_directory_legs_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.complex_directory_legs, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_directory_legs.fields(buffer, offset, packet, parent, complex_directory_legs_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_directory_legs.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_directory_legs.fields(buffer, offset, packet, parent, complex_directory_legs_index)
  end
end

-- ***********************************************************************
-- Complex Instrument Directory Message: This message is sent whenever new complex strategy is
-- created on the system. InstrumentId of a complex strategy is unique for the trading day across
-- both simple and complex instruments.

nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_instrument_directory_message = {}

-- Calculate size of: Complex Instrument Directory Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_instrument_directory_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.product_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.product_name.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_1.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.num_legs.size

  -- Calculate field size from count
  local complex_directory_legs_count = buffer(offset + index - 1, 1):uint()
  index = index + complex_directory_legs_count * 9

  return index
end

-- Display: Complex Instrument Directory Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_instrument_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Instrument Directory Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_instrument_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: Integer
  index, product_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.product_id.dissect(buffer, index, packet, parent)

  -- Product Name: Alphanumeric
  index, product_name = nasdaq_phlxoptions_otto_ouch_v3_0_0.product_name.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: Alpha
  if show.padding then
    index, reserved_1 = nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_1.size
  end

  -- Num Legs: Integer
  index, num_legs = nasdaq_phlxoptions_otto_ouch_v3_0_0.num_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Complex Directory Legs
  for complex_directory_legs_index = 1, num_legs do
    index, complex_directory_legs = nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_directory_legs.dissect(buffer, index, packet, parent, complex_directory_legs_index)
  end

  return index
end

-- Dissect: Complex Instrument Directory Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_instrument_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.complex_instrument_directory_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_instrument_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_instrument_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_instrument_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Simple Instrument Directory Message: At the start of each trading day and during intra-day market
-- state changes, the system disseminates directory messages for all symbols trading on the system.

nasdaq_phlxoptions_otto_ouch_v3_0_0.simple_instrument_directory_message = {}

-- Size: Simple Instrument Directory Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.simple_instrument_directory_message.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.product_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.product_name.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_year.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_mon.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_day.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.strike_price.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.option_type.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.closing_type.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.tradable.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.closing_only.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.contract_size.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.mpv.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.security_symbol.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_16.size

-- Display: Simple Instrument Directory Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.simple_instrument_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Simple Instrument Directory Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.simple_instrument_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.dissect(buffer, index, packet, parent)

  -- Product Id: Integer
  index, product_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.product_id.dissect(buffer, index, packet, parent)

  -- Product Name: Alphanumeric
  index, product_name = nasdaq_phlxoptions_otto_ouch_v3_0_0.product_name.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Expir Year: Integer
  index, expir_year = nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_year.dissect(buffer, index, packet, parent)

  -- Expir Mon: Integer
  index, expir_mon = nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_mon.dissect(buffer, index, packet, parent)

  -- Expir Day: Integer
  index, expir_day = nasdaq_phlxoptions_otto_ouch_v3_0_0.expir_day.dissect(buffer, index, packet, parent)

  -- Strike Price: Integer
  index, strike_price = nasdaq_phlxoptions_otto_ouch_v3_0_0.strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: Alpha
  index, option_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.option_type.dissect(buffer, index, packet, parent)

  -- Closing Type: Alpha
  index, closing_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.closing_type.dissect(buffer, index, packet, parent)

  -- Tradable: Alpha
  index, tradable = nasdaq_phlxoptions_otto_ouch_v3_0_0.tradable.dissect(buffer, index, packet, parent)

  -- Closing Only: Alpha
  index, closing_only = nasdaq_phlxoptions_otto_ouch_v3_0_0.closing_only.dissect(buffer, index, packet, parent)

  -- Contract Size: Integer
  index, contract_size = nasdaq_phlxoptions_otto_ouch_v3_0_0.contract_size.dissect(buffer, index, packet, parent)

  -- Mpv: Alpha
  index, mpv = nasdaq_phlxoptions_otto_ouch_v3_0_0.mpv.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = nasdaq_phlxoptions_otto_ouch_v3_0_0.security_symbol.dissect(buffer, index, packet, parent)

  -- Reserved 16: Alpha
  if show.padding then
    index, reserved_16 = nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_16.size
  end

  return index
end

-- Dissect: Simple Instrument Directory Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.simple_instrument_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.simple_instrument_directory_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.simple_instrument_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.simple_instrument_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.simple_instrument_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: System Event message informs of a market or a session-level event.

nasdaq_phlxoptions_otto_ouch_v3_0_0.system_event_message = {}

-- Size: System Event Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.system_event_message.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.event_code.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.version.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.sub_version.size

-- Display: System Event Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Integer
  index, timestamp = nasdaq_phlxoptions_otto_ouch_v3_0_0.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = nasdaq_phlxoptions_otto_ouch_v3_0_0.event_code.dissect(buffer, index, packet, parent)

  -- Version: Integer
  index, version = nasdaq_phlxoptions_otto_ouch_v3_0_0.version.dissect(buffer, index, packet, parent)

  -- Sub Version: Integer
  index, sub_version = nasdaq_phlxoptions_otto_ouch_v3_0_0.sub_version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Message: The sequenced (server to client) message carried by the packet, opaque bytes
-- unless an application source dispatches it

nasdaq_phlxoptions_otto_ouch_v3_0_0.sequenced_message = {}

-- Dispatch: Sequenced Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.sequenced_message.dispatch = {
  ["z"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.system_event_message.dissect,
  ["o"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.simple_instrument_directory_message.dissect,
  ["s"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_instrument_directory_message.dissect,
  ["i"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_trading_action_message.dissect,
  ["n"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_notification_message.dissect,
  ["a"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_accepted_long_form_message.dissect,
  ["b"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_accepted_short_form_message.dissect,
  ["r"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_replaced_message.dissect,
  ["c"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_canceled_message.dissect,
  ["e"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_executed_message.dissect,
  ["t"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.trade_details_message.dissect,
  ["x"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_order_accepted_message.dissect,
  ["k"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.member_kill_switch_notification_message.dissect,
  ["u"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.mass_cancel_response_message.dissect,
  ["d"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.add_complex_instrument_response_message.dissect,
  ["m"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.modify_trade_response_message.dissect,
  ["f"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.subscription_response_message.dissect,
  ["j"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_message.dissect,
  ["p"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.pending_response_message.dissect,
}

-- Dissect: Sequenced Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = nasdaq_phlxoptions_otto_ouch_v3_0_0.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol

nasdaq_phlxoptions_otto_ouch_v3_0_0.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Sequenced Data Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Implicit Sequenced Data Packet Sequence Number
  local flow = nasdaq_phlxoptions_otto_ouch_v3_0_0.conversation.current
  if flow ~= nil then
    local memo = flow.sequence.frames[packet.number]
    if not packet.visited then
      if flow.sequence.next == nil then
        flow.sequence.next = tonumber(nasdaq_phlxoptions_otto_ouch_v3_0_0.accepted_sequence_number.current)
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
          local sequence = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    else
      if memo ~= nil and #memo > 0 then
        if nasdaq_phlxoptions_otto_ouch_v3_0_0.stream_frame ~= packet.number or nasdaq_phlxoptions_otto_ouch_v3_0_0.stream_occurrence >= #memo then
          nasdaq_phlxoptions_otto_ouch_v3_0_0.stream_frame = packet.number
          nasdaq_phlxoptions_otto_ouch_v3_0_0.stream_occurrence = 0
        end
        nasdaq_phlxoptions_otto_ouch_v3_0_0.stream_occurrence = nasdaq_phlxoptions_otto_ouch_v3_0_0.stream_occurrence + 1
        local value = memo[nasdaq_phlxoptions_otto_ouch_v3_0_0.stream_occurrence]
        if show.sequences and value ~= nil then
          local sequence = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    end
  end

  -- Sequenced Message Type: 1 Byte Ascii String Enum with 19 values
  index, sequenced_message_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 19 branches
  index = nasdaq_phlxoptions_otto_ouch_v3_0_0.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = nasdaq_phlxoptions_otto_ouch_v3_0_0.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.sequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_phlxoptions_otto_ouch_v3_0_0.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_phlxoptions_otto_ouch_v3_0_0.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Rejected Packet: The SoupBinTCP server sends this packet in response to an invalid Login
-- Request Packet from the client

nasdaq_phlxoptions_otto_ouch_v3_0_0.login_rejected_packet = {}

-- Size: Login Rejected Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.login_rejected_packet.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_reason_code.size

-- Display: Login Rejected Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String Enum with 2 values
  index, reject_reason_code = nasdaq_phlxoptions_otto_ouch_v3_0_0.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.login_rejected_packet, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: The SoupBinTCP server sends a Login Accepted Packet in response to
-- receiving a valid Login Request from the client

nasdaq_phlxoptions_otto_ouch_v3_0_0.login_accepted_packet = {}

-- Size: Login Accepted Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.login_accepted_packet.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.accepted_session.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.accepted_sequence_number.size

-- Display: Login Accepted Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = nasdaq_phlxoptions_otto_ouch_v3_0_0.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = nasdaq_phlxoptions_otto_ouch_v3_0_0.accepted_sequence_number.dissect(buffer, index, packet, parent)

  -- Store Accepted Sequence Number Value
  nasdaq_phlxoptions_otto_ouch_v3_0_0.accepted_sequence_number.current = accepted_sequence_number

  if not packet.visited then
    nasdaq_phlxoptions_otto_ouch_v3_0_0.conversation.current.accepted_sequence_number.last = accepted_sequence_number
  end

  return index
end

-- Dissect: Login Accepted Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.login_accepted_packet, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems

nasdaq_phlxoptions_otto_ouch_v3_0_0.debug_packet = {}

-- Calculate size of: Debug Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Debug Text
  local packet_length = buffer(offset + index - 3, 2):uint()
  index = index + packet_length - 1

  return index
end

-- Display: Debug Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Debug Text
  local size_of_debug_text = packet_length - 1

  -- Debug Text: 0 Byte Ascii String
  index, debug_text = nasdaq_phlxoptions_otto_ouch_v3_0_0.debug_text.dissect(buffer, index, packet, parent, size_of_debug_text)

  return index
end

-- Dissect: Debug Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.debug_packet, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

nasdaq_phlxoptions_otto_ouch_v3_0_0.server_payload = {}

-- Dispatch: Server Payload
nasdaq_phlxoptions_otto_ouch_v3_0_0.server_payload.dispatch = {
  ["+"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.debug_packet.dissect,
  ["A"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.login_accepted_packet.dissect,
  ["J"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.login_rejected_packet.dissect,
  ["S"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.sequenced_data_packet.dissect,
  ["H"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.server_heartbeat_packet.dissect,
  ["Z"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.end_of_session_packet.dissect,
}

-- Dissect: Server Payload
nasdaq_phlxoptions_otto_ouch_v3_0_0.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = nasdaq_phlxoptions_otto_ouch_v3_0_0.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Packet Header: Packet header of a packet sent by the server

nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet_header = {}

-- Size: Server Packet Header
nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet_header.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.packet_length.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet_type.size

-- Display: Server Packet Header
nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nasdaq_phlxoptions_otto_ouch_v3_0_0.packet_length.dissect(buffer, index, packet, parent)

  -- Server Packet Type: 1 Byte Ascii String Enum with 6 values
  index, server_packet_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.server_packet_header, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the server

nasdaq_phlxoptions_otto_ouch_v3_0_0.server_soup_bin_tcp_packet = {}

-- Display: Server Soup Bin Tcp Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.server_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Soup Bin Tcp Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.server_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset

  -- Server Packet Header: Struct of 2 fields
  index, server_packet_header = nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 6 branches
  index = nasdaq_phlxoptions_otto_ouch_v3_0_0.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  return index
end

-- Dissect: Server Soup Bin Tcp Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.server_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset + size_of_server_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.server_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_phlxoptions_otto_ouch_v3_0_0.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_soup_bin_tcp_packet)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.server_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_phlxoptions_otto_ouch_v3_0_0.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Soup Bin Tcp Packet
local server_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet_header.size then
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

nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet = {}

-- Verify required size of Tcp packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet_header.size
end

-- Dissect Server Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nasdaq_phlxoptions_otto_ouch_v3_0_0.conversation.data(packet)
  if not packet.visited then
    data.accepted_sequence_number.frames[packet.number] = data.accepted_sequence_number.last
  end
  nasdaq_phlxoptions_otto_ouch_v3_0_0.accepted_sequence_number.current = data.accepted_sequence_number.frames[packet.number]
  nasdaq_phlxoptions_otto_ouch_v3_0_0.conversation.current = data

  local index = 0

  -- Dependency for Server Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Server Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_soup_bin_tcp_packet = server_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.experts.packet_length_too_small, "Server Soup Bin Tcp Packet of "..size_of_server_soup_bin_tcp_packet.." bytes ends inside its Server Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_soup_bin_tcp_packet):tvb()
      index = nasdaq_phlxoptions_otto_ouch_v3_0_0.server_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_server_soup_bin_tcp_packet)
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
-- Logout Request Packet: SoupBinTCP client requests session logout; server completes any in-flight
-- messages then closes. Carries no payload

nasdaq_phlxoptions_otto_ouch_v3_0_0.logout_request_packet = {}

-- Display: Logout Request Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.logout_request_packet.display = function(packet, parent, length)
  return "Logout Request Packet"
end


-- Dissect: Logout Request Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.logout_request_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.logout_request_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Client Heartbeat Packet: SoupBinTCP client sends a heartbeat to indicate the connection is alive;
-- carries no payload

nasdaq_phlxoptions_otto_ouch_v3_0_0.client_heartbeat_packet = {}

-- Display: Client Heartbeat Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.client_heartbeat_packet.display = function(packet, parent, length)
  return "Client Heartbeat Packet"
end


-- Dissect: Client Heartbeat Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.client_heartbeat_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.client_heartbeat_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Subscription Request Message: Subscription Request message allows client to modify the set of
-- optional notification types it receives on the OTTO connection for the current session. Supported
-- on PHLX, ISE, GEMX and MRX. Answered by Subscription Response or Reject.

nasdaq_phlxoptions_otto_ouch_v3_0_0.subscription_request_message = {}

-- Size: Subscription Request Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.subscription_request_message.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_request_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.subscription.size

-- Display: Subscription Request Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.subscription_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Subscription Request Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.subscription_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Firm Id: Alphanumeric
  index, firm_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.dissect(buffer, index, packet, parent)

  -- Cl Request Id: Alphanumeric
  index, cl_request_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_request_id.dissect(buffer, index, packet, parent)

  -- Subscription: Alpha
  index, subscription = nasdaq_phlxoptions_otto_ouch_v3_0_0.subscription.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Subscription Request Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.subscription_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.subscription_request_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.subscription_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.subscription_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.subscription_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Member Kill Switch Request Message: The Member Kill Switch Request is used to block ability to
-- enter new orders, alter existing orders, delete orders, and create complex instruments. Scope of
-- the Kill Switch Request is one firm per request. Answered by Member Kill Switch Notification or
-- Reject.

nasdaq_phlxoptions_otto_ouch_v3_0_0.member_kill_switch_request_message = {}

-- Size: Member Kill Switch Request Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.member_kill_switch_request_message.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_request_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.target_firm_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.kill_action.size

-- Display: Member Kill Switch Request Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.member_kill_switch_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Member Kill Switch Request Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.member_kill_switch_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Firm Id: Alphanumeric
  index, firm_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.dissect(buffer, index, packet, parent)

  -- Cl Request Id: Alphanumeric
  index, cl_request_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_request_id.dissect(buffer, index, packet, parent)

  -- Target Firm Id: Alphanumeric
  index, target_firm_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.target_firm_id.dissect(buffer, index, packet, parent)

  -- Kill Action: Alpha
  index, kill_action = nasdaq_phlxoptions_otto_ouch_v3_0_0.kill_action.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Member Kill Switch Request Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.member_kill_switch_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.member_kill_switch_request_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.member_kill_switch_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.member_kill_switch_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.member_kill_switch_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Splits: Trade Splits [1..10] of Modify Trade: clearing configuration for each party the
-- trade is being split into

nasdaq_phlxoptions_otto_ouch_v3_0_0.trade_splits = {}

-- Size: Trade Splits
nasdaq_phlxoptions_otto_ouch_v3_0_0.trade_splits.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.alloc_qty.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cmta.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.clearing_account.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.occ_account.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cust_acct.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_mpid.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.capacity.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.open_close.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_capacity.size

-- Display: Trade Splits
nasdaq_phlxoptions_otto_ouch_v3_0_0.trade_splits.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Splits
nasdaq_phlxoptions_otto_ouch_v3_0_0.trade_splits.fields = function(buffer, offset, packet, parent, trade_splits_index)
  local index = offset

  -- Implicit Trade Splits Index
  if trade_splits_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.trade_splits_index, trade_splits_index)
    tree.set_generated(iteration)
  end

  -- Alloc Qty: Integer
  index, alloc_qty = nasdaq_phlxoptions_otto_ouch_v3_0_0.alloc_qty.dissect(buffer, index, packet, parent)

  -- Cmta: Integer
  index, cmta = nasdaq_phlxoptions_otto_ouch_v3_0_0.cmta.dissect(buffer, index, packet, parent)

  -- Clearing Account: Alphanumeric
  index, clearing_account = nasdaq_phlxoptions_otto_ouch_v3_0_0.clearing_account.dissect(buffer, index, packet, parent)

  -- Occ Account: Integer
  index, occ_account = nasdaq_phlxoptions_otto_ouch_v3_0_0.occ_account.dissect(buffer, index, packet, parent)

  -- Cust Acct: Alphanumeric
  index, cust_acct = nasdaq_phlxoptions_otto_ouch_v3_0_0.cust_acct.dissect(buffer, index, packet, parent)

  -- Stock Leg Mpid: Alphanumeric
  index, stock_leg_mpid = nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_mpid.dissect(buffer, index, packet, parent)

  -- Capacity: Alpha
  index, capacity = nasdaq_phlxoptions_otto_ouch_v3_0_0.capacity.dissect(buffer, index, packet, parent)

  -- Open Close: Alpha
  index, open_close = nasdaq_phlxoptions_otto_ouch_v3_0_0.open_close.dissect(buffer, index, packet, parent)

  -- Stock Capacity: Alpha
  index, stock_capacity = nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_capacity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Splits
nasdaq_phlxoptions_otto_ouch_v3_0_0.trade_splits.dissect = function(buffer, offset, packet, parent, trade_splits_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.trade_splits, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.trade_splits.fields(buffer, offset, packet, parent, trade_splits_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.trade_splits.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.trade_splits.fields(buffer, offset, packet, parent, trade_splits_index)
  end
end

-- ***********************************************************************
-- Modify Trade Message: The Modify Trade request is used to change clearing information on an
-- existing trade as well as split a trade into multiple components with different clearing
-- assignments. The trade to be changed is identified by the MatchId field. Acknowledged by Modify
-- Trade Response.

nasdaq_phlxoptions_otto_ouch_v3_0_0.modify_trade_message = {}

-- Calculate size of: Modify Trade Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.modify_trade_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_request_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.match_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.side.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.num_splits.size

  -- Calculate field size from count
  local trade_splits_count = buffer(offset + index - 2, 2):uint()
  index = index + trade_splits_count * 33

  return index
end

-- Display: Modify Trade Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.modify_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Trade Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.modify_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Firm Id: Alphanumeric
  index, firm_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Cl Request Id: Alphanumeric
  index, cl_request_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_request_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Alphanumeric
  index, cl_ord_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Cross Id: Integer
  index, cross_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_id.dissect(buffer, index, packet, parent)

  -- Match Id: Integer
  index, match_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.match_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_otto_ouch_v3_0_0.side.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity.dissect(buffer, index, packet, parent)

  -- Num Splits: Integer
  index, num_splits = nasdaq_phlxoptions_otto_ouch_v3_0_0.num_splits.dissect(buffer, index, packet, parent)

  -- Repeating: Trade Splits
  for trade_splits_index = 1, num_splits do
    index, trade_splits = nasdaq_phlxoptions_otto_ouch_v3_0_0.trade_splits.dissect(buffer, index, packet, parent, trade_splits_index)
  end

  return index
end

-- Dissect: Modify Trade Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.modify_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.modify_trade_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.modify_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.modify_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.modify_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Complex Instrument Legs: Leg Definitions (2-10) of Add Complex Instrument

nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_instrument_legs = {}

-- Size: Complex Instrument Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_instrument_legs.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_type.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_instrument_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_side.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_ratio.size

-- Display: Complex Instrument Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_instrument_legs.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Instrument Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_instrument_legs.fields = function(buffer, offset, packet, parent, complex_instrument_legs_index)
  local index = offset

  -- Implicit Complex Instrument Legs Index
  if complex_instrument_legs_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.complex_instrument_legs_index, complex_instrument_legs_index)
    tree.set_generated(iteration)
  end

  -- Leg Type: Alpha
  index, leg_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_type.dissect(buffer, index, packet, parent)

  -- Leg Instrument Id: Integer
  index, leg_instrument_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_instrument_id.dissect(buffer, index, packet, parent)

  -- Leg Side: Alpha
  index, leg_side = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_side.dissect(buffer, index, packet, parent)

  -- Leg Ratio: Integer
  index, leg_ratio = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_ratio.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Instrument Legs
nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_instrument_legs.dissect = function(buffer, offset, packet, parent, complex_instrument_legs_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.complex_instrument_legs, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_instrument_legs.fields(buffer, offset, packet, parent, complex_instrument_legs_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_instrument_legs.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_instrument_legs.fields(buffer, offset, packet, parent, complex_instrument_legs_index)
  end
end

-- ***********************************************************************
-- Add Complex Instrument Message: This is a variable length message where length is controlled by
-- the number of legs in the instrument. Results in Add Complex Instrument Response and Complex
-- Instrument Directory messages, or a Reject.

nasdaq_phlxoptions_otto_ouch_v3_0_0.add_complex_instrument_message = {}

-- Calculate size of: Add Complex Instrument Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.add_complex_instrument_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_request_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.product_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.product_name.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.num_legs.size

  -- Calculate field size from count
  local complex_instrument_legs_count = buffer(offset + index - 1, 1):uint()
  index = index + complex_instrument_legs_count * 8

  return index
end

-- Display: Add Complex Instrument Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.add_complex_instrument_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Complex Instrument Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.add_complex_instrument_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Firm Id: Alphanumeric
  index, firm_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.dissect(buffer, index, packet, parent)

  -- Cl Request Id: Alphanumeric
  index, cl_request_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_request_id.dissect(buffer, index, packet, parent)

  -- Product Id: Integer
  index, product_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.product_id.dissect(buffer, index, packet, parent)

  -- Product Name: Alphanumeric
  index, product_name = nasdaq_phlxoptions_otto_ouch_v3_0_0.product_name.dissect(buffer, index, packet, parent)

  -- Num Legs: Integer
  index, num_legs = nasdaq_phlxoptions_otto_ouch_v3_0_0.num_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Complex Instrument Legs
  for complex_instrument_legs_index = 1, num_legs do
    index, complex_instrument_legs = nasdaq_phlxoptions_otto_ouch_v3_0_0.complex_instrument_legs.dissect(buffer, index, packet, parent, complex_instrument_legs_index)
  end

  return index
end

-- Dissect: Add Complex Instrument Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.add_complex_instrument_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.add_complex_instrument_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.add_complex_instrument_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.add_complex_instrument_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.add_complex_instrument_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Flex Leg Prices: Leg Definitions (1-10) of New Order (Long Form) and New Cross Order: Leg Prices
-- on Flex instruments, to be used for Leg Deltas on the Delta-Adjusted At Close feature

nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_leg_prices = {}

-- Size: Flex Leg Prices
nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_leg_prices.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_prices.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_8.size

-- Display: Flex Leg Prices
nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_leg_prices.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Flex Leg Prices
nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_leg_prices.fields = function(buffer, offset, packet, parent, flex_leg_prices_index)
  local index = offset

  -- Implicit Flex Leg Prices Index
  if flex_leg_prices_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.flex_leg_prices_index, flex_leg_prices_index)
    tree.set_generated(iteration)
  end

  -- Leg Prices: Integer
  index, leg_prices = nasdaq_phlxoptions_otto_ouch_v3_0_0.leg_prices.dissect(buffer, index, packet, parent)

  -- Reserved 8: Integer
  if show.padding then
    index, reserved_8 = nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_8.size
  end

  return index
end

-- Dissect: Flex Leg Prices
nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_leg_prices.dissect = function(buffer, offset, packet, parent, flex_leg_prices_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.flex_leg_prices, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_leg_prices.fields(buffer, offset, packet, parent, flex_leg_prices_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_leg_prices.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_leg_prices.fields(buffer, offset, packet, parent, flex_leg_prices_index)
  end
end

-- ***********************************************************************
-- New Cross Order Message: Cross Order message allows specifying two opposite sides to trade
-- against each other. The primary side of the order is exposed in an auction if CrossType is set to
-- A (Auction). Other cross types (QCC and CCC) trade the two sides without market exposure. The
-- Primary Side and Contra Side blocks of the document are carried as Primary and Contra prefixed
-- fields.

nasdaq_phlxoptions_otto_ouch_v3_0_0.new_cross_order_message = {}

-- Calculate size of: New Cross Order Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.new_cross_order_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_type.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_alloc_pct.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.side.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.iso.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.price_protection.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.effective_time.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.disclosure_mask.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_duration.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_9.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cl_ord_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cmta.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_clearing_account.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_occ_account.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cust_acct.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_price.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_quantity.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_capacity.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_position_effect_mask.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_leg_short_sale.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_leg_mpid.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_capacity.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cl_ord_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cmta.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_clearing_account.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_occ_account.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cust_acct.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_order_type.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_price.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_quantity.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_capacity.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_position_effect_mask.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_leg_short_sale.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_leg_mpid.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_capacity.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.number_of_flex_legs.size

  -- Calculate field size from count
  local flex_leg_prices_count = buffer(offset + index - 1, 1):uint()
  index = index + flex_leg_prices_count * 16

  return index
end

-- Display: New Cross Order Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.new_cross_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Cross Order Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.new_cross_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Firm Id: Alphanumeric
  index, firm_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Cross Type: Alpha
  index, cross_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.cross_type.dissect(buffer, index, packet, parent)

  -- Auction Type: Alpha
  index, auction_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.dissect(buffer, index, packet, parent)

  -- Auction Alloc Pct: Integer
  index, auction_alloc_pct = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_alloc_pct.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_otto_ouch_v3_0_0.side.dissect(buffer, index, packet, parent)

  -- Iso: Alpha
  index, iso = nasdaq_phlxoptions_otto_ouch_v3_0_0.iso.dissect(buffer, index, packet, parent)

  -- Price Protection: Alpha
  index, price_protection = nasdaq_phlxoptions_otto_ouch_v3_0_0.price_protection.dissect(buffer, index, packet, parent)

  -- Effective Time: Integer
  index, effective_time = nasdaq_phlxoptions_otto_ouch_v3_0_0.effective_time.dissect(buffer, index, packet, parent)

  -- Disclosure Mask: Integer
  index, disclosure_mask = nasdaq_phlxoptions_otto_ouch_v3_0_0.disclosure_mask.dissect(buffer, index, packet, parent)

  -- Auction Duration: Integer
  index, auction_duration = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_duration.dissect(buffer, index, packet, parent)

  -- Reserved 9: Integer
  if show.padding then
    index, reserved_9 = nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_9.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_9.size
  end

  -- Primary Cl Ord Id: Alphanumeric
  index, primary_cl_ord_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Primary Cmta: Integer
  index, primary_cmta = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cmta.dissect(buffer, index, packet, parent)

  -- Primary Clearing Account: Alphanumeric
  index, primary_clearing_account = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_clearing_account.dissect(buffer, index, packet, parent)

  -- Primary Occ Account: Integer
  index, primary_occ_account = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_occ_account.dissect(buffer, index, packet, parent)

  -- Primary Cust Acct: Alphanumeric
  index, primary_cust_acct = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_cust_acct.dissect(buffer, index, packet, parent)

  -- Primary Price: Integer
  index, primary_price = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_price.dissect(buffer, index, packet, parent)

  -- Primary Quantity: Integer
  index, primary_quantity = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_quantity.dissect(buffer, index, packet, parent)

  -- Primary Capacity: Alpha
  index, primary_capacity = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_capacity.dissect(buffer, index, packet, parent)

  -- Primary Position Effect Mask: Integer
  index, primary_position_effect_mask = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_position_effect_mask.dissect(buffer, index, packet, parent)

  -- Primary Stock Leg Short Sale: Alpha
  index, primary_stock_leg_short_sale = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_leg_short_sale.dissect(buffer, index, packet, parent)

  -- Primary Stock Leg Mpid: Alphanumeric
  index, primary_stock_leg_mpid = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_leg_mpid.dissect(buffer, index, packet, parent)

  -- Primary Stock Capacity: Alpha
  index, primary_stock_capacity = nasdaq_phlxoptions_otto_ouch_v3_0_0.primary_stock_capacity.dissect(buffer, index, packet, parent)

  -- Contra Cl Ord Id: Alphanumeric
  index, contra_cl_ord_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Contra Cmta: Integer
  index, contra_cmta = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cmta.dissect(buffer, index, packet, parent)

  -- Contra Clearing Account: Alphanumeric
  index, contra_clearing_account = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_clearing_account.dissect(buffer, index, packet, parent)

  -- Contra Occ Account: Integer
  index, contra_occ_account = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_occ_account.dissect(buffer, index, packet, parent)

  -- Contra Cust Acct: Alphanumeric
  index, contra_cust_acct = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_cust_acct.dissect(buffer, index, packet, parent)

  -- Contra Order Type: Alpha
  index, contra_order_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_order_type.dissect(buffer, index, packet, parent)

  -- Contra Price: Integer
  index, contra_price = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_price.dissect(buffer, index, packet, parent)

  -- Contra Quantity: Integer
  index, contra_quantity = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_quantity.dissect(buffer, index, packet, parent)

  -- Contra Capacity: Alpha
  index, contra_capacity = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_capacity.dissect(buffer, index, packet, parent)

  -- Contra Position Effect Mask: Integer
  index, contra_position_effect_mask = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_position_effect_mask.dissect(buffer, index, packet, parent)

  -- Contra Stock Leg Short Sale: Alpha
  index, contra_stock_leg_short_sale = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_leg_short_sale.dissect(buffer, index, packet, parent)

  -- Contra Stock Leg Mpid: Alphanumeric
  index, contra_stock_leg_mpid = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_leg_mpid.dissect(buffer, index, packet, parent)

  -- Contra Stock Capacity: Alpha
  index, contra_stock_capacity = nasdaq_phlxoptions_otto_ouch_v3_0_0.contra_stock_capacity.dissect(buffer, index, packet, parent)

  -- Number Of Flex Legs: Integer
  index, number_of_flex_legs = nasdaq_phlxoptions_otto_ouch_v3_0_0.number_of_flex_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Flex Leg Prices
  for flex_leg_prices_index = 1, number_of_flex_legs do
    index, flex_leg_prices = nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_leg_prices.dissect(buffer, index, packet, parent, flex_leg_prices_index)
  end

  return index
end

-- Dissect: New Cross Order Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.new_cross_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.new_cross_order_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.new_cross_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.new_cross_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.new_cross_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Mass Cancel Message: This message is used to mass-delete multiple open orders based on the
-- specified Scope. The sequence of Order Canceled messages is terminated with a single Mass Cancel
-- Response.

nasdaq_phlxoptions_otto_ouch_v3_0_0.mass_cancel_message = {}

-- Size: Mass Cancel Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.mass_cancel_message.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_request_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_type.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.scope.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.product_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.underlying_symbol.size

-- Display: Mass Cancel Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.mass_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.mass_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Firm Id: Alphanumeric
  index, firm_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.dissect(buffer, index, packet, parent)

  -- Cl Request Id: Alphanumeric
  index, cl_request_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_request_id.dissect(buffer, index, packet, parent)

  -- Instrument Type: Alpha
  index, instrument_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_type.dissect(buffer, index, packet, parent)

  -- Scope: Alpha
  index, scope = nasdaq_phlxoptions_otto_ouch_v3_0_0.scope.dissect(buffer, index, packet, parent)

  -- Product Id: Integer
  index, product_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.product_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alpha
  index, underlying_symbol = nasdaq_phlxoptions_otto_ouch_v3_0_0.underlying_symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.mass_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.mass_cancel_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.mass_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.mass_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.mass_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cancel Order Message: Cancel Order by Client ID. Deletes a single simple order, a single complex
-- order, or a Cross Order (terminating an ongoing auction). The order to be deleted is identified
-- by the ClOrdId field.

nasdaq_phlxoptions_otto_ouch_v3_0_0.cancel_order_message = {}

-- Size: Cancel Order Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.cancel_order_message.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.size

-- Display: Cancel Order Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.cancel_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Order Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.cancel_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Firm Id: Alphanumeric
  index, firm_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Alphanumeric
  index, cl_ord_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Order Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.cancel_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.cancel_order_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.cancel_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.cancel_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.cancel_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Replace Order Message: Replace Order message is used to modify an existing order for both simple
-- and complex instruments. It can also be used to alter price of the contra side of Cross Orders.
-- The order to be replaced is identified by OrigClOrdId.

nasdaq_phlxoptions_otto_ouch_v3_0_0.replace_order_message = {}

-- Size: Replace Order Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.replace_order_message.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.orig_cl_ord_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.order_type.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.price.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.tif.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cust_acct.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.price_protection.size

-- Display: Replace Order Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.replace_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replace Order Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.replace_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Firm Id: Alphanumeric
  index, firm_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Alphanumeric
  index, orig_cl_ord_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Alphanumeric
  index, cl_ord_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity.dissect(buffer, index, packet, parent)

  -- Order Type: Alpha
  index, order_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_type.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = nasdaq_phlxoptions_otto_ouch_v3_0_0.price.dissect(buffer, index, packet, parent)

  -- Tif: Alpha
  index, tif = nasdaq_phlxoptions_otto_ouch_v3_0_0.tif.dissect(buffer, index, packet, parent)

  -- Cust Acct: Alphanumeric
  index, cust_acct = nasdaq_phlxoptions_otto_ouch_v3_0_0.cust_acct.dissect(buffer, index, packet, parent)

  -- Price Protection: Alpha
  index, price_protection = nasdaq_phlxoptions_otto_ouch_v3_0_0.price_protection.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replace Order Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.replace_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.replace_order_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.replace_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.replace_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.replace_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Order Short Form Message: Short format of the New Order request is a compact message (50
-- bytes) with limited flexibility: simple and multi-leg instruments, quantity up to 65535, auction
-- responses, default clearing configuration for the Firm. Acknowledged by Order Accepted (Short
-- Form).

nasdaq_phlxoptions_otto_ouch_v3_0_0.new_order_short_form_message = {}

-- Size: New Order Short Form Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.new_order_short_form_message.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.alo_inst.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.iso.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.side.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.order_type.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.price.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity_short.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.tif.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.capacity.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_id.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.price_protection.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.position_effect_mask.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_capacity.size

-- Display: New Order Short Form Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.new_order_short_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Short Form Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.new_order_short_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Firm Id: Alphanumeric
  index, firm_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Alphanumeric
  index, cl_ord_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Alo Inst: Alpha
  index, alo_inst = nasdaq_phlxoptions_otto_ouch_v3_0_0.alo_inst.dissect(buffer, index, packet, parent)

  -- Iso: Alpha
  index, iso = nasdaq_phlxoptions_otto_ouch_v3_0_0.iso.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_otto_ouch_v3_0_0.side.dissect(buffer, index, packet, parent)

  -- Order Type: Alpha
  index, order_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_type.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = nasdaq_phlxoptions_otto_ouch_v3_0_0.price.dissect(buffer, index, packet, parent)

  -- Quantity Short: Integer
  index, quantity_short = nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity_short.dissect(buffer, index, packet, parent)

  -- Tif: Alpha
  index, tif = nasdaq_phlxoptions_otto_ouch_v3_0_0.tif.dissect(buffer, index, packet, parent)

  -- Capacity: Alpha
  index, capacity = nasdaq_phlxoptions_otto_ouch_v3_0_0.capacity.dissect(buffer, index, packet, parent)

  -- Auction Type: Alpha
  index, auction_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_id.dissect(buffer, index, packet, parent)

  -- Price Protection: Alpha
  index, price_protection = nasdaq_phlxoptions_otto_ouch_v3_0_0.price_protection.dissect(buffer, index, packet, parent)

  -- Position Effect Mask: Integer
  index, position_effect_mask = nasdaq_phlxoptions_otto_ouch_v3_0_0.position_effect_mask.dissect(buffer, index, packet, parent)

  -- Stock Capacity: Alpha
  index, stock_capacity = nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_capacity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Short Form Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.new_order_short_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.new_order_short_form_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.new_order_short_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.new_order_short_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.new_order_short_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- New Order Long Form Message: Long form of the New Order request provides full flexibility of
-- configuring order attributes: simple and multi-leg instruments (up to 10 legs), clearing
-- overrides, preferenced, AON/FOK, reserve and attributable orders, one-sided auction initiation
-- (Block, Exposure and Flex auctions), auction responses and Do Not Trade Through orders.
-- Acknowledged by Order Accepted (Long Form).

nasdaq_phlxoptions_otto_ouch_v3_0_0.new_order_long_form_message = {}

-- Calculate size of: New Order Long Form Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.new_order_long_form_message.size = function(buffer, offset)
  local index = 0

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.cmta.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.clearing_account.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.occ_account.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.cust_acct.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.preferred_party.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.alo_inst.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.iso.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.side.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.order_type.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.price.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.min_qty.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.tif.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.capacity.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_id.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_duration.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.disclosure_mask.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.price_protection.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.display_qty.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.display_when.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.display_method.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.display_low_qty.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.display_high_qty.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.position_effect_mask.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_short_sale.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_mpid.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_capacity.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_9.size

  index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.number_of_flex_legs.size

  -- Calculate field size from count
  local flex_leg_prices_count = buffer(offset + index - 1, 1):uint()
  index = index + flex_leg_prices_count * 16

  return index
end

-- Display: New Order Long Form Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.new_order_long_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Long Form Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.new_order_long_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Firm Id: Alphanumeric
  index, firm_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.firm_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.instrument_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Alphanumeric
  index, cl_ord_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Cmta: Integer
  index, cmta = nasdaq_phlxoptions_otto_ouch_v3_0_0.cmta.dissect(buffer, index, packet, parent)

  -- Clearing Account: Alphanumeric
  index, clearing_account = nasdaq_phlxoptions_otto_ouch_v3_0_0.clearing_account.dissect(buffer, index, packet, parent)

  -- Occ Account: Integer
  index, occ_account = nasdaq_phlxoptions_otto_ouch_v3_0_0.occ_account.dissect(buffer, index, packet, parent)

  -- Cust Acct: Alphanumeric
  index, cust_acct = nasdaq_phlxoptions_otto_ouch_v3_0_0.cust_acct.dissect(buffer, index, packet, parent)

  -- Preferred Party: Alpha
  index, preferred_party = nasdaq_phlxoptions_otto_ouch_v3_0_0.preferred_party.dissect(buffer, index, packet, parent)

  -- Alo Inst: Alpha
  index, alo_inst = nasdaq_phlxoptions_otto_ouch_v3_0_0.alo_inst.dissect(buffer, index, packet, parent)

  -- Iso: Alpha
  index, iso = nasdaq_phlxoptions_otto_ouch_v3_0_0.iso.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_phlxoptions_otto_ouch_v3_0_0.side.dissect(buffer, index, packet, parent)

  -- Order Type: Alpha
  index, order_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.order_type.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = nasdaq_phlxoptions_otto_ouch_v3_0_0.price.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = nasdaq_phlxoptions_otto_ouch_v3_0_0.quantity.dissect(buffer, index, packet, parent)

  -- Min Qty: Integer
  index, min_qty = nasdaq_phlxoptions_otto_ouch_v3_0_0.min_qty.dissect(buffer, index, packet, parent)

  -- Tif: Alpha
  index, tif = nasdaq_phlxoptions_otto_ouch_v3_0_0.tif.dissect(buffer, index, packet, parent)

  -- Capacity: Alpha
  index, capacity = nasdaq_phlxoptions_otto_ouch_v3_0_0.capacity.dissect(buffer, index, packet, parent)

  -- Auction Type: Alpha
  index, auction_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_type.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_id.dissect(buffer, index, packet, parent)

  -- Auction Duration: Integer
  index, auction_duration = nasdaq_phlxoptions_otto_ouch_v3_0_0.auction_duration.dissect(buffer, index, packet, parent)

  -- Disclosure Mask: Integer
  index, disclosure_mask = nasdaq_phlxoptions_otto_ouch_v3_0_0.disclosure_mask.dissect(buffer, index, packet, parent)

  -- Price Protection: Alpha
  index, price_protection = nasdaq_phlxoptions_otto_ouch_v3_0_0.price_protection.dissect(buffer, index, packet, parent)

  -- Display Qty: Integer
  index, display_qty = nasdaq_phlxoptions_otto_ouch_v3_0_0.display_qty.dissect(buffer, index, packet, parent)

  -- Display When: Alpha
  index, display_when = nasdaq_phlxoptions_otto_ouch_v3_0_0.display_when.dissect(buffer, index, packet, parent)

  -- Display Method: Alpha
  index, display_method = nasdaq_phlxoptions_otto_ouch_v3_0_0.display_method.dissect(buffer, index, packet, parent)

  -- Display Low Qty: Integer
  index, display_low_qty = nasdaq_phlxoptions_otto_ouch_v3_0_0.display_low_qty.dissect(buffer, index, packet, parent)

  -- Display High Qty: Integer
  index, display_high_qty = nasdaq_phlxoptions_otto_ouch_v3_0_0.display_high_qty.dissect(buffer, index, packet, parent)

  -- Position Effect Mask: Integer
  index, position_effect_mask = nasdaq_phlxoptions_otto_ouch_v3_0_0.position_effect_mask.dissect(buffer, index, packet, parent)

  -- Stock Leg Short Sale: Alpha
  index, stock_leg_short_sale = nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_short_sale.dissect(buffer, index, packet, parent)

  -- Stock Leg Mpid: Alphanumeric
  index, stock_leg_mpid = nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_leg_mpid.dissect(buffer, index, packet, parent)

  -- Stock Capacity: Alpha
  index, stock_capacity = nasdaq_phlxoptions_otto_ouch_v3_0_0.stock_capacity.dissect(buffer, index, packet, parent)

  -- Reserved 9: Integer
  if show.padding then
    index, reserved_9 = nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_9.dissect(buffer, index, packet, parent)
  else
    index = index + nasdaq_phlxoptions_otto_ouch_v3_0_0.reserved_9.size
  end

  -- Number Of Flex Legs: Integer
  index, number_of_flex_legs = nasdaq_phlxoptions_otto_ouch_v3_0_0.number_of_flex_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Flex Leg Prices
  for flex_leg_prices_index = 1, number_of_flex_legs do
    index, flex_leg_prices = nasdaq_phlxoptions_otto_ouch_v3_0_0.flex_leg_prices.dissect(buffer, index, packet, parent, flex_leg_prices_index)
  end

  return index
end

-- Dissect: New Order Long Form Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.new_order_long_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.new_order_long_form_message, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.new_order_long_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.new_order_long_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.new_order_long_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unsequenced Message: The unsequenced (client to server) message carried by the packet, opaque
-- bytes unless an application source dispatches it

nasdaq_phlxoptions_otto_ouch_v3_0_0.unsequenced_message = {}

-- Dispatch: Unsequenced Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.unsequenced_message.dispatch = {
  ["A"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.new_order_long_form_message.dissect,
  ["B"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.new_order_short_form_message.dissect,
  ["R"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.replace_order_message.dissect,
  ["C"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.cancel_order_message.dissect,
  ["U"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.mass_cancel_message.dissect,
  ["X"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.new_cross_order_message.dissect,
  ["S"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.add_complex_instrument_message.dissect,
  ["M"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.modify_trade_message.dissect,
  ["K"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.member_kill_switch_request_message.dissect,
  ["F"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.subscription_request_message.dissect,
}

-- Dissect: Unsequenced Message
nasdaq_phlxoptions_otto_ouch_v3_0_0.unsequenced_message.dissect = function(buffer, offset, packet, parent, unsequenced_message_type)
  local dissect = nasdaq_phlxoptions_otto_ouch_v3_0_0.unsequenced_message.dispatch[unsequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server

nasdaq_phlxoptions_otto_ouch_v3_0_0.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Unsequenced Data Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String Enum with 10 values
  index, unsequenced_message_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Unsequenced Message: Runtime Type with 10 branches
  index = nasdaq_phlxoptions_otto_ouch_v3_0_0.unsequenced_message.dissect(buffer, index, packet, parent, unsequenced_message_type)

  return index
end

-- Dissect: Unsequenced Data Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = nasdaq_phlxoptions_otto_ouch_v3_0_0.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_phlxoptions_otto_ouch_v3_0_0.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_phlxoptions_otto_ouch_v3_0_0.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Request Packet: The SoupBinTCP client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server

nasdaq_phlxoptions_otto_ouch_v3_0_0.login_request_packet = {}

-- Size: Login Request Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.login_request_packet.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.username.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.password.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.requested_session.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.requested_sequence_number.size

-- Display: Login Request Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = nasdaq_phlxoptions_otto_ouch_v3_0_0.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = nasdaq_phlxoptions_otto_ouch_v3_0_0.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = nasdaq_phlxoptions_otto_ouch_v3_0_0.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = nasdaq_phlxoptions_otto_ouch_v3_0_0.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.login_request_packet, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

nasdaq_phlxoptions_otto_ouch_v3_0_0.client_payload = {}

-- Dispatch: Client Payload
nasdaq_phlxoptions_otto_ouch_v3_0_0.client_payload.dispatch = {
  ["+"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.debug_packet.dissect,
  ["L"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.login_request_packet.dissect,
  ["U"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.unsequenced_data_packet.dissect,
  ["R"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.client_heartbeat_packet.dissect,
  ["O"] = nasdaq_phlxoptions_otto_ouch_v3_0_0.logout_request_packet.dissect,
}

-- Dissect: Client Payload
nasdaq_phlxoptions_otto_ouch_v3_0_0.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = nasdaq_phlxoptions_otto_ouch_v3_0_0.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Packet Header: Packet header of a packet sent by the client

nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet_header = {}

-- Size: Client Packet Header
nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet_header.size =
  nasdaq_phlxoptions_otto_ouch_v3_0_0.packet_length.size + 
  nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet_type.size

-- Display: Client Packet Header
nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nasdaq_phlxoptions_otto_ouch_v3_0_0.packet_length.dissect(buffer, index, packet, parent)

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.client_packet_header, buffer(offset, 0))
    local index = nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the client

nasdaq_phlxoptions_otto_ouch_v3_0_0.client_soup_bin_tcp_packet = {}

-- Display: Client Soup Bin Tcp Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.client_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Soup Bin Tcp Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.client_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset

  -- Client Packet Header: Struct of 2 fields
  index, client_packet_header = nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 5 branches
  index = nasdaq_phlxoptions_otto_ouch_v3_0_0.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  return index
end

-- Dissect: Client Soup Bin Tcp Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.client_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset + size_of_client_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.fields.client_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_phlxoptions_otto_ouch_v3_0_0.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_soup_bin_tcp_packet)
    local display = nasdaq_phlxoptions_otto_ouch_v3_0_0.client_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_phlxoptions_otto_ouch_v3_0_0.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Soup Bin Tcp Packet
local client_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet_header.size then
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

nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet = {}

-- Verify required size of Tcp packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet_header.size
end

-- Dissect Client Packet
nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Client Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_soup_bin_tcp_packet = client_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.experts.packet_length_too_small, "Client Soup Bin Tcp Packet of "..size_of_client_soup_bin_tcp_packet.." bytes ends inside its Client Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_soup_bin_tcp_packet):tvb()
      index = nasdaq_phlxoptions_otto_ouch_v3_0_0.client_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_client_soup_bin_tcp_packet)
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
function omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.init()
  nasdaq_phlxoptions_otto_ouch_v3_0_0.accepted_sequence_number.current = nil
  nasdaq_phlxoptions_otto_ouch_v3_0_0.conversation.current = nil
  nasdaq_phlxoptions_otto_ouch_v3_0_0.conversation.flows = {}
end

-- Connection roles for Nasdaq PhlxOptions Otto Ouch 3.0.0: Client is the initiator, Server is the acceptor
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
nasdaq_phlxoptions_otto_ouch_v3_0_0.role = function(packet, buffer)
  if omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.acceptor_port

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
    if buffer ~= nil and not nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet.fingerprint(buffer) and nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.prefs.swap_sides then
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
nasdaq_phlxoptions_otto_ouch_v3_0_0.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Nasdaq PhlxOptions Otto Ouch 3.0.0
function omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.name

  local role = nasdaq_phlxoptions_otto_ouch_v3_0_0.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0, buffer(), omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.description, "("..buffer:len().." Bytes)")
    return nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_phlxoptions_otto_ouch_v3_0_0, buffer(), omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.description, "("..buffer:len().." Bytes)")
  return nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet.fingerprint = function(buffer)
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

  -- Client Heartbeat Packet
  if client_packet_type == "R" then
    return true
  end

  -- Logout Request Packet
  if client_packet_type == "O" then
    return true
  end

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet.fingerprint = function(buffer)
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

  -- Server Heartbeat Packet
  if server_packet_type == "H" then
    return true
  end

  -- End Of Session Packet
  if server_packet_type == "Z" then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq PhlxOptions Otto Ouch 3.0.0 (Tcp)
local function omi_nasdaq_phlxoptions_otto_ouch_v3_0_0_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not nasdaq_phlxoptions_otto_ouch_v3_0_0.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_phlxoptions_otto_ouch_v3_0_0
  omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq PhlxOptions Otto Ouch 3.0.0 (Tcp)
local function omi_nasdaq_phlxoptions_otto_ouch_v3_0_0_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not nasdaq_phlxoptions_otto_ouch_v3_0_0.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_phlxoptions_otto_ouch_v3_0_0
  omi_nasdaq_phlxoptions_otto_ouch_v3_0_0.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq PhlxOptions Otto Ouch 3.0.0 (Tcp): apply the heuristic of the sender's connection role
local function omi_nasdaq_phlxoptions_otto_ouch_v3_0_0_tcp_heuristic(buffer, packet, parent)
  local role = nasdaq_phlxoptions_otto_ouch_v3_0_0.role(packet)
  local initiator = omi_nasdaq_phlxoptions_otto_ouch_v3_0_0_tcp_initiator_heuristic
  local acceptor = omi_nasdaq_phlxoptions_otto_ouch_v3_0_0_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  nasdaq_phlxoptions_otto_ouch_v3_0_0.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  nasdaq_phlxoptions_otto_ouch_v3_0_0.swap(packet)

  return false
end

-- Register Heuristics for Nasdaq PhlxOptions Otto Ouch 3.0.0
omi_nasdaq_phlxoptions_otto_ouch_v3_0_0:register_heuristic("tcp", omi_nasdaq_phlxoptions_otto_ouch_v3_0_0_tcp_heuristic)

-- Register Nasdaq PhlxOptions Otto Ouch 3.0.0 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nasdaq_phlxoptions_otto_ouch_v3_0_0)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 3.0.0
--   Date: Monday, August 17, 2026
--   Specification: Options_OTTO.pdf
--   Specification: Options_ETH_OTTO (2026-11-28).pdf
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
