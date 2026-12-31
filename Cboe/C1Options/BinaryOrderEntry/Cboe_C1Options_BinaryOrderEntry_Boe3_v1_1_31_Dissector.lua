-----------------------------------------------------------------------
-- Cboe C1Options BinaryOrderEntry Boe3 v1.1.31 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 1.1.31
--   Publication: Monday, December 14, 2026
--   Model: Cboe.C1Options.BinaryOrderEntry.Boe3.v1.1.31
--   Specification: technical-specifications-cboe-titanium-u-s-options-boev3-specification (2026-12-14).pdf
--
-- Script:
--   Compiler: 2.0
--   License: GPL-2.0-or-later
--   Authors: Omi Developers
--
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify.
--
-- This dissector code is contributed to The Open Markets Initiative under
-- the license noted above.
--   https://openmarketsinitiative.com
--
-- Copyright (c) 2026 Scaled Sources LLC.
--   https://www.scaledsources.com
--
-----------------------------------------------------------------------

-- Cboe C1Options BinaryOrderEntry Boe3 1.1.31 Protocol
local omi_cboe_c1options_binaryorderentry_boe3_v1_1_31 = Proto("Omi.Cboe.C1Options.BinaryOrderEntry.Boe3.v1.1.31", "Cboe C1Options BinaryOrderEntry Boe3 1.1.31")

-- Protocol table
local cboe_c1options_binaryorderentry_boe3_v1_1_31 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe C1Options BinaryOrderEntry Boe3 1.1.31 Fields
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.account = ProtoField.new("Account", "cboe.c1options.binaryorderentry.boe3.v1.1.31.account", ftypes.STRING, nil, nil, nil, "Reflected back on execution reports associated with this order")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.acknowledgement_allocation = ProtoField.new("Acknowledgement Allocation", "cboe.c1options.binaryorderentry.boe3.v1.1.31.acknowledgementallocation", ftypes.STRING)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.acknowledgement_style = ProtoField.new("Acknowledgement Style", "cboe.c1options.binaryorderentry.boe3.v1.1.31.acknowledgementstyle", ftypes.STRING)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.alloc_cnt = ProtoField.new("Alloc Cnt", "cboe.c1options.binaryorderentry.boe3.v1.1.31.alloccnt", ftypes.UINT8, nil, nil, nil, "Number of allocation party repeating groups in the message")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.alloc_leg_cnt = ProtoField.new("Alloc Leg Cnt", "cboe.c1options.binaryorderentry.boe3.v1.1.31.alloclegcnt", ftypes.UINT8, nil, nil, nil, "Total number of leg details in the message")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.alloc_qty = ProtoField.new("Alloc Qty", "cboe.c1options.binaryorderentry.boe3.v1.1.31.allocqty", ftypes.UINT32, nil, nil, nil, "Number of contracts for this party")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.allocation = ProtoField.new("Allocation", "cboe.c1options.binaryorderentry.boe3.v1.1.31.allocation", ftypes.STRING)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.allocation_cancelled = ProtoField.new("Allocation Cancelled", "cboe.c1options.binaryorderentry.boe3.v1.1.31.allocationcancelled", ftypes.STRING)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.attributed_quote = ProtoField.new("Attributed Quote", "cboe.c1options.binaryorderentry.boe3.v1.1.31.attributedquote", ftypes.STRING, nil, nil, nil, "Allows for an order to be attributed to a firm's Executing Broker ID in Cboe market data feeds")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.auction_id = ProtoField.new("Auction Id", "cboe.c1options.binaryorderentry.boe3.v1.1.31.auctionid", ftypes.UINT64, nil, nil, nil, "Auction order identifier supplied by Cboe")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.auto_match = ProtoField.new("Auto Match", "cboe.c1options.binaryorderentry.boe3.v1.1.31.automatch", ftypes.STRING, nil, nil, nil, "Better-priced responses will be matched by the Contra side")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.auto_match_price = ProtoField.new("Auto Match Price", "cboe.c1options.binaryorderentry.boe3.v1.1.31.automatchprice", ftypes.DOUBLE, nil, nil, nil, "Sets the limit price at which the Contra Order will Auto Match")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.base_liquidity_indicator = ProtoField.new("Base Liquidity Indicator", "cboe.c1options.binaryorderentry.boe3.v1.1.31.baseliquidityindicator", ftypes.STRING, nil, nil, nil, "Indicates whether the trade added or removed liquidity")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cancel_orig_on_reject = ProtoField.new("Cancel Orig On Reject", "cboe.c1options.binaryorderentry.boe3.v1.1.31.cancelorigonreject", ftypes.STRING, nil, nil, nil, "Indicates handling of original order on failure to modify")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cancel_reason = ProtoField.new("Cancel Reason", "cboe.c1options.binaryorderentry.boe3.v1.1.31.cancelreason", ftypes.STRING, nil, nil, nil, "Single character code for the cancellation reason")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cancel_reject_reason = ProtoField.new("Cancel Reject Reason", "cboe.c1options.binaryorderentry.boe3.v1.1.31.cancelrejectreason", ftypes.STRING, nil, nil, nil, "Single character code for the cancel rejection reason")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cancel_sub_reason = ProtoField.new("Cancel Sub Reason", "cboe.c1options.binaryorderentry.boe3.v1.1.31.cancelsubreason", ftypes.STRING, nil, nil, nil, "Single character code for the cancellation sub-reason")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cancelled_order_count = ProtoField.new("Cancelled Order Count", "cboe.c1options.binaryorderentry.boe3.v1.1.31.cancelledordercount", ftypes.UINT32, nil, nil, nil, "Number of orders cancelled by the mass cancel or purge operation")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.capacity = ProtoField.new("Capacity", "cboe.c1options.binaryorderentry.boe3.v1.1.31.capacity", ftypes.STRING, nil, nil, nil, "The capacity of the order")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cfi_code = ProtoField.new("Cfi Code", "cboe.c1options.binaryorderentry.boe3.v1.1.31.cficode", ftypes.STRING, nil, nil, nil, "CFI Code for leg")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cl_ord_id = ProtoField.new("Cl Ord Id", "cboe.c1options.binaryorderentry.boe3.v1.1.31.clordid", ftypes.STRING, nil, nil, nil, "ID chosen by the client")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.clearing_account = ProtoField.new("Clearing Account", "cboe.c1options.binaryorderentry.boe3.v1.1.31.clearingaccount", ftypes.STRING, nil, nil, nil, "Corresponds to OnBehalfOfSubID (116) and ClearingAccount (440) in")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.clearing_firm = ProtoField.new("Clearing Firm", "cboe.c1options.binaryorderentry.boe3.v1.1.31.clearingfirm", ftypes.STRING, nil, nil, nil, "EFID that will clear the trade")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.clearing_firm_filter = ProtoField.new("Clearing Firm Filter", "cboe.c1options.binaryorderentry.boe3.v1.1.31.clearingfirmfilter", ftypes.STRING)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.clearing_optional_data = ProtoField.new("Clearing Optional Data", "cboe.c1options.binaryorderentry.boe3.v1.1.31.clearingoptionaldata", ftypes.STRING)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.client_id_attr = ProtoField.new("Client Id Attr", "cboe.c1options.binaryorderentry.boe3.v1.1.31.clientidattr", ftypes.STRING, nil, nil, nil, "User defined identifier for quote attribution")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.client_sequence = ProtoField.new("Client Sequence", "cboe.c1options.binaryorderentry.boe3.v1.1.31.clientsequence", ftypes.UINT32, nil, nil, nil, "Last inbound (TPH to CFE) message sequence number processed by CFE on this port.")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cmta_number = ProtoField.new("Cmta Number", "cboe.c1options.binaryorderentry.boe3.v1.1.31.cmtanumber", ftypes.UINT32, nil, nil, nil, "CMTA Number of the firm that will clear the trade")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.combo_order = ProtoField.new("Combo Order", "cboe.c1options.binaryorderentry.boe3.v1.1.31.comboorder", ftypes.STRING, nil, nil, nil, "Declare the order as a Combo")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.complex_leg = ProtoField.new("Complex Leg", "cboe.c1options.binaryorderentry.boe3.v1.1.31.complexleg", ftypes.STRING)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.compression = ProtoField.new("Compression", "cboe.c1options.binaryorderentry.boe3.v1.1.31.compression", ftypes.STRING, nil, nil, nil, "Order is a compression trade")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.contra_broker = ProtoField.new("Contra Broker", "cboe.c1options.binaryorderentry.boe3.v1.1.31.contrabroker", ftypes.STRING, nil, nil, nil, "Internally matched simple executions will identify the OCC clearing number of the contra on the execution")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.contra_capacity = ProtoField.new("Contra Capacity", "cboe.c1options.binaryorderentry.boe3.v1.1.31.contracapacity", ftypes.STRING, nil, nil, nil, "Capacity of the contra for this execution")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.contra_trader = ProtoField.new("Contra Trader", "cboe.c1options.binaryorderentry.boe3.v1.1.31.contratrader", ftypes.STRING, nil, nil, nil, "Only present on local book trades, not present on routed trades")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.corrected_price = ProtoField.new("Corrected Price", "cboe.c1options.binaryorderentry.boe3.v1.1.31.correctedprice", ftypes.DOUBLE, nil, nil, nil, "Price of the trade after adjustment")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.corrected_size = ProtoField.new("Corrected Size", "cboe.c1options.binaryorderentry.boe3.v1.1.31.correctedsize", ftypes.UINT32, nil, nil, nil, "Number of shares after trade adjustment")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cross_exclusion_indicator = ProtoField.new("Cross Exclusion Indicator", "cboe.c1options.binaryorderentry.boe3.v1.1.31.crossexclusionindicator", ftypes.STRING, nil, nil, nil, "CrossExclusionIndicator")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cross_id = ProtoField.new("Cross Id", "cboe.c1options.binaryorderentry.boe3.v1.1.31.crossid", ftypes.STRING, nil, nil, nil, "Day-unique identifier for the cross order chosen by the member")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cross_initiator = ProtoField.new("Cross Initiator", "cboe.c1options.binaryorderentry.boe3.v1.1.31.crossinitiator", ftypes.STRING, nil, nil, nil, "MPID field required on cross orders routed to destinations via NYSE")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cross_on_behalf_of_id = ProtoField.new("Cross On Behalf Of Id", "cboe.c1options.binaryorderentry.boe3.v1.1.31.crossonbehalfofid", ftypes.STRING, nil, nil, nil, "Optional identifier of the initiating customer on orders routed to destinations via NYSE Chicago using EquityExDestination")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cross_prioritization = ProtoField.new("Cross Prioritization", "cboe.c1options.binaryorderentry.boe3.v1.1.31.crossprioritization", ftypes.STRING, nil, nil, nil, "Indicates which side of the cross order will be prioritized for execution")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cross_type = ProtoField.new("Cross Type", "cboe.c1options.binaryorderentry.boe3.v1.1.31.crosstype", ftypes.STRING, nil, nil, nil, "Type of auction order being submitted")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cum_qty = ProtoField.new("Cum Qty", "cboe.c1options.binaryorderentry.boe3.v1.1.31.cumqty", ftypes.UINT32, nil, nil, nil, "The total quantity traded by the order")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.custom_group_id = ProtoField.new("Custom Group Id", "cboe.c1options.binaryorderentry.boe3.v1.1.31.customgroupid", ftypes.UINT16, nil, nil, nil, "Used to group orders for use inPurge Ordersmessages where multiple orders can be cancelled by specifying a list of CustomGroupIds")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.custom_group_id_cnt = ProtoField.new("Custom Group Id Cnt", "cboe.c1options.binaryorderentry.boe3.v1.1.31.customgroupidcnt", ftypes.UINT8, nil, nil, nil, "Number of CustomGroupID fields in the message")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.display_indicator = ProtoField.new("Display Indicator", "cboe.c1options.binaryorderentry.boe3.v1.1.31.displayindicator", ftypes.STRING, nil, nil, nil, "DisplayIndicator")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.display_price = ProtoField.new("Display Price", "cboe.c1options.binaryorderentry.boe3.v1.1.31.displayprice", ftypes.DOUBLE, nil, nil, nil, "Only present when order is fully or partially booked")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.display_range = ProtoField.new("Display Range", "cboe.c1options.binaryorderentry.boe3.v1.1.31.displayrange", ftypes.UINT32, nil, nil, nil, "Used for random replenishment of reserve orders")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.drill_thru_protection = ProtoField.new("Drill Thru Protection", "cboe.c1options.binaryorderentry.boe3.v1.1.31.drillthruprotection", ftypes.DOUBLE, nil, nil, nil, "Amount sender is willing to trade through the SNBBO")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.equity_buy_clearing_firm = ProtoField.new("Equity Buy Clearing Firm", "cboe.c1options.binaryorderentry.boe3.v1.1.31.equitybuyclearingfirm", ftypes.STRING, nil, nil, nil, "Clearing firm on buy side of the equity trade associated with a QCC")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.equity_ex_destination = ProtoField.new("Equity Ex Destination", "cboe.c1options.binaryorderentry.boe3.v1.1.31.equityexdestination", ftypes.STRING, nil, nil, nil, "Valid when an equity symbol is present in the complex instrument")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.equity_leg_short_sell = ProtoField.new("Equity Leg Short Sell", "cboe.c1options.binaryorderentry.boe3.v1.1.31.equitylegshortsell", ftypes.STRING, nil, nil, nil, "EquityLegShortSell")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.equity_party_id = ProtoField.new("Equity Party Id", "cboe.c1options.binaryorderentry.boe3.v1.1.31.equitypartyid", ftypes.STRING, nil, nil, nil, "MPID used to clear the equity leg being cleared via the Exchange")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.equity_sell_clearing_firm = ProtoField.new("Equity Sell Clearing Firm", "cboe.c1options.binaryorderentry.boe3.v1.1.31.equitysellclearingfirm", ftypes.STRING, nil, nil, nil, "Clearing firm on sell side of the equity trade associated with a QCC")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.equity_trade_price = ProtoField.new("Equity Trade Price", "cboe.c1options.binaryorderentry.boe3.v1.1.31.equitytradeprice", ftypes.DOUBLE, nil, nil, nil, "Price at which the equity associated with a QCC trade")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.equity_trade_size = ProtoField.new("Equity Trade Size", "cboe.c1options.binaryorderentry.boe3.v1.1.31.equitytradesize", ftypes.UINT32, nil, nil, nil, "Number of shares executed in the equity associated with a QCC trade")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.equity_trade_venue = ProtoField.new("Equity Trade Venue", "cboe.c1options.binaryorderentry.boe3.v1.1.31.equitytradevenue", ftypes.STRING, nil, nil, nil, "Exchange venue where equity associated with a QCC traded")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.equity_transact_time_utc = ProtoField.new("Equity Transact Time", "cboe.c1options.binaryorderentry.boe3.v1.1.31.equitytransacttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time of equity trade associated with a QCC trade")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.equity_transact_time = ProtoField.new("Equity Transact Time", "cboe.c1options.binaryorderentry.boe3.v1.1.31.equitytransacttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time of equity trade associated with a QCC trade")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.ex_destination = ProtoField.new("Ex Destination", "cboe.c1options.binaryorderentry.boe3.v1.1.31.exdestination", ftypes.STRING, nil, nil, nil, "Used to specify the designated away venue")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.exchange_message_type = ProtoField.new("Message Type", "cboe.c1options.binaryorderentry.boe3.v1.1.31.exchangemessagetype", ftypes.UINT16, nil, nil, nil, "type of message")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.exec_id = ProtoField.new("Exec Id", "cboe.c1options.binaryorderentry.boe3.v1.1.31.execid", ftypes.UINT64, nil, nil, nil, "Execution ID")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.exec_inst = ProtoField.new("Exec Inst", "cboe.c1options.binaryorderentry.boe3.v1.1.31.execinst", ftypes.STRING, nil, nil, nil, "ExecInst")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.exec_ref_id = ProtoField.new("Exec Ref Id", "cboe.c1options.binaryorderentry.boe3.v1.1.31.execrefid", ftypes.UINT64, nil, nil, nil, "Refers to the ExecID of the fill being cancelled or corrected")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.expire_time_utc = ProtoField.new("Expire Time", "cboe.c1options.binaryorderentry.boe3.v1.1.31.expiretime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Required for TimeInForce = 6 orders, specifies the date-time (in UTC)")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.expire_time = ProtoField.new("Expire Time", "cboe.c1options.binaryorderentry.boe3.v1.1.31.expiretime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Required for TimeInForce = 6 orders, specifies the date-time (in UTC)")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.fee_code = ProtoField.new("Fee Code", "cboe.c1options.binaryorderentry.boe3.v1.1.31.feecode", ftypes.STRING, nil, nil, nil, "Indicates fee associated with an execution")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.firm_message_type = ProtoField.new("Message Type", "cboe.c1options.binaryorderentry.boe3.v1.1.31.firmmessagetype", ftypes.UINT16, nil, nil, nil, "type of message")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.floor_destination = ProtoField.new("Floor Destination", "cboe.c1options.binaryorderentry.boe3.v1.1.31.floordestination", ftypes.STRING, nil, nil, nil, "Specifies a default PAR workstation (ex")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.floor_routing_inst = ProtoField.new("Floor Routing Inst", "cboe.c1options.binaryorderentry.boe3.v1.1.31.floorroutinginst", ftypes.STRING, nil, nil, nil, "FloorRoutingInst")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.floor_trade_time_utc = ProtoField.new("Floor Trade Time", "cboe.c1options.binaryorderentry.boe3.v1.1.31.floortradetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Trade time reported by the trading floor")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.floor_trade_time = ProtoField.new("Floor Trade Time", "cboe.c1options.binaryorderentry.boe3.v1.1.31.floortradetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Trade time reported by the trading floor")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.floor_trader_acronym = ProtoField.new("Floor Trader Acronym", "cboe.c1options.binaryorderentry.boe3.v1.1.31.floortraderacronym", ftypes.STRING, nil, nil, nil, "Floor Acronym of member submitting trade")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.frequent_trader_id = ProtoField.new("Frequent Trader Id", "cboe.c1options.binaryorderentry.boe3.v1.1.31.frequenttraderid", ftypes.STRING, nil, nil, nil, "Identifies the frequent trader program in which the order is participating")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.give_up_firm_id = ProtoField.new("Give Up Firm Id", "cboe.c1options.binaryorderentry.boe3.v1.1.31.giveupfirmid", ftypes.STRING, nil, nil, nil, "For the Agency Side, this field must equal the value of ClearingFirm")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.gtc_order_filter = ProtoField.new("Gtc Order Filter", "cboe.c1options.binaryorderentry.boe3.v1.1.31.gtcorderfilter", ftypes.STRING)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.held = ProtoField.new("Held", "cboe.c1options.binaryorderentry.boe3.v1.1.31.held", ftypes.STRING, nil, nil, nil, "Indicates if order should be designated as 'Held' upon order entry")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.in_flight = ProtoField.new("In Flight", "cboe.c1options.binaryorderentry.boe3.v1.1.31.inflight", ftypes.UINT16, nil, nil, nil, "Total number of messages \"in-flight\" from the port")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.instruction_details = ProtoField.new("Instruction Details", "cboe.c1options.binaryorderentry.boe3.v1.1.31.instructiondetails", ftypes.STRING)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.instrument_type_filter = ProtoField.new("Instrument Type Filter", "cboe.c1options.binaryorderentry.boe3.v1.1.31.instrumenttypefilter", ftypes.STRING)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.last_priority = ProtoField.new("Last Priority", "cboe.c1options.binaryorderentry.boe3.v1.1.31.lastpriority", ftypes.STRING, nil, nil, nil, "When enabled, allocation will go to other members’ responses before requiring the Contra Order to satisfy remaining contracts of the Agency Order")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.last_px = ProtoField.new("Last Px", "cboe.c1options.binaryorderentry.boe3.v1.1.31.lastpx", ftypes.DOUBLE, nil, nil, nil, "Price of this fill")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.last_shares = ProtoField.new("Last Shares", "cboe.c1options.binaryorderentry.boe3.v1.1.31.lastshares", ftypes.UINT32, nil, nil, nil, "Executed share quantity")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.leaves_qty = ProtoField.new("Leaves Qty", "cboe.c1options.binaryorderentry.boe3.v1.1.31.leavesqty", ftypes.UINT32, nil, nil, nil, "Quantity still open for further execution")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.leg_cnt = ProtoField.new("Leg Cnt", "cboe.c1options.binaryorderentry.boe3.v1.1.31.legcnt", ftypes.UINT8, nil, nil, nil, "Number of leg repeating groups in the message")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.leg_position_effect = ProtoField.new("Leg Position Effect", "cboe.c1options.binaryorderentry.boe3.v1.1.31.legpositioneffect", ftypes.STRING, nil, nil, nil, "Indicates status of member position in the option leg of a complex order")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.lockout_instruction = ProtoField.new("Lockout Instruction", "cboe.c1options.binaryorderentry.boe3.v1.1.31.lockoutinstruction", ftypes.STRING)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.lockout_reset = ProtoField.new("Lockout Reset", "cboe.c1options.binaryorderentry.boe3.v1.1.31.lockoutreset", ftypes.STRING, nil, nil, nil, "One lockout to reset; codes may be combined, in any order")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.login_response_status = ProtoField.new("Login Response Status", "cboe.c1options.binaryorderentry.boe3.v1.1.31.loginresponsestatus", ftypes.STRING, nil, nil, nil, "Accepted, or the reason for the rejection.")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.login_response_text = ProtoField.new("Login Response Text", "cboe.c1options.binaryorderentry.boe3.v1.1.31.loginresponsetext", ftypes.STRING, nil, nil, nil, "Human-readable text with additional information about the reason for rejection. ASCII NUL (0x00) filled on the right, if necessary.")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.logout_reason = ProtoField.new("Logout Reason", "cboe.c1options.binaryorderentry.boe3.v1.1.31.logoutreason", ftypes.STRING, nil, nil, nil, "reason for the logout")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.logout_reason_text = ProtoField.new("Logout Reason Text", "cboe.c1options.binaryorderentry.boe3.v1.1.31.logoutreasontext", ftypes.STRING, nil, nil, nil, "Human-readable text with additional information about the reason for logout")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.marketing_fee_code = ProtoField.new("Marketing Fee Code", "cboe.c1options.binaryorderentry.boe3.v1.1.31.marketingfeecode", ftypes.STRING, nil, nil, nil, "MarketingFeeCode")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.mass_cancel_id = ProtoField.new("Mass Cancel Id", "cboe.c1options.binaryorderentry.boe3.v1.1.31.masscancelid", ftypes.STRING, nil, nil, nil, "If the populated value ends in a space the message will be rejected")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.mass_cancel_inst = ProtoField.new("Mass Cancel Inst", "cboe.c1options.binaryorderentry.boe3.v1.1.31.masscancelinst", ftypes.STRING)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.mass_cancel_lockout = ProtoField.new("Mass Cancel Lockout", "cboe.c1options.binaryorderentry.boe3.v1.1.31.masscancellockout", ftypes.STRING, nil, nil, nil, "Reports the status of the mass cancel lockout")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.mass_cancel_reject_reason = ProtoField.new("Mass Cancel Reject Reason", "cboe.c1options.binaryorderentry.boe3.v1.1.31.masscancelrejectreason", ftypes.STRING, nil, nil, nil, "Single character code for the rejection of a mass cancel reject request")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.matching_unit = ProtoField.new("Matching Unit", "cboe.c1options.binaryorderentry.boe3.v1.1.31.matchingunit", ftypes.UINT8, nil, nil, nil, "The matching unit which created this message. Matching units in BOE correspond to matching units on Multicast PITCH")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.maturity_date = ProtoField.new("Maturity Date", "cboe.c1options.binaryorderentry.boe3.v1.1.31.maturitydate", ftypes.UINT32, nil, nil, nil, "When sending Cboe native symbology, set MaturityDate to zero")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.max_floor = ProtoField.new("Max Floor", "cboe.c1options.binaryorderentry.boe3.v1.1.31.maxfloor", ftypes.UINT32, nil, nil, nil, "Portion of OrderQty to display")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.message_length = ProtoField.new("Message Length", "cboe.c1options.binaryorderentry.boe3.v1.1.31.messagelength", ftypes.UINT16, nil, nil, nil, "Number of bytes for the message, including this field but not including the two bytes of the StartOfMessage field")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.min_qty = ProtoField.new("Min Qty", "cboe.c1options.binaryorderentry.boe3.v1.1.31.minqty", ftypes.UINT32, nil, nil, nil, "Minimum fill quantity for IOC orders which only interact with liquidity")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.modify_reject_reason = ProtoField.new("Modify Reject Reason", "cboe.c1options.binaryorderentry.boe3.v1.1.31.modifyrejectreason", ftypes.STRING, nil, nil, nil, "Single character code for the rejection of a modify")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.mtp_modifier = ProtoField.new("Mtp Modifier", "cboe.c1options.binaryorderentry.boe3.v1.1.31.mtpmodifier", ftypes.STRING, nil, nil, nil, "Instrument type filter")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.multileg_allocation = ProtoField.new("Multileg Allocation", "cboe.c1options.binaryorderentry.boe3.v1.1.31.multilegallocation", ftypes.STRING)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.multileg_reporting_type = ProtoField.new("Multileg Reporting Type", "cboe.c1options.binaryorderentry.boe3.v1.1.31.multilegreportingtype", ftypes.STRING, nil, nil, nil, "Indicates the type of Order Execution message")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.no_of_securities = ProtoField.new("No Of Securities", "cboe.c1options.binaryorderentry.boe3.v1.1.31.noofsecurities", ftypes.UINT32, nil, nil, nil, "Indicates the number of securities created by the member in this trading session")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.number_of_units = ProtoField.new("Number Of Units", "cboe.c1options.binaryorderentry.boe3.v1.1.31.numberofunits", ftypes.UINT8, nil, nil, nil, "The number (possibly 0) of unit/sequence pairs to follow, one per unit from which the TPH has received messages over this port. The value must be 0 or 1 since all BOEv3 ports are associated to a single unit.")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.open_close = ProtoField.new("Open Close", "cboe.c1options.binaryorderentry.boe3.v1.1.31.openclose", ftypes.STRING, nil, nil, nil, "Indicates status of member position in the option")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.ord_type = ProtoField.new("Ord Type", "cboe.c1options.binaryorderentry.boe3.v1.1.31.ordtype", ftypes.STRING, nil, nil, nil, "OrdType")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.order_id = ProtoField.new("Order Id", "cboe.c1options.binaryorderentry.boe3.v1.1.31.orderid", ftypes.UINT64, nil, nil, nil, "Order identifier supplied by Cboe")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.order_origin = ProtoField.new("Order Origin", "cboe.c1options.binaryorderentry.boe3.v1.1.31.orderorigin", ftypes.STRING, nil, nil, nil, "Floor acronym of Market Maker on whose behalf this order is being")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.order_qty = ProtoField.new("Order Qty", "cboe.c1options.binaryorderentry.boe3.v1.1.31.orderqty", ftypes.UINT32, nil, nil, nil, "Order quantity")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.order_qty_short = ProtoField.new("Order Qty Short", "cboe.c1options.binaryorderentry.boe3.v1.1.31.orderqtyshort", ftypes.UINT16, nil, nil, nil, "Order quantity")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.order_reject_reason = ProtoField.new("Order Reject Reason", "cboe.c1options.binaryorderentry.boe3.v1.1.31.orderrejectreason", ftypes.STRING, nil, nil, nil, "Single character code for the rejection of an order")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.order_restatement_reason = ProtoField.new("Order Restatement Reason", "cboe.c1options.binaryorderentry.boe3.v1.1.31.orderrestatementreason", ftypes.STRING, nil, nil, nil, "The reason for this Order Restated message")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.order_router_subsidy = ProtoField.new("Order Router Subsidy", "cboe.c1options.binaryorderentry.boe3.v1.1.31.orderroutersubsidy", ftypes.STRING, nil, nil, nil, "Order router subsidy eligibility")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.orig_cl_ord_id = ProtoField.new("Orig Cl Ord Id", "cboe.c1options.binaryorderentry.boe3.v1.1.31.origclordid", ftypes.STRING, nil, nil, nil, "OrigClOrdID")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.orig_time_utc = ProtoField.new("Orig Time", "cboe.c1options.binaryorderentry.boe3.v1.1.31.origtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time of the original transaction")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.orig_time = ProtoField.new("Orig Time", "cboe.c1options.binaryorderentry.boe3.v1.1.31.origtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time of the original transaction")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.password = ProtoField.new("Password", "cboe.c1options.binaryorderentry.boe3.v1.1.31.password", ftypes.STRING, nil, nil, nil, "The password associated with the SessionId and SessionSubId.")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.posting_instruction = ProtoField.new("Posting Instruction", "cboe.c1options.binaryorderentry.boe3.v1.1.31.postinginstruction", ftypes.STRING, nil, nil, nil, "PostingInstruction")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.prevent_match = ProtoField.new("Prevent Match", "cboe.c1options.binaryorderentry.boe3.v1.1.31.preventmatch", ftypes.STRING)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.price = ProtoField.new("Price", "cboe.c1options.binaryorderentry.boe3.v1.1.31.price", ftypes.DOUBLE, nil, nil, nil, "Limit price")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.price_short = ProtoField.new("Price Short", "cboe.c1options.binaryorderentry.boe3.v1.1.31.priceshort", ftypes.DOUBLE, nil, nil, nil, "Limit price")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.price_type = ProtoField.new("Price Type", "cboe.c1options.binaryorderentry.boe3.v1.1.31.pricetype", ftypes.STRING, nil, nil, nil, "PriceType")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.purge_reject_reason = ProtoField.new("Purge Reject Reason", "cboe.c1options.binaryorderentry.boe3.v1.1.31.purgerejectreason", ftypes.STRING, nil, nil, nil, "Single character code for the rejection of a purge request")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.put_or_call = ProtoField.new("Put Or Call", "cboe.c1options.binaryorderentry.boe3.v1.1.31.putorcall", ftypes.STRING, nil, nil, nil, "When sending Cboe native symbology, set PutOrCall to ASCII NUL (0x00)")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote = ProtoField.new("Quote", "cboe.c1options.binaryorderentry.boe3.v1.1.31.quote", ftypes.STRING)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_acknowledgement = ProtoField.new("Quote Acknowledgement", "cboe.c1options.binaryorderentry.boe3.v1.1.31.quoteacknowledgement", ftypes.STRING)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_cnt = ProtoField.new("Quote Cnt", "cboe.c1options.binaryorderentry.boe3.v1.1.31.quotecnt", ftypes.UINT8, nil, nil, nil, "Number of quotes in the message")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_reject_reason = ProtoField.new("Quote Reject Reason", "cboe.c1options.binaryorderentry.boe3.v1.1.31.quoterejectreason", ftypes.STRING, nil, nil, nil, "Single character code for the rejection of an order")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_reject_sub_reason = ProtoField.new("Quote Reject Sub Reason", "cboe.c1options.binaryorderentry.boe3.v1.1.31.quoterejectsubreason", ftypes.STRING, nil, nil, nil, "Single character sub-reason code for the rejection of a quote")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_result = ProtoField.new("Quote Result", "cboe.c1options.binaryorderentry.boe3.v1.1.31.quoteresult", ftypes.STRING, nil, nil, nil, "Result of the quote request")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_short = ProtoField.new("Quote Short", "cboe.c1options.binaryorderentry.boe3.v1.1.31.quoteshort", ftypes.STRING)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_symbol = ProtoField.new("Quote Symbol", "cboe.c1options.binaryorderentry.boe3.v1.1.31.quotesymbol", ftypes.STRING, nil, nil, nil, "Entire Cboe format symbol for a quote update")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_update_id = ProtoField.new("Quote Update Id", "cboe.c1options.binaryorderentry.boe3.v1.1.31.quoteupdateid", ftypes.STRING, nil, nil, nil, "ID chosen by the member")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.ratio_qty = ProtoField.new("Ratio Qty", "cboe.c1options.binaryorderentry.boe3.v1.1.31.ratioqty", ftypes.UINT32, nil, nil, nil, "Integer ratio of a complex leg with respect to the other legs of a")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.replay_instruction = ProtoField.new("Replay Instruction", "cboe.c1options.binaryorderentry.boe3.v1.1.31.replayinstruction", ftypes.STRING, nil, nil, nil, "Controls replay behavior for unknown units.")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.report_time_utc = ProtoField.new("Report Time", "cboe.c1options.binaryorderentry.boe3.v1.1.31.reporttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time a Floor Trade is reported")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.report_time = ProtoField.new("Report Time", "cboe.c1options.binaryorderentry.boe3.v1.1.31.reporttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time a Floor Trade is reported")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.request_received_time_utc = ProtoField.new("Request Received Time", "cboe.c1options.binaryorderentry.boe3.v1.1.31.requestreceivedtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "A hardware timestamp, populated with nanosecond precision, that")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.request_received_time = ProtoField.new("Request Received Time", "cboe.c1options.binaryorderentry.boe3.v1.1.31.requestreceivedtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "A hardware timestamp, populated with nanosecond precision, that")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.reserved = ProtoField.new("Reserved", "cboe.c1options.binaryorderentry.boe3.v1.1.31.reserved", ftypes.BYTES)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.reserved_field = ProtoField.new("Reserved Field", "cboe.c1options.binaryorderentry.boe3.v1.1.31.reservedfield", ftypes.BYTES, nil, nil, nil, "Reserved header field")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.restatement_reason = ProtoField.new("Restatement Reason", "cboe.c1options.binaryorderentry.boe3.v1.1.31.restatementreason", ftypes.STRING, nil, nil, nil, "The reason for this Quote Restated message")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.risk_reset = ProtoField.new("Risk Reset", "cboe.c1options.binaryorderentry.boe3.v1.1.31.riskreset", ftypes.STRING)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.risk_reset_result = ProtoField.new("Risk Reset Result", "cboe.c1options.binaryorderentry.boe3.v1.1.31.riskresetresult", ftypes.STRING, nil, nil, nil, "<space> = Ignored; exceeds 1 reset per 100 milliseconds")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.risk_root = ProtoField.new("Risk Root", "cboe.c1options.binaryorderentry.boe3.v1.1.31.riskroot", ftypes.STRING, nil, nil, nil, "The underlying symbol")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.risk_status_id = ProtoField.new("Risk Status Id", "cboe.c1options.binaryorderentry.boe3.v1.1.31.riskstatusid", ftypes.STRING, nil, nil, nil, "User defined identifier of a Reset Risk message")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.rout_strategy = ProtoField.new("Rout Strategy", "cboe.c1options.binaryorderentry.boe3.v1.1.31.routstrategy", ftypes.STRING, nil, nil, nil, "Routing Strategy")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.route_delivery_method = ProtoField.new("Route Delivery Method", "cboe.c1options.binaryorderentry.boe3.v1.1.31.routedeliverymethod", ftypes.STRING, nil, nil, nil, "RouteDeliveryMethod")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.routing_firm_id = ProtoField.new("Routing Firm Id", "cboe.c1options.binaryorderentry.boe3.v1.1.31.routingfirmid", ftypes.STRING, nil, nil, nil, "Used to optionally convey the routing firm of the order")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.routing_inst = ProtoField.new("Routing Inst", "cboe.c1options.binaryorderentry.boe3.v1.1.31.routinginst", ftypes.STRING)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.routing_modifier = ProtoField.new("Routing Modifier", "cboe.c1options.binaryorderentry.boe3.v1.1.31.routingmodifier", ftypes.STRING, nil, nil, nil, "2nd character (C1, C2, and EDGX only for simple instruments)")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.routing_reserved = ProtoField.new("Routing Reserved", "cboe.c1options.binaryorderentry.boe3.v1.1.31.routingreserved", ftypes.STRING, nil, nil, nil, "3rd and 4th characters, not specified")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.routing_type = ProtoField.new("Routing Type", "cboe.c1options.binaryorderentry.boe3.v1.1.31.routingtype", ftypes.STRING, nil, nil, nil, "1st character")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.scratch_pad = ProtoField.new("Scratch Pad", "cboe.c1options.binaryorderentry.boe3.v1.1.31.scratchpad", ftypes.UINT16, nil, nil, nil, "Field ignored by Cboe (any value is accepted)")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.secondary_exec_id = ProtoField.new("Secondary Exec Id", "cboe.c1options.binaryorderentry.boe3.v1.1.31.secondaryexecid", ftypes.UINT64, nil, nil, nil, "Indicates whether a fill or partial fill is a complex instrument fill or a single leg fill that comprises a complex execution")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.secondary_order_id = ProtoField.new("Secondary Order Id", "cboe.c1options.binaryorderentry.boe3.v1.1.31.secondaryorderid", ftypes.UINT64, nil, nil, nil, "Denotes an alternative OrderID which is present on Cboe market data")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.send_time_utc = ProtoField.new("Send Time", "cboe.c1options.binaryorderentry.boe3.v1.1.31.sendtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "GMT timestamp when the mass cancel or purge was sent by the Market Maker to the Exchange")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.send_time = ProtoField.new("Send Time", "cboe.c1options.binaryorderentry.boe3.v1.1.31.sendtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "GMT timestamp when the mass cancel or purge was sent by the Market Maker to the Exchange")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.sender_location_id = ProtoField.new("Sender Location Id", "cboe.c1options.binaryorderentry.boe3.v1.1.31.senderlocationid", ftypes.STRING)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.sequence_number = ProtoField.new("Sequence Number", "cboe.c1options.binaryorderentry.boe3.v1.1.31.sequencenumber", ftypes.UINT32, nil, nil, nil, "Last Received Sequence number for the unit.")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.session_eligibility = ProtoField.new("Session Eligibility", "cboe.c1options.binaryorderentry.boe3.v1.1.31.sessioneligibility", ftypes.STRING)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.session_id = ProtoField.new("Session Id", "cboe.c1options.binaryorderentry.boe3.v1.1.31.sessionid", ftypes.STRING, nil, nil, nil, "Session Id as supplied by CFE")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.session_sub_id = ProtoField.new("Session Sub Id", "cboe.c1options.binaryorderentry.boe3.v1.1.31.sessionsubid", ftypes.STRING, nil, nil, nil, "Session Sub Id as supplied by CFE")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.side = ProtoField.new("Side", "cboe.c1options.binaryorderentry.boe3.v1.1.31.side", ftypes.STRING)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.size_modifier = ProtoField.new("Size Modifier", "cboe.c1options.binaryorderentry.boe3.v1.1.31.sizemodifier", ftypes.STRING, nil, nil, nil, "Controls the behavior of the quote OrderQty field")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.source_matching_unit = ProtoField.new("Source Matching Unit", "cboe.c1options.binaryorderentry.boe3.v1.1.31.sourcematchingunit", ftypes.UINT8, nil, nil, nil, "Matching unit originating the message")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.start_of_message = ProtoField.new("Start Of Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.startofmessage", ftypes.UINT16, nil, nil, nil, "B0 E3 (58288)")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.stop_px = ProtoField.new("Stop Px", "cboe.c1options.binaryorderentry.boe3.v1.1.31.stoppx", ftypes.DOUBLE, nil, nil, nil, "Stop price")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.stop_px_type = ProtoField.new("Stop Px Type", "cboe.c1options.binaryorderentry.boe3.v1.1.31.stoppxtype", ftypes.STRING, nil, nil, nil, "Indicates what kind of stop price is being sent")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.strategy_id = ProtoField.new("Strategy Id", "cboe.c1options.binaryorderentry.boe3.v1.1.31.strategyid", ftypes.STRING, nil, nil, nil, "Used to declare when a strategy is used")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.strike_price = ProtoField.new("Strike Price", "cboe.c1options.binaryorderentry.boe3.v1.1.31.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Strike Price for option")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.sub_liquidity_indicator = ProtoField.new("Sub Liquidity Indicator", "cboe.c1options.binaryorderentry.boe3.v1.1.31.subliquidityindicator", ftypes.STRING, nil, nil, nil, "Additional information about an execution")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.symbol = ProtoField.new("Symbol", "cboe.c1options.binaryorderentry.boe3.v1.1.31.symbol", ftypes.STRING, nil, nil, nil, "Entire Cboe format symbol")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.target_matching_unit = ProtoField.new("Target Matching Unit", "cboe.c1options.binaryorderentry.boe3.v1.1.31.targetmatchingunit", ftypes.UINT8, nil, nil, nil, "Matching unit to which the message is to be directed")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.target_party_id = ProtoField.new("Target Party Id", "cboe.c1options.binaryorderentry.boe3.v1.1.31.targetpartyid", ftypes.STRING, nil, nil, nil, "A valid Parent ID of the Directed Market Maker")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.text = ProtoField.new("Text", "cboe.c1options.binaryorderentry.boe3.v1.1.31.text", ftypes.STRING, nil, nil, nil, "Printable ASCII text, null (0x00) terminated")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.tied_hedge = ProtoField.new("Tied Hedge", "cboe.c1options.binaryorderentry.boe3.v1.1.31.tiedhedge", ftypes.STRING, nil, nil, nil, "Order is a tied hedge")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.time_in_force = ProtoField.new("Time In Force", "cboe.c1options.binaryorderentry.boe3.v1.1.31.timeinforce", ftypes.STRING, nil, nil, nil, "TimeInForce")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.trade_date = ProtoField.new("Trade Date", "cboe.c1options.binaryorderentry.boe3.v1.1.31.tradedate", ftypes.UINT32, nil, nil, nil, "TradeDate")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.trade_through_alert_type = ProtoField.new("Trade Through Alert Type", "cboe.c1options.binaryorderentry.boe3.v1.1.31.tradethroughalerttype", ftypes.STRING, nil, nil, nil, "Indication of a type of trade through")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.trading_group_id = ProtoField.new("Trading Group Id", "cboe.c1options.binaryorderentry.boe3.v1.1.31.tradinggroupid", ftypes.STRING)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.transaction_time_utc = ProtoField.new("Transaction Time", "cboe.c1options.binaryorderentry.boe3.v1.1.31.transactiontime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The exchange timestamp of the transaction")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.transaction_time = ProtoField.new("Transaction Time", "cboe.c1options.binaryorderentry.boe3.v1.1.31.transactiontime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The exchange timestamp of the transaction")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.unique_id_level = ProtoField.new("Unique Id Level", "cboe.c1options.binaryorderentry.boe3.v1.1.31.uniqueidlevel", ftypes.STRING, nil, nil, nil, "Gtc Order Filter")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.unit_number = ProtoField.new("Unit Number", "cboe.c1options.binaryorderentry.boe3.v1.1.31.unitnumber", ftypes.UINT8, nil, nil, nil, "A unit number.")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.unit_sequence = ProtoField.new("Unit Sequence", "cboe.c1options.binaryorderentry.boe3.v1.1.31.unitsequence", ftypes.STRING)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.use_drill_thru_override = ProtoField.new("Use Drill Thru Override", "cboe.c1options.binaryorderentry.boe3.v1.1.31.usedrillthruoverride", ftypes.STRING, nil, nil, nil, "Specifies whether to apply the value in DrillThruProtection")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.working_price = ProtoField.new("Working Price", "cboe.c1options.binaryorderentry.boe3.v1.1.31.workingprice", ftypes.DOUBLE, nil, nil, nil, "If price had to be adjusted to a less aggressive value for some reason, the adjusted price will be reported here, otherwise equals price")

-- Cboe C1Options BinaryOrderEntry Boe3 1.1.31 Framing
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.exchange_message_header = ProtoField.new("Message Header", "cboe.c1options.binaryorderentry.boe3.v1.1.31.exchangemessageheader", ftypes.STRING, nil, nil, nil, "Message header of a packet sent by the exchange")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.exchange_packet = ProtoField.new("Packet", "cboe.c1options.binaryorderentry.boe3.v1.1.31.exchangepacket", ftypes.STRING, nil, nil, nil, "Binary Order Entry Tcp Packet sent by the exchange")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.firm_message_header = ProtoField.new("Message Header", "cboe.c1options.binaryorderentry.boe3.v1.1.31.firmmessageheader", ftypes.STRING, nil, nil, nil, "Message header of a packet sent by the firm")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.firm_packet = ProtoField.new("Packet", "cboe.c1options.binaryorderentry.boe3.v1.1.31.firmpacket", ftypes.STRING, nil, nil, nil, "Binary Order Entry Tcp Packet sent by the firm")

-- Cboe C1Options BinaryOrderEntry 1.1.31 Application Messages
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.add_floor_trade_message = ProtoField.new("Add Floor Trade Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.addfloortrademessage", ftypes.STRING, nil, nil, nil, "TPHs having in-person Market Makers on the Cboe trading floor can enter their version of a floor trade using the Add Floor Trade message")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.add_floor_trade_rejected_message = ProtoField.new("Add Floor Trade Rejected Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.addfloortraderejectedmessage", ftypes.STRING, nil, nil, nil, "The Add Floor Trade Rejected message is used to indicate that a requested Add Floor Trade message has been rejected")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cancel_order_message = ProtoField.new("Cancel Order Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.cancelordermessage", ftypes.STRING, nil, nil, nil, "Request to cancel a single order")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cancel_rejected_message = ProtoField.new("Cancel Rejected Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.cancelrejectedmessage", ftypes.STRING, nil, nil, nil, "A Cancel Rejected message is sent in response to a Cancel Order message to indicate that the cancellation cannot occur")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.carried_restatement_message = ProtoField.new("Carried Restatement Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.carriedrestatementmessage", ftypes.STRING, nil, nil, nil, "The Carried Restatement message is used to indicate the restoration of a multi-day GTC or GTD order at the start of a new business day")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.complex_quote_execution_message = ProtoField.new("Complex Quote Execution Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.complexquoteexecutionmessage", ftypes.STRING, nil, nil, nil, "A Complex Quote Execution message is used to indicate an execution has occurred on a resting complex quote")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.complex_quote_update_message = ProtoField.new("Complex Quote Update Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.complexquoteupdatemessage", ftypes.STRING, nil, nil, nil, "Request to enter or update one or more quotes for quotable complex options")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.complex_quote_update_short_message = ProtoField.new("Complex Quote Update Short Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.complexquoteupdateshortmessage", ftypes.STRING, nil, nil, nil, "A shorter version of Complex Quote Update messages which restricts the information which can be presented")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cross_order_acknowledgment_message = ProtoField.new("Cross Order Acknowledgment Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.crossorderacknowledgmentmessage", ftypes.STRING, nil, nil, nil, "OrderAcknowledgementMessage")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cross_order_cancelled_message = ProtoField.new("Cross Order Cancelled Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.crossordercancelledmessage", ftypes.STRING, nil, nil, nil, "A New Order Cross message has been cancelled")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cross_order_rejected_message = ProtoField.new("Cross Order Rejected Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.crossorderrejectedmessage", ftypes.STRING, nil, nil, nil, "Cross Order Rejected messages are sent in response to a New Order Cross and New Order Cross Multileg message which must be rejected")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.delete_floor_trade_acknowledgement_message = ProtoField.new("Delete Floor Trade Acknowledgement Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.deletefloortradeacknowledgementmessage", ftypes.STRING, nil, nil, nil, "A Delete Floor Trade Acknowledgment message is an unsequenced message sent when a Delete Floor Trade message has been accepted")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.delete_floor_trade_message = ProtoField.new("Delete Floor Trade Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.deletefloortrademessage", ftypes.STRING, nil, nil, nil, "TPHs with in-person Market Makers on the Cboe trading floor can request the deletion of a floor trade using the Delete Floor Trade message type")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.delete_floor_trade_rejected_message = ProtoField.new("Delete Floor Trade Rejected Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.deletefloortraderejectedmessage", ftypes.STRING, nil, nil, nil, "The Delete Floor Trade Rejected message is used to indicate that a requested Delete Floor Trade message has been rejected")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.done_for_day_message = ProtoField.new("Done For Day Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.donefordaymessage", ftypes.STRING, nil, nil, nil, "The Done For Day messages represent orders persisted during the current day session to carry over to the next session")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.floor_order_represented_message = ProtoField.new("Floor Order Represented Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.floororderrepresentedmessage", ftypes.STRING, nil, nil, nil, "Orders routed to the trading floor will be represented before being traded in open outcry")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.floor_trade_confirmation_message = ProtoField.new("Floor Trade Confirmation Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.floortradeconfirmationmessage", ftypes.STRING, nil, nil, nil, "TPHs are encouraged to use Floor Trade Confirmation messages to respond to Floor Trade Notification messages if they agree with the terms of the trade")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.floor_trade_confirmation_rejected_message = ProtoField.new("Floor Trade Confirmation Rejected Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.floortradeconfirmationrejectedmessage", ftypes.STRING, nil, nil, nil, "The Add Floor Trade Rejected message is used to indicate that a requested Add Floor Trade message has been rejected")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.floor_trade_notification_message = ProtoField.new("Floor Trade Notification Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.floortradenotificationmessage", ftypes.STRING, nil, nil, nil, "TPHs with Market Makers on the Cboe trading floor may optionally receive Floor Trade Notification messages")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.mass_cancel_acknowledgment_message = ProtoField.new("Mass Cancel Acknowledgment Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.masscancelacknowledgmentmessage", ftypes.STRING, nil, nil, nil, "A Mass Cancel Acknowledgment message is an unsequenced message sent when a Mass Cancel Order message requesting a mass cancellation has completed canceling all individual orders")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.mass_cancel_order_message = ProtoField.new("Mass Cancel Order Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.masscancelordermessage", ftypes.STRING, nil, nil, nil, "MassCancelOrderMessage")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.mass_cancel_rejected_message = ProtoField.new("Mass Cancel Rejected Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.masscancelrejectedmessage", ftypes.STRING, nil, nil, nil, "A Mass Cancel Rejected message is sent in response to a Mass Cancel message to indicate that the mass cancellation cannot occur")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.modify_order_message = ProtoField.new("Modify Order Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.modifyordermessage", ftypes.STRING, nil, nil, nil, "Request to modify an order")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.modify_rejected_message = ProtoField.new("Modify Rejected Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.modifyrejectedmessage", ftypes.STRING, nil, nil, nil, "User Modify Rejected messages are sent in response to a Modify Order message for an order which cannot be modified")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.new_complex_instrument_accepted_message = ProtoField.new("New Complex Instrument Accepted Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.newcomplexinstrumentacceptedmessage", ftypes.STRING, nil, nil, nil, "The New Complex Instrument Accepted message is used to indicate acceptance of a complex strategy")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.new_complex_instrument_message = ProtoField.new("New Complex Instrument Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.newcomplexinstrumentmessage", ftypes.STRING, nil, nil, nil, "A New Complex Instrument message is used to request that the system create a complex strategy.")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.new_complex_instrument_rejected_message = ProtoField.new("New Complex Instrument Rejected Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.newcomplexinstrumentrejectedmessage", ftypes.STRING, nil, nil, nil, "The New Complex Instrument Rejected message is used to indicate that a requested complex strategy has been rejected")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.new_complex_order_message = ProtoField.new("New Complex Order Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.newcomplexordermessage", ftypes.STRING, nil, nil, nil, "A New Complex Order message contains the details required to enter an order on a complex instrument created with previously entered New Complex Instrument message request")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.new_complex_order_short_message = ProtoField.new("New Complex Order Short Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.newcomplexordershortmessage", ftypes.STRING, nil, nil, nil, "A New Complex Order message contains the details required to enter an order on a complex instrument created with previously entered New Complex Instrument message request")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.new_complex_order_v_2_message = ProtoField.new("New Complex Order V 2 Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.newcomplexorderv2message", ftypes.STRING, nil, nil, nil, "A New Complex Order message contains the details required to enter an order on a complex instrument created with previously entered New Complex Instrument message request")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.new_order_cross_message = ProtoField.new("New Order Cross Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.newordercrossmessage", ftypes.STRING, nil, nil, nil, "A New Order Cross message contains the details for both the agency (initiating) and contra ide(s) of a cross order")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.new_order_cross_multileg_message = ProtoField.new("New Order Cross Multileg Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.newordercrossmultilegmessage", ftypes.STRING, nil, nil, nil, "A New Order Cross Multileg message contains the details for both the agency (initiating) and contra side(s) of a cross order")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.new_order_message = ProtoField.new("New Order Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.newordermessage", ftypes.STRING, nil, nil, nil, "Submission of a new simple (single leg) order to Cboe")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.new_order_short_message = ProtoField.new("New Order Short Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.newordershortmessage", ftypes.STRING, nil, nil, nil, "Submission of a new simple (single leg) order to Cboe")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.order_acknowledgement_message = ProtoField.new("Order Acknowledgement Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.orderacknowledgementmessage", ftypes.STRING, nil, nil, nil, "OrderAcknowledgementMessage")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.order_cancelled_message = ProtoField.new("Order Cancelled Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.ordercancelledmessage", ftypes.STRING, nil, nil, nil, "This message indicates an order has been cancelled")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.order_execution_message = ProtoField.new("Order Execution Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.orderexecutionmessage", ftypes.STRING, nil, nil, nil, "An Order Execution message is sent for each fill on an order")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.order_modified_message = ProtoField.new("Order Modified Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.ordermodifiedmessage", ftypes.STRING, nil, nil, nil, "Order Modified messages are sent in response to a Modify Request message to indicate that the order has been successfully modified")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.order_rejected_message = ProtoField.new("Order Rejected Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.orderrejectedmessage", ftypes.STRING, nil, nil, nil, "Order Rejected messages are sent in response to a New Order message which must be rejected")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.order_restated_message = ProtoField.new("Order Restated Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.orderrestatedmessage", ftypes.STRING, nil, nil, nil, "Order Restated messages are sent to inform the Member that an order has been asynchronously modified")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.purge_acknowledgement_message = ProtoField.new("Purge Acknowledgement Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.purgeacknowledgementmessage", ftypes.STRING, nil, nil, nil, "A Purge Acknowledgment message is an unsequenced message sent when a Purge Orders message requesting an order purge has completed canceling all individual orders")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.purge_notification_message = ProtoField.new("Purge Notification Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.purgenotificationmessage", ftypes.STRING, nil, nil, nil, "One Purge Notification message is sent for each matching unit that cancelled orders for that order entry port")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.purge_orders_v_2_message = ProtoField.new("Purge Orders V 2 Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.purgeordersv2message", ftypes.STRING, nil, nil, nil, "Request to cancel a group of orders across all the firm’s sessions")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.purge_rejected_message = ProtoField.new("Purge Rejected Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.purgerejectedmessage", ftypes.STRING, nil, nil, nil, "A Purge Rejected message is sent in response to a Purge Orders message to indicate that the mass cancellation cannot occur")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_cancelled_message = ProtoField.new("Quote Cancelled Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.quotecancelledmessage", ftypes.STRING, nil, nil, nil, "A Quote Cancelled message will be sent to indicate an unsolicited cancellation of a quote entered with a Quote Update message")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_execution_message = ProtoField.new("Quote Execution Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.quoteexecutionmessage", ftypes.STRING, nil, nil, nil, "A Quote Execution message is used to indicate an execution has occurred on a resting quote")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_restated_message = ProtoField.new("Quote Restated Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.quoterestatedmessage", ftypes.STRING, nil, nil, nil, "Quote Restated messages are sent to inform the Member that an order has been asynchronously modified for some reason by the Exchange")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_update_acknowledgement_message = ProtoField.new("Quote Update Acknowledgement Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.quoteupdateacknowledgementmessage", ftypes.STRING, nil, nil, nil, "Quote Update Acknowledgment messages are sent in response to a Quote Update message")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_update_message = ProtoField.new("Quote Update Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.quoteupdatemessage", ftypes.STRING, nil, nil, nil, "Request to enter or update one or more quotes")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_update_rejected_message = ProtoField.new("Quote Update Rejected Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.quoteupdaterejectedmessage", ftypes.STRING, nil, nil, nil, "Quote Update Rejected messages are sent in response to a Quote Update message when the entire quote block is rejected by the order handler")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_update_short_message = ProtoField.new("Quote Update Short Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.quoteupdateshortmessage", ftypes.STRING, nil, nil, nil, "QuRequest to enter or update one or more quotes")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.reset_risk_acknowledgement_message = ProtoField.new("Reset Risk Acknowledgement Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.resetriskacknowledgementmessage", ftypes.STRING, nil, nil, nil, "Response to a Reset Risk message request")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.reset_risk_message = ProtoField.new("Reset Risk Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.resetriskmessage", ftypes.STRING, nil, nil, nil, "Reset or release Firm, Risk Root, or Custom Group ID level lockout conditions resulting from risk profile trips or self-imposed lockouts issued via Cancel Order or Purge Orders messages")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.trade_cancel_correct_message = ProtoField.new("Trade Cancel Correct Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.tradecancelcorrectmessage", ftypes.STRING, nil, nil, nil, "Used to relay a trade which has been cancelled (busted) or corrected")

-- Cboe C1Options BinaryOrderEntry 1.1.31 Session Messages
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "cboe.c1options.binaryorderentry.boe3.v1.1.31.clientheartbeat", ftypes.BYTES, nil, nil, nil, "Boe3 client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.login_request_message = ProtoField.new("Login Request Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.loginrequestmessage", ftypes.STRING, nil, nil, nil, "A Login Request message must be sent as the first message upon connection")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.login_response_message = ProtoField.new("Login Response Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.loginresponsemessage", ftypes.STRING, nil, nil, nil, "A Login Response message is sent in response to a Login Request message")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.logout_request = ProtoField.new("Logout Request", "cboe.c1options.binaryorderentry.boe3.v1.1.31.logoutrequest", ftypes.BYTES, nil, nil, nil, "Boe3 client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.logout_response_message = ProtoField.new("Logout Response Message", "cboe.c1options.binaryorderentry.boe3.v1.1.31.logoutresponsemessage", ftypes.STRING, nil, nil, nil, "A Logout Response is usually sent in response to a Logout Request")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.replay_complete = ProtoField.new("Replay Complete", "cboe.c1options.binaryorderentry.boe3.v1.1.31.replaycomplete", ftypes.BYTES, nil, nil, nil, "Boe3 server signals that the replay of missed messages is complete; carries no payload")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "cboe.c1options.binaryorderentry.boe3.v1.1.31.serverheartbeat", ftypes.BYTES, nil, nil, nil, "Boe3 server sends a heartbeat to indicate the connection is alive; carries no payload")

-- Cboe C1Options BinaryOrderEntry Boe3 1.1.31 Generated Fields
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.acknowledgement_allocation_index = ProtoField.new("Acknowledgement Allocation Index", "cboe.c1options.binaryorderentry.boe3.v1.1.31.acknowledgementallocationindex", ftypes.UINT16)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.allocation_index = ProtoField.new("Allocation Index", "cboe.c1options.binaryorderentry.boe3.v1.1.31.allocationindex", ftypes.UINT16)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.allocation_cancelled_index = ProtoField.new("Allocation Cancelled Index", "cboe.c1options.binaryorderentry.boe3.v1.1.31.allocationcancelledindex", ftypes.UINT16)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.complex_leg_index = ProtoField.new("Complex Leg Index", "cboe.c1options.binaryorderentry.boe3.v1.1.31.complexlegindex", ftypes.UINT16)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.custom_group_id_index = ProtoField.new("Custom Group Id Index", "cboe.c1options.binaryorderentry.boe3.v1.1.31.customgroupidindex", ftypes.UINT16)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.leg_position_effect_index = ProtoField.new("Leg Position Effect Index", "cboe.c1options.binaryorderentry.boe3.v1.1.31.legpositioneffectindex", ftypes.UINT16)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.lockout_reset_index = ProtoField.new("Lockout Reset Index", "cboe.c1options.binaryorderentry.boe3.v1.1.31.lockoutresetindex", ftypes.UINT16)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.multileg_allocation_index = ProtoField.new("Multileg Allocation Index", "cboe.c1options.binaryorderentry.boe3.v1.1.31.multilegallocationindex", ftypes.UINT16)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_index = ProtoField.new("Quote Index", "cboe.c1options.binaryorderentry.boe3.v1.1.31.quoteindex", ftypes.UINT16)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_acknowledgement_index = ProtoField.new("Quote Acknowledgement Index", "cboe.c1options.binaryorderentry.boe3.v1.1.31.quoteacknowledgementindex", ftypes.UINT16)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_short_index = ProtoField.new("Quote Short Index", "cboe.c1options.binaryorderentry.boe3.v1.1.31.quoteshortindex", ftypes.UINT16)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.unit_sequence_index = ProtoField.new("Unit Sequence Index", "cboe.c1options.binaryorderentry.boe3.v1.1.31.unitsequenceindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.experts.message_length_too_small = ProtoExpert.new("cboe.c1options.binaryorderentry.boe3.v1.1.31.messagelengthtoosmall", "Message Length too small to reach the end of its Firm Message Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Cboe C1Options BinaryOrderEntry Boe3 1.1.31 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_c1options_binaryorderentry_boe3_v1_1_31.timestamp_format = 3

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

-- Cboe C1Options BinaryOrderEntry Boe3 1.1.31 Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.session_messages = true
show.padding = false
show.indexes = true

-- Register Cboe C1Options BinaryOrderEntry Boe3 1.1.31 Show Options
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.show_application_messages then
    show.application_messages = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.show_headers then
    show.headers = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.show_headers
  end
  if show.padding ~= omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.show_padding then
    show.padding = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.show_padding
  end
  if show.session_messages ~= omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.show_session_messages then
    show.session_messages = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.show_session_messages
  end
  if show.structs ~= omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.show_structs then
    show.structs = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.show_indexes then
    show.indexes = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.show_indexes
  end
  if cboe_c1options_binaryorderentry_boe3_v1_1_31.timestamp_format ~= omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.timestamp_format then
    cboe_c1options_binaryorderentry_boe3_v1_1_31.timestamp_format = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.timestamp_format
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
-- Cboe C1Options BinaryOrderEntry Boe3 1.1.31 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Account: Reflected back on execution reports associated with this order

cboe_c1options_binaryorderentry_boe3_v1_1_31.account = {}

-- Size: Account
cboe_c1options_binaryorderentry_boe3_v1_1_31.account.size = 16

-- Display: Account
cboe_c1options_binaryorderentry_boe3_v1_1_31.account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Account: No Value"
  end

  return "Account: "..value
end

-- Dissect: Account
cboe_c1options_binaryorderentry_boe3_v1_1_31.account.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.account.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.account.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Account: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.account, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Acknowledgement Style

cboe_c1options_binaryorderentry_boe3_v1_1_31.acknowledgement_style = {}

-- Size: Acknowledgement Style
cboe_c1options_binaryorderentry_boe3_v1_1_31.acknowledgement_style.size = 1

-- Display: Acknowledgement Style
cboe_c1options_binaryorderentry_boe3_v1_1_31.acknowledgement_style.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Acknowledgement Style: No Value"
  end

  if value == "M" then
    return "Acknowledgement Style: Order Cancelled Messages (M)"
  end
  if value == "S" then
    return "Acknowledgement Style: Single Acknowledgement (S)"
  end
  if value == "B" then
    return "Acknowledgement Style: Order Cancelled And Acknowledgement (B)"
  end
  if value == "A" then
    return "Acknowledgement Style: Purge Acknowledgement And Purge Notifications (A)"
  end
  if value == "I" then
    return "Acknowledgement Style: Purge Acknowledgement Per Matching Unit (I)"
  end

  return "Acknowledgement Style: Unknown("..value..")"
end

-- Dissect: Acknowledgement Style
cboe_c1options_binaryorderentry_boe3_v1_1_31.acknowledgement_style.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.acknowledgement_style.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.acknowledgement_style.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Acknowledgement Style: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.acknowledgement_style, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Alloc Cnt: Number of allocation party repeating groups in the message

cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_cnt = {}

-- Size: Alloc Cnt
cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_cnt.size = 1

-- Parse: Alloc Cnt
cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_cnt.parse = TvbRange.uint

-- Display: Alloc Cnt
cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_cnt.display = function(value)
  return "Alloc Cnt: "..value
end

-- Dissect: Alloc Cnt
cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_cnt.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_cnt.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_cnt.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_cnt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.alloc_cnt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Alloc Leg Cnt: Total number of leg details in the message

cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_leg_cnt = {}

-- Size: Alloc Leg Cnt
cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_leg_cnt.size = 1

-- Parse: Alloc Leg Cnt
cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_leg_cnt.parse = TvbRange.uint

-- Display: Alloc Leg Cnt
cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_leg_cnt.display = function(value)
  return "Alloc Leg Cnt: "..value
end

-- Dissect: Alloc Leg Cnt
cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_leg_cnt.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_leg_cnt.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_leg_cnt.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_leg_cnt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.alloc_leg_cnt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Alloc Qty: Number of contracts for this party

cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_qty = {}

-- Size: Alloc Qty
cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_qty.size = 4

-- Parse: Alloc Qty
cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_qty.parse = TvbRange.le_uint

-- Display: Alloc Qty
cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_qty.display = function(value)
  return "Alloc Qty: "..value
end

-- Dissect: Alloc Qty
cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_qty.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_qty.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_qty.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.alloc_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Attributed Quote: Allows for an order to be attributed to a firm's Executing Broker ID in Cboe
-- market data feeds

cboe_c1options_binaryorderentry_boe3_v1_1_31.attributed_quote = {}

-- Size: Attributed Quote
cboe_c1options_binaryorderentry_boe3_v1_1_31.attributed_quote.size = 1

-- Display: Attributed Quote
cboe_c1options_binaryorderentry_boe3_v1_1_31.attributed_quote.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Attributed Quote: No Value"
  end

  if value == "N" then
    return "Attributed Quote: Do Not Attribute Firm Executing Broker Id To This Order (N)"
  end
  if value == "Y" then
    return "Attributed Quote: Attribute Firm Executing Broker Id To This Order (Y)"
  end
  if value == "C" then
    return "Attributed Quote: Attribute Client Id Only (C)"
  end
  if value == "Z" then
    return "Attributed Quote: Attribute Both Clearing Firm Efid And Client Id (Z)"
  end

  return "Attributed Quote: Unknown("..value..")"
end

-- Dissect: Attributed Quote
cboe_c1options_binaryorderentry_boe3_v1_1_31.attributed_quote.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.attributed_quote.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.attributed_quote.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Attributed Quote: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.attributed_quote, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Id: Auction order identifier supplied by Cboe

cboe_c1options_binaryorderentry_boe3_v1_1_31.auction_id = {}

-- Size: Auction Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.auction_id.size = 8

-- Parse: Auction Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.auction_id.parse = TvbRange.le_uint64

-- Display: Auction Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.auction_id.display = function(value)
  return "Auction Id: "..value
end

-- Dissect: Auction Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.auction_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.auction_id.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.auction_id.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.auction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.auction_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auto Match: Better-priced responses will be matched by the Contra side

cboe_c1options_binaryorderentry_boe3_v1_1_31.auto_match = {}

-- Size: Auto Match
cboe_c1options_binaryorderentry_boe3_v1_1_31.auto_match.size = 1

-- Display: Auto Match
cboe_c1options_binaryorderentry_boe3_v1_1_31.auto_match.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Auto Match: No Value"
  end

  if value == "0" then
    return "Auto Match: Disabled Default (0)"
  end
  if value == "1" then
    return "Auto Match: Market (1)"
  end
  if value == "2" then
    return "Auto Match: Limit (2)"
  end
  if value == "3" then
    return "Auto Match: Market No Starting Price Adjustments (3)"
  end
  if value == "4" then
    return "Auto Match: Limit No Starting Price Adjustments (4)"
  end

  return "Auto Match: Unknown("..value..")"
end

-- Dissect: Auto Match
cboe_c1options_binaryorderentry_boe3_v1_1_31.auto_match.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.auto_match.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.auto_match.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Auto Match: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.auto_match, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auto Match Price: Sets the limit price at which the Contra Order will Auto Match

cboe_c1options_binaryorderentry_boe3_v1_1_31.auto_match_price = {}

-- Size: Auto Match Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.auto_match_price.size = 8

-- Parse: Auto Match Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.auto_match_price.parse = TvbRange.le_int64

-- Display: Auto Match Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.auto_match_price.display = function(value)
  return "Auto Match Price: "..value
end

-- Translate: Auto Match Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.auto_match_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Auto Match Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.auto_match_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.auto_match_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_binaryorderentry_boe3_v1_1_31.auto_match_price.parse(range)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.auto_match_price.translate(raw)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.auto_match_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.auto_match_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Base Liquidity Indicator: Indicates whether the trade added or removed liquidity

cboe_c1options_binaryorderentry_boe3_v1_1_31.base_liquidity_indicator = {}

-- Size: Base Liquidity Indicator
cboe_c1options_binaryorderentry_boe3_v1_1_31.base_liquidity_indicator.size = 1

-- Display: Base Liquidity Indicator
cboe_c1options_binaryorderentry_boe3_v1_1_31.base_liquidity_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Base Liquidity Indicator: No Value"
  end

  if value == "A" then
    return "Base Liquidity Indicator: Added Liquidity (A)"
  end
  if value == "R" then
    return "Base Liquidity Indicator: Removed Liquidity (R)"
  end
  if value == "X" then
    return "Base Liquidity Indicator: Routed To Another Market (X)"
  end
  if value == "C" then
    return "Base Liquidity Indicator: Auction Uncrossing (C)"
  end

  return "Base Liquidity Indicator: Unknown("..value..")"
end

-- Dissect: Base Liquidity Indicator
cboe_c1options_binaryorderentry_boe3_v1_1_31.base_liquidity_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.base_liquidity_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.base_liquidity_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Base Liquidity Indicator: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.base_liquidity_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Orig On Reject: Indicates handling of original order on failure to modify

cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_orig_on_reject = {}

-- Size: Cancel Orig On Reject
cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_orig_on_reject.size = 1

-- Display: Cancel Orig On Reject
cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_orig_on_reject.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cancel Orig On Reject: No Value"
  end

  if value == "N" then
    return "Cancel Orig On Reject: Leave Original Order Alone (N)"
  end
  if value == "Y" then
    return "Cancel Orig On Reject: Cancel Original Order If Modification Fails (Y)"
  end

  return "Cancel Orig On Reject: Unknown("..value..")"
end

-- Dissect: Cancel Orig On Reject
cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_orig_on_reject.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_orig_on_reject.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_orig_on_reject.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cancel Orig On Reject: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cancel_orig_on_reject, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Reason: Single character code for the cancellation reason

cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_reason = {}

-- Size: Cancel Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_reason.size = 1

-- Display: Cancel Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cancel Reason: No Value"
  end

  return "Cancel Reason: "..value
end

-- Dissect: Cancel Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cancel Reason: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cancel_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Reject Reason: Single character code for the cancel rejection reason

cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_reject_reason = {}

-- Size: Cancel Reject Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_reject_reason.size = 1

-- Display: Cancel Reject Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cancel Reject Reason: No Value"
  end

  return "Cancel Reject Reason: "..value
end

-- Dissect: Cancel Reject Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cancel Reject Reason: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cancel_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Sub Reason: Single character code for the cancellation sub-reason

cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_sub_reason = {}

-- Size: Cancel Sub Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_sub_reason.size = 1

-- Display: Cancel Sub Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_sub_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cancel Sub Reason: No Value"
  end

  return "Cancel Sub Reason: "..value
end

-- Dissect: Cancel Sub Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_sub_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_sub_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_sub_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cancel Sub Reason: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cancel_sub_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancelled Order Count: Number of orders cancelled by the mass cancel or purge operation

cboe_c1options_binaryorderentry_boe3_v1_1_31.cancelled_order_count = {}

-- Size: Cancelled Order Count
cboe_c1options_binaryorderentry_boe3_v1_1_31.cancelled_order_count.size = 4

-- Parse: Cancelled Order Count
cboe_c1options_binaryorderentry_boe3_v1_1_31.cancelled_order_count.parse = TvbRange.le_uint

-- Display: Cancelled Order Count
cboe_c1options_binaryorderentry_boe3_v1_1_31.cancelled_order_count.display = function(value)
  return "Cancelled Order Count: "..value
end

-- Dissect: Cancelled Order Count
cboe_c1options_binaryorderentry_boe3_v1_1_31.cancelled_order_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.cancelled_order_count.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.cancelled_order_count.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.cancelled_order_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cancelled_order_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Capacity: The capacity of the order

cboe_c1options_binaryorderentry_boe3_v1_1_31.capacity = {}

-- Size: Capacity
cboe_c1options_binaryorderentry_boe3_v1_1_31.capacity.size = 1

-- Display: Capacity
cboe_c1options_binaryorderentry_boe3_v1_1_31.capacity.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Capacity: No Value"
  end

  if value == "C" then
    return "Capacity: Customer (C)"
  end
  if value == "M" then
    return "Capacity: Market Maker (M)"
  end
  if value == "F" then
    return "Capacity: Firm (F)"
  end
  if value == "U" then
    return "Capacity: Professional Customer (U)"
  end
  if value == "N" then
    return "Capacity: Away Market Maker (N)"
  end
  if value == "B" then
    return "Capacity: Broker Dealer (B)"
  end
  if value == "J" then
    return "Capacity: Joint Back Office (J)"
  end
  if value == "L" then
    return "Capacity: Non Trading Permit Holder Affiliate (L)"
  end

  return "Capacity: Unknown("..value..")"
end

-- Dissect: Capacity
cboe_c1options_binaryorderentry_boe3_v1_1_31.capacity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.capacity.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.capacity.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Capacity: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.capacity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cfi Code: CFI Code for leg

cboe_c1options_binaryorderentry_boe3_v1_1_31.cfi_code = {}

-- Size: Cfi Code
cboe_c1options_binaryorderentry_boe3_v1_1_31.cfi_code.size = 2

-- Display: Cfi Code
cboe_c1options_binaryorderentry_boe3_v1_1_31.cfi_code.labels = {
  ["O"] = "Cfi Code: Options (O)",
  ["E"] = "Cfi Code: Equity C 1 And Edgx Only (E)",
}

cboe_c1options_binaryorderentry_boe3_v1_1_31.cfi_code.display = function(value)
  return cboe_c1options_binaryorderentry_boe3_v1_1_31.cfi_code.labels[value] or "Cfi Code: Unknown("..value..")"
end

-- Dissect: Cfi Code
cboe_c1options_binaryorderentry_boe3_v1_1_31.cfi_code.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.cfi_code.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.cfi_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cfi Code: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cfi_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cl Ord Id: ID chosen by the client

cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id = {}

-- Size: Cl Ord Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size = 20

-- Display: Cl Ord Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cl Ord Id: No Value"
  end

  return "Cl Ord Id: "..value
end

-- Dissect: Cl Ord Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cl Ord Id: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cl_ord_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Account: Corresponds to OnBehalfOfSubID (116) and ClearingAccount (440) in

cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account = {}

-- Size: Clearing Account
cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.size = 4

-- Display: Clearing Account
cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Clearing Account: No Value"
  end

  return "Clearing Account: "..value
end

-- Dissect: Clearing Account
cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Clearing Account: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.clearing_account, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Firm: EFID that will clear the trade

cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm = {}

-- Size: Clearing Firm
cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size = 4

-- Display: Clearing Firm
cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Clearing Firm: No Value"
  end

  return "Clearing Firm: "..value
end

-- Dissect: Clearing Firm
cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Clearing Firm: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.clearing_firm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Firm Filter

cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm_filter = {}

-- Size: Clearing Firm Filter
cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm_filter.size = 1

-- Display: Clearing Firm Filter
cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm_filter.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Clearing Firm Filter: No Value"
  end

  if value == "A" then
    return "Clearing Firm Filter: No Filtering By Clearing Firm (A)"
  end
  if value == "F" then
    return "Clearing Firm Filter: Specified Clearing Firm (F)"
  end

  return "Clearing Firm Filter: Unknown("..value..")"
end

-- Dissect: Clearing Firm Filter
cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm_filter.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm_filter.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm_filter.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Clearing Firm Filter: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.clearing_firm_filter, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Optional Data

cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_optional_data = {}

-- Size: Clearing Optional Data
cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_optional_data.size = 16

-- Display: Clearing Optional Data
cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_optional_data.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Clearing Optional Data: No Value"
  end

  return "Clearing Optional Data: "..value
end

-- Dissect: Clearing Optional Data
cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_optional_data.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_optional_data.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_optional_data.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Clearing Optional Data: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.clearing_optional_data, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Id Attr: User defined identifier for quote attribution

cboe_c1options_binaryorderentry_boe3_v1_1_31.client_id_attr = {}

-- Size: Client Id Attr
cboe_c1options_binaryorderentry_boe3_v1_1_31.client_id_attr.size = 4

-- Display: Client Id Attr
cboe_c1options_binaryorderentry_boe3_v1_1_31.client_id_attr.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Client Id Attr: No Value"
  end

  return "Client Id Attr: "..value
end

-- Dissect: Client Id Attr
cboe_c1options_binaryorderentry_boe3_v1_1_31.client_id_attr.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.client_id_attr.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.client_id_attr.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Client Id Attr: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.client_id_attr, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Sequence: Last inbound (TPH to CFE) message sequence number processed by CFE on this port.

cboe_c1options_binaryorderentry_boe3_v1_1_31.client_sequence = {}

-- Size: Client Sequence
cboe_c1options_binaryorderentry_boe3_v1_1_31.client_sequence.size = 4

-- Parse: Client Sequence
cboe_c1options_binaryorderentry_boe3_v1_1_31.client_sequence.parse = TvbRange.le_uint

-- Display: Client Sequence
cboe_c1options_binaryorderentry_boe3_v1_1_31.client_sequence.display = function(value)
  return "Client Sequence: "..value
end

-- Dissect: Client Sequence
cboe_c1options_binaryorderentry_boe3_v1_1_31.client_sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.client_sequence.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.client_sequence.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.client_sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.client_sequence, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cmta Number: CMTA Number of the firm that will clear the trade

cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number = {}

-- Size: Cmta Number
cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.size = 4

-- Parse: Cmta Number
cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.parse = TvbRange.le_uint

-- Display: Cmta Number
cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.display = function(value)
  return "Cmta Number: "..value
end

-- Dissect: Cmta Number
cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cmta_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Combo Order: Declare the order as a Combo

cboe_c1options_binaryorderentry_boe3_v1_1_31.combo_order = {}

-- Size: Combo Order
cboe_c1options_binaryorderentry_boe3_v1_1_31.combo_order.size = 1

-- Display: Combo Order
cboe_c1options_binaryorderentry_boe3_v1_1_31.combo_order.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Combo Order: No Value"
  end

  if value == "N" then
    return "Combo Order: No (N)"
  end
  if value == "Y" then
    return "Combo Order: Yes (Y)"
  end

  return "Combo Order: Unknown("..value..")"
end

-- Dissect: Combo Order
cboe_c1options_binaryorderentry_boe3_v1_1_31.combo_order.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.combo_order.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.combo_order.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Combo Order: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.combo_order, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Compression: Order is a compression trade

cboe_c1options_binaryorderentry_boe3_v1_1_31.compression = {}

-- Size: Compression
cboe_c1options_binaryorderentry_boe3_v1_1_31.compression.size = 1

-- Display: Compression
cboe_c1options_binaryorderentry_boe3_v1_1_31.compression.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Compression: No Value"
  end

  if value == "N" then
    return "Compression: No (N)"
  end
  if value == "Y" then
    return "Compression: Yes (Y)"
  end

  return "Compression: Unknown("..value..")"
end

-- Dissect: Compression
cboe_c1options_binaryorderentry_boe3_v1_1_31.compression.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.compression.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.compression.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Compression: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.compression, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contra Broker: Internally matched simple executions will identify the OCC clearing number of the
-- contra on the execution

cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_broker = {}

-- Size: Contra Broker
cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_broker.size = 4

-- Display: Contra Broker
cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_broker.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Contra Broker: No Value"
  end

  return "Contra Broker: "..value
end

-- Dissect: Contra Broker
cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_broker.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_broker.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_broker.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Contra Broker: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.contra_broker, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contra Capacity: Capacity of the contra for this execution

cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_capacity = {}

-- Size: Contra Capacity
cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_capacity.size = 1

-- Display: Contra Capacity
cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_capacity.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Contra Capacity: No Value"
  end

  return "Contra Capacity: "..value
end

-- Dissect: Contra Capacity
cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_capacity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_capacity.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_capacity.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Contra Capacity: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.contra_capacity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contra Trader: Only present on local book trades, not present on routed trades

cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_trader = {}

-- Size: Contra Trader
cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_trader.size = 4

-- Display: Contra Trader
cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_trader.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Contra Trader: No Value"
  end

  return "Contra Trader: "..value
end

-- Dissect: Contra Trader
cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_trader.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_trader.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_trader.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Contra Trader: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.contra_trader, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Corrected Price: Price of the trade after adjustment

cboe_c1options_binaryorderentry_boe3_v1_1_31.corrected_price = {}

-- Size: Corrected Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.corrected_price.size = 8

-- Parse: Corrected Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.corrected_price.parse = TvbRange.le_int64

-- Display: Corrected Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.corrected_price.display = function(value)
  return "Corrected Price: "..value
end

-- Translate: Corrected Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.corrected_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Corrected Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.corrected_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.corrected_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_binaryorderentry_boe3_v1_1_31.corrected_price.parse(range)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.corrected_price.translate(raw)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.corrected_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.corrected_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Corrected Size: Number of shares after trade adjustment

cboe_c1options_binaryorderentry_boe3_v1_1_31.corrected_size = {}

-- Size: Corrected Size
cboe_c1options_binaryorderentry_boe3_v1_1_31.corrected_size.size = 4

-- Parse: Corrected Size
cboe_c1options_binaryorderentry_boe3_v1_1_31.corrected_size.parse = TvbRange.le_uint

-- Display: Corrected Size
cboe_c1options_binaryorderentry_boe3_v1_1_31.corrected_size.display = function(value)
  return "Corrected Size: "..value
end

-- Dissect: Corrected Size
cboe_c1options_binaryorderentry_boe3_v1_1_31.corrected_size.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.corrected_size.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.corrected_size.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.corrected_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.corrected_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cross Exclusion Indicator

cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_exclusion_indicator = {}

-- Size: Cross Exclusion Indicator
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_exclusion_indicator.size = 1

-- Display: Cross Exclusion Indicator
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_exclusion_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cross Exclusion Indicator: No Value"
  end

  if value == "N" then
    return "Cross Exclusion Indicator: Contracts Were Executed In Auction Against Contra Party (N)"
  end
  if value == "Y" then
    return "Cross Exclusion Indicator: Contracts Were Executed In Auction Against Another Party (Y)"
  end

  return "Cross Exclusion Indicator: Unknown("..value..")"
end

-- Dissect: Cross Exclusion Indicator
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_exclusion_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_exclusion_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_exclusion_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cross Exclusion Indicator: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cross_exclusion_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cross Id: Day-unique identifier for the cross order chosen by the member

cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_id = {}

-- Size: Cross Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_id.size = 20

-- Display: Cross Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cross Id: No Value"
  end

  return "Cross Id: "..value
end

-- Dissect: Cross Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_id.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cross Id: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cross_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cross Initiator: MPID field required on cross orders routed to destinations via NYSE

cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_initiator = {}

-- Size: Cross Initiator
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_initiator.size = 4

-- Display: Cross Initiator
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_initiator.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cross Initiator: No Value"
  end

  return "Cross Initiator: "..value
end

-- Dissect: Cross Initiator
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_initiator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_initiator.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_initiator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cross Initiator: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cross_initiator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cross On Behalf Of Id: Optional identifier of the initiating customer on orders routed to
-- destinations via NYSE Chicago using EquityExDestination

cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_on_behalf_of_id = {}

-- Size: Cross On Behalf Of Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_on_behalf_of_id.size = 4

-- Display: Cross On Behalf Of Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_on_behalf_of_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cross On Behalf Of Id: No Value"
  end

  return "Cross On Behalf Of Id: "..value
end

-- Dissect: Cross On Behalf Of Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_on_behalf_of_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_on_behalf_of_id.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_on_behalf_of_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cross On Behalf Of Id: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cross_on_behalf_of_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cross Prioritization: Indicates which side of the cross order will be prioritized for execution

cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_prioritization = {}

-- Size: Cross Prioritization
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_prioritization.size = 1

-- Display: Cross Prioritization
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_prioritization.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cross Prioritization: No Value"
  end

  if value == "1" then
    return "Cross Prioritization: Buy (1)"
  end
  if value == "2" then
    return "Cross Prioritization: Sell (2)"
  end

  return "Cross Prioritization: Unknown("..value..")"
end

-- Dissect: Cross Prioritization
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_prioritization.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_prioritization.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_prioritization.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cross Prioritization: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cross_prioritization, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cross Type: Type of auction order being submitted

cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_type = {}

-- Size: Cross Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_type.size = 1

-- Display: Cross Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cross Type: No Value"
  end

  if value == "1" then
    return "Cross Type: Aim (1)"
  end
  if value == "2" then
    return "Cross Type: Qcc (2)"
  end
  if value == "3" then
    return "Cross Type: Sam (3)"
  end
  if value == "4" then
    return "Cross Type: Pcc (4)"
  end

  return "Cross Type: Unknown("..value..")"
end

-- Dissect: Cross Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cross Type: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cross_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cum Qty: The total quantity traded by the order

cboe_c1options_binaryorderentry_boe3_v1_1_31.cum_qty = {}

-- Size: Cum Qty
cboe_c1options_binaryorderentry_boe3_v1_1_31.cum_qty.size = 4

-- Parse: Cum Qty
cboe_c1options_binaryorderentry_boe3_v1_1_31.cum_qty.parse = TvbRange.le_uint

-- Display: Cum Qty
cboe_c1options_binaryorderentry_boe3_v1_1_31.cum_qty.display = function(value)
  return "Cum Qty: "..value
end

-- Dissect: Cum Qty
cboe_c1options_binaryorderentry_boe3_v1_1_31.cum_qty.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.cum_qty.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.cum_qty.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.cum_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cum_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Custom Group Id: Used to group orders for use inPurge Ordersmessages where multiple orders can be
-- cancelled by specifying a list of CustomGroupIds

cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id = {}

-- Size: Custom Group Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.size = 2

-- Parse: Custom Group Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.parse = TvbRange.le_uint

-- Display: Custom Group Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.display = function(value)
  return "Custom Group Id: "..value
end

-- Dissect: Custom Group Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.custom_group_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Custom Group Id Cnt: Number of CustomGroupID fields in the message

cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id_cnt = {}

-- Size: Custom Group Id Cnt
cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id_cnt.size = 1

-- Parse: Custom Group Id Cnt
cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id_cnt.parse = TvbRange.uint

-- Display: Custom Group Id Cnt
cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id_cnt.display = function(value)
  return "Custom Group Id Cnt: "..value
end

-- Dissect: Custom Group Id Cnt
cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id_cnt.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id_cnt.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id_cnt.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id_cnt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.custom_group_id_cnt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Display Indicator

cboe_c1options_binaryorderentry_boe3_v1_1_31.display_indicator = {}

-- Size: Display Indicator
cboe_c1options_binaryorderentry_boe3_v1_1_31.display_indicator.size = 1

-- Display: Display Indicator
cboe_c1options_binaryorderentry_boe3_v1_1_31.display_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Display Indicator: No Value"
  end

  if value == "V" then
    return "Display Indicator: Default (V)"
  end
  if value == "P" then
    return "Display Indicator: Price Adjust (P)"
  end
  if value == "m" then
    return "Display Indicator: Multiple Price Adjust (m)"
  end
  if value == "R" then
    return "Display Indicator: Reject The Order If It Cannot Be Booked And Displayed Without Adjustment (R)"
  end

  return "Display Indicator: Unknown("..value..")"
end

-- Dissect: Display Indicator
cboe_c1options_binaryorderentry_boe3_v1_1_31.display_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.display_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.display_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Display Indicator: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.display_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Display Price: Only present when order is fully or partially booked

cboe_c1options_binaryorderentry_boe3_v1_1_31.display_price = {}

-- Size: Display Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.display_price.size = 8

-- Parse: Display Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.display_price.parse = TvbRange.le_int64

-- Display: Display Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.display_price.display = function(value)
  return "Display Price: "..value
end

-- Translate: Display Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.display_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Display Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.display_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.display_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_binaryorderentry_boe3_v1_1_31.display_price.parse(range)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.display_price.translate(raw)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.display_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.display_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Display Range: Used for random replenishment of reserve orders

cboe_c1options_binaryorderentry_boe3_v1_1_31.display_range = {}

-- Size: Display Range
cboe_c1options_binaryorderentry_boe3_v1_1_31.display_range.size = 4

-- Parse: Display Range
cboe_c1options_binaryorderentry_boe3_v1_1_31.display_range.parse = TvbRange.le_uint

-- Display: Display Range
cboe_c1options_binaryorderentry_boe3_v1_1_31.display_range.display = function(value)
  return "Display Range: "..value
end

-- Dissect: Display Range
cboe_c1options_binaryorderentry_boe3_v1_1_31.display_range.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.display_range.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.display_range.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.display_range.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.display_range, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Drill Thru Protection: Amount sender is willing to trade through the SNBBO

cboe_c1options_binaryorderentry_boe3_v1_1_31.drill_thru_protection = {}

-- Size: Drill Thru Protection
cboe_c1options_binaryorderentry_boe3_v1_1_31.drill_thru_protection.size = 8

-- Parse: Drill Thru Protection
cboe_c1options_binaryorderentry_boe3_v1_1_31.drill_thru_protection.parse = TvbRange.le_int64

-- Display: Drill Thru Protection
cboe_c1options_binaryorderentry_boe3_v1_1_31.drill_thru_protection.display = function(value)
  return "Drill Thru Protection: "..value
end

-- Translate: Drill Thru Protection
cboe_c1options_binaryorderentry_boe3_v1_1_31.drill_thru_protection.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Drill Thru Protection
cboe_c1options_binaryorderentry_boe3_v1_1_31.drill_thru_protection.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.drill_thru_protection.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_binaryorderentry_boe3_v1_1_31.drill_thru_protection.parse(range)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.drill_thru_protection.translate(raw)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.drill_thru_protection.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.drill_thru_protection, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Equity Buy Clearing Firm: Clearing firm on buy side of the equity trade associated with a QCC

cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_buy_clearing_firm = {}

-- Size: Equity Buy Clearing Firm
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_buy_clearing_firm.size = 4

-- Display: Equity Buy Clearing Firm
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_buy_clearing_firm.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Equity Buy Clearing Firm: No Value"
  end

  return "Equity Buy Clearing Firm: "..value
end

-- Dissect: Equity Buy Clearing Firm
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_buy_clearing_firm.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_buy_clearing_firm.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_buy_clearing_firm.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Equity Buy Clearing Firm: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.equity_buy_clearing_firm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Equity Ex Destination: Valid when an equity symbol is present in the complex instrument

cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_ex_destination = {}

-- Size: Equity Ex Destination
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_ex_destination.size = 1

-- Display: Equity Ex Destination
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_ex_destination.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Equity Ex Destination: No Value"
  end

  if value == "C" then
    return "Equity Ex Destination: Td Securities Usa Llc Default (C)"
  end
  if value == "P" then
    return "Equity Ex Destination: Penserra Via Nyse Chicago (P)"
  end
  if value == "F" then
    return "Equity Ex Destination: Fog Equities Via Nyse Chicago (F)"
  end
  if value == "L" then
    return "Equity Ex Destination: Libucki Via Nyse Chicago (L)"
  end
  if value == "S" then
    return "Equity Ex Destination: Srt Securities Via Nyse Chicago (S)"
  end

  return "Equity Ex Destination: Unknown("..value..")"
end

-- Dissect: Equity Ex Destination
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_ex_destination.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_ex_destination.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_ex_destination.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Equity Ex Destination: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.equity_ex_destination, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Equity Leg Short Sell

cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_leg_short_sell = {}

-- Size: Equity Leg Short Sell
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_leg_short_sell.size = 1

-- Display: Equity Leg Short Sell
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_leg_short_sell.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Equity Leg Short Sell: No Value"
  end

  if value == "5" then
    return "Equity Leg Short Sell: Sell Short (5)"
  end
  if value == "6" then
    return "Equity Leg Short Sell: Sell Short Exempt (6)"
  end

  return "Equity Leg Short Sell: Unknown("..value..")"
end

-- Dissect: Equity Leg Short Sell
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_leg_short_sell.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_leg_short_sell.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_leg_short_sell.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Equity Leg Short Sell: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.equity_leg_short_sell, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Equity Party Id: MPID used to clear the equity leg being cleared via the Exchange

cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_party_id = {}

-- Size: Equity Party Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_party_id.size = 4

-- Display: Equity Party Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_party_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Equity Party Id: No Value"
  end

  return "Equity Party Id: "..value
end

-- Dissect: Equity Party Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_party_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_party_id.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_party_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Equity Party Id: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.equity_party_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Equity Sell Clearing Firm: Clearing firm on sell side of the equity trade associated with a QCC

cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_sell_clearing_firm = {}

-- Size: Equity Sell Clearing Firm
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_sell_clearing_firm.size = 4

-- Display: Equity Sell Clearing Firm
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_sell_clearing_firm.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Equity Sell Clearing Firm: No Value"
  end

  return "Equity Sell Clearing Firm: "..value
end

-- Dissect: Equity Sell Clearing Firm
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_sell_clearing_firm.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_sell_clearing_firm.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_sell_clearing_firm.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Equity Sell Clearing Firm: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.equity_sell_clearing_firm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Equity Trade Price: Price at which the equity associated with a QCC trade

cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_price = {}

-- Size: Equity Trade Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_price.size = 8

-- Parse: Equity Trade Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_price.parse = TvbRange.le_int64

-- Display: Equity Trade Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_price.display = function(value)
  return "Equity Trade Price: "..value
end

-- Translate: Equity Trade Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Equity Trade Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_price.parse(range)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_price.translate(raw)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.equity_trade_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Equity Trade Size: Number of shares executed in the equity associated with a QCC trade

cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_size = {}

-- Size: Equity Trade Size
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_size.size = 4

-- Parse: Equity Trade Size
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_size.parse = TvbRange.le_uint

-- Display: Equity Trade Size
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_size.display = function(value)
  return "Equity Trade Size: "..value
end

-- Dissect: Equity Trade Size
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_size.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_size.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_size.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.equity_trade_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Equity Trade Venue: Exchange venue where equity associated with a QCC traded

cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_venue = {}

-- Size: Equity Trade Venue
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_venue.size = 1

-- Display: Equity Trade Venue
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_venue.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Equity Trade Venue: No Value"
  end

  if value == "A" then
    return "Equity Trade Venue: Nyse American (A)"
  end
  if value == "B" then
    return "Equity Trade Venue: Nasdaq Texas (B)"
  end
  if value == "C" then
    return "Equity Trade Venue: Nyse National (C)"
  end
  if value == "I" then
    return "Equity Trade Venue: Investors Exchange (I)"
  end
  if value == "J" then
    return "Equity Trade Venue: Cboe Edga Exchange (J)"
  end
  if value == "K" then
    return "Equity Trade Venue: Cboe Edgx Exchange (K)"
  end
  if value == "M" then
    return "Equity Trade Venue: Chx (M)"
  end
  if value == "N" then
    return "Equity Trade Venue: Nyse (N)"
  end
  if value == "P" then
    return "Equity Trade Venue: Nyse Arca (P)"
  end
  if value == "Q" then
    return "Equity Trade Venue: Nasdaq (Q)"
  end
  if value == "X" then
    return "Equity Trade Venue: Nasdaq Psx (X)"
  end
  if value == "Y" then
    return "Equity Trade Venue: Cboe Byx Exchange (Y)"
  end
  if value == "Z" then
    return "Equity Trade Venue: Cboe Bzx Exchange (Z)"
  end

  return "Equity Trade Venue: Unknown("..value..")"
end

-- Dissect: Equity Trade Venue
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_venue.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_venue.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_venue.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Equity Trade Venue: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.equity_trade_venue, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Equity Transact Time: Time of equity trade associated with a QCC trade

cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_transact_time = {}

-- Size: Equity Transact Time
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_transact_time.size = 8

-- Parse: Equity Transact Time
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_transact_time.parse = TvbRange.le_uint64

-- Dissect: Equity Transact Time
cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_transact_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_transact_time.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_transact_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.equity_transact_time
  if cboe_c1options_binaryorderentry_boe3_v1_1_31.timestamp_format == 3 then field = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.equity_transact_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ex Destination: Used to specify the designated away venue

cboe_c1options_binaryorderentry_boe3_v1_1_31.ex_destination = {}

-- Size: Ex Destination
cboe_c1options_binaryorderentry_boe3_v1_1_31.ex_destination.size = 1

-- Display: Ex Destination
cboe_c1options_binaryorderentry_boe3_v1_1_31.ex_destination.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Ex Destination: No Value"
  end

  if value == "A" then
    return "Ex Destination: Nyse Arca (A)"
  end
  if value == "E" then
    return "Ex Destination: Nasdaq Ise (E)"
  end
  if value == "F" then
    return "Ex Destination: Miax (F)"
  end
  if value == "P" then
    return "Ex Destination: Miax Pearl (P)"
  end
  if value == "D" then
    return "Ex Destination: Miax Emerald (D)"
  end
  if value == "G" then
    return "Ex Destination: Edgx Options (G)"
  end
  if value == "H" then
    return "Ex Destination: C 2 (H)"
  end
  if value == "I" then
    return "Ex Destination: Iex Options (I)"
  end
  if value == "J" then
    return "Ex Destination: Mx 2 Options (J)"
  end
  if value == "K" then
    return "Ex Destination: Box (K)"
  end
  if value == "M" then
    return "Ex Destination: Memx (M)"
  end
  if value == "N" then
    return "Ex Destination: Nasdaq (N)"
  end
  if value == "S" then
    return "Ex Destination: Nasdaq Texas (S)"
  end
  if value == "U" then
    return "Ex Destination: Nyse American (U)"
  end
  if value == "W" then
    return "Ex Destination: Cboe Options C 1 (W)"
  end
  if value == "X" then
    return "Ex Destination: Nasdaq Phlx (X)"
  end
  if value == "Z" then
    return "Ex Destination: Bzx Options (Z)"
  end
  if value == "g" then
    return "Ex Destination: Nasdaq Gemx (g)"
  end
  if value == "m" then
    return "Ex Destination: Nasdaq Mrx (m)"
  end
  if value == "w" then
    return "Ex Destination: Miax Sapphire (w)"
  end

  return "Ex Destination: Unknown("..value..")"
end

-- Dissect: Ex Destination
cboe_c1options_binaryorderentry_boe3_v1_1_31.ex_destination.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.ex_destination.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.ex_destination.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Ex Destination: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.ex_destination, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exchange Message Type: type of message

cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_message_type = {}

-- Size: Exchange Message Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_message_type.size = 2

-- Parse: Exchange Message Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_message_type.parse = TvbRange.le_uint

-- Display: Exchange Message Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_message_type.display = function(value)
  if value == 501 then
    return "Message Type: Login Response Message (501)"
  end
  if value == 502 then
    return "Message Type: Replay Complete Message (502)"
  end
  if value == 503 then
    return "Message Type: Logout Response Message (503)"
  end
  if value == 504 then
    return "Message Type: Server Heartbeat Message (504)"
  end
  if value == 0x09C5 then
    return "Message Type: Order Acknowledgement Message (0x09C5)"
  end
  if value == 0x09C6 then
    return "Message Type: Cross Order Acknowledgment Message (0x09C6)"
  end
  if value == 0x09D5 then
    return "Message Type: Quote Update Acknowledgement Message (0x09D5)"
  end
  if value == 0x09C7 then
    return "Message Type: Order Rejected Message (0x09C7)"
  end
  if value == 0x09C8 then
    return "Message Type: Cross Order Rejected Message (0x09C8)"
  end
  if value == 0x09D6 then
    return "Message Type: Quote Update Rejected Message (0x09D6)"
  end
  if value == 0x09CB then
    return "Message Type: Order Modified Message (0x09CB)"
  end
  if value == 0x09CD then
    return "Message Type: Order Restated Message (0x09CD)"
  end
  if value == 0x09D9 then
    return "Message Type: Quote Restated Message (0x09D9)"
  end
  if value == 0x09CC then
    return "Message Type: Modify Rejected Message (0x09CC)"
  end
  if value == 0x09D0 then
    return "Message Type: Order Cancelled Message (0x09D0)"
  end
  if value == 0x09D7 then
    return "Message Type: Quote Cancelled Message (0x09D7)"
  end
  if value == 0x09D1 then
    return "Message Type: Cross Order Cancelled Message (0x09D1)"
  end
  if value == 0x09D2 then
    return "Message Type: Cancel Rejected Message (0x09D2)"
  end
  if value == 0x09D3 then
    return "Message Type: Order Execution Message (0x09D3)"
  end
  if value == 0x09D8 then
    return "Message Type: Quote Execution Message (0x09D8)"
  end
  if value == 0x09E1 then
    return "Message Type: Complex Quote Execution Message (0x09E1)"
  end
  if value == 0x09D4 then
    return "Message Type: Trade Cancel Correct Message (0x09D4)"
  end
  if value == 0x09DE then
    return "Message Type: Purge Rejected Message (0x09DE)"
  end
  if value == 0x09DA then
    return "Message Type: Reset Risk Acknowledgement Message (0x09DA)"
  end
  if value == 0x09DB then
    return "Message Type: Mass Cancel Acknowledgment Message (0x09DB)"
  end
  if value == 0x09DC then
    return "Message Type: Mass Cancel Rejected Message (0x09DC)"
  end
  if value == 0x09DD then
    return "Message Type: Purge Acknowledgement Message (0x09DD)"
  end
  if value == 0x09DF then
    return "Message Type: Purge Notification Message (0x09DF)"
  end
  if value == 0x09C9 then
    return "Message Type: New Complex Instrument Accepted Message (0x09C9)"
  end
  if value == 0x09CA then
    return "Message Type: New Complex Instrument Rejected Message (0x09CA)"
  end
  if value == 0x09CE then
    return "Message Type: Carried Restatement Message (0x09CE)"
  end
  if value == 0x09CF then
    return "Message Type: Done For Day Message (0x09CF)"
  end
  if value == 0x09E2 then
    return "Message Type: Floor Trade Notification Message (0x09E2)"
  end
  if value == 0x09E4 then
    return "Message Type: Floor Trade Confirmation Rejected Message (0x09E4)"
  end
  if value == 0x09E3 then
    return "Message Type: Add Floor Trade Rejected Message (0x09E3)"
  end
  if value == 0x09E5 then
    return "Message Type: Delete Floor Trade Rejected Message (0x09E5)"
  end
  if value == 0x09E7 then
    return "Message Type: Floor Order Represented Message (0x09E7)"
  end
  if value == 0x09E6 then
    return "Message Type: Delete Floor Trade Acknowledgement Message (0x09E6)"
  end

  return "Message Type: Unknown("..value..")"
end

-- Dissect: Exchange Message Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_message_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_message_type.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.exchange_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Id: Execution ID

cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_id = {}

-- Size: Exec Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_id.size = 8

-- Parse: Exec Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_id.parse = TvbRange.le_uint64

-- Display: Exec Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_id.display = function(value)
  return "Exec Id: "..value
end

-- Dissect: Exec Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_id.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_id.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.exec_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Inst

cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_inst = {}

-- Size: Exec Inst
cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_inst.size = 1

-- Display: Exec Inst
cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_inst.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Exec Inst: No Value"
  end

  if value == "1" then
    return "Exec Inst: Not Held (1)"
  end
  if value == "f" then
    return "Exec Inst: Intermarket Sweep (f)"
  end
  if value == "r" then
    return "Exec Inst: Settlement Liquidity (r)"
  end
  if value == "G" then
    return "Exec Inst: All Or None (G)"
  end

  return "Exec Inst: Unknown("..value..")"
end

-- Dissect: Exec Inst
cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_inst.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_inst.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_inst.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Exec Inst: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.exec_inst, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Ref Id: Refers to the ExecID of the fill being cancelled or corrected

cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_ref_id = {}

-- Size: Exec Ref Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_ref_id.size = 8

-- Parse: Exec Ref Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_ref_id.parse = TvbRange.le_uint64

-- Display: Exec Ref Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_ref_id.display = function(value)
  return "Exec Ref Id: "..value
end

-- Dissect: Exec Ref Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_ref_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_ref_id.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_ref_id.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_ref_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.exec_ref_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expire Time: Required for TimeInForce = 6 orders, specifies the date-time (in UTC)

cboe_c1options_binaryorderentry_boe3_v1_1_31.expire_time = {}

-- Size: Expire Time
cboe_c1options_binaryorderentry_boe3_v1_1_31.expire_time.size = 8

-- Parse: Expire Time
cboe_c1options_binaryorderentry_boe3_v1_1_31.expire_time.parse = TvbRange.le_uint64

-- Dissect: Expire Time
cboe_c1options_binaryorderentry_boe3_v1_1_31.expire_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.expire_time.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.expire_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.expire_time
  if cboe_c1options_binaryorderentry_boe3_v1_1_31.timestamp_format == 3 then field = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.expire_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fee Code: Indicates fee associated with an execution

cboe_c1options_binaryorderentry_boe3_v1_1_31.fee_code = {}

-- Size: Fee Code
cboe_c1options_binaryorderentry_boe3_v1_1_31.fee_code.size = 2

-- Display: Fee Code
cboe_c1options_binaryorderentry_boe3_v1_1_31.fee_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Fee Code: No Value"
  end

  return "Fee Code: "..value
end

-- Dissect: Fee Code
cboe_c1options_binaryorderentry_boe3_v1_1_31.fee_code.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.fee_code.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.fee_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Fee Code: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.fee_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Firm Message Type: type of message

cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_message_type = {}

-- Size: Firm Message Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_message_type.size = 2

-- Parse: Firm Message Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_message_type.parse = TvbRange.le_uint

-- Display: Firm Message Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_message_type.display = function(value)
  if value == 1 then
    return "Message Type: Login Request Message (1)"
  end
  if value == 2 then
    return "Message Type: Logout Request Message (2)"
  end
  if value == 3 then
    return "Message Type: Client Heartbeat Message (3)"
  end
  if value == 0x07D1 then
    return "Message Type: New Order Message (0x07D1)"
  end
  if value == 0x07D2 then
    return "Message Type: New Order Short Message (0x07D2)"
  end
  if value == 0x07D3 then
    return "Message Type: New Order Cross Message (0x07D3)"
  end
  if value == 0x07D5 then
    return "Message Type: New Complex Instrument Message (0x07D5)"
  end
  if value == 0x07D6 then
    return "Message Type: New Complex Order Message (0x07D6)"
  end
  if value == 0x07E7 then
    return "Message Type: New Complex Order V 2 Message (0x07E7)"
  end
  if value == 0x07D7 then
    return "Message Type: New Complex Order Short Message (0x07D7)"
  end
  if value == 0x07D8 then
    return "Message Type: New Order Cross Multileg Message (0x07D8)"
  end
  if value == 0x07DA then
    return "Message Type: Cancel Order Message (0x07DA)"
  end
  if value == 0x07DF then
    return "Message Type: Mass Cancel Order Message (0x07DF)"
  end
  if value == 0x07DB then
    return "Message Type: Modify Order Message (0x07DB)"
  end
  if value == 0x07DC then
    return "Message Type: Quote Update Message (0x07DC)"
  end
  if value == 0x07DD then
    return "Message Type: Quote Update Short Message (0x07DD)"
  end
  if value == 0x07E1 then
    return "Message Type: Complex Quote Update Message (0x07E1)"
  end
  if value == 0x07E2 then
    return "Message Type: Complex Quote Update Short Message (0x07E2)"
  end
  if value == 0x07E5 then
    return "Message Type: Purge Orders V 2 Message (0x07E5)"
  end
  if value == 0x07DE then
    return "Message Type: Reset Risk Message (0x07DE)"
  end
  if value == 0x07E4 then
    return "Message Type: Floor Trade Confirmation Message (0x07E4)"
  end
  if value == 0x07E3 then
    return "Message Type: Add Floor Trade Message (0x07E3)"
  end
  if value == 0x07E6 then
    return "Message Type: Delete Floor Trade Message (0x07E6)"
  end

  return "Message Type: Unknown("..value..")"
end

-- Dissect: Firm Message Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_message_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_message_type.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.firm_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Floor Destination: Specifies a default PAR workstation (ex

cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_destination = {}

-- Size: Floor Destination
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_destination.size = 4

-- Display: Floor Destination
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_destination.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Floor Destination: No Value"
  end

  return "Floor Destination: "..value
end

-- Dissect: Floor Destination
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_destination.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_destination.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_destination.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Floor Destination: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.floor_destination, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Floor Routing Inst

cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_routing_inst = {}

-- Size: Floor Routing Inst
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_routing_inst.size = 1

-- Display: Floor Routing Inst
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_routing_inst.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Floor Routing Inst: No Value"
  end

  if value == "D" then
    return "Floor Routing Inst: Direct Do Not Attempt To Process Electronically (D)"
  end
  if value == "E" then
    return "Floor Routing Inst: Electronic Only (E)"
  end
  if value == "X" then
    return "Floor Routing Inst: Route To Floor If Unable To Process Electronically (X)"
  end
  if value == " " then
    return "Floor Routing Inst: Port Level Default (<whitespace>)"
  end

  return "Floor Routing Inst: Unknown("..value..")"
end

-- Dissect: Floor Routing Inst
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_routing_inst.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_routing_inst.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_routing_inst.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 and range:raw() ~= "\32" then
    display = "Floor Routing Inst: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.floor_routing_inst, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Floor Trade Time: Trade time reported by the trading floor

cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_time = {}

-- Size: Floor Trade Time
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_time.size = 8

-- Parse: Floor Trade Time
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_time.parse = TvbRange.le_uint64

-- Dissect: Floor Trade Time
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_time.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.floor_trade_time
  if cboe_c1options_binaryorderentry_boe3_v1_1_31.timestamp_format == 3 then field = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.floor_trade_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Floor Trader Acronym: Floor Acronym of member submitting trade

cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trader_acronym = {}

-- Size: Floor Trader Acronym
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trader_acronym.size = 3

-- Display: Floor Trader Acronym
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trader_acronym.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Floor Trader Acronym: No Value"
  end

  return "Floor Trader Acronym: "..value
end

-- Dissect: Floor Trader Acronym
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trader_acronym.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trader_acronym.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trader_acronym.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Floor Trader Acronym: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.floor_trader_acronym, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Frequent Trader Id: Identifies the frequent trader program in which the order is participating

cboe_c1options_binaryorderentry_boe3_v1_1_31.frequent_trader_id = {}

-- Size: Frequent Trader Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.frequent_trader_id.size = 6

-- Display: Frequent Trader Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.frequent_trader_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Frequent Trader Id: No Value"
  end

  return "Frequent Trader Id: "..value
end

-- Dissect: Frequent Trader Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.frequent_trader_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.frequent_trader_id.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.frequent_trader_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Frequent Trader Id: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.frequent_trader_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Give Up Firm Id: For the Agency Side, this field must equal the value of ClearingFirm

cboe_c1options_binaryorderentry_boe3_v1_1_31.give_up_firm_id = {}

-- Size: Give Up Firm Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.give_up_firm_id.size = 4

-- Display: Give Up Firm Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.give_up_firm_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Give Up Firm Id: No Value"
  end

  return "Give Up Firm Id: "..value
end

-- Dissect: Give Up Firm Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.give_up_firm_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.give_up_firm_id.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.give_up_firm_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Give Up Firm Id: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.give_up_firm_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Gtc Order Filter

cboe_c1options_binaryorderentry_boe3_v1_1_31.gtc_order_filter = {}

-- Size: Gtc Order Filter
cboe_c1options_binaryorderentry_boe3_v1_1_31.gtc_order_filter.size = 1

-- Display: Gtc Order Filter
cboe_c1options_binaryorderentry_boe3_v1_1_31.gtc_order_filter.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Gtc Order Filter: No Value"
  end

  if value == "C" then
    return "Gtc Order Filter: Cancel Gtc And Gtd Orders (C)"
  end
  if value == "P" then
    return "Gtc Order Filter: Preserve Gtc And Gtd Orders (P)"
  end

  return "Gtc Order Filter: Unknown("..value..")"
end

-- Dissect: Gtc Order Filter
cboe_c1options_binaryorderentry_boe3_v1_1_31.gtc_order_filter.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.gtc_order_filter.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.gtc_order_filter.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Gtc Order Filter: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.gtc_order_filter, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Held: Indicates if order should be designated as 'Held' upon order entry

cboe_c1options_binaryorderentry_boe3_v1_1_31.held = {}

-- Size: Held
cboe_c1options_binaryorderentry_boe3_v1_1_31.held.size = 1

-- Display: Held
cboe_c1options_binaryorderentry_boe3_v1_1_31.held.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Held: No Value"
  end

  if value == "N" then
    return "Held: Mark Order As Not Held (N)"
  end
  if value == "Y" then
    return "Held: Mark Order As Held (Y)"
  end

  return "Held: Unknown("..value..")"
end

-- Dissect: Held
cboe_c1options_binaryorderentry_boe3_v1_1_31.held.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.held.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.held.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Held: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.held, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- In Flight: Total number of messages "in-flight" from the port

cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight = {}

-- Size: In Flight
cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size = 2

-- Parse: In Flight
cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.parse = TvbRange.le_uint

-- Display: In Flight
cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.display = function(value)
  return "In Flight: "..value
end

-- Dissect: In Flight
cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.in_flight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instruction Details

cboe_c1options_binaryorderentry_boe3_v1_1_31.instruction_details = {}

-- Size: Instruction Details
cboe_c1options_binaryorderentry_boe3_v1_1_31.instruction_details.size = 3

-- Display: Instruction Details
cboe_c1options_binaryorderentry_boe3_v1_1_31.instruction_details.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Instruction Details: No Value"
  end

  return "Instruction Details: "..value
end

-- Dissect: Instruction Details
cboe_c1options_binaryorderentry_boe3_v1_1_31.instruction_details.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.instruction_details.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.instruction_details.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Instruction Details: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.instruction_details, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Type Filter

cboe_c1options_binaryorderentry_boe3_v1_1_31.instrument_type_filter = {}

-- Size: Instrument Type Filter
cboe_c1options_binaryorderentry_boe3_v1_1_31.instrument_type_filter.size = 1

-- Display: Instrument Type Filter
cboe_c1options_binaryorderentry_boe3_v1_1_31.instrument_type_filter.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Instrument Type Filter: No Value"
  end

  if value == "B" then
    return "Instrument Type Filter: Single Leg And Complex Orders (B)"
  end
  if value == "S" then
    return "Instrument Type Filter: Single Leg Orders Only (S)"
  end
  if value == "C" then
    return "Instrument Type Filter: Complex Orders Only (C)"
  end

  return "Instrument Type Filter: Unknown("..value..")"
end

-- Dissect: Instrument Type Filter
cboe_c1options_binaryorderentry_boe3_v1_1_31.instrument_type_filter.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.instrument_type_filter.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.instrument_type_filter.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Instrument Type Filter: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.instrument_type_filter, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Priority: When enabled, allocation will go to other members’ responses before requiring the
-- Contra Order to satisfy remaining contracts of the Agency Order

cboe_c1options_binaryorderentry_boe3_v1_1_31.last_priority = {}

-- Size: Last Priority
cboe_c1options_binaryorderentry_boe3_v1_1_31.last_priority.size = 1

-- Display: Last Priority
cboe_c1options_binaryorderentry_boe3_v1_1_31.last_priority.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Last Priority: No Value"
  end

  if value == "0" then
    return "Last Priority: Disabled (0)"
  end
  if value == "1" then
    return "Last Priority: Enabled (1)"
  end

  return "Last Priority: Unknown("..value..")"
end

-- Dissect: Last Priority
cboe_c1options_binaryorderentry_boe3_v1_1_31.last_priority.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.last_priority.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.last_priority.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Last Priority: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.last_priority, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Px: Price of this fill

cboe_c1options_binaryorderentry_boe3_v1_1_31.last_px = {}

-- Size: Last Px
cboe_c1options_binaryorderentry_boe3_v1_1_31.last_px.size = 8

-- Parse: Last Px
cboe_c1options_binaryorderentry_boe3_v1_1_31.last_px.parse = TvbRange.le_int64

-- Display: Last Px
cboe_c1options_binaryorderentry_boe3_v1_1_31.last_px.display = function(value)
  return "Last Px: "..value
end

-- Translate: Last Px
cboe_c1options_binaryorderentry_boe3_v1_1_31.last_px.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Last Px
cboe_c1options_binaryorderentry_boe3_v1_1_31.last_px.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.last_px.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_binaryorderentry_boe3_v1_1_31.last_px.parse(range)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.last_px.translate(raw)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.last_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.last_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Shares: Executed share quantity

cboe_c1options_binaryorderentry_boe3_v1_1_31.last_shares = {}

-- Size: Last Shares
cboe_c1options_binaryorderentry_boe3_v1_1_31.last_shares.size = 4

-- Parse: Last Shares
cboe_c1options_binaryorderentry_boe3_v1_1_31.last_shares.parse = TvbRange.le_uint

-- Display: Last Shares
cboe_c1options_binaryorderentry_boe3_v1_1_31.last_shares.display = function(value)
  return "Last Shares: "..value
end

-- Dissect: Last Shares
cboe_c1options_binaryorderentry_boe3_v1_1_31.last_shares.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.last_shares.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.last_shares.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.last_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.last_shares, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leaves Qty: Quantity still open for further execution

cboe_c1options_binaryorderentry_boe3_v1_1_31.leaves_qty = {}

-- Size: Leaves Qty
cboe_c1options_binaryorderentry_boe3_v1_1_31.leaves_qty.size = 4

-- Parse: Leaves Qty
cboe_c1options_binaryorderentry_boe3_v1_1_31.leaves_qty.parse = TvbRange.le_uint

-- Display: Leaves Qty
cboe_c1options_binaryorderentry_boe3_v1_1_31.leaves_qty.display = function(value)
  return "Leaves Qty: "..value
end

-- Dissect: Leaves Qty
cboe_c1options_binaryorderentry_boe3_v1_1_31.leaves_qty.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.leaves_qty.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.leaves_qty.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.leaves_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.leaves_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Cnt: Number of leg repeating groups in the message

cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_cnt = {}

-- Size: Leg Cnt
cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_cnt.size = 1

-- Parse: Leg Cnt
cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_cnt.parse = TvbRange.uint

-- Display: Leg Cnt
cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_cnt.display = function(value)
  return "Leg Cnt: "..value
end

-- Dissect: Leg Cnt
cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_cnt.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_cnt.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_cnt.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_cnt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.leg_cnt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Position Effect: Indicates status of member position in the option leg of a complex order

cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_position_effect = {}

-- Size: Leg Position Effect
cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_position_effect.size = 1

-- Display: Leg Position Effect
cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_position_effect.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Leg Position Effect: No Value"
  end

  if value == "O" then
    return "Leg Position Effect: Open (O)"
  end
  if value == "C" then
    return "Leg Position Effect: Close (C)"
  end
  if value == "N" then
    return "Leg Position Effect: None (N)"
  end

  return "Leg Position Effect: Unknown("..value..")"
end

-- Dissect: Leg Position Effect
cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_position_effect.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_position_effect.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_position_effect.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Leg Position Effect: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.leg_position_effect, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lockout Instruction

cboe_c1options_binaryorderentry_boe3_v1_1_31.lockout_instruction = {}

-- Size: Lockout Instruction
cboe_c1options_binaryorderentry_boe3_v1_1_31.lockout_instruction.size = 1

-- Display: Lockout Instruction
cboe_c1options_binaryorderentry_boe3_v1_1_31.lockout_instruction.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Lockout Instruction: No Value"
  end

  if value == "N" then
    return "Lockout Instruction: No Lockout (N)"
  end
  if value == "L" then
    return "Lockout Instruction: Lockout (L)"
  end

  return "Lockout Instruction: Unknown("..value..")"
end

-- Dissect: Lockout Instruction
cboe_c1options_binaryorderentry_boe3_v1_1_31.lockout_instruction.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.lockout_instruction.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.lockout_instruction.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Lockout Instruction: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.lockout_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lockout Reset: One lockout to reset; codes may be combined, in any order

cboe_c1options_binaryorderentry_boe3_v1_1_31.lockout_reset = {}

-- Size: Lockout Reset
cboe_c1options_binaryorderentry_boe3_v1_1_31.lockout_reset.size = 1

-- Display: Lockout Reset
cboe_c1options_binaryorderentry_boe3_v1_1_31.lockout_reset.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Lockout Reset: No Value"
  end

  if value == "S" then
    return "Lockout Reset: Risk Root (S)"
  end
  if value == "F" then
    return "Lockout Reset: Efid (F)"
  end
  if value == "C" then
    return "Lockout Reset: Custom Group Id (C)"
  end
  if value == "G" then
    return "Lockout Reset: Efid Group (G)"
  end
  if value == "T" then
    return "Lockout Reset: Risk Root Self Imposed (T)"
  end
  if value == "E" then
    return "Lockout Reset: Efid Self Imposed (E)"
  end

  return "Lockout Reset: Unknown("..value..")"
end

-- Dissect: Lockout Reset
cboe_c1options_binaryorderentry_boe3_v1_1_31.lockout_reset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.lockout_reset.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.lockout_reset.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Lockout Reset: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.lockout_reset, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Login Response Status: Accepted, or the reason for the rejection.

cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_status = {}

-- Size: Login Response Status
cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_status.size = 1

-- Parse: Login Response Status
cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_status.parse = TvbRange.string

-- Display: Login Response Status
cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_status.labels = {
  ["A"] = "Login Response Status: Accepted (A)",
  ["B"] = "Login Response Status: Session In Use (B)",
  ["D"] = "Login Response Status: Disabled (D)",
  ["I"] = "Login Response Status: Invalid Unit (I)",
  ["M"] = "Login Response Status: Invalid Message (M)",
  ["N"] = "Login Response Status: Not Authorized (N)",
  ["Q"] = "Login Response Status: Sequence Ahead (Q)",
  ["R"] = "Login Response Status: Replay Too Deep (R)",
  ["S"] = "Login Response Status: Invalid Session (S)",
  ["X"] = "Login Response Status: Invalid Replay Instruction (X)",
}

cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_status.display = function(value)
  return cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_status.labels[value] or "Login Response Status: Unknown("..value..")"
end

-- Dissect: Login Response Status
cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_status.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_status.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.login_response_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Login Response Text: Human-readable text with additional information about the reason for
-- rejection. ASCII NUL (0x00) filled on the right, if necessary.

cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_text = {}

-- Size: Login Response Text
cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_text.size = 60

-- Display: Login Response Text
cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Login Response Text: No Value"
  end

  return "Login Response Text: "..value
end

-- Dissect: Login Response Text
cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_text.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_text.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_text.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Login Response Text: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.login_response_text, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Logout Reason: reason for the logout

cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_reason = {}

-- Size: Logout Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_reason.size = 1

-- Parse: Logout Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_reason.parse = TvbRange.string

-- Display: Logout Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_reason.labels = {
  ["U"] = "Logout Reason: User Requested (U)",
  ["E"] = "Logout Reason: End Of Day (E)",
  ["A"] = "Logout Reason: Administrative (A)",
  ["!"] = "Logout Reason: Protocol Violation (!)",
}

cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_reason.display = function(value)
  return cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_reason.labels[value] or "Logout Reason: Unknown("..value..")"
end

-- Dissect: Logout Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_reason.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_reason.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.logout_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Logout Reason Text: Human-readable text with additional information about the reason for logout

cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_reason_text = {}

-- Size: Logout Reason Text
cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_reason_text.size = 60

-- Display: Logout Reason Text
cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_reason_text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Logout Reason Text: No Value"
  end

  return "Logout Reason Text: "..value
end

-- Dissect: Logout Reason Text
cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_reason_text.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_reason_text.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_reason_text.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Logout Reason Text: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.logout_reason_text, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Marketing Fee Code

cboe_c1options_binaryorderentry_boe3_v1_1_31.marketing_fee_code = {}

-- Size: Marketing Fee Code
cboe_c1options_binaryorderentry_boe3_v1_1_31.marketing_fee_code.size = 2

-- Display: Marketing Fee Code
cboe_c1options_binaryorderentry_boe3_v1_1_31.marketing_fee_code.labels = {
  ["P"] = "Marketing Fee Code: Penny Pilot (P)",
  ["N"] = "Marketing Fee Code: Non Penny Pilot (N)",
  ["X"] = "Marketing Fee Code: Not Eligible For Marketing Fees (X)",
}

cboe_c1options_binaryorderentry_boe3_v1_1_31.marketing_fee_code.display = function(value)
  return cboe_c1options_binaryorderentry_boe3_v1_1_31.marketing_fee_code.labels[value] or "Marketing Fee Code: Unknown("..value..")"
end

-- Dissect: Marketing Fee Code
cboe_c1options_binaryorderentry_boe3_v1_1_31.marketing_fee_code.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.marketing_fee_code.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.marketing_fee_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Marketing Fee Code: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.marketing_fee_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Id: If the populated value ends in a space the message will be rejected

cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_id = {}

-- Size: Mass Cancel Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_id.size = 20

-- Display: Mass Cancel Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mass Cancel Id: No Value"
  end

  return "Mass Cancel Id: "..value
end

-- Dissect: Mass Cancel Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_id.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mass Cancel Id: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.mass_cancel_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Lockout: Reports the status of the mass cancel lockout

cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_lockout = {}

-- Size: Mass Cancel Lockout
cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_lockout.size = 1

-- Display: Mass Cancel Lockout
cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_lockout.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Mass Cancel Lockout: No Value"
  end

  if value == "Y" then
    return "Mass Cancel Lockout: Lockout (Y)"
  end
  if value == "N" then
    return "Mass Cancel Lockout: No Lockout (N)"
  end

  return "Mass Cancel Lockout: Unknown("..value..")"
end

-- Dissect: Mass Cancel Lockout
cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_lockout.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_lockout.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_lockout.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mass Cancel Lockout: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.mass_cancel_lockout, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Reject Reason: Single character code for the rejection of a mass cancel reject
-- request

cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_reject_reason = {}

-- Size: Mass Cancel Reject Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_reject_reason.size = 1

-- Display: Mass Cancel Reject Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Mass Cancel Reject Reason: No Value"
  end

  return "Mass Cancel Reject Reason: "..value
end

-- Dissect: Mass Cancel Reject Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mass Cancel Reject Reason: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.mass_cancel_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Matching Unit: The matching unit which created this message. Matching units in BOE correspond to
-- matching units on Multicast PITCH

cboe_c1options_binaryorderentry_boe3_v1_1_31.matching_unit = {}

-- Size: Matching Unit
cboe_c1options_binaryorderentry_boe3_v1_1_31.matching_unit.size = 1

-- Parse: Matching Unit
cboe_c1options_binaryorderentry_boe3_v1_1_31.matching_unit.parse = TvbRange.uint

-- Display: Matching Unit
cboe_c1options_binaryorderentry_boe3_v1_1_31.matching_unit.display = function(value)
  return "Matching Unit: "..value
end

-- Dissect: Matching Unit
cboe_c1options_binaryorderentry_boe3_v1_1_31.matching_unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.matching_unit.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.matching_unit.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.matching_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.matching_unit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Maturity Date: When sending Cboe native symbology, set MaturityDate to zero

cboe_c1options_binaryorderentry_boe3_v1_1_31.maturity_date = {}

-- Size: Maturity Date
cboe_c1options_binaryorderentry_boe3_v1_1_31.maturity_date.size = 4

-- Parse: Maturity Date
cboe_c1options_binaryorderentry_boe3_v1_1_31.maturity_date.parse = TvbRange.le_uint

-- Display: Maturity Date
cboe_c1options_binaryorderentry_boe3_v1_1_31.maturity_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Maturity Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Maturity Date
cboe_c1options_binaryorderentry_boe3_v1_1_31.maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.maturity_date.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.maturity_date.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.maturity_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.maturity_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Max Floor: Portion of OrderQty to display

cboe_c1options_binaryorderentry_boe3_v1_1_31.max_floor = {}

-- Size: Max Floor
cboe_c1options_binaryorderentry_boe3_v1_1_31.max_floor.size = 4

-- Parse: Max Floor
cboe_c1options_binaryorderentry_boe3_v1_1_31.max_floor.parse = TvbRange.le_uint

-- Display: Max Floor
cboe_c1options_binaryorderentry_boe3_v1_1_31.max_floor.display = function(value)
  return "Max Floor: "..value
end

-- Dissect: Max Floor
cboe_c1options_binaryorderentry_boe3_v1_1_31.max_floor.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.max_floor.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.max_floor.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.max_floor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.max_floor, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Length: Number of bytes for the message, including this field but not including the two
-- bytes of the StartOfMessage field

cboe_c1options_binaryorderentry_boe3_v1_1_31.message_length = {}

-- Size: Message Length
cboe_c1options_binaryorderentry_boe3_v1_1_31.message_length.size = 2

-- Parse: Message Length
cboe_c1options_binaryorderentry_boe3_v1_1_31.message_length.parse = TvbRange.le_uint

-- Display: Message Length
cboe_c1options_binaryorderentry_boe3_v1_1_31.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_c1options_binaryorderentry_boe3_v1_1_31.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.message_length.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.message_length.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Min Qty: Minimum fill quantity for IOC orders which only interact with liquidity

cboe_c1options_binaryorderentry_boe3_v1_1_31.min_qty = {}

-- Size: Min Qty
cboe_c1options_binaryorderentry_boe3_v1_1_31.min_qty.size = 4

-- Parse: Min Qty
cboe_c1options_binaryorderentry_boe3_v1_1_31.min_qty.parse = TvbRange.le_uint

-- Display: Min Qty
cboe_c1options_binaryorderentry_boe3_v1_1_31.min_qty.display = function(value)
  return "Min Qty: "..value
end

-- Dissect: Min Qty
cboe_c1options_binaryorderentry_boe3_v1_1_31.min_qty.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.min_qty.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.min_qty.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.min_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.min_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Modify Reject Reason: Single character code for the rejection of a modify

cboe_c1options_binaryorderentry_boe3_v1_1_31.modify_reject_reason = {}

-- Size: Modify Reject Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.modify_reject_reason.size = 1

-- Display: Modify Reject Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.modify_reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Modify Reject Reason: No Value"
  end

  return "Modify Reject Reason: "..value
end

-- Dissect: Modify Reject Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.modify_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.modify_reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.modify_reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Modify Reject Reason: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.modify_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mtp Modifier: Instrument type filter

cboe_c1options_binaryorderentry_boe3_v1_1_31.mtp_modifier = {}

-- Size: Mtp Modifier
cboe_c1options_binaryorderentry_boe3_v1_1_31.mtp_modifier.size = 1

-- Display: Mtp Modifier
cboe_c1options_binaryorderentry_boe3_v1_1_31.mtp_modifier.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Mtp Modifier: No Value"
  end

  if value == "N" then
    return "Mtp Modifier: Cancel Newest (N)"
  end
  if value == "O" then
    return "Mtp Modifier: Cancel Oldest (O)"
  end
  if value == "B" then
    return "Mtp Modifier: Cancel Both (B)"
  end
  if value == "S" then
    return "Mtp Modifier: Cancel Smallest (S)"
  end
  if value == "D" then
    return "Mtp Modifier: Decrement Larger Cancel Smaller (D)"
  end
  if value == "d" then
    return "Mtp Modifier: Decrement Larger Cancel Smaller Leaves Qty Only (d)"
  end

  return "Mtp Modifier: Unknown("..value..")"
end

-- Dissect: Mtp Modifier
cboe_c1options_binaryorderentry_boe3_v1_1_31.mtp_modifier.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.mtp_modifier.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.mtp_modifier.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mtp Modifier: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.mtp_modifier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Multileg Reporting Type: Indicates the type of Order Execution message

cboe_c1options_binaryorderentry_boe3_v1_1_31.multileg_reporting_type = {}

-- Size: Multileg Reporting Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.multileg_reporting_type.size = 1

-- Display: Multileg Reporting Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.multileg_reporting_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Multileg Reporting Type: No Value"
  end

  if value == "1" then
    return "Multileg Reporting Type: Single Leg Instrument (1)"
  end
  if value == "2" then
    return "Multileg Reporting Type: Individual Leg Of Multi Leg Instrument (2)"
  end
  if value == "3" then
    return "Multileg Reporting Type: Entire Multi Leg Instrument Package (3)"
  end
  if value == "4" then
    return "Multileg Reporting Type: Last Individual Leg Of Multi Leg Instrument (4)"
  end

  return "Multileg Reporting Type: Unknown("..value..")"
end

-- Dissect: Multileg Reporting Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.multileg_reporting_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.multileg_reporting_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.multileg_reporting_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Multileg Reporting Type: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.multileg_reporting_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Of Securities: Indicates the number of securities created by the member in this trading
-- session

cboe_c1options_binaryorderentry_boe3_v1_1_31.no_of_securities = {}

-- Size: No Of Securities
cboe_c1options_binaryorderentry_boe3_v1_1_31.no_of_securities.size = 4

-- Parse: No Of Securities
cboe_c1options_binaryorderentry_boe3_v1_1_31.no_of_securities.parse = TvbRange.le_uint

-- Display: No Of Securities
cboe_c1options_binaryorderentry_boe3_v1_1_31.no_of_securities.display = function(value)
  return "No Of Securities: "..value
end

-- Dissect: No Of Securities
cboe_c1options_binaryorderentry_boe3_v1_1_31.no_of_securities.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.no_of_securities.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.no_of_securities.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.no_of_securities.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.no_of_securities, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Units: The number (possibly 0) of unit/sequence pairs to follow, one per unit from
-- which the TPH has received messages over this port. The value must be 0 or 1 since all BOEv3
-- ports are associated to a single unit.

cboe_c1options_binaryorderentry_boe3_v1_1_31.number_of_units = {}

-- Size: Number Of Units
cboe_c1options_binaryorderentry_boe3_v1_1_31.number_of_units.size = 1

-- Parse: Number Of Units
cboe_c1options_binaryorderentry_boe3_v1_1_31.number_of_units.parse = TvbRange.uint

-- Display: Number Of Units
cboe_c1options_binaryorderentry_boe3_v1_1_31.number_of_units.display = function(value)
  return "Number Of Units: "..value
end

-- Dissect: Number Of Units
cboe_c1options_binaryorderentry_boe3_v1_1_31.number_of_units.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.number_of_units.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.number_of_units.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.number_of_units.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.number_of_units, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Open Close: Indicates status of member position in the option

cboe_c1options_binaryorderentry_boe3_v1_1_31.open_close = {}

-- Size: Open Close
cboe_c1options_binaryorderentry_boe3_v1_1_31.open_close.size = 1

-- Display: Open Close
cboe_c1options_binaryorderentry_boe3_v1_1_31.open_close.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Open Close: No Value"
  end

  if value == "O" then
    return "Open Close: Open (O)"
  end
  if value == "C" then
    return "Open Close: Close (C)"
  end
  if value == "N" then
    return "Open Close: None (N)"
  end

  return "Open Close: Unknown("..value..")"
end

-- Dissect: Open Close
cboe_c1options_binaryorderentry_boe3_v1_1_31.open_close.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.open_close.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.open_close.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Open Close: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.open_close, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ord Type

cboe_c1options_binaryorderentry_boe3_v1_1_31.ord_type = {}

-- Size: Ord Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.ord_type.size = 1

-- Display: Ord Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.ord_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Ord Type: No Value"
  end

  if value == "1" then
    return "Ord Type: Market (1)"
  end
  if value == "2" then
    return "Ord Type: Limit (2)"
  end
  if value == "3" then
    return "Ord Type: Stop (3)"
  end
  if value == "4" then
    return "Ord Type: Stop Limit (4)"
  end

  return "Ord Type: Unknown("..value..")"
end

-- Dissect: Ord Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.ord_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.ord_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.ord_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Ord Type: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.ord_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id: Order identifier supplied by Cboe

cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id = {}

-- Size: Order Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.size = 8

-- Parse: Order Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Origin: Floor acronym of Market Maker on whose behalf this order is being

cboe_c1options_binaryorderentry_boe3_v1_1_31.order_origin = {}

-- Size: Order Origin
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_origin.size = 3

-- Display: Order Origin
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_origin.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Order Origin: No Value"
  end

  return "Order Origin: "..value
end

-- Dissect: Order Origin
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_origin.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_origin.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_origin.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Order Origin: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.order_origin, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Qty: Order quantity

cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty = {}

-- Size: Order Qty
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.size = 4

-- Parse: Order Qty
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.parse = TvbRange.le_uint

-- Display: Order Qty
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.display = function(value)
  return "Order Qty: "..value
end

-- Dissect: Order Qty
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.order_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Qty Short: Order quantity

cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty_short = {}

-- Size: Order Qty Short
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty_short.size = 2

-- Parse: Order Qty Short
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty_short.parse = TvbRange.le_uint

-- Display: Order Qty Short
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty_short.display = function(value)
  return "Order Qty Short: "..value
end

-- Dissect: Order Qty Short
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty_short.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty_short.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.order_qty_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Reject Reason: Single character code for the rejection of an order

cboe_c1options_binaryorderentry_boe3_v1_1_31.order_reject_reason = {}

-- Size: Order Reject Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_reject_reason.size = 1

-- Display: Order Reject Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Order Reject Reason: No Value"
  end

  return "Order Reject Reason: "..value
end

-- Dissect: Order Reject Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Order Reject Reason: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.order_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Restatement Reason: The reason for this Order Restated message

cboe_c1options_binaryorderentry_boe3_v1_1_31.order_restatement_reason = {}

-- Size: Order Restatement Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_restatement_reason.size = 1

-- Display: Order Restatement Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_restatement_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Order Restatement Reason: No Value"
  end

  if value == "E" then
    return "Order Restatement Reason: Reduction Of Ord Qty Due To Equity Leg Reject (E)"
  end
  if value == "F" then
    return "Order Restatement Reason: Represented On Floor (F)"
  end
  if value == "L" then
    return "Order Restatement Reason: Reload (L)"
  end
  if value == "P" then
    return "Order Restatement Reason: Price Sliding Reprice (P)"
  end
  if value == "Q" then
    return "Order Restatement Reason: Liquidity Updated (Q)"
  end
  if value == "R" then
    return "Order Restatement Reason: Reroute (R)"
  end
  if value == "S" then
    return "Order Restatement Reason: Ship And Post (S)"
  end
  if value == "W" then
    return "Order Restatement Reason: Wash (W)"
  end
  if value == "f" then
    return "Order Restatement Reason: Unsolicited Floor Action (f)"
  end

  return "Order Restatement Reason: Unknown("..value..")"
end

-- Dissect: Order Restatement Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_restatement_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_restatement_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_restatement_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Order Restatement Reason: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.order_restatement_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Router Subsidy: Order router subsidy eligibility

cboe_c1options_binaryorderentry_boe3_v1_1_31.order_router_subsidy = {}

-- Size: Order Router Subsidy
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_router_subsidy.size = 1

-- Display: Order Router Subsidy
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_router_subsidy.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Order Router Subsidy: No Value"
  end

  if value == "N" then
    return "Order Router Subsidy: No (N)"
  end
  if value == "Y" then
    return "Order Router Subsidy: Yes (Y)"
  end

  return "Order Router Subsidy: Unknown("..value..")"
end

-- Dissect: Order Router Subsidy
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_router_subsidy.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_router_subsidy.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_router_subsidy.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Order Router Subsidy: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.order_router_subsidy, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Orig Cl Ord Id

cboe_c1options_binaryorderentry_boe3_v1_1_31.orig_cl_ord_id = {}

-- Size: Orig Cl Ord Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.orig_cl_ord_id.size = 20

-- Display: Orig Cl Ord Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.orig_cl_ord_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Orig Cl Ord Id: No Value"
  end

  return "Orig Cl Ord Id: "..value
end

-- Dissect: Orig Cl Ord Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.orig_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.orig_cl_ord_id.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.orig_cl_ord_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Orig Cl Ord Id: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.orig_cl_ord_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Orig Time: Time of the original transaction

cboe_c1options_binaryorderentry_boe3_v1_1_31.orig_time = {}

-- Size: Orig Time
cboe_c1options_binaryorderentry_boe3_v1_1_31.orig_time.size = 8

-- Parse: Orig Time
cboe_c1options_binaryorderentry_boe3_v1_1_31.orig_time.parse = TvbRange.le_uint64

-- Dissect: Orig Time
cboe_c1options_binaryorderentry_boe3_v1_1_31.orig_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.orig_time.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.orig_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.orig_time
  if cboe_c1options_binaryorderentry_boe3_v1_1_31.timestamp_format == 3 then field = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.orig_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Password: The password associated with the SessionId and SessionSubId.

cboe_c1options_binaryorderentry_boe3_v1_1_31.password = {}

-- Size: Password
cboe_c1options_binaryorderentry_boe3_v1_1_31.password.size = 10

-- Display: Password
cboe_c1options_binaryorderentry_boe3_v1_1_31.password.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Password: No Value"
  end

  return "Password: "..value
end

-- Dissect: Password
cboe_c1options_binaryorderentry_boe3_v1_1_31.password.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.password.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.password.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Password: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.password, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Posting Instruction

cboe_c1options_binaryorderentry_boe3_v1_1_31.posting_instruction = {}

-- Size: Posting Instruction
cboe_c1options_binaryorderentry_boe3_v1_1_31.posting_instruction.size = 1

-- Display: Posting Instruction
cboe_c1options_binaryorderentry_boe3_v1_1_31.posting_instruction.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Posting Instruction: No Value"
  end

  if value == "P" then
    return "Posting Instruction: Post Only (P)"
  end
  if value == "B" then
    return "Posting Instruction: Book Only (B)"
  end
  if value == "N" then
    return "Posting Instruction: Book Only No Slide (N)"
  end
  if value == "R" then
    return "Posting Instruction: Post Only No Slide (R)"
  end
  if value == "I" then
    return "Posting Instruction: Book Only Ioc (I)"
  end

  return "Posting Instruction: Unknown("..value..")"
end

-- Dissect: Posting Instruction
cboe_c1options_binaryorderentry_boe3_v1_1_31.posting_instruction.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.posting_instruction.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.posting_instruction.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Posting Instruction: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.posting_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: Limit price

cboe_c1options_binaryorderentry_boe3_v1_1_31.price = {}

-- Size: Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.price.size = 8

-- Parse: Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.price.parse = TvbRange.le_int64

-- Display: Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_binaryorderentry_boe3_v1_1_31.price.parse(range)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.price.translate(raw)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Short: Limit price

cboe_c1options_binaryorderentry_boe3_v1_1_31.price_short = {}

-- Size: Price Short
cboe_c1options_binaryorderentry_boe3_v1_1_31.price_short.size = 4

-- Parse: Price Short
cboe_c1options_binaryorderentry_boe3_v1_1_31.price_short.parse = TvbRange.le_int

-- Display: Price Short
cboe_c1options_binaryorderentry_boe3_v1_1_31.price_short.display = function(value)
  return "Price Short: "..value
end

-- Translate: Price Short
cboe_c1options_binaryorderentry_boe3_v1_1_31.price_short.translate = function(raw)
  return raw/10000
end

-- Dissect: Price Short
cboe_c1options_binaryorderentry_boe3_v1_1_31.price_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.price_short.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_binaryorderentry_boe3_v1_1_31.price_short.parse(range)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.price_short.translate(raw)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.price_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Type

cboe_c1options_binaryorderentry_boe3_v1_1_31.price_type = {}

-- Size: Price Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.price_type.size = 1

-- Display: Price Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.price_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Price Type: No Value"
  end

  if value == "0" then
    return "Price Type: Fixed Cabinet Trade Price (0)"
  end
  if value == "2" then
    return "Price Type: Price Per Unit (2)"
  end
  if value == "3" then
    return "Price Type: Fixed Amount (3)"
  end

  return "Price Type: Unknown("..value..")"
end

-- Dissect: Price Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.price_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.price_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.price_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Price Type: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.price_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Purge Reject Reason: Single character code for the rejection of a purge request

cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_reject_reason = {}

-- Size: Purge Reject Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_reject_reason.size = 1

-- Display: Purge Reject Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Purge Reject Reason: No Value"
  end

  return "Purge Reject Reason: "..value
end

-- Dissect: Purge Reject Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Purge Reject Reason: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.purge_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Put Or Call: When sending Cboe native symbology, set PutOrCall to ASCII NUL (0x00)

cboe_c1options_binaryorderentry_boe3_v1_1_31.put_or_call = {}

-- Size: Put Or Call
cboe_c1options_binaryorderentry_boe3_v1_1_31.put_or_call.size = 1

-- Display: Put Or Call
cboe_c1options_binaryorderentry_boe3_v1_1_31.put_or_call.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Put Or Call: No Value"
  end

  if value == "0" then
    return "Put Or Call: Put (0)"
  end
  if value == "1" then
    return "Put Or Call: Call (1)"
  end

  return "Put Or Call: Unknown("..value..")"
end

-- Dissect: Put Or Call
cboe_c1options_binaryorderentry_boe3_v1_1_31.put_or_call.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.put_or_call.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.put_or_call.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Put Or Call: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.put_or_call, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Cnt: Number of quotes in the message

cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cnt = {}

-- Size: Quote Cnt
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cnt.size = 1

-- Parse: Quote Cnt
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cnt.parse = TvbRange.uint

-- Display: Quote Cnt
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cnt.display = function(value)
  return "Quote Cnt: "..value
end

-- Dissect: Quote Cnt
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cnt.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cnt.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cnt.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cnt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_cnt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Reject Reason: Single character code for the rejection of an order

cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_reject_reason = {}

-- Size: Quote Reject Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_reject_reason.size = 1

-- Display: Quote Reject Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Quote Reject Reason: No Value"
  end

  return "Quote Reject Reason: "..value
end

-- Dissect: Quote Reject Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Quote Reject Reason: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Reject Sub Reason: Single character sub-reason code for the rejection of a quote

cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_reject_sub_reason = {}

-- Size: Quote Reject Sub Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_reject_sub_reason.size = 1

-- Display: Quote Reject Sub Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_reject_sub_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Quote Reject Sub Reason: No Value"
  end

  return "Quote Reject Sub Reason: "..value
end

-- Dissect: Quote Reject Sub Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_reject_sub_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_reject_sub_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_reject_sub_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Quote Reject Sub Reason: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_reject_sub_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Result: Result of the quote request

cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_result = {}

-- Size: Quote Result
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_result.size = 1

-- Display: Quote Result
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_result.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Quote Result: No Value"
  end

  if value == "A" then
    return "Quote Result: New Quote (A)"
  end
  if value == "I" then
    return "Quote Result: Ioc Quote Accepted (I)"
  end
  if value == "L" then
    return "Quote Result: Modified Loss Of Priority (L)"
  end
  if value == "R" then
    return "Quote Result: Modified Retains Priority (R)"
  end
  if value == "N" then
    return "Quote Result: No Change Matches Existing Quote (N)"
  end
  if value == "D" then
    return "Quote Result: New Quote But May Remove Liquidity (D)"
  end
  if value == "d" then
    return "Quote Result: Modified But May Remove Liquidity (d)"
  end
  if value == "V" then
    return "Quote Result: No Change Existing Constituent Series Quote Modify Attempt After (V)"
  end
  if value == "U" then
    return "Quote Result: User Cancelled (U)"
  end
  if value == "a" then
    return "Quote Result: Admin (a)"
  end
  if value == "O" then
    return "Quote Result: Rejected Doesnt Match A Known Quote (O)"
  end
  if value == "P" then
    return "Quote Result: Rejected Cant Post (P)"
  end
  if value == "f" then
    return "Quote Result: Risk Management Firm Or Custom Group Id Level (f)"
  end
  if value == "S" then
    return "Quote Result: Rejected Symbol Not Found (S)"
  end
  if value == "p" then
    return "Quote Result: Rejected Invalid Price (p)"
  end
  if value == "r" then
    return "Quote Result: Invalid Remove (r)"
  end
  if value == "s" then
    return "Quote Result: Risk Management Risk Root Level (s)"
  end
  if value == "u" then
    return "Quote Result: Rejected Other Reason (u)"
  end
  if value == "+" then
    return "Quote Result: Risk Management Efid Group Level (+)"
  end
  if value == "c" then
    return "Quote Result: Rejected Closing Only Series (c)"
  end
  if value == "v" then
    return "Quote Result: Rejected Attempt To Add Constituent Series Quote After Cutoff (v)"
  end

  return "Quote Result: Unknown("..value..")"
end

-- Dissect: Quote Result
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_result.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_result.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_result.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Quote Result: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_result, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Symbol: Entire Cboe format symbol for a quote update

cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_symbol = {}

-- Size: Quote Symbol
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_symbol.size = 6

-- Display: Quote Symbol
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Quote Symbol: No Value"
  end

  return "Quote Symbol: "..value
end

-- Dissect: Quote Symbol
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_symbol.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_symbol.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Quote Symbol: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Update Id: ID chosen by the member

cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_id = {}

-- Size: Quote Update Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_id.size = 16

-- Display: Quote Update Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Quote Update Id: No Value"
  end

  return "Quote Update Id: "..value
end

-- Dissect: Quote Update Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_id.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Quote Update Id: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_update_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ratio Qty: Integer ratio of a complex leg with respect to the other legs of a

cboe_c1options_binaryorderentry_boe3_v1_1_31.ratio_qty = {}

-- Size: Ratio Qty
cboe_c1options_binaryorderentry_boe3_v1_1_31.ratio_qty.size = 4

-- Parse: Ratio Qty
cboe_c1options_binaryorderentry_boe3_v1_1_31.ratio_qty.parse = TvbRange.le_uint

-- Display: Ratio Qty
cboe_c1options_binaryorderentry_boe3_v1_1_31.ratio_qty.display = function(value)
  return "Ratio Qty: "..value
end

-- Dissect: Ratio Qty
cboe_c1options_binaryorderentry_boe3_v1_1_31.ratio_qty.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.ratio_qty.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.ratio_qty.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.ratio_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.ratio_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replay Instruction: Controls replay behavior for unknown units.

cboe_c1options_binaryorderentry_boe3_v1_1_31.replay_instruction = {}

-- Size: Replay Instruction
cboe_c1options_binaryorderentry_boe3_v1_1_31.replay_instruction.size = 1

-- Parse: Replay Instruction
cboe_c1options_binaryorderentry_boe3_v1_1_31.replay_instruction.parse = TvbRange.string

-- Display: Replay Instruction
cboe_c1options_binaryorderentry_boe3_v1_1_31.replay_instruction.labels = {
  ["D"] = "Replay Instruction: Deep Replay Of Specified Unit (D)",
  ["F"] = "Replay Instruction: Fail If Unit Not Specified (F)",
  ["R"] = "Replay Instruction: Replay Any Unspecified Unit From Zero (R)",
  ["S"] = "Replay Instruction: Skip Replay Of Unspecified Units (S)",
}

cboe_c1options_binaryorderentry_boe3_v1_1_31.replay_instruction.display = function(value)
  return cboe_c1options_binaryorderentry_boe3_v1_1_31.replay_instruction.labels[value] or "Replay Instruction: Unknown("..value..")"
end

-- Dissect: Replay Instruction
cboe_c1options_binaryorderentry_boe3_v1_1_31.replay_instruction.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.replay_instruction.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.replay_instruction.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.replay_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.replay_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Report Time: The time a Floor Trade is reported

cboe_c1options_binaryorderentry_boe3_v1_1_31.report_time = {}

-- Size: Report Time
cboe_c1options_binaryorderentry_boe3_v1_1_31.report_time.size = 8

-- Parse: Report Time
cboe_c1options_binaryorderentry_boe3_v1_1_31.report_time.parse = TvbRange.le_uint64

-- Dissect: Report Time
cboe_c1options_binaryorderentry_boe3_v1_1_31.report_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.report_time.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.report_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.report_time
  if cboe_c1options_binaryorderentry_boe3_v1_1_31.timestamp_format == 3 then field = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.report_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Request Received Time: A hardware timestamp, populated with nanosecond precision, that

cboe_c1options_binaryorderentry_boe3_v1_1_31.request_received_time = {}

-- Size: Request Received Time
cboe_c1options_binaryorderentry_boe3_v1_1_31.request_received_time.size = 8

-- Parse: Request Received Time
cboe_c1options_binaryorderentry_boe3_v1_1_31.request_received_time.parse = TvbRange.le_uint64

-- Dissect: Request Received Time
cboe_c1options_binaryorderentry_boe3_v1_1_31.request_received_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.request_received_time.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.request_received_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.request_received_time
  if cboe_c1options_binaryorderentry_boe3_v1_1_31.timestamp_format == 3 then field = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.request_received_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved

cboe_c1options_binaryorderentry_boe3_v1_1_31.reserved = {}

-- Size: Reserved
cboe_c1options_binaryorderentry_boe3_v1_1_31.reserved.size = 41

-- Parse: Reserved
cboe_c1options_binaryorderentry_boe3_v1_1_31.reserved.parse = TvbRange.bytes

-- Display: Reserved
cboe_c1options_binaryorderentry_boe3_v1_1_31.reserved.display = function(value)
  return "Reserved: "..value
end

-- Dissect: Reserved
cboe_c1options_binaryorderentry_boe3_v1_1_31.reserved.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.reserved.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.reserved.parse(range):tohex(false, " ")
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.reserved, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved Field: Reserved header field

cboe_c1options_binaryorderentry_boe3_v1_1_31.reserved_field = {}

-- Size: Reserved Field
cboe_c1options_binaryorderentry_boe3_v1_1_31.reserved_field.size = 1

-- Parse: Reserved Field
cboe_c1options_binaryorderentry_boe3_v1_1_31.reserved_field.parse = TvbRange.bytes

-- Display: Reserved Field
cboe_c1options_binaryorderentry_boe3_v1_1_31.reserved_field.display = function(value)
  return "Reserved Field: "..value
end

-- Dissect: Reserved Field
cboe_c1options_binaryorderentry_boe3_v1_1_31.reserved_field.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.reserved_field.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.reserved_field.parse(range):tohex(false, " ")
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.reserved_field.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.reserved_field, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Restatement Reason: The reason for this Quote Restated message

cboe_c1options_binaryorderentry_boe3_v1_1_31.restatement_reason = {}

-- Size: Restatement Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.restatement_reason.size = 1

-- Display: Restatement Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.restatement_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Restatement Reason: No Value"
  end

  if value == "Q" then
    return "Restatement Reason: Liquidity (Q)"
  end
  if value == "W" then
    return "Restatement Reason: Wash (W)"
  end

  return "Restatement Reason: Unknown("..value..")"
end

-- Dissect: Restatement Reason
cboe_c1options_binaryorderentry_boe3_v1_1_31.restatement_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.restatement_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.restatement_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Restatement Reason: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.restatement_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Risk Reset Result: <space> = Ignored; exceeds 1 reset per 100 milliseconds

cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_reset_result = {}

-- Size: Risk Reset Result
cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_reset_result.size = 1

-- Display: Risk Reset Result
cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_reset_result.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Risk Reset Result: No Value"
  end

  if value == " " then
    return "Risk Reset Result: Ignored (<whitespace>)"
  end
  if value == "C" then
    return "Risk Reset Result: Rejected Exceeds Custom Group Id Limit (C)"
  end
  if value == "D" then
    return "Risk Reset Result: Rejected Automatic Risk Resets Are Disabled (D)"
  end
  if value == "E" then
    return "Risk Reset Result: Rejected Empty Reset Risk Field (E)"
  end
  if value == "F" then
    return "Risk Reset Result: Rejected Exceeds Firm Reset Limit (F)"
  end
  if value == "I" then
    return "Risk Reset Result: Rejected Incorrect Data Center (I)"
  end
  if value == "M" then
    return "Risk Reset Result: Rejected Invalid Matching Unit (M)"
  end
  if value == "S" then
    return "Risk Reset Result: Rejected Exceeds Risk Root Reset Limit (S)"
  end
  if value == "U" then
    return "Risk Reset Result: Rejected Invalid Risk Root (U)"
  end
  if value == "Y" then
    return "Risk Reset Result: Success (Y)"
  end
  if value == "c" then
    return "Risk Reset Result: Rejected Invalid Efid Clearing Firm (c)"
  end
  if value == "y" then
    return "Risk Reset Result: Rejected In Replay (y)"
  end

  return "Risk Reset Result: Unknown("..value..")"
end

-- Dissect: Risk Reset Result
cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_reset_result.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_reset_result.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_reset_result.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 and range:raw() ~= "\32" then
    display = "Risk Reset Result: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.risk_reset_result, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Risk Root: The underlying symbol

cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_root = {}

-- Size: Risk Root
cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_root.size = 6

-- Display: Risk Root
cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_root.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Risk Root: No Value"
  end

  return "Risk Root: "..value
end

-- Dissect: Risk Root
cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_root.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_root.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_root.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Risk Root: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.risk_root, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Risk Status Id: User defined identifier of a Reset Risk message

cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_status_id = {}

-- Size: Risk Status Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_status_id.size = 16

-- Display: Risk Status Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_status_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Risk Status Id: No Value"
  end

  return "Risk Status Id: "..value
end

-- Dissect: Risk Status Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_status_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_status_id.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_status_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Risk Status Id: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.risk_status_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rout Strategy: Routing Strategy

cboe_c1options_binaryorderentry_boe3_v1_1_31.rout_strategy = {}

-- Size: Rout Strategy
cboe_c1options_binaryorderentry_boe3_v1_1_31.rout_strategy.size = 6

-- Display: Rout Strategy
cboe_c1options_binaryorderentry_boe3_v1_1_31.rout_strategy.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Rout Strategy: No Value"
  end

  return "Rout Strategy: "..value
end

-- Dissect: Rout Strategy
cboe_c1options_binaryorderentry_boe3_v1_1_31.rout_strategy.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.rout_strategy.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.rout_strategy.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Rout Strategy: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.rout_strategy, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Route Delivery Method

cboe_c1options_binaryorderentry_boe3_v1_1_31.route_delivery_method = {}

-- Size: Route Delivery Method
cboe_c1options_binaryorderentry_boe3_v1_1_31.route_delivery_method.size = 3

-- Display: Route Delivery Method
cboe_c1options_binaryorderentry_boe3_v1_1_31.route_delivery_method.labels = {
  ["RTI"] = "Route Delivery Method: Route To Improve (RTI)",
  ["RTF"] = "Route Delivery Method: Route To Fill (RTF)",
}

cboe_c1options_binaryorderentry_boe3_v1_1_31.route_delivery_method.display = function(value)
  return cboe_c1options_binaryorderentry_boe3_v1_1_31.route_delivery_method.labels[value] or "Route Delivery Method: Unknown("..value..")"
end

-- Dissect: Route Delivery Method
cboe_c1options_binaryorderentry_boe3_v1_1_31.route_delivery_method.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.route_delivery_method.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.route_delivery_method.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Route Delivery Method: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.route_delivery_method, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Routing Firm Id: Used to optionally convey the routing firm of the order

cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id = {}

-- Size: Routing Firm Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.size = 4

-- Display: Routing Firm Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Routing Firm Id: No Value"
  end

  return "Routing Firm Id: "..value
end

-- Dissect: Routing Firm Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Routing Firm Id: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.routing_firm_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Routing Modifier: 2nd character (C1, C2, and EDGX only for simple instruments)

cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_modifier = {}

-- Size: Routing Modifier
cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_modifier.size = 1

-- Display: Routing Modifier
cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_modifier.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Routing Modifier: No Value"
  end

  if value == "L" then
    return "Routing Modifier: Do Not Expose Order (L)"
  end
  if value == "S" then
    return "Routing Modifier: Expose Order (S)"
  end

  return "Routing Modifier: Unknown("..value..")"
end

-- Dissect: Routing Modifier
cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_modifier.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_modifier.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_modifier.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Routing Modifier: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.routing_modifier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Routing Reserved: 3rd and 4th characters, not specified

cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_reserved = {}

-- Size: Routing Reserved
cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_reserved.size = 2

-- Display: Routing Reserved
cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_reserved.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Routing Reserved: No Value"
  end

  return "Routing Reserved: "..value
end

-- Dissect: Routing Reserved
cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_reserved.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_reserved.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_reserved.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Routing Reserved: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.routing_reserved, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Routing Type: 1st character

cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_type = {}

-- Size: Routing Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_type.size = 1

-- Display: Routing Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Routing Type: No Value"
  end

  if value == "B" then
    return "Routing Type: Book Only (B)"
  end
  if value == "P" then
    return "Routing Type: Post Only (P)"
  end
  if value == "R" then
    return "Routing Type: Routable (R)"
  end
  if value == "S" then
    return "Routing Type: Super Aggressive (S)"
  end
  if value == "X" then
    return "Routing Type: Aggressive (X)"
  end
  if value == "D" then
    return "Routing Type: Complex Book Only (D)"
  end

  return "Routing Type: Unknown("..value..")"
end

-- Dissect: Routing Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Routing Type: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.routing_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Scratch Pad: Field ignored by Cboe (any value is accepted)

cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad = {}

-- Size: Scratch Pad
cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.size = 2

-- Parse: Scratch Pad
cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.parse = TvbRange.le_uint

-- Display: Scratch Pad
cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.display = function(value)
  return "Scratch Pad: "..value
end

-- Dissect: Scratch Pad
cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.scratch_pad, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Secondary Exec Id: Indicates whether a fill or partial fill is a complex instrument fill or a
-- single leg fill that comprises a complex execution

cboe_c1options_binaryorderentry_boe3_v1_1_31.secondary_exec_id = {}

-- Size: Secondary Exec Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.secondary_exec_id.size = 8

-- Parse: Secondary Exec Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.secondary_exec_id.parse = TvbRange.le_uint64

-- Display: Secondary Exec Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.secondary_exec_id.display = function(value)
  return "Secondary Exec Id: "..value
end

-- Dissect: Secondary Exec Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.secondary_exec_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.secondary_exec_id.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.secondary_exec_id.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.secondary_exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.secondary_exec_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Secondary Order Id: Denotes an alternative OrderID which is present on Cboe market data

cboe_c1options_binaryorderentry_boe3_v1_1_31.secondary_order_id = {}

-- Size: Secondary Order Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.secondary_order_id.size = 8

-- Parse: Secondary Order Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.secondary_order_id.parse = TvbRange.le_uint64

-- Display: Secondary Order Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.secondary_order_id.display = function(value)
  return "Secondary Order Id: "..value
end

-- Dissect: Secondary Order Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.secondary_order_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.secondary_order_id.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.secondary_order_id.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.secondary_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.secondary_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Send Time: GMT timestamp when the mass cancel or purge was sent by the Market Maker to the
-- Exchange

cboe_c1options_binaryorderentry_boe3_v1_1_31.send_time = {}

-- Size: Send Time
cboe_c1options_binaryorderentry_boe3_v1_1_31.send_time.size = 8

-- Parse: Send Time
cboe_c1options_binaryorderentry_boe3_v1_1_31.send_time.parse = TvbRange.le_uint64

-- Dissect: Send Time
cboe_c1options_binaryorderentry_boe3_v1_1_31.send_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.send_time.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.send_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.send_time
  if cboe_c1options_binaryorderentry_boe3_v1_1_31.timestamp_format == 3 then field = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.send_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sender Location Id

cboe_c1options_binaryorderentry_boe3_v1_1_31.sender_location_id = {}

-- Size: Sender Location Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.sender_location_id.size = 1

-- Display: Sender Location Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.sender_location_id.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Sender Location Id: No Value"
  end

  if value == "F" then
    return "Sender Location Id: Floor (F)"
  end
  if value == " " then
    return "Sender Location Id: Electronic Execution (<whitespace>)"
  end

  return "Sender Location Id: Unknown("..value..")"
end

-- Dissect: Sender Location Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.sender_location_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.sender_location_id.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.sender_location_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 and range:raw() ~= "\32" then
    display = "Sender Location Id: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.sender_location_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: Last Received Sequence number for the unit.

cboe_c1options_binaryorderentry_boe3_v1_1_31.sequence_number = {}

-- Size: Sequence Number
cboe_c1options_binaryorderentry_boe3_v1_1_31.sequence_number.size = 4

-- Parse: Sequence Number
cboe_c1options_binaryorderentry_boe3_v1_1_31.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
cboe_c1options_binaryorderentry_boe3_v1_1_31.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
cboe_c1options_binaryorderentry_boe3_v1_1_31.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.sequence_number.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.sequence_number.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Eligibility

cboe_c1options_binaryorderentry_boe3_v1_1_31.session_eligibility = {}

-- Size: Session Eligibility
cboe_c1options_binaryorderentry_boe3_v1_1_31.session_eligibility.size = 1

-- Display: Session Eligibility
cboe_c1options_binaryorderentry_boe3_v1_1_31.session_eligibility.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Session Eligibility: No Value"
  end

  if value == "R" then
    return "Session Eligibility: Order Participates In Regular Trading Hours (R)"
  end
  if value == "A" then
    return "Session Eligibility: Order Participates In Both Global And Regular Trading Hours Also Allows For Participation In Curb Trading Session (A)"
  end
  if value == "B" then
    return "Session Eligibility: Order Participates In Both Rth And Curb Session (B)"
  end
  if value == "G" then
    return "Session Eligibility: Order Participates In Global Trading Hours Only (G)"
  end
  if value == "H" then
    return "Session Eligibility: Order Participates In Both Global Trading Hours And Regular Trading Hours (H)"
  end

  return "Session Eligibility: Unknown("..value..")"
end

-- Dissect: Session Eligibility
cboe_c1options_binaryorderentry_boe3_v1_1_31.session_eligibility.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.session_eligibility.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.session_eligibility.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Session Eligibility: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.session_eligibility, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Id: Session Id as supplied by CFE

cboe_c1options_binaryorderentry_boe3_v1_1_31.session_id = {}

-- Size: Session Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.session_id.size = 4

-- Display: Session Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.session_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session Id: No Value"
  end

  return "Session Id: "..value
end

-- Dissect: Session Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.session_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.session_id.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.session_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Session Id: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Sub Id: Session Sub Id as supplied by CFE

cboe_c1options_binaryorderentry_boe3_v1_1_31.session_sub_id = {}

-- Size: Session Sub Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.session_sub_id.size = 4

-- Display: Session Sub Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.session_sub_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session Sub Id: No Value"
  end

  return "Session Sub Id: "..value
end

-- Dissect: Session Sub Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.session_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.session_sub_id.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.session_sub_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Session Sub Id: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.session_sub_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side

cboe_c1options_binaryorderentry_boe3_v1_1_31.side = {}

-- Size: Side
cboe_c1options_binaryorderentry_boe3_v1_1_31.side.size = 1

-- Display: Side
cboe_c1options_binaryorderentry_boe3_v1_1_31.side.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Side: No Value"
  end

  if value == "1" then
    return "Side: Buy (1)"
  end
  if value == "2" then
    return "Side: Sell (2)"
  end
  if value == "5" then
    return "Side: Sell Short (5)"
  end
  if value == "6" then
    return "Side: Sell Short Exempt Stock Leg Only C 1 And Edgx Only (6)"
  end

  return "Side: Unknown("..value..")"
end

-- Dissect: Side
cboe_c1options_binaryorderentry_boe3_v1_1_31.side.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.side.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Side: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Size Modifier: Controls the behavior of the quote OrderQty field

cboe_c1options_binaryorderentry_boe3_v1_1_31.size_modifier = {}

-- Size: Size Modifier
cboe_c1options_binaryorderentry_boe3_v1_1_31.size_modifier.size = 1

-- Display: Size Modifier
cboe_c1options_binaryorderentry_boe3_v1_1_31.size_modifier.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Size Modifier: New Quote Size"
  end

  if value == "R" then
    return "Size Modifier: Reduce Outstanding Size Of Quote By The Order Qty Provided (R)"
  end
  if value == 0 then
    return "Size Modifier: New Quote Size"
  end

  return "Size Modifier: Unknown("..value..")"
end

-- Dissect: Size Modifier
cboe_c1options_binaryorderentry_boe3_v1_1_31.size_modifier.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.size_modifier.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.size_modifier.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Size Modifier: New Quote Size"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.size_modifier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Source Matching Unit: Matching unit originating the message

cboe_c1options_binaryorderentry_boe3_v1_1_31.source_matching_unit = {}

-- Size: Source Matching Unit
cboe_c1options_binaryorderentry_boe3_v1_1_31.source_matching_unit.size = 1

-- Parse: Source Matching Unit
cboe_c1options_binaryorderentry_boe3_v1_1_31.source_matching_unit.parse = TvbRange.uint

-- Display: Source Matching Unit
cboe_c1options_binaryorderentry_boe3_v1_1_31.source_matching_unit.display = function(value)
  return "Source Matching Unit: "..value
end

-- Dissect: Source Matching Unit
cboe_c1options_binaryorderentry_boe3_v1_1_31.source_matching_unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.source_matching_unit.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.source_matching_unit.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.source_matching_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.source_matching_unit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Start Of Message: B0 E3 (58288)

cboe_c1options_binaryorderentry_boe3_v1_1_31.start_of_message = {}

-- Size: Start Of Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.start_of_message.size = 2

-- Parse: Start Of Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.start_of_message.parse = TvbRange.le_uint

-- Display: Start Of Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.start_of_message.display = function(value)
  return "Start Of Message: "..value
end

-- Dissect: Start Of Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.start_of_message.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.start_of_message.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.start_of_message.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.start_of_message.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.start_of_message, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stop Px: Stop price

cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px = {}

-- Size: Stop Px
cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px.size = 8

-- Parse: Stop Px
cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px.parse = TvbRange.le_int64

-- Display: Stop Px
cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px.display = function(value)
  return "Stop Px: "..value
end

-- Translate: Stop Px
cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Stop Px
cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px.parse(range)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px.translate(raw)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.stop_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stop Px Type: Indicates what kind of stop price is being sent

cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px_type = {}

-- Size: Stop Px Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px_type.size = 1

-- Display: Stop Px Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Stop Px Type: No Value"
  end

  if value == "L" then
    return "Stop Px Type: Fixed Limit Price (L)"
  end
  if value == "B" then
    return "Stop Px Type: Fixed Underlying Bid Price Or Index Level (B)"
  end
  if value == "A" then
    return "Stop Px Type: Fixed Underlying Ask Price Or Index Level (A)"
  end

  return "Stop Px Type: Unknown("..value..")"
end

-- Dissect: Stop Px Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Stop Px Type: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.stop_px_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strategy Id: Used to declare when a strategy is used

cboe_c1options_binaryorderentry_boe3_v1_1_31.strategy_id = {}

-- Size: Strategy Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.strategy_id.size = 1

-- Display: Strategy Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.strategy_id.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Strategy Id: No Value"
  end

  if value == "C" then
    return "Strategy Id: Conversion (C)"
  end
  if value == "R" then
    return "Strategy Id: Reversal (R)"
  end
  if value == "M" then
    return "Strategy Id: Merger (M)"
  end
  if value == "S" then
    return "Strategy Id: Short Stock Interest (S)"
  end
  if value == "J" then
    return "Strategy Id: Jelly Roll (J)"
  end
  if value == "F" then
    return "Strategy Id: Compression Forum (F)"
  end
  if value == "B" then
    return "Strategy Id: Box Spread (B)"
  end
  if value == "A" then
    return "Strategy Id: Box Swap (A)"
  end

  return "Strategy Id: Unknown("..value..")"
end

-- Dissect: Strategy Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.strategy_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.strategy_id.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.strategy_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Strategy Id: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.strategy_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Price: Strike Price for option

cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price = {}

-- Size: Strike Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.size = 8

-- Parse: Strike Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.parse = TvbRange.le_int64

-- Display: Strike Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Strike Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.parse(range)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.translate(raw)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.strike_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sub Liquidity Indicator: Additional information about an execution

cboe_c1options_binaryorderentry_boe3_v1_1_31.sub_liquidity_indicator = {}

-- Size: Sub Liquidity Indicator
cboe_c1options_binaryorderentry_boe3_v1_1_31.sub_liquidity_indicator.size = 1

-- Display: Sub Liquidity Indicator
cboe_c1options_binaryorderentry_boe3_v1_1_31.sub_liquidity_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Sub Liquidity Indicator: No Additional Information"
  end

  if value == "S" then
    return "Sub Liquidity Indicator: Execution From Order That Set The Nbbo (S)"
  end
  if value == "J" then
    return "Sub Liquidity Indicator: Nbbo Joiner (J)"
  end
  if value == "B" then
    return "Sub Liquidity Indicator: Step Up Mechanism (B)"
  end
  if value == "U" then
    return "Sub Liquidity Indicator: Market Turner (U)"
  end
  if value == "b" then
    return "Sub Liquidity Indicator: Aim (b)"
  end
  if value == "C" then
    return "Sub Liquidity Indicator: Carried (C)"
  end
  if value == "D" then
    return "Sub Liquidity Indicator: Done For Day (D)"
  end
  if value == "Q" then
    return "Sub Liquidity Indicator: Qcc (Q)"
  end
  if value == "s" then
    return "Sub Liquidity Indicator: Sam (s)"
  end
  if value == "P" then
    return "Sub Liquidity Indicator: Pcc (P)"
  end
  if value == "F" then
    return "Sub Liquidity Indicator: Rfc (F)"
  end
  if value == 0 then
    return "Sub Liquidity Indicator: No Additional Information"
  end

  return "Sub Liquidity Indicator: Unknown("..value..")"
end

-- Dissect: Sub Liquidity Indicator
cboe_c1options_binaryorderentry_boe3_v1_1_31.sub_liquidity_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.sub_liquidity_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.sub_liquidity_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Sub Liquidity Indicator: No Additional Information"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.sub_liquidity_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol: Entire Cboe format symbol

cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol = {}

-- Size: Symbol
cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.size = 8

-- Display: Symbol
cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Symbol: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Target Matching Unit: Matching unit to which the message is to be directed

cboe_c1options_binaryorderentry_boe3_v1_1_31.target_matching_unit = {}

-- Size: Target Matching Unit
cboe_c1options_binaryorderentry_boe3_v1_1_31.target_matching_unit.size = 1

-- Parse: Target Matching Unit
cboe_c1options_binaryorderentry_boe3_v1_1_31.target_matching_unit.parse = TvbRange.uint

-- Display: Target Matching Unit
cboe_c1options_binaryorderentry_boe3_v1_1_31.target_matching_unit.display = function(value)
  return "Target Matching Unit: "..value
end

-- Dissect: Target Matching Unit
cboe_c1options_binaryorderentry_boe3_v1_1_31.target_matching_unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.target_matching_unit.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.target_matching_unit.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.target_matching_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.target_matching_unit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Target Party Id: A valid Parent ID of the Directed Market Maker

cboe_c1options_binaryorderentry_boe3_v1_1_31.target_party_id = {}

-- Size: Target Party Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.target_party_id.size = 4

-- Display: Target Party Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.target_party_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Target Party Id: No Value"
  end

  return "Target Party Id: "..value
end

-- Dissect: Target Party Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.target_party_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.target_party_id.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.target_party_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Target Party Id: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.target_party_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Text: Printable ASCII text, null (0x00) terminated

cboe_c1options_binaryorderentry_boe3_v1_1_31.text = {}

-- Size: Text
cboe_c1options_binaryorderentry_boe3_v1_1_31.text.size = 60

-- Display: Text
cboe_c1options_binaryorderentry_boe3_v1_1_31.text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Text: No Value"
  end

  return "Text: "..value
end

-- Dissect: Text
cboe_c1options_binaryorderentry_boe3_v1_1_31.text.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.text.size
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

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.text.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Text: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.text, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tied Hedge: Order is a tied hedge

cboe_c1options_binaryorderentry_boe3_v1_1_31.tied_hedge = {}

-- Size: Tied Hedge
cboe_c1options_binaryorderentry_boe3_v1_1_31.tied_hedge.size = 1

-- Display: Tied Hedge
cboe_c1options_binaryorderentry_boe3_v1_1_31.tied_hedge.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Tied Hedge: No Value"
  end

  if value == "N" then
    return "Tied Hedge: No (N)"
  end
  if value == "Y" then
    return "Tied Hedge: Yes (Y)"
  end

  return "Tied Hedge: Unknown("..value..")"
end

-- Dissect: Tied Hedge
cboe_c1options_binaryorderentry_boe3_v1_1_31.tied_hedge.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.tied_hedge.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.tied_hedge.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Tied Hedge: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.tied_hedge, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time In Force

cboe_c1options_binaryorderentry_boe3_v1_1_31.time_in_force = {}

-- Size: Time In Force
cboe_c1options_binaryorderentry_boe3_v1_1_31.time_in_force.size = 1

-- Display: Time In Force
cboe_c1options_binaryorderentry_boe3_v1_1_31.time_in_force.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Time In Force: No Value"
  end

  if value == "0" then
    return "Time In Force: Day (0)"
  end
  if value == "1" then
    return "Time In Force: Gtc (1)"
  end
  if value == "2" then
    return "Time In Force: At The Open (2)"
  end
  if value == "3" then
    return "Time In Force: Ioc (3)"
  end
  if value == "4" then
    return "Time In Force: Fok (4)"
  end
  if value == "6" then
    return "Time In Force: Gtd (6)"
  end
  if value == "7" then
    return "Time In Force: At The Closee (7)"
  end

  return "Time In Force: Unknown("..value..")"
end

-- Dissect: Time In Force
cboe_c1options_binaryorderentry_boe3_v1_1_31.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.time_in_force.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.time_in_force.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Time In Force: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.time_in_force, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Date

cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_date = {}

-- Size: Trade Date
cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_date.size = 4

-- Parse: Trade Date
cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_date.parse = TvbRange.le_uint

-- Display: Trade Date
cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Trade Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Trade Date
cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_date.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_date.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_date.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.trade_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Through Alert Type: Indication of a type of trade through

cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_through_alert_type = {}

-- Size: Trade Through Alert Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_through_alert_type.size = 1

-- Display: Trade Through Alert Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_through_alert_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trade Through Alert Type: No Value"
  end

  if value == "0" then
    return "Trade Through Alert Type: No Trade Through (0)"
  end
  if value == "1" then
    return "Trade Through Alert Type: Nbbo (1)"
  end
  if value == "2" then
    return "Trade Through Alert Type: Bbo (2)"
  end
  if value == "3" then
    return "Trade Through Alert Type: Sbbo (3)"
  end
  if value == "4" then
    return "Trade Through Alert Type: Book Trade Through (4)"
  end
  if value == "5" then
    return "Trade Through Alert Type: Due Dilligence Trade Through (5)"
  end

  return "Trade Through Alert Type: Unknown("..value..")"
end

-- Dissect: Trade Through Alert Type
cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_through_alert_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_through_alert_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_through_alert_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trade Through Alert Type: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.trade_through_alert_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Group Id

cboe_c1options_binaryorderentry_boe3_v1_1_31.trading_group_id = {}

-- Size: Trading Group Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.trading_group_id.size = 1

-- Display: Trading Group Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.trading_group_id.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trading Group Id: No Value"
  end

  return "Trading Group Id: "..value
end

-- Dissect: Trading Group Id
cboe_c1options_binaryorderentry_boe3_v1_1_31.trading_group_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.trading_group_id.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.trading_group_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trading Group Id: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.trading_group_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transaction Time: The exchange timestamp of the transaction

cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time = {}

-- Size: Transaction Time
cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size = 8

-- Parse: Transaction Time
cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.parse = TvbRange.le_uint64

-- Dissect: Transaction Time
cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.transaction_time
  if cboe_c1options_binaryorderentry_boe3_v1_1_31.timestamp_format == 3 then field = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.transaction_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unique Id Level: Gtc Order Filter

cboe_c1options_binaryorderentry_boe3_v1_1_31.unique_id_level = {}

-- Size: Unique Id Level
cboe_c1options_binaryorderentry_boe3_v1_1_31.unique_id_level.size = 1

-- Display: Unique Id Level
cboe_c1options_binaryorderentry_boe3_v1_1_31.unique_id_level.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Unique Id Level: No Value"
  end

  if value == "F" then
    return "Unique Id Level: Firm (F)"
  end
  if value == "M" then
    return "Unique Id Level: Efid (M)"
  end

  return "Unique Id Level: Unknown("..value..")"
end

-- Dissect: Unique Id Level
cboe_c1options_binaryorderentry_boe3_v1_1_31.unique_id_level.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.unique_id_level.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.unique_id_level.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Unique Id Level: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.unique_id_level, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unit Number: A unit number.

cboe_c1options_binaryorderentry_boe3_v1_1_31.unit_number = {}

-- Size: Unit Number
cboe_c1options_binaryorderentry_boe3_v1_1_31.unit_number.size = 1

-- Parse: Unit Number
cboe_c1options_binaryorderentry_boe3_v1_1_31.unit_number.parse = TvbRange.uint

-- Display: Unit Number
cboe_c1options_binaryorderentry_boe3_v1_1_31.unit_number.display = function(value)
  return "Unit Number: "..value
end

-- Dissect: Unit Number
cboe_c1options_binaryorderentry_boe3_v1_1_31.unit_number.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.unit_number.size
  local range = buffer(offset, length)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.unit_number.parse(range)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.unit_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.unit_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Use Drill Thru Override: Specifies whether to apply the value in DrillThruProtection

cboe_c1options_binaryorderentry_boe3_v1_1_31.use_drill_thru_override = {}

-- Size: Use Drill Thru Override
cboe_c1options_binaryorderentry_boe3_v1_1_31.use_drill_thru_override.size = 1

-- Display: Use Drill Thru Override
cboe_c1options_binaryorderentry_boe3_v1_1_31.use_drill_thru_override.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Use Drill Thru Override: No Value"
  end

  if value == "N" then
    return "Use Drill Thru Override: No (N)"
  end
  if value == "Y" then
    return "Use Drill Thru Override: Yes (Y)"
  end

  return "Use Drill Thru Override: Unknown("..value..")"
end

-- Dissect: Use Drill Thru Override
cboe_c1options_binaryorderentry_boe3_v1_1_31.use_drill_thru_override.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.use_drill_thru_override.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.use_drill_thru_override.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Use Drill Thru Override: No Value"
  end

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.use_drill_thru_override, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Working Price: If price had to be adjusted to a less aggressive value for some reason, the
-- adjusted price will be reported here, otherwise equals price

cboe_c1options_binaryorderentry_boe3_v1_1_31.working_price = {}

-- Size: Working Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.working_price.size = 8

-- Parse: Working Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.working_price.parse = TvbRange.le_int64

-- Display: Working Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.working_price.display = function(value)
  return "Working Price: "..value
end

-- Translate: Working Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.working_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Working Price
cboe_c1options_binaryorderentry_boe3_v1_1_31.working_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_binaryorderentry_boe3_v1_1_31.working_price.size
  local range = buffer(offset, length)
  local raw = cboe_c1options_binaryorderentry_boe3_v1_1_31.working_price.parse(range)
  local value = cboe_c1options_binaryorderentry_boe3_v1_1_31.working_price.translate(raw)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.working_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.working_price, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Cboe C1Options BinaryOrderEntry Boe3 1.1.31
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Delete Floor Trade Acknowledgement Message: A Delete Floor Trade Acknowledgment message is an
-- unsequenced message sent when a Delete Floor Trade message has been accepted

cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_acknowledgement_message = {}

-- Size: Delete Floor Trade Acknowledgement Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_acknowledgement_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_id.size

-- Display: Delete Floor Trade Acknowledgement Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_acknowledgement_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Floor Trade Acknowledgement Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_acknowledgement_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Exec Id: Binary
  index, exec_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delete Floor Trade Acknowledgement Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_acknowledgement_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.delete_floor_trade_acknowledgement_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_acknowledgement_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_acknowledgement_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_acknowledgement_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Floor Order Represented Message: Orders routed to the trading floor will be represented before
-- being traded in open outcry

cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_order_represented_message = {}

-- Size: Floor Order Represented Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_order_represented_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trader_acronym.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_restatement_reason.size

-- Display: Floor Order Represented Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_order_represented_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Floor Order Represented Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_order_represented_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: Alpha
  index, routing_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Floor Trader Acronym: Alpha
  index, floor_trader_acronym = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trader_acronym.dissect(buffer, index, packet, parent)

  -- Order Restatement Reason: Text
  index, order_restatement_reason = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_restatement_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Floor Order Represented Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_order_represented_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.floor_order_represented_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_order_represented_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_order_represented_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_order_represented_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Delete Floor Trade Rejected Message: The Delete Floor Trade Rejected message is used to indicate
-- that a requested Delete Floor Trade message has been rejected

cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_rejected_message = {}

-- Size: Delete Floor Trade Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_rejected_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_reject_reason.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.text.size

-- Display: Delete Floor Trade Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Floor Trade Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Exec Id: Binary
  index, exec_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_id.dissect(buffer, index, packet, parent)

  -- Order Reject Reason: Text
  index, order_reject_reason = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_c1options_binaryorderentry_boe3_v1_1_31.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delete Floor Trade Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.delete_floor_trade_rejected_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Add Floor Trade Rejected Message: The Add Floor Trade Rejected message is used to indicate that a
-- requested Add Floor Trade message has been rejected

cboe_c1options_binaryorderentry_boe3_v1_1_31.add_floor_trade_rejected_message = {}

-- Size: Add Floor Trade Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.add_floor_trade_rejected_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_reject_reason.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.text.size

-- Display: Add Floor Trade Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.add_floor_trade_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Floor Trade Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.add_floor_trade_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Reject Reason: Text
  index, order_reject_reason = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_c1options_binaryorderentry_boe3_v1_1_31.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Floor Trade Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.add_floor_trade_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.add_floor_trade_rejected_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.add_floor_trade_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.add_floor_trade_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.add_floor_trade_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Floor Trade Confirmation Rejected Message: The Add Floor Trade Rejected message is used to
-- indicate that a requested Add Floor Trade message has been rejected

cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_confirmation_rejected_message = {}

-- Size: Floor Trade Confirmation Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_confirmation_rejected_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_reject_reason.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.text.size

-- Display: Floor Trade Confirmation Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_confirmation_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Floor Trade Confirmation Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_confirmation_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Exec Id: Binary
  index, exec_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_id.dissect(buffer, index, packet, parent)

  -- Order Reject Reason: Text
  index, order_reject_reason = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_c1options_binaryorderentry_boe3_v1_1_31.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Floor Trade Confirmation Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_confirmation_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.floor_trade_confirmation_rejected_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_confirmation_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_confirmation_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_confirmation_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Floor Trade Notification Message: TPHs with Market Makers on the Cboe trading floor may
-- optionally receive Floor Trade Notification messages

cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_notification_message = {}

-- Size: Floor Trade Notification Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_notification_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.put_or_call.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.maturity_date.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.side.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_trader.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trader_acronym.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_through_alert_type.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.price_type.size

-- Display: Floor Trade Notification Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Floor Trade Notification Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Exec Id: Binary
  index, exec_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_id.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.dissect(buffer, index, packet, parent)

  -- Put Or Call: Alphanumeric
  index, put_or_call = cboe_c1options_binaryorderentry_boe3_v1_1_31.put_or_call.dissect(buffer, index, packet, parent)

  -- Strike Price: BinaryPrice
  index, strike_price = cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.dissect(buffer, index, packet, parent)

  -- Maturity Date: Date
  index, maturity_date = cboe_c1options_binaryorderentry_boe3_v1_1_31.maturity_date.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_c1options_binaryorderentry_boe3_v1_1_31.price.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_c1options_binaryorderentry_boe3_v1_1_31.side.dissect(buffer, index, packet, parent)

  -- Contra Trader: Alphanumeric
  index, contra_trader = cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_trader.dissect(buffer, index, packet, parent)

  -- Floor Trader Acronym: Alpha
  index, floor_trader_acronym = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trader_acronym.dissect(buffer, index, packet, parent)

  -- Floor Trade Time: DateTime
  index, floor_trade_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_time.dissect(buffer, index, packet, parent)

  -- Trade Through Alert Type: Alphanumeric
  index, trade_through_alert_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_through_alert_type.dissect(buffer, index, packet, parent)

  -- Price Type: Alphanumeric
  index, price_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.price_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Floor Trade Notification Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.floor_trade_notification_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_notification_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Done For Day Message: The Done For Day messages represent orders persisted during the current day
-- session to carry over to the next session

cboe_c1options_binaryorderentry_boe3_v1_1_31.done_for_day_message = {}

-- Size: Done For Day Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.done_for_day_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.size

-- Display: Done For Day Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.done_for_day_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Done For Day Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.done_for_day_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: Alpha
  index, routing_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Done For Day Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.done_for_day_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.done_for_day_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.done_for_day_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.done_for_day_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.done_for_day_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Routing Inst

cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_inst = {}

-- Size: Routing Inst
cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_inst.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_type.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_modifier.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_reserved.size

-- Display: Routing Inst
cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_inst.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Routing Inst
cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_inst.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Routing Type: Text
  index, routing_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_type.dissect(buffer, index, packet, parent)

  -- Routing Modifier: Text
  index, routing_modifier = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_modifier.dissect(buffer, index, packet, parent)

  -- Routing Reserved: Text
  index, routing_reserved = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_reserved.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Routing Inst
cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_inst.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.routing_inst, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_inst.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_inst.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_inst.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Prevent Match

cboe_c1options_binaryorderentry_boe3_v1_1_31.prevent_match = {}

-- Size: Prevent Match
cboe_c1options_binaryorderentry_boe3_v1_1_31.prevent_match.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.mtp_modifier.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.unique_id_level.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.trading_group_id.size

-- Display: Prevent Match
cboe_c1options_binaryorderentry_boe3_v1_1_31.prevent_match.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Prevent Match
cboe_c1options_binaryorderentry_boe3_v1_1_31.prevent_match.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mtp Modifier: Text
  index, mtp_modifier = cboe_c1options_binaryorderentry_boe3_v1_1_31.mtp_modifier.dissect(buffer, index, packet, parent)

  -- Unique Id Level: Text
  index, unique_id_level = cboe_c1options_binaryorderentry_boe3_v1_1_31.unique_id_level.dissect(buffer, index, packet, parent)

  -- Trading Group Id: Alphanumeric
  index, trading_group_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.trading_group_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Prevent Match
cboe_c1options_binaryorderentry_boe3_v1_1_31.prevent_match.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.prevent_match, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.prevent_match.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.prevent_match.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.prevent_match.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Carried Restatement Message: The Carried Restatement message is used to indicate the restoration
-- of a multi-day GTC or GTD order at the start of a new business day

cboe_c1options_binaryorderentry_boe3_v1_1_31.carried_restatement_message = {}

-- Size: Carried Restatement Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.carried_restatement_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.side.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_inst.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.ord_type.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.time_in_force.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.min_qty.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.capacity.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.account.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.display_indicator.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.max_floor.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.prevent_match.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.maturity_date.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.put_or_call.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.open_close.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.leaves_qty.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.display_price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.working_price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.expire_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.attributed_quote.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_inst.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.rout_strategy.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.route_delivery_method.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.ex_destination.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.target_party_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.auction_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_optional_data.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cum_qty.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.drill_thru_protection.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_party_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.client_id_attr.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.frequent_trader_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.session_eligibility.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.combo_order.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.compression.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_destination.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_routing_inst.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_origin.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.price_type.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.strategy_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.held.size

-- Display: Carried Restatement Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.carried_restatement_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Carried Restatement Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.carried_restatement_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_c1options_binaryorderentry_boe3_v1_1_31.side.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_c1options_binaryorderentry_boe3_v1_1_31.price.dissect(buffer, index, packet, parent)

  -- Exec Inst: Text
  index, exec_inst = cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_inst.dissect(buffer, index, packet, parent)

  -- Ord Type: Alphanumeric
  index, ord_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.ord_type.dissect(buffer, index, packet, parent)

  -- Time In Force: Alphanumeric
  index, time_in_force = cboe_c1options_binaryorderentry_boe3_v1_1_31.time_in_force.dissect(buffer, index, packet, parent)

  -- Min Qty: Binary
  index, min_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.min_qty.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.dissect(buffer, index, packet, parent)

  -- Capacity: Alpha
  index, capacity = cboe_c1options_binaryorderentry_boe3_v1_1_31.capacity.dissect(buffer, index, packet, parent)

  -- Account: Text
  index, account = cboe_c1options_binaryorderentry_boe3_v1_1_31.account.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.dissect(buffer, index, packet, parent)

  -- Display Indicator: Alphanumeric
  index, display_indicator = cboe_c1options_binaryorderentry_boe3_v1_1_31.display_indicator.dissect(buffer, index, packet, parent)

  -- Max Floor: Binary
  index, max_floor = cboe_c1options_binaryorderentry_boe3_v1_1_31.max_floor.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.dissect(buffer, index, packet, parent)

  -- Prevent Match: Struct of 3 fields
  index, prevent_match = cboe_c1options_binaryorderentry_boe3_v1_1_31.prevent_match.dissect(buffer, index, packet, parent)

  -- Maturity Date: Date
  index, maturity_date = cboe_c1options_binaryorderentry_boe3_v1_1_31.maturity_date.dissect(buffer, index, packet, parent)

  -- Strike Price: BinaryPrice
  index, strike_price = cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.dissect(buffer, index, packet, parent)

  -- Put Or Call: Alphanumeric
  index, put_or_call = cboe_c1options_binaryorderentry_boe3_v1_1_31.put_or_call.dissect(buffer, index, packet, parent)

  -- Open Close: Alphanumeric
  index, open_close = cboe_c1options_binaryorderentry_boe3_v1_1_31.open_close.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Binary
  index, leaves_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.leaves_qty.dissect(buffer, index, packet, parent)

  -- Display Price: BinaryPrice
  index, display_price = cboe_c1options_binaryorderentry_boe3_v1_1_31.display_price.dissect(buffer, index, packet, parent)

  -- Working Price: BinaryPrice
  index, working_price = cboe_c1options_binaryorderentry_boe3_v1_1_31.working_price.dissect(buffer, index, packet, parent)

  -- Expire Time: DateTime
  index, expire_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.expire_time.dissect(buffer, index, packet, parent)

  -- Attributed Quote: Alphanumeric
  index, attributed_quote = cboe_c1options_binaryorderentry_boe3_v1_1_31.attributed_quote.dissect(buffer, index, packet, parent)

  -- Stop Px: BinaryPrice
  index, stop_px = cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px.dissect(buffer, index, packet, parent)

  -- Routing Inst: Struct of 3 fields
  index, routing_inst = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_inst.dissect(buffer, index, packet, parent)

  -- Rout Strategy: Text
  index, rout_strategy = cboe_c1options_binaryorderentry_boe3_v1_1_31.rout_strategy.dissect(buffer, index, packet, parent)

  -- Route Delivery Method: Text
  index, route_delivery_method = cboe_c1options_binaryorderentry_boe3_v1_1_31.route_delivery_method.dissect(buffer, index, packet, parent)

  -- Ex Destination: Text
  index, ex_destination = cboe_c1options_binaryorderentry_boe3_v1_1_31.ex_destination.dissect(buffer, index, packet, parent)

  -- Target Party Id: Alpha
  index, target_party_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.target_party_id.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.auction_id.dissect(buffer, index, packet, parent)

  -- Cmta Number: Binary
  index, cmta_number = cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: Alpha
  index, routing_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Clearing Optional Data: Text
  index, clearing_optional_data = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_optional_data.dissect(buffer, index, packet, parent)

  -- Cum Qty: Binary
  index, cum_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.cum_qty.dissect(buffer, index, packet, parent)

  -- Drill Thru Protection: BinaryPrice
  index, drill_thru_protection = cboe_c1options_binaryorderentry_boe3_v1_1_31.drill_thru_protection.dissect(buffer, index, packet, parent)

  -- Equity Party Id: Alpha
  index, equity_party_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_party_id.dissect(buffer, index, packet, parent)

  -- Client Id Attr: Text
  index, client_id_attr = cboe_c1options_binaryorderentry_boe3_v1_1_31.client_id_attr.dissect(buffer, index, packet, parent)

  -- Frequent Trader Id: Text
  index, frequent_trader_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.frequent_trader_id.dissect(buffer, index, packet, parent)

  -- Session Eligibility: Alpha
  index, session_eligibility = cboe_c1options_binaryorderentry_boe3_v1_1_31.session_eligibility.dissect(buffer, index, packet, parent)

  -- Combo Order: Alpha
  index, combo_order = cboe_c1options_binaryorderentry_boe3_v1_1_31.combo_order.dissect(buffer, index, packet, parent)

  -- Compression: Alpha
  index, compression = cboe_c1options_binaryorderentry_boe3_v1_1_31.compression.dissect(buffer, index, packet, parent)

  -- Floor Destination: Text
  index, floor_destination = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_destination.dissect(buffer, index, packet, parent)

  -- Floor Routing Inst: Alphanumeric
  index, floor_routing_inst = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_routing_inst.dissect(buffer, index, packet, parent)

  -- Order Origin: Alphanumeric
  index, order_origin = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_origin.dissect(buffer, index, packet, parent)

  -- Price Type: Alphanumeric
  index, price_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.price_type.dissect(buffer, index, packet, parent)

  -- Strategy Id: Alphanumeric
  index, strategy_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.strategy_id.dissect(buffer, index, packet, parent)

  -- Held: Alpha
  index, held = cboe_c1options_binaryorderentry_boe3_v1_1_31.held.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Carried Restatement Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.carried_restatement_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.carried_restatement_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.carried_restatement_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.carried_restatement_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.carried_restatement_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Complex Instrument Rejected Message: The New Complex Instrument Rejected message is used to
-- indicate that a requested complex strategy has been rejected

cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_rejected_message = {}

-- Size: New Complex Instrument Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_rejected_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.no_of_securities.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_reject_reason.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.text.size

-- Display: New Complex Instrument Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Complex Instrument Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- No Of Securities: Binary
  index, no_of_securities = cboe_c1options_binaryorderentry_boe3_v1_1_31.no_of_securities.dissect(buffer, index, packet, parent)

  -- Order Reject Reason: Text
  index, order_reject_reason = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_c1options_binaryorderentry_boe3_v1_1_31.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Complex Instrument Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.new_complex_instrument_rejected_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Complex Leg

cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_leg = {}

-- Size: Complex Leg
cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_leg.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.maturity_date.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cfi_code.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.ratio_qty.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.side.size

-- Display: Complex Leg
cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_leg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Leg
cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_leg.fields = function(buffer, offset, packet, parent, complex_leg_index)
  local index = offset

  -- Implicit Complex Leg Index
  if complex_leg_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.complex_leg_index, complex_leg_index)
    tree.set_generated(iteration)
  end

  -- Symbol: Alphanumeric
  index, symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.dissect(buffer, index, packet, parent)

  -- Maturity Date: Date
  index, maturity_date = cboe_c1options_binaryorderentry_boe3_v1_1_31.maturity_date.dissect(buffer, index, packet, parent)

  -- Strike Price: BinaryPrice
  index, strike_price = cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.dissect(buffer, index, packet, parent)

  -- Cfi Code: Alphanumeric
  index, cfi_code = cboe_c1options_binaryorderentry_boe3_v1_1_31.cfi_code.dissect(buffer, index, packet, parent)

  -- Ratio Qty: Binary
  index, ratio_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.ratio_qty.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_c1options_binaryorderentry_boe3_v1_1_31.side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Leg
cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_leg.dissect = function(buffer, offset, packet, parent, complex_leg_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.complex_leg, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_leg.fields(buffer, offset, packet, parent, complex_leg_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_leg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_leg.fields(buffer, offset, packet, parent, complex_leg_index)
  end
end

-----------------------------------------------------------------------
-- New Complex Instrument Accepted Message: The New Complex Instrument Accepted message is used to
-- indicate acceptance of a complex strategy

cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_accepted_message = {}

-- Calculate size of: New Complex Instrument Accepted Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_accepted_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.no_of_securities.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_cnt.size

  -- Calculate field size from count
  local complex_leg_count = buffer(offset + index - 1, 1):uint()
  index = index + complex_leg_count * 27

  return index
end

-- Display: New Complex Instrument Accepted Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_accepted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Complex Instrument Accepted Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_accepted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.dissect(buffer, index, packet, parent)

  -- No Of Securities: Binary
  index, no_of_securities = cboe_c1options_binaryorderentry_boe3_v1_1_31.no_of_securities.dissect(buffer, index, packet, parent)

  -- Leg Cnt: Binary
  index, leg_cnt = cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_cnt.dissect(buffer, index, packet, parent)

  -- Repeating: Complex Leg
  for complex_leg_index = 1, leg_cnt do
    index, complex_leg = cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_leg.dissect(buffer, index, packet, parent, complex_leg_index)
  end

  return index
end

-- Dissect: New Complex Instrument Accepted Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_accepted_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.new_complex_instrument_accepted_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_accepted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_accepted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_accepted_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Purge Notification Message: One Purge Notification message is sent for each matching unit that
-- cancelled orders for that order entry port

cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_notification_message = {}

-- Size: Purge Notification Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_notification_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cancelled_order_count.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.source_matching_unit.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_root.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_lockout.size

-- Display: Purge Notification Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Purge Notification Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Mass Cancel Id: Text
  index, mass_cancel_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_id.dissect(buffer, index, packet, parent)

  -- Cancelled Order Count: Binary
  index, cancelled_order_count = cboe_c1options_binaryorderentry_boe3_v1_1_31.cancelled_order_count.dissect(buffer, index, packet, parent)

  -- Source Matching Unit: Binary
  index, source_matching_unit = cboe_c1options_binaryorderentry_boe3_v1_1_31.source_matching_unit.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Risk Root: Text
  index, risk_root = cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_root.dissect(buffer, index, packet, parent)

  -- Mass Cancel Lockout: Text
  index, mass_cancel_lockout = cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_lockout.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Purge Notification Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.purge_notification_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_notification_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Purge Acknowledgement Message: A Purge Acknowledgment message is an unsequenced message sent when
-- a Purge Orders message requesting an order purge has completed canceling all individual orders

cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_acknowledgement_message = {}

-- Size: Purge Acknowledgement Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_acknowledgement_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cancelled_order_count.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.source_matching_unit.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.request_received_time.size

-- Display: Purge Acknowledgement Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_acknowledgement_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Purge Acknowledgement Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_acknowledgement_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Mass Cancel Id: Text
  index, mass_cancel_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_id.dissect(buffer, index, packet, parent)

  -- Cancelled Order Count: Binary
  index, cancelled_order_count = cboe_c1options_binaryorderentry_boe3_v1_1_31.cancelled_order_count.dissect(buffer, index, packet, parent)

  -- Source Matching Unit: Binary
  index, source_matching_unit = cboe_c1options_binaryorderentry_boe3_v1_1_31.source_matching_unit.dissect(buffer, index, packet, parent)

  -- Request Received Time: DateTime
  index, request_received_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.request_received_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Purge Acknowledgement Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_acknowledgement_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.purge_acknowledgement_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_acknowledgement_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_acknowledgement_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_acknowledgement_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Cancel Rejected Message: A Mass Cancel Rejected message is sent in response to a Mass Cancel
-- message to indicate that the mass cancellation cannot occur

cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_rejected_message = {}

-- Size: Mass Cancel Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_rejected_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_reject_reason.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.text.size

-- Display: Mass Cancel Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Mass Cancel Id: Text
  index, mass_cancel_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_id.dissect(buffer, index, packet, parent)

  -- Mass Cancel Reject Reason: Text
  index, mass_cancel_reject_reason = cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_c1options_binaryorderentry_boe3_v1_1_31.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.mass_cancel_rejected_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Cancel Acknowledgment Message: A Mass Cancel Acknowledgment message is an unsequenced
-- message sent when a Mass Cancel Order message requesting a mass cancellation has completed
-- canceling all individual orders

cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_acknowledgment_message = {}

-- Size: Mass Cancel Acknowledgment Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_acknowledgment_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cancelled_order_count.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.request_received_time.size

-- Display: Mass Cancel Acknowledgment Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_acknowledgment_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Acknowledgment Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_acknowledgment_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Mass Cancel Id: Text
  index, mass_cancel_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_id.dissect(buffer, index, packet, parent)

  -- Cancelled Order Count: Binary
  index, cancelled_order_count = cboe_c1options_binaryorderentry_boe3_v1_1_31.cancelled_order_count.dissect(buffer, index, packet, parent)

  -- Request Received Time: DateTime
  index, request_received_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.request_received_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Acknowledgment Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_acknowledgment_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.mass_cancel_acknowledgment_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_acknowledgment_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_acknowledgment_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_acknowledgment_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Reset Risk Acknowledgement Message: Response to a Reset Risk message request

cboe_c1options_binaryorderentry_boe3_v1_1_31.reset_risk_acknowledgement_message = {}

-- Size: Reset Risk Acknowledgement Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.reset_risk_acknowledgement_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_status_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_reset_result.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.request_received_time.size

-- Display: Reset Risk Acknowledgement Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.reset_risk_acknowledgement_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reset Risk Acknowledgement Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.reset_risk_acknowledgement_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Risk Status Id: Text
  index, risk_status_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_status_id.dissect(buffer, index, packet, parent)

  -- Risk Reset Result: Text
  index, risk_reset_result = cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_reset_result.dissect(buffer, index, packet, parent)

  -- Request Received Time: DateTime
  index, request_received_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.request_received_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reset Risk Acknowledgement Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.reset_risk_acknowledgement_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.reset_risk_acknowledgement_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.reset_risk_acknowledgement_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.reset_risk_acknowledgement_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.reset_risk_acknowledgement_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Purge Rejected Message: A Purge Rejected message is sent in response to a Purge Orders message to
-- indicate that the mass cancellation cannot occur

cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_rejected_message = {}

-- Size: Purge Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_rejected_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_reject_reason.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.text.size

-- Display: Purge Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Purge Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Mass Cancel Id: Text
  index, mass_cancel_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_id.dissect(buffer, index, packet, parent)

  -- Purge Reject Reason: Text
  index, purge_reject_reason = cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_c1options_binaryorderentry_boe3_v1_1_31.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Purge Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.purge_rejected_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Cancel Correct Message: Used to relay a trade which has been cancelled (busted) or
-- corrected

cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_cancel_correct_message = {}

-- Size: Trade Cancel Correct Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_cancel_correct_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_ref_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.side.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.base_liquidity_indicator.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.sub_liquidity_indicator.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.last_shares.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.last_px.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.corrected_price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.corrected_size.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.orig_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.maturity_date.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.put_or_call.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.capacity.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.open_close.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.marketing_fee_code.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.target_party_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.size

-- Display: Trade Cancel Correct Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_cancel_correct_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Correct Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_cancel_correct_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.dissect(buffer, index, packet, parent)

  -- Exec Ref Id: Binary
  index, exec_ref_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_ref_id.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_c1options_binaryorderentry_boe3_v1_1_31.side.dissect(buffer, index, packet, parent)

  -- Base Liquidity Indicator: Alphanumeric
  index, base_liquidity_indicator = cboe_c1options_binaryorderentry_boe3_v1_1_31.base_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Sub Liquidity Indicator: Alphanumeric
  index, sub_liquidity_indicator = cboe_c1options_binaryorderentry_boe3_v1_1_31.sub_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.dissect(buffer, index, packet, parent)

  -- Last Shares: Binary
  index, last_shares = cboe_c1options_binaryorderentry_boe3_v1_1_31.last_shares.dissect(buffer, index, packet, parent)

  -- Last Px: BinaryPrice
  index, last_px = cboe_c1options_binaryorderentry_boe3_v1_1_31.last_px.dissect(buffer, index, packet, parent)

  -- Corrected Price: BinaryPrice
  index, corrected_price = cboe_c1options_binaryorderentry_boe3_v1_1_31.corrected_price.dissect(buffer, index, packet, parent)

  -- Corrected Size: Binary
  index, corrected_size = cboe_c1options_binaryorderentry_boe3_v1_1_31.corrected_size.dissect(buffer, index, packet, parent)

  -- Orig Time: DateTime
  index, orig_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.orig_time.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.dissect(buffer, index, packet, parent)

  -- Maturity Date: Date
  index, maturity_date = cboe_c1options_binaryorderentry_boe3_v1_1_31.maturity_date.dissect(buffer, index, packet, parent)

  -- Strike Price: BinaryPrice
  index, strike_price = cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.dissect(buffer, index, packet, parent)

  -- Put Or Call: Alphanumeric
  index, put_or_call = cboe_c1options_binaryorderentry_boe3_v1_1_31.put_or_call.dissect(buffer, index, packet, parent)

  -- Capacity: Alpha
  index, capacity = cboe_c1options_binaryorderentry_boe3_v1_1_31.capacity.dissect(buffer, index, packet, parent)

  -- Open Close: Alphanumeric
  index, open_close = cboe_c1options_binaryorderentry_boe3_v1_1_31.open_close.dissect(buffer, index, packet, parent)

  -- Marketing Fee Code: Alphanumeric
  index, marketing_fee_code = cboe_c1options_binaryorderentry_boe3_v1_1_31.marketing_fee_code.dissect(buffer, index, packet, parent)

  -- Target Party Id: Alpha
  index, target_party_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.target_party_id.dissect(buffer, index, packet, parent)

  -- Cmta Number: Binary
  index, cmta_number = cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancel Correct Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_cancel_correct_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.trade_cancel_correct_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_cancel_correct_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_cancel_correct_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_cancel_correct_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Complex Quote Execution Message: A Complex Quote Execution message is used to indicate an
-- execution has occurred on a resting complex quote

cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_execution_message = {}

-- Size: Complex Quote Execution Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_execution_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_symbol.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.last_shares.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.last_px.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.leaves_qty.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_trader.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_capacity.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.side.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.base_liquidity_indicator.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.sub_liquidity_indicator.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.fee_code.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.marketing_fee_code.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_date.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.multileg_reporting_type.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.secondary_exec_id.size

-- Display: Complex Quote Execution Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_execution_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Quote Execution Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_execution_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Quote Update Id: Text
  index, quote_update_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_id.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.dissect(buffer, index, packet, parent)

  -- Exec Id: Binary
  index, exec_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_id.dissect(buffer, index, packet, parent)

  -- Quote Symbol: Alphanumeric
  index, quote_symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_symbol.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Last Shares: Binary
  index, last_shares = cboe_c1options_binaryorderentry_boe3_v1_1_31.last_shares.dissect(buffer, index, packet, parent)

  -- Last Px: BinaryPrice
  index, last_px = cboe_c1options_binaryorderentry_boe3_v1_1_31.last_px.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Binary
  index, leaves_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.leaves_qty.dissect(buffer, index, packet, parent)

  -- Contra Trader: Alphanumeric
  index, contra_trader = cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_trader.dissect(buffer, index, packet, parent)

  -- Contra Capacity: Alphanumeric
  index, contra_capacity = cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_capacity.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_c1options_binaryorderentry_boe3_v1_1_31.side.dissect(buffer, index, packet, parent)

  -- Base Liquidity Indicator: Alphanumeric
  index, base_liquidity_indicator = cboe_c1options_binaryorderentry_boe3_v1_1_31.base_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Sub Liquidity Indicator: Alphanumeric
  index, sub_liquidity_indicator = cboe_c1options_binaryorderentry_boe3_v1_1_31.sub_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Fee Code: Alphanumeric
  index, fee_code = cboe_c1options_binaryorderentry_boe3_v1_1_31.fee_code.dissect(buffer, index, packet, parent)

  -- Marketing Fee Code: Alphanumeric
  index, marketing_fee_code = cboe_c1options_binaryorderentry_boe3_v1_1_31.marketing_fee_code.dissect(buffer, index, packet, parent)

  -- Trade Date: Date
  index, trade_date = cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_date.dissect(buffer, index, packet, parent)

  -- Multileg Reporting Type: Alphanumeric
  index, multileg_reporting_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.multileg_reporting_type.dissect(buffer, index, packet, parent)

  -- Secondary Exec Id: Binary
  index, secondary_exec_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.secondary_exec_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Complex Quote Execution Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_execution_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.complex_quote_execution_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_execution_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_execution_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_execution_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Quote Execution Message: A Quote Execution message is used to indicate an execution has occurred
-- on a resting quote

cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_execution_message = {}

-- Size: Quote Execution Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_execution_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_symbol.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.last_shares.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.last_px.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.leaves_qty.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_trader.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_capacity.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.side.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.base_liquidity_indicator.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.sub_liquidity_indicator.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.fee_code.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.marketing_fee_code.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_date.size

-- Display: Quote Execution Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_execution_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Execution Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_execution_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Quote Update Id: Text
  index, quote_update_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_id.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.dissect(buffer, index, packet, parent)

  -- Exec Id: Binary
  index, exec_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_id.dissect(buffer, index, packet, parent)

  -- Quote Symbol: Alphanumeric
  index, quote_symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_symbol.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Last Shares: Binary
  index, last_shares = cboe_c1options_binaryorderentry_boe3_v1_1_31.last_shares.dissect(buffer, index, packet, parent)

  -- Last Px: BinaryPrice
  index, last_px = cboe_c1options_binaryorderentry_boe3_v1_1_31.last_px.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Binary
  index, leaves_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.leaves_qty.dissect(buffer, index, packet, parent)

  -- Contra Trader: Alphanumeric
  index, contra_trader = cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_trader.dissect(buffer, index, packet, parent)

  -- Contra Capacity: Alphanumeric
  index, contra_capacity = cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_capacity.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_c1options_binaryorderentry_boe3_v1_1_31.side.dissect(buffer, index, packet, parent)

  -- Base Liquidity Indicator: Alphanumeric
  index, base_liquidity_indicator = cboe_c1options_binaryorderentry_boe3_v1_1_31.base_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Sub Liquidity Indicator: Alphanumeric
  index, sub_liquidity_indicator = cboe_c1options_binaryorderentry_boe3_v1_1_31.sub_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Fee Code: Alphanumeric
  index, fee_code = cboe_c1options_binaryorderentry_boe3_v1_1_31.fee_code.dissect(buffer, index, packet, parent)

  -- Marketing Fee Code: Alphanumeric
  index, marketing_fee_code = cboe_c1options_binaryorderentry_boe3_v1_1_31.marketing_fee_code.dissect(buffer, index, packet, parent)

  -- Trade Date: Date
  index, trade_date = cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Execution Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_execution_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_execution_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_execution_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_execution_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_execution_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Execution Message: An Order Execution message is sent for each fill on an order

cboe_c1options_binaryorderentry_boe3_v1_1_31.order_execution_message = {}

-- Size: Order Execution Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_execution_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.last_shares.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.last_px.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.leaves_qty.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.base_liquidity_indicator.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.sub_liquidity_indicator.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_broker.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.side.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_trader.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_capacity.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.fee_code.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.marketing_fee_code.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_exclusion_indicator.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_date.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.multileg_reporting_type.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.secondary_exec_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.price_type.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_through_alert_type.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.sender_location_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trader_acronym.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.ex_destination.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_ex_destination.size

-- Display: Order Execution Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_execution_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Execution Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_execution_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Exec Id: Binary
  index, exec_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_id.dissect(buffer, index, packet, parent)

  -- Last Shares: Binary
  index, last_shares = cboe_c1options_binaryorderentry_boe3_v1_1_31.last_shares.dissect(buffer, index, packet, parent)

  -- Last Px: BinaryPrice
  index, last_px = cboe_c1options_binaryorderentry_boe3_v1_1_31.last_px.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Binary
  index, leaves_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.leaves_qty.dissect(buffer, index, packet, parent)

  -- Base Liquidity Indicator: Alphanumeric
  index, base_liquidity_indicator = cboe_c1options_binaryorderentry_boe3_v1_1_31.base_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Sub Liquidity Indicator: Alphanumeric
  index, sub_liquidity_indicator = cboe_c1options_binaryorderentry_boe3_v1_1_31.sub_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Contra Broker: Alphanumeric
  index, contra_broker = cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_broker.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_c1options_binaryorderentry_boe3_v1_1_31.side.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.dissect(buffer, index, packet, parent)

  -- Contra Trader: Alphanumeric
  index, contra_trader = cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_trader.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Contra Capacity: Alphanumeric
  index, contra_capacity = cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_capacity.dissect(buffer, index, packet, parent)

  -- Fee Code: Alphanumeric
  index, fee_code = cboe_c1options_binaryorderentry_boe3_v1_1_31.fee_code.dissect(buffer, index, packet, parent)

  -- Marketing Fee Code: Alphanumeric
  index, marketing_fee_code = cboe_c1options_binaryorderentry_boe3_v1_1_31.marketing_fee_code.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: Alpha
  index, routing_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Cross Exclusion Indicator: Alpha
  index, cross_exclusion_indicator = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_exclusion_indicator.dissect(buffer, index, packet, parent)

  -- Trade Date: Date
  index, trade_date = cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_date.dissect(buffer, index, packet, parent)

  -- Multileg Reporting Type: Alphanumeric
  index, multileg_reporting_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.multileg_reporting_type.dissect(buffer, index, packet, parent)

  -- Secondary Exec Id: Binary
  index, secondary_exec_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.secondary_exec_id.dissect(buffer, index, packet, parent)

  -- Price Type: Alphanumeric
  index, price_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.price_type.dissect(buffer, index, packet, parent)

  -- Trade Through Alert Type: Alphanumeric
  index, trade_through_alert_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_through_alert_type.dissect(buffer, index, packet, parent)

  -- Sender Location Id: Alphanumeric
  index, sender_location_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.sender_location_id.dissect(buffer, index, packet, parent)

  -- Floor Trader Acronym: Alpha
  index, floor_trader_acronym = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trader_acronym.dissect(buffer, index, packet, parent)

  -- Floor Trade Time: DateTime
  index, floor_trade_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_time.dissect(buffer, index, packet, parent)

  -- Ex Destination: Text
  index, ex_destination = cboe_c1options_binaryorderentry_boe3_v1_1_31.ex_destination.dissect(buffer, index, packet, parent)

  -- Equity Ex Destination: Alphanumeric
  index, equity_ex_destination = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_ex_destination.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Execution Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_execution_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.order_execution_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_execution_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_execution_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.order_execution_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cancel Rejected Message: A Cancel Rejected message is sent in response to a Cancel Order message
-- to indicate that the cancellation cannot occur

cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_rejected_message = {}

-- Size: Cancel Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_rejected_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_reject_reason.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.text.size

-- Display: Cancel Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: Alpha
  index, routing_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Cancel Reject Reason: Text
  index, cancel_reject_reason = cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_c1options_binaryorderentry_boe3_v1_1_31.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cancel_rejected_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Allocation Cancelled

cboe_c1options_binaryorderentry_boe3_v1_1_31.allocation_cancelled = {}

-- Size: Allocation Cancelled
cboe_c1options_binaryorderentry_boe3_v1_1_31.allocation_cancelled.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.give_up_firm_id.size

-- Display: Allocation Cancelled
cboe_c1options_binaryorderentry_boe3_v1_1_31.allocation_cancelled.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Allocation Cancelled
cboe_c1options_binaryorderentry_boe3_v1_1_31.allocation_cancelled.fields = function(buffer, offset, packet, parent, allocation_cancelled_index)
  local index = offset

  -- Implicit Allocation Cancelled Index
  if allocation_cancelled_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.allocation_cancelled_index, allocation_cancelled_index)
    tree.set_generated(iteration)
  end

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Give Up Firm Id: Alpha
  index, give_up_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.give_up_firm_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Allocation Cancelled
cboe_c1options_binaryorderentry_boe3_v1_1_31.allocation_cancelled.dissect = function(buffer, offset, packet, parent, allocation_cancelled_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.allocation_cancelled, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.allocation_cancelled.fields(buffer, offset, packet, parent, allocation_cancelled_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.allocation_cancelled.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.allocation_cancelled.fields(buffer, offset, packet, parent, allocation_cancelled_index)
  end
end

-----------------------------------------------------------------------
-- Cross Order Cancelled Message: A New Order Cross message has been cancelled

cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_cancelled_message = {}

-- Calculate size of: Cross Order Cancelled Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_cancelled_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_reason.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_cnt.size

  -- Calculate field size from count
  local allocation_cancelled_count = buffer(offset + index - 1, 1):uint()
  index = index + allocation_cancelled_count * 24

  return index
end

-- Display: Cross Order Cancelled Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_cancelled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cross Order Cancelled Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_cancelled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Cross Id: Text
  index, cross_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_id.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: Alpha
  index, routing_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Cancel Reason: Text
  index, cancel_reason = cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_reason.dissect(buffer, index, packet, parent)

  -- Alloc Cnt: Binary
  index, alloc_cnt = cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_cnt.dissect(buffer, index, packet, parent)

  -- Repeating: Allocation Cancelled
  for allocation_cancelled_index = 1, alloc_cnt do
    index, allocation_cancelled = cboe_c1options_binaryorderentry_boe3_v1_1_31.allocation_cancelled.dissect(buffer, index, packet, parent, allocation_cancelled_index)
  end

  return index
end

-- Dissect: Cross Order Cancelled Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_cancelled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cross_order_cancelled_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_cancelled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_cancelled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_cancelled_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Quote Cancelled Message: A Quote Cancelled message will be sent to indicate an unsolicited
-- cancellation of a quote entered with a Quote Update message

cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cancelled_message = {}

-- Size: Quote Cancelled Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cancelled_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_symbol.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.side.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_reason.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_sub_reason.size

-- Display: Quote Cancelled Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cancelled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Cancelled Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cancelled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Quote Update Id: Text
  index, quote_update_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_id.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.dissect(buffer, index, packet, parent)

  -- Quote Symbol: Alphanumeric
  index, quote_symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_symbol.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_c1options_binaryorderentry_boe3_v1_1_31.side.dissect(buffer, index, packet, parent)

  -- Cancel Reason: Text
  index, cancel_reason = cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_reason.dissect(buffer, index, packet, parent)

  -- Cancel Sub Reason: Text
  index, cancel_sub_reason = cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_sub_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Cancelled Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cancelled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_cancelled_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cancelled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cancelled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cancelled_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Cancelled Message: This message indicates an order has been cancelled

cboe_c1options_binaryorderentry_boe3_v1_1_31.order_cancelled_message = {}

-- Size: Order Cancelled Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_cancelled_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_reason.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_sub_reason.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.request_received_time.size

-- Display: Order Cancelled Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_cancelled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancelled Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_cancelled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Cancel Reason: Text
  index, cancel_reason = cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_reason.dissect(buffer, index, packet, parent)

  -- Cancel Sub Reason: Text
  index, cancel_sub_reason = cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_sub_reason.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: Alpha
  index, routing_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.dissect(buffer, index, packet, parent)

  -- Request Received Time: DateTime
  index, request_received_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.request_received_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancelled Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_cancelled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.order_cancelled_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_cancelled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_cancelled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.order_cancelled_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Modify Rejected Message: User Modify Rejected messages are sent in response to a Modify Order
-- message for an order which cannot be modified

cboe_c1options_binaryorderentry_boe3_v1_1_31.modify_rejected_message = {}

-- Size: Modify Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.modify_rejected_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.orig_cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.modify_reject_reason.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.text.size

-- Display: Modify Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.modify_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.modify_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: Alpha
  index, routing_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Text
  index, orig_cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Modify Reject Reason: Text
  index, modify_reject_reason = cboe_c1options_binaryorderentry_boe3_v1_1_31.modify_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_c1options_binaryorderentry_boe3_v1_1_31.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.modify_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.modify_rejected_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.modify_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.modify_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.modify_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Quote Restated Message: Quote Restated messages are sent to inform the Member that an order has
-- been asynchronously modified for some reason by the Exchange

cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_restated_message = {}

-- Size: Quote Restated Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_restated_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.leaves_qty.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.working_price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_symbol.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.side.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.restatement_reason.size

-- Display: Quote Restated Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_restated_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Restated Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_restated_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Quote Update Id: Text
  index, quote_update_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_id.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Binary
  index, leaves_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.leaves_qty.dissect(buffer, index, packet, parent)

  -- Working Price: BinaryPrice
  index, working_price = cboe_c1options_binaryorderentry_boe3_v1_1_31.working_price.dissect(buffer, index, packet, parent)

  -- Quote Symbol: Alphanumeric
  index, quote_symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_symbol.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_c1options_binaryorderentry_boe3_v1_1_31.side.dissect(buffer, index, packet, parent)

  -- Restatement Reason: Text
  index, restatement_reason = cboe_c1options_binaryorderentry_boe3_v1_1_31.restatement_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Restated Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_restated_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_restated_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_restated_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_restated_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_restated_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Restated Message: Order Restated messages are sent to inform the Member that an order has
-- been asynchronously modified

cboe_c1options_binaryorderentry_boe3_v1_1_31.order_restated_message = {}

-- Size: Order Restated Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_restated_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_restatement_reason.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.leaves_qty.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.display_price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.working_price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.base_liquidity_indicator.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.secondary_order_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.last_shares.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.last_px.size

-- Display: Order Restated Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_restated_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Restated Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_restated_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: Alpha
  index, routing_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.dissect(buffer, index, packet, parent)

  -- Order Restatement Reason: Text
  index, order_restatement_reason = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_restatement_reason.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_c1options_binaryorderentry_boe3_v1_1_31.price.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Binary
  index, leaves_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.leaves_qty.dissect(buffer, index, packet, parent)

  -- Display Price: BinaryPrice
  index, display_price = cboe_c1options_binaryorderentry_boe3_v1_1_31.display_price.dissect(buffer, index, packet, parent)

  -- Working Price: BinaryPrice
  index, working_price = cboe_c1options_binaryorderentry_boe3_v1_1_31.working_price.dissect(buffer, index, packet, parent)

  -- Base Liquidity Indicator: Alphanumeric
  index, base_liquidity_indicator = cboe_c1options_binaryorderentry_boe3_v1_1_31.base_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Secondary Order Id: Binary
  index, secondary_order_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.secondary_order_id.dissect(buffer, index, packet, parent)

  -- Last Shares: Binary
  index, last_shares = cboe_c1options_binaryorderentry_boe3_v1_1_31.last_shares.dissect(buffer, index, packet, parent)

  -- Last Px: BinaryPrice
  index, last_px = cboe_c1options_binaryorderentry_boe3_v1_1_31.last_px.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Restated Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_restated_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.order_restated_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_restated_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_restated_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.order_restated_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Modified Message: Order Modified messages are sent in response to a Modify Request message
-- to indicate that the order has been successfully modified

cboe_c1options_binaryorderentry_boe3_v1_1_31.order_modified_message = {}

-- Size: Order Modified Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_modified_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.orig_cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.ord_type.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.max_floor.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.leaves_qty.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.display_price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.working_price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.base_liquidity_indicator.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.secondary_order_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.request_received_time.size

-- Display: Order Modified Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_modified_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modified Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_modified_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Text
  index, orig_cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: Alpha
  index, routing_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_c1options_binaryorderentry_boe3_v1_1_31.price.dissect(buffer, index, packet, parent)

  -- Ord Type: Alphanumeric
  index, ord_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.ord_type.dissect(buffer, index, packet, parent)

  -- Max Floor: Binary
  index, max_floor = cboe_c1options_binaryorderentry_boe3_v1_1_31.max_floor.dissect(buffer, index, packet, parent)

  -- Stop Px: BinaryPrice
  index, stop_px = cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Binary
  index, leaves_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.leaves_qty.dissect(buffer, index, packet, parent)

  -- Display Price: BinaryPrice
  index, display_price = cboe_c1options_binaryorderentry_boe3_v1_1_31.display_price.dissect(buffer, index, packet, parent)

  -- Working Price: BinaryPrice
  index, working_price = cboe_c1options_binaryorderentry_boe3_v1_1_31.working_price.dissect(buffer, index, packet, parent)

  -- Base Liquidity Indicator: Alphanumeric
  index, base_liquidity_indicator = cboe_c1options_binaryorderentry_boe3_v1_1_31.base_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Secondary Order Id: Binary
  index, secondary_order_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.secondary_order_id.dissect(buffer, index, packet, parent)

  -- Request Received Time: DateTime
  index, request_received_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.request_received_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Modified Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_modified_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.order_modified_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_modified_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_modified_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.order_modified_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Quote Update Rejected Message: Quote Update Rejected messages are sent in response to a Quote
-- Update message when the entire quote block is rejected by the order handler

cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_rejected_message = {}

-- Size: Quote Update Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_rejected_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_reject_reason.size

-- Display: Quote Update Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Update Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Quote Update Id: Text
  index, quote_update_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_id.dissect(buffer, index, packet, parent)

  -- Quote Reject Reason: Text
  index, quote_reject_reason = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_reject_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Update Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_update_rejected_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cross Order Rejected Message: Cross Order Rejected messages are sent in response to a New Order
-- Cross and New Order Cross Multileg message which must be rejected

cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_rejected_message = {}

-- Size: Cross Order Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_rejected_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_reject_reason.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.text.size

-- Display: Cross Order Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cross Order Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Cross Id: Text
  index, cross_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_id.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: Alpha
  index, routing_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Order Reject Reason: Text
  index, order_reject_reason = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_c1options_binaryorderentry_boe3_v1_1_31.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cross Order Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cross_order_rejected_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Rejected Message: Order Rejected messages are sent in response to a New Order message which
-- must be rejected

cboe_c1options_binaryorderentry_boe3_v1_1_31.order_rejected_message = {}

-- Size: Order Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_rejected_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_reject_reason.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.text.size

-- Display: Order Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: Alpha
  index, routing_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Order Reject Reason: Text
  index, order_reject_reason = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_c1options_binaryorderentry_boe3_v1_1_31.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Rejected Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.order_rejected_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.order_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Quote Acknowledgement

cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_acknowledgement = {}

-- Size: Quote Acknowledgement
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_acknowledgement.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_result.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.sub_liquidity_indicator.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_reject_sub_reason.size

-- Display: Quote Acknowledgement
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_acknowledgement.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Acknowledgement
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_acknowledgement.fields = function(buffer, offset, packet, parent, quote_acknowledgement_index)
  local index = offset

  -- Implicit Quote Acknowledgement Index
  if quote_acknowledgement_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_acknowledgement_index, quote_acknowledgement_index)
    tree.set_generated(iteration)
  end

  -- Order Id: Binary
  index, order_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.dissect(buffer, index, packet, parent)

  -- Quote Result: Text
  index, quote_result = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_result.dissect(buffer, index, packet, parent)

  -- Sub Liquidity Indicator: Alphanumeric
  index, sub_liquidity_indicator = cboe_c1options_binaryorderentry_boe3_v1_1_31.sub_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Quote Reject Sub Reason: Text
  index, quote_reject_sub_reason = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_reject_sub_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Acknowledgement
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_acknowledgement.dissect = function(buffer, offset, packet, parent, quote_acknowledgement_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_acknowledgement, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_acknowledgement.fields(buffer, offset, packet, parent, quote_acknowledgement_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_acknowledgement.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_acknowledgement.fields(buffer, offset, packet, parent, quote_acknowledgement_index)
  end
end

-----------------------------------------------------------------------
-- Quote Update Acknowledgement Message: Quote Update Acknowledgment messages are sent in response
-- to a Quote Update message

cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_acknowledgement_message = {}

-- Calculate size of: Quote Update Acknowledgement Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_acknowledgement_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.request_received_time.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cnt.size

  -- Calculate field size from count
  local quote_acknowledgement_count = buffer(offset + index - 1, 1):uint()
  index = index + quote_acknowledgement_count * 11

  return index
end

-- Display: Quote Update Acknowledgement Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_acknowledgement_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Update Acknowledgement Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_acknowledgement_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Quote Update Id: Text
  index, quote_update_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_id.dissect(buffer, index, packet, parent)

  -- Request Received Time: DateTime
  index, request_received_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.request_received_time.dissect(buffer, index, packet, parent)

  -- Quote Cnt: Binary
  index, quote_cnt = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cnt.dissect(buffer, index, packet, parent)

  -- Repeating: Quote Acknowledgement
  for quote_acknowledgement_index = 1, quote_cnt do
    index, quote_acknowledgement = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_acknowledgement.dissect(buffer, index, packet, parent, quote_acknowledgement_index)
  end

  return index
end

-- Dissect: Quote Update Acknowledgement Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_acknowledgement_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_update_acknowledgement_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_acknowledgement_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_acknowledgement_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_acknowledgement_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Acknowledgement Allocation

cboe_c1options_binaryorderentry_boe3_v1_1_31.acknowledgement_allocation = {}

-- Size: Acknowledgement Allocation
cboe_c1options_binaryorderentry_boe3_v1_1_31.acknowledgement_allocation.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.side.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_qty.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.give_up_firm_id.size

-- Display: Acknowledgement Allocation
cboe_c1options_binaryorderentry_boe3_v1_1_31.acknowledgement_allocation.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Acknowledgement Allocation
cboe_c1options_binaryorderentry_boe3_v1_1_31.acknowledgement_allocation.fields = function(buffer, offset, packet, parent, acknowledgement_allocation_index)
  local index = offset

  -- Implicit Acknowledgement Allocation Index
  if acknowledgement_allocation_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.acknowledgement_allocation_index, acknowledgement_allocation_index)
    tree.set_generated(iteration)
  end

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_c1options_binaryorderentry_boe3_v1_1_31.side.dissect(buffer, index, packet, parent)

  -- Alloc Qty: Binary
  index, alloc_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_qty.dissect(buffer, index, packet, parent)

  -- Give Up Firm Id: Alpha
  index, give_up_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.give_up_firm_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Acknowledgement Allocation
cboe_c1options_binaryorderentry_boe3_v1_1_31.acknowledgement_allocation.dissect = function(buffer, offset, packet, parent, acknowledgement_allocation_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.acknowledgement_allocation, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.acknowledgement_allocation.fields(buffer, offset, packet, parent, acknowledgement_allocation_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.acknowledgement_allocation.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.acknowledgement_allocation.fields(buffer, offset, packet, parent, acknowledgement_allocation_index)
  end
end

-----------------------------------------------------------------------
-- Cross Order Acknowledgment Message: OrderAcknowledgementMessage

cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_acknowledgment_message = {}

-- Calculate size of: Cross Order Acknowledgment Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_acknowledgment_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.auction_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.price.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.request_received_time.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_cnt.size

  -- Calculate field size from count
  local acknowledgement_allocation_count = buffer(offset + index - 1, 1):uint()
  index = index + acknowledgement_allocation_count * 37

  return index
end

-- Display: Cross Order Acknowledgment Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_acknowledgment_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cross Order Acknowledgment Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_acknowledgment_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Cross Id: Text
  index, cross_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_id.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.auction_id.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_c1options_binaryorderentry_boe3_v1_1_31.price.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: Alpha
  index, routing_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Request Received Time: DateTime
  index, request_received_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.request_received_time.dissect(buffer, index, packet, parent)

  -- Alloc Cnt: Binary
  index, alloc_cnt = cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_cnt.dissect(buffer, index, packet, parent)

  -- Repeating: Acknowledgement Allocation
  for acknowledgement_allocation_index = 1, alloc_cnt do
    index, acknowledgement_allocation = cboe_c1options_binaryorderentry_boe3_v1_1_31.acknowledgement_allocation.dissect(buffer, index, packet, parent, acknowledgement_allocation_index)
  end

  return index
end

-- Dissect: Cross Order Acknowledgment Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_acknowledgment_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cross_order_acknowledgment_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_acknowledgment_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_acknowledgment_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_acknowledgment_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Acknowledgement Message

cboe_c1options_binaryorderentry_boe3_v1_1_31.order_acknowledgement_message = {}

-- Size: Order Acknowledgement Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_acknowledgement_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.side.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.leaves_qty.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.display_price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.working_price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.base_liquidity_indicator.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.sub_liquidity_indicator.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.request_received_time.size

-- Display: Order Acknowledgement Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_acknowledgement_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Acknowledgement Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_acknowledgement_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_c1options_binaryorderentry_boe3_v1_1_31.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_id.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_c1options_binaryorderentry_boe3_v1_1_31.side.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_c1options_binaryorderentry_boe3_v1_1_31.price.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Binary
  index, leaves_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.leaves_qty.dissect(buffer, index, packet, parent)

  -- Display Price: BinaryPrice
  index, display_price = cboe_c1options_binaryorderentry_boe3_v1_1_31.display_price.dissect(buffer, index, packet, parent)

  -- Working Price: BinaryPrice
  index, working_price = cboe_c1options_binaryorderentry_boe3_v1_1_31.working_price.dissect(buffer, index, packet, parent)

  -- Base Liquidity Indicator: Alphanumeric
  index, base_liquidity_indicator = cboe_c1options_binaryorderentry_boe3_v1_1_31.base_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Sub Liquidity Indicator: Alphanumeric
  index, sub_liquidity_indicator = cboe_c1options_binaryorderentry_boe3_v1_1_31.sub_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: Alpha
  index, routing_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Request Received Time: DateTime
  index, request_received_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.request_received_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Acknowledgement Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.order_acknowledgement_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.order_acknowledgement_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_acknowledgement_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_acknowledgement_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.order_acknowledgement_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Heartbeat: Boe3 server sends a heartbeat to indicate the connection is alive; carries no
-- payload

cboe_c1options_binaryorderentry_boe3_v1_1_31.server_heartbeat = {}

-- Display: Server Heartbeat
cboe_c1options_binaryorderentry_boe3_v1_1_31.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
cboe_c1options_binaryorderentry_boe3_v1_1_31.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Logout Response Message: A Logout Response is usually sent in response to a Logout Request

cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_response_message = {}

-- Size: Logout Response Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_response_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_reason.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_reason_text.size

-- Display: Logout Response Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Response Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Logout Reason: 1 Byte Ascii String Enum with 4 values
  index, logout_reason = cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_reason.dissect(buffer, index, packet, parent)

  -- Logout Reason Text: 60 Byte Ascii String Nullable
  index, logout_reason_text = cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_reason_text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logout Response Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_response_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.logout_response_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replay Complete: Boe3 server signals that the replay of missed messages is complete; carries no
-- payload

cboe_c1options_binaryorderentry_boe3_v1_1_31.replay_complete = {}

-- Display: Replay Complete
cboe_c1options_binaryorderentry_boe3_v1_1_31.replay_complete.display = function(packet, parent, length)
  return "Replay Complete"
end


-- Dissect: Replay Complete
cboe_c1options_binaryorderentry_boe3_v1_1_31.replay_complete.dissect = function(buffer, offset, packet, parent)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.replay_complete.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Unit Sequence

cboe_c1options_binaryorderentry_boe3_v1_1_31.unit_sequence = {}

-- Size: Unit Sequence
cboe_c1options_binaryorderentry_boe3_v1_1_31.unit_sequence.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.unit_number.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.sequence_number.size

-- Display: Unit Sequence
cboe_c1options_binaryorderentry_boe3_v1_1_31.unit_sequence.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Sequence
cboe_c1options_binaryorderentry_boe3_v1_1_31.unit_sequence.fields = function(buffer, offset, packet, parent, unit_sequence_index)
  local index = offset

  -- Implicit Unit Sequence Index
  if unit_sequence_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.unit_sequence_index, unit_sequence_index)
    tree.set_generated(iteration)
  end

  -- Unit Number: 1 Byte Unsigned Fixed Width Integer
  index, unit_number = cboe_c1options_binaryorderentry_boe3_v1_1_31.unit_number.dissect(buffer, index, packet, parent)

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = cboe_c1options_binaryorderentry_boe3_v1_1_31.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unit Sequence
cboe_c1options_binaryorderentry_boe3_v1_1_31.unit_sequence.dissect = function(buffer, offset, packet, parent, unit_sequence_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.unit_sequence, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.unit_sequence.fields(buffer, offset, packet, parent, unit_sequence_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.unit_sequence.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.unit_sequence.fields(buffer, offset, packet, parent, unit_sequence_index)
  end
end

-----------------------------------------------------------------------
-- Login Response Message: A Login Response message is sent in response to a Login Request message

cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_message = {}

-- Calculate size of: Login Response Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_status.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_text.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.client_sequence.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.number_of_units.size

  -- Calculate field size from count
  local unit_sequence_count = buffer(offset + index - 1, 1):uint()
  index = index + unit_sequence_count * 5

  return index
end

-- Display: Login Response Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Login Response Status: 1 Byte Ascii String Enum with 10 values
  index, login_response_status = cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_status.dissect(buffer, index, packet, parent)

  -- Login Response Text: 60 Byte Ascii String Nullable
  index, login_response_text = cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_text.dissect(buffer, index, packet, parent)

  -- Client Sequence: 4 Byte Unsigned Fixed Width Integer
  index, client_sequence = cboe_c1options_binaryorderentry_boe3_v1_1_31.client_sequence.dissect(buffer, index, packet, parent)

  -- Number Of Units: 1 Byte Unsigned Fixed Width Integer
  index, number_of_units = cboe_c1options_binaryorderentry_boe3_v1_1_31.number_of_units.dissect(buffer, index, packet, parent)

  -- Repeating: Unit Sequence
  for unit_sequence_index = 1, number_of_units do
    index, unit_sequence = cboe_c1options_binaryorderentry_boe3_v1_1_31.unit_sequence.dissect(buffer, index, packet, parent, unit_sequence_index)
  end

  return index
end

-- Dissect: Login Response Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.login_response_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Exchange Message: Branch

cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_message = {}

-- Dissect: Exchange Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_message.dissect = function(buffer, offset, packet, parent, exchange_message_type)
  -- Dissect Login Response Message
  if exchange_message_type == 501 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.login_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Replay Complete
  if exchange_message_type == 502 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.replay_complete.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Logout Response Message
  if exchange_message_type == 503 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Server Heartbeat
  if exchange_message_type == 504 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.server_heartbeat.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Acknowledgement Message
  if exchange_message_type == 0x09C5 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.order_acknowledgement_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Cross Order Acknowledgment Message
  if exchange_message_type == 0x09C6 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_acknowledgment_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Quote Update Acknowledgement Message
  if exchange_message_type == 0x09D5 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_acknowledgement_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Rejected Message
  if exchange_message_type == 0x09C7 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.order_rejected_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Cross Order Rejected Message
  if exchange_message_type == 0x09C8 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_rejected_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Quote Update Rejected Message
  if exchange_message_type == 0x09D6 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_rejected_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Modified Message
  if exchange_message_type == 0x09CB then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.order_modified_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Restated Message
  if exchange_message_type == 0x09CD then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.order_restated_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Quote Restated Message
  if exchange_message_type == 0x09D9 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_restated_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Modify Rejected Message
  if exchange_message_type == 0x09CC then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.modify_rejected_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Cancelled Message
  if exchange_message_type == 0x09D0 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.order_cancelled_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Quote Cancelled Message
  if exchange_message_type == 0x09D7 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cancelled_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Cross Order Cancelled Message
  if exchange_message_type == 0x09D1 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_order_cancelled_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Cancel Rejected Message
  if exchange_message_type == 0x09D2 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_rejected_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Execution Message
  if exchange_message_type == 0x09D3 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.order_execution_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Quote Execution Message
  if exchange_message_type == 0x09D8 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_execution_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Complex Quote Execution Message
  if exchange_message_type == 0x09E1 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_execution_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Cancel Correct Message
  if exchange_message_type == 0x09D4 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.trade_cancel_correct_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Purge Rejected Message
  if exchange_message_type == 0x09DE then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_rejected_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Reset Risk Acknowledgement Message
  if exchange_message_type == 0x09DA then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.reset_risk_acknowledgement_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Mass Cancel Acknowledgment Message
  if exchange_message_type == 0x09DB then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_acknowledgment_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Mass Cancel Rejected Message
  if exchange_message_type == 0x09DC then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_rejected_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Purge Acknowledgement Message
  if exchange_message_type == 0x09DD then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_acknowledgement_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Purge Notification Message
  if exchange_message_type == 0x09DF then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_notification_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect New Complex Instrument Accepted Message
  if exchange_message_type == 0x09C9 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_accepted_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect New Complex Instrument Rejected Message
  if exchange_message_type == 0x09CA then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_rejected_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Carried Restatement Message
  if exchange_message_type == 0x09CE then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.carried_restatement_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Done For Day Message
  if exchange_message_type == 0x09CF then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.done_for_day_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Floor Trade Notification Message
  if exchange_message_type == 0x09E2 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_notification_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Floor Trade Confirmation Rejected Message
  if exchange_message_type == 0x09E4 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_confirmation_rejected_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Floor Trade Rejected Message
  if exchange_message_type == 0x09E3 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.add_floor_trade_rejected_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Delete Floor Trade Rejected Message
  if exchange_message_type == 0x09E5 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_rejected_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Floor Order Represented Message
  if exchange_message_type == 0x09E7 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_order_represented_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Delete Floor Trade Acknowledgement Message
  if exchange_message_type == 0x09E6 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_acknowledgement_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Exchange Message Header: Message header of a packet sent by the exchange

cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_message_header = {}

-- Size: Exchange Message Header
cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_message_header.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.start_of_message.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.message_length.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_message_type.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.matching_unit.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.reserved_field.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.sequence_number.size

-- Display: Exchange Message Header
cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Exchange Message Header
cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Start Of Message: 2 Byte Unsigned Fixed Width Integer
  index, start_of_message = cboe_c1options_binaryorderentry_boe3_v1_1_31.start_of_message.dissect(buffer, index, packet, parent)

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_c1options_binaryorderentry_boe3_v1_1_31.message_length.dissect(buffer, index, packet, parent)

  -- Exchange Message Type: 2 Byte Unsigned Fixed Width Integer Enum with 38 values
  index, exchange_message_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_message_type.dissect(buffer, index, packet, parent)

  -- Matching Unit: 1 Byte Unsigned Fixed Width Integer
  index, matching_unit = cboe_c1options_binaryorderentry_boe3_v1_1_31.matching_unit.dissect(buffer, index, packet, parent)

  -- Reserved Field: 1 Byte
  if show.padding then
    index, reserved_field = cboe_c1options_binaryorderentry_boe3_v1_1_31.reserved_field.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.reserved_field.size
  end

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = cboe_c1options_binaryorderentry_boe3_v1_1_31.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Exchange Message Header
cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.exchange_message_header, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Exchange Packet: Binary Order Entry Tcp Packet sent by the exchange

cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_packet = {}

-- Verify required size of Tcp packet
cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_message_header.size
end

-- Dissect Exchange Packet
cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Exchange Message Header: Struct of 6 fields
  index, exchange_message_header = cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Exchange Message Type
  local exchange_message_type = buffer(index - 8, 2):le_uint()

  -- Exchange Message: Runtime Type with 38 branches
  index = cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_message.dissect(buffer, index, packet, parent, exchange_message_type)

  return index
end

-----------------------------------------------------------------------
-- Delete Floor Trade Message: TPHs with in-person Market Makers on the Cboe trading floor can
-- request the deletion of a floor trade using the Delete Floor Trade message type

cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_message = {}

-- Size: Delete Floor Trade Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.put_or_call.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.maturity_date.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.side.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.size

-- Display: Delete Floor Trade Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Floor Trade Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Exec Id: Binary
  index, exec_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_id.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.dissect(buffer, index, packet, parent)

  -- Put Or Call: Alphanumeric
  index, put_or_call = cboe_c1options_binaryorderentry_boe3_v1_1_31.put_or_call.dissect(buffer, index, packet, parent)

  -- Strike Price: BinaryPrice
  index, strike_price = cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.dissect(buffer, index, packet, parent)

  -- Maturity Date: Date
  index, maturity_date = cboe_c1options_binaryorderentry_boe3_v1_1_31.maturity_date.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_c1options_binaryorderentry_boe3_v1_1_31.side.dissect(buffer, index, packet, parent)

  -- Scratch Pad: Binary
  index, scratch_pad = cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delete Floor Trade Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.delete_floor_trade_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Add Floor Trade Message: TPHs having in-person Market Makers on the Cboe trading floor can enter
-- their version of a floor trade using the Add Floor Trade message

cboe_c1options_binaryorderentry_boe3_v1_1_31.add_floor_trade_message = {}

-- Size: Add Floor Trade Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.add_floor_trade_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.put_or_call.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.maturity_date.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.multileg_reporting_type.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.combo_order.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.account.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_optional_data.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trader_acronym.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.side.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.report_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.open_close.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_trader.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.price_type.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.size

-- Display: Add Floor Trade Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.add_floor_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Floor Trade Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.add_floor_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.dissect(buffer, index, packet, parent)

  -- Put Or Call: Alphanumeric
  index, put_or_call = cboe_c1options_binaryorderentry_boe3_v1_1_31.put_or_call.dissect(buffer, index, packet, parent)

  -- Strike Price: BinaryPrice
  index, strike_price = cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.dissect(buffer, index, packet, parent)

  -- Maturity Date: Date
  index, maturity_date = cboe_c1options_binaryorderentry_boe3_v1_1_31.maturity_date.dissect(buffer, index, packet, parent)

  -- Multileg Reporting Type: Alphanumeric
  index, multileg_reporting_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.multileg_reporting_type.dissect(buffer, index, packet, parent)

  -- Combo Order: Alpha
  index, combo_order = cboe_c1options_binaryorderentry_boe3_v1_1_31.combo_order.dissect(buffer, index, packet, parent)

  -- Account: Text
  index, account = cboe_c1options_binaryorderentry_boe3_v1_1_31.account.dissect(buffer, index, packet, parent)

  -- Clearing Optional Data: Text
  index, clearing_optional_data = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_optional_data.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.dissect(buffer, index, packet, parent)

  -- Cmta Number: Binary
  index, cmta_number = cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.dissect(buffer, index, packet, parent)

  -- Floor Trader Acronym: Alpha
  index, floor_trader_acronym = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trader_acronym.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_c1options_binaryorderentry_boe3_v1_1_31.side.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_c1options_binaryorderentry_boe3_v1_1_31.price.dissect(buffer, index, packet, parent)

  -- Report Time: DateTime
  index, report_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.report_time.dissect(buffer, index, packet, parent)

  -- Open Close: Alphanumeric
  index, open_close = cboe_c1options_binaryorderentry_boe3_v1_1_31.open_close.dissect(buffer, index, packet, parent)

  -- Floor Trade Time: DateTime
  index, floor_trade_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_time.dissect(buffer, index, packet, parent)

  -- Contra Trader: Alphanumeric
  index, contra_trader = cboe_c1options_binaryorderentry_boe3_v1_1_31.contra_trader.dissect(buffer, index, packet, parent)

  -- Price Type: Alphanumeric
  index, price_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.price_type.dissect(buffer, index, packet, parent)

  -- Scratch Pad: Binary
  index, scratch_pad = cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Floor Trade Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.add_floor_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.add_floor_trade_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.add_floor_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.add_floor_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.add_floor_trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Floor Trade Confirmation Message: TPHs are encouraged to use Floor Trade Confirmation messages to
-- respond to Floor Trade Notification messages if they agree with the terms of the trade

cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_confirmation_message = {}

-- Size: Floor Trade Confirmation Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_confirmation_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.put_or_call.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.maturity_date.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.report_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.price_type.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.size

-- Display: Floor Trade Confirmation Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_confirmation_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Floor Trade Confirmation Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_confirmation_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Exec Id: Binary
  index, exec_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_id.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.dissect(buffer, index, packet, parent)

  -- Put Or Call: Alphanumeric
  index, put_or_call = cboe_c1options_binaryorderentry_boe3_v1_1_31.put_or_call.dissect(buffer, index, packet, parent)

  -- Strike Price: BinaryPrice
  index, strike_price = cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.dissect(buffer, index, packet, parent)

  -- Maturity Date: Date
  index, maturity_date = cboe_c1options_binaryorderentry_boe3_v1_1_31.maturity_date.dissect(buffer, index, packet, parent)

  -- Report Time: DateTime
  index, report_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.report_time.dissect(buffer, index, packet, parent)

  -- Price Type: Alphanumeric
  index, price_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.price_type.dissect(buffer, index, packet, parent)

  -- Scratch Pad: Binary
  index, scratch_pad = cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Floor Trade Confirmation Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_confirmation_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.floor_trade_confirmation_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_confirmation_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_confirmation_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_confirmation_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Risk Reset

cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_reset = {}

-- Size: Risk Reset
cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_reset.size =
  8 * cboe_c1options_binaryorderentry_boe3_v1_1_31.lockout_reset.size

-- Display: Risk Reset
cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_reset.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Risk Reset
cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_reset.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Array Of: Lockout Reset
  for lockout_reset_index = 1, 8 do
    index, lockout_reset = cboe_c1options_binaryorderentry_boe3_v1_1_31.lockout_reset.dissect(buffer, index, packet, parent, lockout_reset_index)
  end

  return index
end

-- Dissect: Risk Reset
cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_reset.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.risk_reset, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_reset.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_reset.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_reset.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Reset Risk Message: Reset or release Firm, Risk Root, or Custom Group ID level lockout conditions
-- resulting from risk profile trips or self-imposed lockouts issued via Cancel Order or Purge
-- Orders messages

cboe_c1options_binaryorderentry_boe3_v1_1_31.reset_risk_message = {}

-- Size: Reset Risk Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.reset_risk_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_status_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_reset.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_root.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.target_matching_unit.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.size

-- Display: Reset Risk Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.reset_risk_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reset Risk Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.reset_risk_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Risk Status Id: Text
  index, risk_status_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_status_id.dissect(buffer, index, packet, parent)

  -- Risk Reset: Struct of 1 fields
  index, risk_reset = cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_reset.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Risk Root: Text
  index, risk_root = cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_root.dissect(buffer, index, packet, parent)

  -- Target Matching Unit: Binary
  index, target_matching_unit = cboe_c1options_binaryorderentry_boe3_v1_1_31.target_matching_unit.dissect(buffer, index, packet, parent)

  -- Custom Group Id: Binary
  index, custom_group_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.dissect(buffer, index, packet, parent)

  -- Scratch Pad: Binary
  index, scratch_pad = cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reset Risk Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.reset_risk_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.reset_risk_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.reset_risk_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.reset_risk_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.reset_risk_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Cancel Inst

cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_inst = {}

-- Size: Mass Cancel Inst
cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_inst.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm_filter.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.acknowledgement_style.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.lockout_instruction.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.instrument_type_filter.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.gtc_order_filter.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.instruction_details.size

-- Display: Mass Cancel Inst
cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_inst.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Inst
cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_inst.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Clearing Firm Filter: Alphanumeric
  index, clearing_firm_filter = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm_filter.dissect(buffer, index, packet, parent)

  -- Acknowledgement Style: Alphanumeric
  index, acknowledgement_style = cboe_c1options_binaryorderentry_boe3_v1_1_31.acknowledgement_style.dissect(buffer, index, packet, parent)

  -- Lockout Instruction: Alphanumeric
  index, lockout_instruction = cboe_c1options_binaryorderentry_boe3_v1_1_31.lockout_instruction.dissect(buffer, index, packet, parent)

  -- Instrument Type Filter: Alphanumeric
  index, instrument_type_filter = cboe_c1options_binaryorderentry_boe3_v1_1_31.instrument_type_filter.dissect(buffer, index, packet, parent)

  -- Gtc Order Filter: Alphanumeric
  index, gtc_order_filter = cboe_c1options_binaryorderentry_boe3_v1_1_31.gtc_order_filter.dissect(buffer, index, packet, parent)

  -- Instruction Details: Alphanumeric
  index, instruction_details = cboe_c1options_binaryorderentry_boe3_v1_1_31.instruction_details.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Inst
cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_inst.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.mass_cancel_inst, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_inst.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_inst.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_inst.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Purge Orders V 2 Message: Request to cancel a group of orders across all the firm’s sessions

cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_orders_v_2_message = {}

-- Calculate size of: Purge Orders V 2 Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_orders_v_2_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_root.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_inst.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.send_time.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.target_matching_unit.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id_cnt.size

  -- Calculate field size from count
  local custom_group_id_count = buffer(offset + index - 1, 1):uint()
  index = index + custom_group_id_count * 2

  return index
end

-- Display: Purge Orders V 2 Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_orders_v_2_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Purge Orders V 2 Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_orders_v_2_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mass Cancel Id: Text
  index, mass_cancel_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: Alpha
  index, routing_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Risk Root: Text
  index, risk_root = cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_root.dissect(buffer, index, packet, parent)

  -- Mass Cancel Inst: Struct of 6 fields
  index, mass_cancel_inst = cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_inst.dissect(buffer, index, packet, parent)

  -- Send Time: DateTime
  index, send_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.send_time.dissect(buffer, index, packet, parent)

  -- Target Matching Unit: Binary
  index, target_matching_unit = cboe_c1options_binaryorderentry_boe3_v1_1_31.target_matching_unit.dissect(buffer, index, packet, parent)

  -- Scratch Pad: Binary
  index, scratch_pad = cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.dissect(buffer, index, packet, parent)

  -- Custom Group Id Cnt: Binary
  index, custom_group_id_cnt = cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id_cnt.dissect(buffer, index, packet, parent)

  -- Repeating: Custom Group Id
  for custom_group_id_index = 1, custom_group_id_cnt do
    index, custom_group_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.dissect(buffer, index, packet, parent, custom_group_id_index)
  end

  return index
end

-- Dissect: Purge Orders V 2 Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_orders_v_2_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.purge_orders_v_2_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_orders_v_2_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_orders_v_2_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_orders_v_2_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Quote Short

cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_short = {}

-- Size: Quote Short
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_short.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_symbol.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.side.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.open_close.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.price_short.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty_short.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.size

-- Display: Quote Short
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_short.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Short
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_short.fields = function(buffer, offset, packet, parent, quote_short_index)
  local index = offset

  -- Implicit Quote Short Index
  if quote_short_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_short_index, quote_short_index)
    tree.set_generated(iteration)
  end

  -- Quote Symbol: Alphanumeric
  index, quote_symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_symbol.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_c1options_binaryorderentry_boe3_v1_1_31.side.dissect(buffer, index, packet, parent)

  -- Open Close: Alphanumeric
  index, open_close = cboe_c1options_binaryorderentry_boe3_v1_1_31.open_close.dissect(buffer, index, packet, parent)

  -- Price Short: ShortBinaryPrice
  index, price_short = cboe_c1options_binaryorderentry_boe3_v1_1_31.price_short.dissect(buffer, index, packet, parent)

  -- Order Qty Short: Binary
  index, order_qty_short = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty_short.dissect(buffer, index, packet, parent)

  -- Scratch Pad: Binary
  index, scratch_pad = cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Short
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_short.dissect = function(buffer, offset, packet, parent, quote_short_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_short, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_short.fields(buffer, offset, packet, parent, quote_short_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_short.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_short.fields(buffer, offset, packet, parent, quote_short_index)
  end
end

-----------------------------------------------------------------------
-- Complex Quote Update Short Message: A shorter version of Complex Quote Update messages which
-- restricts the information which can be presented

cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_update_short_message = {}

-- Calculate size of: Complex Quote Update Short Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_update_short_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.send_time.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.posting_instruction.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.session_eligibility.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.size_modifier.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cnt.size

  -- Calculate field size from count
  local quote_short_count = buffer(offset + index - 1, 1):uint()
  index = index + quote_short_count * 16

  return index
end

-- Display: Complex Quote Update Short Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_update_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Quote Update Short Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_update_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Quote Update Id: Text
  index, quote_update_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.dissect(buffer, index, packet, parent)

  -- Custom Group Id: Binary
  index, custom_group_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.dissect(buffer, index, packet, parent)

  -- Send Time: DateTime
  index, send_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.send_time.dissect(buffer, index, packet, parent)

  -- Posting Instruction: Alpha
  index, posting_instruction = cboe_c1options_binaryorderentry_boe3_v1_1_31.posting_instruction.dissect(buffer, index, packet, parent)

  -- Session Eligibility: Alpha
  index, session_eligibility = cboe_c1options_binaryorderentry_boe3_v1_1_31.session_eligibility.dissect(buffer, index, packet, parent)

  -- Size Modifier: Text
  index, size_modifier = cboe_c1options_binaryorderentry_boe3_v1_1_31.size_modifier.dissect(buffer, index, packet, parent)

  -- Scratch Pad: Binary
  index, scratch_pad = cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.dissect(buffer, index, packet, parent)

  -- Quote Cnt: Binary
  index, quote_cnt = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cnt.dissect(buffer, index, packet, parent)

  -- Repeating: Quote Short
  for quote_short_index = 1, quote_cnt do
    index, quote_short = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_short.dissect(buffer, index, packet, parent, quote_short_index)
  end

  return index
end

-- Dissect: Complex Quote Update Short Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_update_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.complex_quote_update_short_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_update_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_update_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_update_short_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Quote

cboe_c1options_binaryorderentry_boe3_v1_1_31.quote = {}

-- Size: Quote
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_symbol.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.side.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.open_close.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.size

-- Display: Quote
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote.fields = function(buffer, offset, packet, parent, quote_index)
  local index = offset

  -- Implicit Quote Index
  if quote_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_index, quote_index)
    tree.set_generated(iteration)
  end

  -- Quote Symbol: Alphanumeric
  index, quote_symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_symbol.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_c1options_binaryorderentry_boe3_v1_1_31.side.dissect(buffer, index, packet, parent)

  -- Open Close: Alphanumeric
  index, open_close = cboe_c1options_binaryorderentry_boe3_v1_1_31.open_close.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_c1options_binaryorderentry_boe3_v1_1_31.price.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.dissect(buffer, index, packet, parent)

  -- Scratch Pad: Binary
  index, scratch_pad = cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote.dissect = function(buffer, offset, packet, parent, quote_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote.fields(buffer, offset, packet, parent, quote_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.quote.fields(buffer, offset, packet, parent, quote_index)
  end
end

-----------------------------------------------------------------------
-- Complex Quote Update Message: Request to enter or update one or more quotes for quotable complex
-- options

cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_update_message = {}

-- Calculate size of: Complex Quote Update Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_update_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.account.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.send_time.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.posting_instruction.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.session_eligibility.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.size_modifier.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cnt.size

  -- Calculate field size from count
  local quote_count = buffer(offset + index - 1, 1):uint()
  index = index + quote_count * 22

  return index
end

-- Display: Complex Quote Update Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Quote Update Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Quote Update Id: Text
  index, quote_update_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.dissect(buffer, index, packet, parent)

  -- Cmta Number: Binary
  index, cmta_number = cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.dissect(buffer, index, packet, parent)

  -- Account: Text
  index, account = cboe_c1options_binaryorderentry_boe3_v1_1_31.account.dissect(buffer, index, packet, parent)

  -- Custom Group Id: Binary
  index, custom_group_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.dissect(buffer, index, packet, parent)

  -- Send Time: DateTime
  index, send_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.send_time.dissect(buffer, index, packet, parent)

  -- Posting Instruction: Alpha
  index, posting_instruction = cboe_c1options_binaryorderentry_boe3_v1_1_31.posting_instruction.dissect(buffer, index, packet, parent)

  -- Session Eligibility: Alpha
  index, session_eligibility = cboe_c1options_binaryorderentry_boe3_v1_1_31.session_eligibility.dissect(buffer, index, packet, parent)

  -- Size Modifier: Text
  index, size_modifier = cboe_c1options_binaryorderentry_boe3_v1_1_31.size_modifier.dissect(buffer, index, packet, parent)

  -- Scratch Pad: Binary
  index, scratch_pad = cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.dissect(buffer, index, packet, parent)

  -- Quote Cnt: Binary
  index, quote_cnt = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cnt.dissect(buffer, index, packet, parent)

  -- Repeating: Quote
  for quote_index = 1, quote_cnt do
    index, quote = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote.dissect(buffer, index, packet, parent, quote_index)
  end

  return index
end

-- Dissect: Complex Quote Update Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.complex_quote_update_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_update_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Quote Update Short Message: QuRequest to enter or update one or more quotes

cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_short_message = {}

-- Calculate size of: Quote Update Short Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_short_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.send_time.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.posting_instruction.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.session_eligibility.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.size_modifier.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cnt.size

  -- Calculate field size from count
  local quote_short_count = buffer(offset + index - 1, 1):uint()
  index = index + quote_short_count * 16

  return index
end

-- Display: Quote Update Short Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Update Short Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Quote Update Id: Text
  index, quote_update_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.dissect(buffer, index, packet, parent)

  -- Custom Group Id: Binary
  index, custom_group_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.dissect(buffer, index, packet, parent)

  -- Send Time: DateTime
  index, send_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.send_time.dissect(buffer, index, packet, parent)

  -- Posting Instruction: Alpha
  index, posting_instruction = cboe_c1options_binaryorderentry_boe3_v1_1_31.posting_instruction.dissect(buffer, index, packet, parent)

  -- Session Eligibility: Alpha
  index, session_eligibility = cboe_c1options_binaryorderentry_boe3_v1_1_31.session_eligibility.dissect(buffer, index, packet, parent)

  -- Size Modifier: Text
  index, size_modifier = cboe_c1options_binaryorderentry_boe3_v1_1_31.size_modifier.dissect(buffer, index, packet, parent)

  -- Scratch Pad: Binary
  index, scratch_pad = cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.dissect(buffer, index, packet, parent)

  -- Quote Cnt: Binary
  index, quote_cnt = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cnt.dissect(buffer, index, packet, parent)

  -- Repeating: Quote Short
  for quote_short_index = 1, quote_cnt do
    index, quote_short = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_short.dissect(buffer, index, packet, parent, quote_short_index)
  end

  return index
end

-- Dissect: Quote Update Short Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_update_short_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_short_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Quote Update Message: Request to enter or update one or more quotes

cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_message = {}

-- Calculate size of: Quote Update Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.account.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.send_time.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.posting_instruction.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.session_eligibility.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.size_modifier.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cnt.size

  -- Calculate field size from count
  local quote_count = buffer(offset + index - 1, 1):uint()
  index = index + quote_count * 22

  return index
end

-- Display: Quote Update Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Update Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Quote Update Id: Text
  index, quote_update_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.dissect(buffer, index, packet, parent)

  -- Cmta Number: Binary
  index, cmta_number = cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.dissect(buffer, index, packet, parent)

  -- Account: Text
  index, account = cboe_c1options_binaryorderentry_boe3_v1_1_31.account.dissect(buffer, index, packet, parent)

  -- Custom Group Id: Binary
  index, custom_group_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.dissect(buffer, index, packet, parent)

  -- Send Time: DateTime
  index, send_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.send_time.dissect(buffer, index, packet, parent)

  -- Posting Instruction: Alpha
  index, posting_instruction = cboe_c1options_binaryorderentry_boe3_v1_1_31.posting_instruction.dissect(buffer, index, packet, parent)

  -- Session Eligibility: Alpha
  index, session_eligibility = cboe_c1options_binaryorderentry_boe3_v1_1_31.session_eligibility.dissect(buffer, index, packet, parent)

  -- Size Modifier: Text
  index, size_modifier = cboe_c1options_binaryorderentry_boe3_v1_1_31.size_modifier.dissect(buffer, index, packet, parent)

  -- Scratch Pad: Binary
  index, scratch_pad = cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.dissect(buffer, index, packet, parent)

  -- Quote Cnt: Binary
  index, quote_cnt = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_cnt.dissect(buffer, index, packet, parent)

  -- Repeating: Quote
  for quote_index = 1, quote_cnt do
    index, quote = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote.dissect(buffer, index, packet, parent, quote_index)
  end

  return index
end

-- Dissect: Quote Update Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.quote_update_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Modify Order Message: Request to modify an order

cboe_c1options_binaryorderentry_boe3_v1_1_31.modify_order_message = {}

-- Size: Modify Order Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.modify_order_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.orig_cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.ord_type.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.max_floor.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_orig_on_reject.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.reserved.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.size

-- Display: Modify Order Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.modify_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.modify_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Text
  index, orig_cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: Alpha
  index, routing_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_c1options_binaryorderentry_boe3_v1_1_31.price.dissect(buffer, index, packet, parent)

  -- Ord Type: Alphanumeric
  index, ord_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.ord_type.dissect(buffer, index, packet, parent)

  -- Max Floor: Binary
  index, max_floor = cboe_c1options_binaryorderentry_boe3_v1_1_31.max_floor.dissect(buffer, index, packet, parent)

  -- Stop Px: BinaryPrice
  index, stop_px = cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px.dissect(buffer, index, packet, parent)

  -- Cancel Orig On Reject: Alpha
  index, cancel_orig_on_reject = cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_orig_on_reject.dissect(buffer, index, packet, parent)

  -- Reserved: Binary
  if show.padding then
    index, reserved = cboe_c1options_binaryorderentry_boe3_v1_1_31.reserved.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.reserved.size
  end

  -- Scratch Pad: Binary
  index, scratch_pad = cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.modify_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.modify_order_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.modify_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.modify_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.modify_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Cancel Order Message

cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_order_message = {}

-- Size: Mass Cancel Order Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_order_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_root.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_inst.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.send_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.size

-- Display: Mass Cancel Order Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Order Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mass Cancel Id: Text
  index, mass_cancel_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: Alpha
  index, routing_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Risk Root: Text
  index, risk_root = cboe_c1options_binaryorderentry_boe3_v1_1_31.risk_root.dissect(buffer, index, packet, parent)

  -- Mass Cancel Inst: Struct of 6 fields
  index, mass_cancel_inst = cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_inst.dissect(buffer, index, packet, parent)

  -- Send Time: DateTime
  index, send_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.send_time.dissect(buffer, index, packet, parent)

  -- Scratch Pad: Binary
  index, scratch_pad = cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Order Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.mass_cancel_order_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cancel Order Message: Request to cancel a single order

cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_order_message = {}

-- Size: Cancel Order Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_order_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.orig_cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.size

-- Display: Cancel Order Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Order Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig Cl Ord Id: Text
  index, orig_cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: Alpha
  index, routing_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Scratch Pad: Binary
  index, scratch_pad = cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Order Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.cancel_order_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Multileg Allocation

cboe_c1options_binaryorderentry_boe3_v1_1_31.multileg_allocation = {}

-- Size: Multileg Allocation
cboe_c1options_binaryorderentry_boe3_v1_1_31.multileg_allocation.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.side.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_qty.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.capacity.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.give_up_firm_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.account.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_optional_data.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_party_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_leg_short_sell.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.frequent_trader_id.size

-- Display: Multileg Allocation
cboe_c1options_binaryorderentry_boe3_v1_1_31.multileg_allocation.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Multileg Allocation
cboe_c1options_binaryorderentry_boe3_v1_1_31.multileg_allocation.fields = function(buffer, offset, packet, parent, multileg_allocation_index)
  local index = offset

  -- Implicit Multileg Allocation Index
  if multileg_allocation_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.multileg_allocation_index, multileg_allocation_index)
    tree.set_generated(iteration)
  end

  -- Side: Alphanumeric
  index, side = cboe_c1options_binaryorderentry_boe3_v1_1_31.side.dissect(buffer, index, packet, parent)

  -- Alloc Qty: Binary
  index, alloc_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_qty.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Capacity: Alpha
  index, capacity = cboe_c1options_binaryorderentry_boe3_v1_1_31.capacity.dissect(buffer, index, packet, parent)

  -- Give Up Firm Id: Alpha
  index, give_up_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.give_up_firm_id.dissect(buffer, index, packet, parent)

  -- Account: Text
  index, account = cboe_c1options_binaryorderentry_boe3_v1_1_31.account.dissect(buffer, index, packet, parent)

  -- Cmta Number: Binary
  index, cmta_number = cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.dissect(buffer, index, packet, parent)

  -- Clearing Optional Data: Text
  index, clearing_optional_data = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_optional_data.dissect(buffer, index, packet, parent)

  -- Equity Party Id: Alpha
  index, equity_party_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_party_id.dissect(buffer, index, packet, parent)

  -- Equity Leg Short Sell: Alphanumeric
  index, equity_leg_short_sell = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_leg_short_sell.dissect(buffer, index, packet, parent)

  -- Frequent Trader Id: Text
  index, frequent_trader_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.frequent_trader_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Multileg Allocation
cboe_c1options_binaryorderentry_boe3_v1_1_31.multileg_allocation.dissect = function(buffer, offset, packet, parent, multileg_allocation_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.multileg_allocation, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.multileg_allocation.fields(buffer, offset, packet, parent, multileg_allocation_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.multileg_allocation.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.multileg_allocation.fields(buffer, offset, packet, parent, multileg_allocation_index)
  end
end

-----------------------------------------------------------------------
-- New Order Cross Multileg Message: A New Order Cross Multileg message contains the details for
-- both the agency (initiating) and contra side(s) of a cross order

cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_cross_multileg_message = {}

-- Calculate size of: New Order Cross Multileg Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_cross_multileg_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_type.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_prioritization.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.price.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.attributed_quote.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.target_party_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.prevent_match.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.auto_match.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.auto_match_price.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.last_priority.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.client_id_attr.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_price.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_size.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_venue.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_transact_time.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_buy_clearing_firm.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_sell_clearing_firm.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.drill_thru_protection.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.use_drill_thru_override.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_ex_destination.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.compression.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.order_router_subsidy.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_initiator.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_on_behalf_of_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_cnt.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_leg_cnt.size

  -- Calculate field size from count
  local multileg_allocation_count = buffer(offset + index - 2, 1):uint()
  index = index + multileg_allocation_count * 81

  -- Calculate field size from count
  local leg_position_effect_count = buffer(offset + 120, 1):uint()
  index = index + leg_position_effect_count * 1

  return index
end

-- Display: New Order Cross Multileg Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_cross_multileg_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Cross Multileg Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_cross_multileg_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cross Id: Text
  index, cross_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_id.dissect(buffer, index, packet, parent)

  -- Cross Type: Alphanumeric
  index, cross_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_type.dissect(buffer, index, packet, parent)

  -- Cross Prioritization: Alphanumeric
  index, cross_prioritization = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_prioritization.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_c1options_binaryorderentry_boe3_v1_1_31.price.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.dissect(buffer, index, packet, parent)

  -- Attributed Quote: Alphanumeric
  index, attributed_quote = cboe_c1options_binaryorderentry_boe3_v1_1_31.attributed_quote.dissect(buffer, index, packet, parent)

  -- Target Party Id: Alpha
  index, target_party_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.target_party_id.dissect(buffer, index, packet, parent)

  -- Prevent Match: Struct of 3 fields
  index, prevent_match = cboe_c1options_binaryorderentry_boe3_v1_1_31.prevent_match.dissect(buffer, index, packet, parent)

  -- Auto Match: Alphanumeric
  index, auto_match = cboe_c1options_binaryorderentry_boe3_v1_1_31.auto_match.dissect(buffer, index, packet, parent)

  -- Auto Match Price: BinaryPrice
  index, auto_match_price = cboe_c1options_binaryorderentry_boe3_v1_1_31.auto_match_price.dissect(buffer, index, packet, parent)

  -- Last Priority: Alphanumeric
  index, last_priority = cboe_c1options_binaryorderentry_boe3_v1_1_31.last_priority.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: Alpha
  index, routing_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Client Id Attr: Text
  index, client_id_attr = cboe_c1options_binaryorderentry_boe3_v1_1_31.client_id_attr.dissect(buffer, index, packet, parent)

  -- Equity Trade Price: BinaryPrice
  index, equity_trade_price = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_price.dissect(buffer, index, packet, parent)

  -- Equity Trade Size: Binary
  index, equity_trade_size = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_size.dissect(buffer, index, packet, parent)

  -- Equity Trade Venue: Text
  index, equity_trade_venue = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_venue.dissect(buffer, index, packet, parent)

  -- Equity Transact Time: DateTime
  index, equity_transact_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_transact_time.dissect(buffer, index, packet, parent)

  -- Equity Buy Clearing Firm: Text
  index, equity_buy_clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_buy_clearing_firm.dissect(buffer, index, packet, parent)

  -- Equity Sell Clearing Firm: Text
  index, equity_sell_clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_sell_clearing_firm.dissect(buffer, index, packet, parent)

  -- Drill Thru Protection: BinaryPrice
  index, drill_thru_protection = cboe_c1options_binaryorderentry_boe3_v1_1_31.drill_thru_protection.dissect(buffer, index, packet, parent)

  -- Use Drill Thru Override: Text
  index, use_drill_thru_override = cboe_c1options_binaryorderentry_boe3_v1_1_31.use_drill_thru_override.dissect(buffer, index, packet, parent)

  -- Equity Ex Destination: Alphanumeric
  index, equity_ex_destination = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_ex_destination.dissect(buffer, index, packet, parent)

  -- Compression: Alpha
  index, compression = cboe_c1options_binaryorderentry_boe3_v1_1_31.compression.dissect(buffer, index, packet, parent)

  -- Order Router Subsidy: Alpha
  index, order_router_subsidy = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_router_subsidy.dissect(buffer, index, packet, parent)

  -- Cross Initiator: Alpha
  index, cross_initiator = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_initiator.dissect(buffer, index, packet, parent)

  -- Cross On Behalf Of Id: Alpha
  index, cross_on_behalf_of_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_on_behalf_of_id.dissect(buffer, index, packet, parent)

  -- Scratch Pad: Binary
  index, scratch_pad = cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.dissect(buffer, index, packet, parent)

  -- Alloc Cnt: Binary
  index, alloc_cnt = cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_cnt.dissect(buffer, index, packet, parent)

  -- Alloc Leg Cnt: Binary
  index, alloc_leg_cnt = cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_leg_cnt.dissect(buffer, index, packet, parent)

  -- Repeating: Multileg Allocation
  for multileg_allocation_index = 1, alloc_cnt do
    index, multileg_allocation = cboe_c1options_binaryorderentry_boe3_v1_1_31.multileg_allocation.dissect(buffer, index, packet, parent, multileg_allocation_index)
  end

  -- Repeating: Leg Position Effect
  for leg_position_effect_index = 1, alloc_leg_cnt do
    index, leg_position_effect = cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_position_effect.dissect(buffer, index, packet, parent, leg_position_effect_index)
  end

  return index
end

-- Dissect: New Order Cross Multileg Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_cross_multileg_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.new_order_cross_multileg_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_cross_multileg_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_cross_multileg_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_cross_multileg_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Complex Order Short Message: A New Complex Order message contains the details required to
-- enter an order on a complex instrument created with previously entered New Complex Instrument
-- message request

cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_short_message = {}

-- Calculate size of: New Complex Order Short Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_short_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.side.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.price.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_inst.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.ord_type.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.time_in_force.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.capacity.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_inst.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.account.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.prevent_match.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.target_party_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.auction_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_party_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.frequent_trader_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.session_eligibility.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.max_floor.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_destination.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_routing_inst.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_cnt.size

  -- Calculate field size from count
  local leg_position_effect_count = buffer(offset + index - 1, 1):uint()
  index = index + leg_position_effect_count * 1

  return index
end

-- Display: New Complex Order Short Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Complex Order Short Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_c1options_binaryorderentry_boe3_v1_1_31.side.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_c1options_binaryorderentry_boe3_v1_1_31.price.dissect(buffer, index, packet, parent)

  -- Exec Inst: Text
  index, exec_inst = cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_inst.dissect(buffer, index, packet, parent)

  -- Ord Type: Alphanumeric
  index, ord_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.ord_type.dissect(buffer, index, packet, parent)

  -- Time In Force: Alphanumeric
  index, time_in_force = cboe_c1options_binaryorderentry_boe3_v1_1_31.time_in_force.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.dissect(buffer, index, packet, parent)

  -- Capacity: Alpha
  index, capacity = cboe_c1options_binaryorderentry_boe3_v1_1_31.capacity.dissect(buffer, index, packet, parent)

  -- Routing Inst: Struct of 3 fields
  index, routing_inst = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_inst.dissect(buffer, index, packet, parent)

  -- Account: Text
  index, account = cboe_c1options_binaryorderentry_boe3_v1_1_31.account.dissect(buffer, index, packet, parent)

  -- Prevent Match: Struct of 3 fields
  index, prevent_match = cboe_c1options_binaryorderentry_boe3_v1_1_31.prevent_match.dissect(buffer, index, packet, parent)

  -- Cmta Number: Binary
  index, cmta_number = cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.dissect(buffer, index, packet, parent)

  -- Target Party Id: Alpha
  index, target_party_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.target_party_id.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.auction_id.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: Alpha
  index, routing_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Custom Group Id: Binary
  index, custom_group_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.dissect(buffer, index, packet, parent)

  -- Equity Party Id: Alpha
  index, equity_party_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_party_id.dissect(buffer, index, packet, parent)

  -- Frequent Trader Id: Text
  index, frequent_trader_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.frequent_trader_id.dissect(buffer, index, packet, parent)

  -- Session Eligibility: Alpha
  index, session_eligibility = cboe_c1options_binaryorderentry_boe3_v1_1_31.session_eligibility.dissect(buffer, index, packet, parent)

  -- Max Floor: Binary
  index, max_floor = cboe_c1options_binaryorderentry_boe3_v1_1_31.max_floor.dissect(buffer, index, packet, parent)

  -- Floor Destination: Text
  index, floor_destination = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_destination.dissect(buffer, index, packet, parent)

  -- Floor Routing Inst: Alphanumeric
  index, floor_routing_inst = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_routing_inst.dissect(buffer, index, packet, parent)

  -- Scratch Pad: Binary
  index, scratch_pad = cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.dissect(buffer, index, packet, parent)

  -- Leg Cnt: Binary
  index, leg_cnt = cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_cnt.dissect(buffer, index, packet, parent)

  -- Repeating: Leg Position Effect
  for leg_position_effect_index = 1, leg_cnt do
    index, leg_position_effect = cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_position_effect.dissect(buffer, index, packet, parent, leg_position_effect_index)
  end

  return index
end

-- Dissect: New Complex Order Short Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.new_complex_order_short_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_short_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Complex Order V 2 Message: A New Complex Order message contains the details required to enter
-- an order on a complex instrument created with previously entered New Complex Instrument message
-- request

cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_v_2_message = {}

-- Calculate size of: New Complex Order V 2 Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_v_2_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.side.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.price.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_inst.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.ord_type.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.time_in_force.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.capacity.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_inst.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.account.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.prevent_match.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.expire_time.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.target_party_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.attributed_quote.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.auction_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.drill_thru_protection.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.use_drill_thru_override.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_party_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_optional_data.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.client_id_attr.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.frequent_trader_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.session_eligibility.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.max_floor.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.display_range.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.combo_order.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.compression.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_ex_destination.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_leg_short_sell.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_destination.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_routing_inst.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.order_origin.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.order_router_subsidy.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.price_type.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.strategy_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.tied_hedge.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.held.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_initiator.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_on_behalf_of_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px_type.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_cnt.size

  -- Calculate field size from count
  local leg_position_effect_count = buffer(offset + index - 1, 1):uint()
  index = index + leg_position_effect_count * 1

  return index
end

-- Display: New Complex Order V 2 Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_v_2_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Complex Order V 2 Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_v_2_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_c1options_binaryorderentry_boe3_v1_1_31.side.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_c1options_binaryorderentry_boe3_v1_1_31.price.dissect(buffer, index, packet, parent)

  -- Exec Inst: Text
  index, exec_inst = cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_inst.dissect(buffer, index, packet, parent)

  -- Ord Type: Alphanumeric
  index, ord_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.ord_type.dissect(buffer, index, packet, parent)

  -- Time In Force: Alphanumeric
  index, time_in_force = cboe_c1options_binaryorderentry_boe3_v1_1_31.time_in_force.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.dissect(buffer, index, packet, parent)

  -- Capacity: Alpha
  index, capacity = cboe_c1options_binaryorderentry_boe3_v1_1_31.capacity.dissect(buffer, index, packet, parent)

  -- Routing Inst: Struct of 3 fields
  index, routing_inst = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_inst.dissect(buffer, index, packet, parent)

  -- Account: Text
  index, account = cboe_c1options_binaryorderentry_boe3_v1_1_31.account.dissect(buffer, index, packet, parent)

  -- Prevent Match: Struct of 3 fields
  index, prevent_match = cboe_c1options_binaryorderentry_boe3_v1_1_31.prevent_match.dissect(buffer, index, packet, parent)

  -- Expire Time: DateTime
  index, expire_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.expire_time.dissect(buffer, index, packet, parent)

  -- Cmta Number: Binary
  index, cmta_number = cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.dissect(buffer, index, packet, parent)

  -- Target Party Id: Alpha
  index, target_party_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.target_party_id.dissect(buffer, index, packet, parent)

  -- Attributed Quote: Alphanumeric
  index, attributed_quote = cboe_c1options_binaryorderentry_boe3_v1_1_31.attributed_quote.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.auction_id.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: Alpha
  index, routing_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Drill Thru Protection: BinaryPrice
  index, drill_thru_protection = cboe_c1options_binaryorderentry_boe3_v1_1_31.drill_thru_protection.dissect(buffer, index, packet, parent)

  -- Use Drill Thru Override: Text
  index, use_drill_thru_override = cboe_c1options_binaryorderentry_boe3_v1_1_31.use_drill_thru_override.dissect(buffer, index, packet, parent)

  -- Custom Group Id: Binary
  index, custom_group_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.dissect(buffer, index, packet, parent)

  -- Equity Party Id: Alpha
  index, equity_party_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_party_id.dissect(buffer, index, packet, parent)

  -- Clearing Optional Data: Text
  index, clearing_optional_data = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_optional_data.dissect(buffer, index, packet, parent)

  -- Client Id Attr: Text
  index, client_id_attr = cboe_c1options_binaryorderentry_boe3_v1_1_31.client_id_attr.dissect(buffer, index, packet, parent)

  -- Frequent Trader Id: Text
  index, frequent_trader_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.frequent_trader_id.dissect(buffer, index, packet, parent)

  -- Session Eligibility: Alpha
  index, session_eligibility = cboe_c1options_binaryorderentry_boe3_v1_1_31.session_eligibility.dissect(buffer, index, packet, parent)

  -- Max Floor: Binary
  index, max_floor = cboe_c1options_binaryorderentry_boe3_v1_1_31.max_floor.dissect(buffer, index, packet, parent)

  -- Display Range: Binary
  index, display_range = cboe_c1options_binaryorderentry_boe3_v1_1_31.display_range.dissect(buffer, index, packet, parent)

  -- Combo Order: Alpha
  index, combo_order = cboe_c1options_binaryorderentry_boe3_v1_1_31.combo_order.dissect(buffer, index, packet, parent)

  -- Compression: Alpha
  index, compression = cboe_c1options_binaryorderentry_boe3_v1_1_31.compression.dissect(buffer, index, packet, parent)

  -- Equity Ex Destination: Alphanumeric
  index, equity_ex_destination = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_ex_destination.dissect(buffer, index, packet, parent)

  -- Equity Leg Short Sell: Alphanumeric
  index, equity_leg_short_sell = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_leg_short_sell.dissect(buffer, index, packet, parent)

  -- Floor Destination: Text
  index, floor_destination = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_destination.dissect(buffer, index, packet, parent)

  -- Floor Routing Inst: Alphanumeric
  index, floor_routing_inst = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_routing_inst.dissect(buffer, index, packet, parent)

  -- Order Origin: Alphanumeric
  index, order_origin = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_origin.dissect(buffer, index, packet, parent)

  -- Order Router Subsidy: Alpha
  index, order_router_subsidy = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_router_subsidy.dissect(buffer, index, packet, parent)

  -- Price Type: Alphanumeric
  index, price_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.price_type.dissect(buffer, index, packet, parent)

  -- Strategy Id: Alphanumeric
  index, strategy_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.strategy_id.dissect(buffer, index, packet, parent)

  -- Tied Hedge: Alpha
  index, tied_hedge = cboe_c1options_binaryorderentry_boe3_v1_1_31.tied_hedge.dissect(buffer, index, packet, parent)

  -- Held: Alpha
  index, held = cboe_c1options_binaryorderentry_boe3_v1_1_31.held.dissect(buffer, index, packet, parent)

  -- Cross Initiator: Alpha
  index, cross_initiator = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_initiator.dissect(buffer, index, packet, parent)

  -- Cross On Behalf Of Id: Alpha
  index, cross_on_behalf_of_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_on_behalf_of_id.dissect(buffer, index, packet, parent)

  -- Stop Px: BinaryPrice
  index, stop_px = cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px.dissect(buffer, index, packet, parent)

  -- Stop Px Type: Text
  index, stop_px_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px_type.dissect(buffer, index, packet, parent)

  -- Scratch Pad: Binary
  index, scratch_pad = cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.dissect(buffer, index, packet, parent)

  -- Leg Cnt: Binary
  index, leg_cnt = cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_cnt.dissect(buffer, index, packet, parent)

  -- Repeating: Leg Position Effect
  for leg_position_effect_index = 1, leg_cnt do
    index, leg_position_effect = cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_position_effect.dissect(buffer, index, packet, parent, leg_position_effect_index)
  end

  return index
end

-- Dissect: New Complex Order V 2 Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_v_2_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.new_complex_order_v_2_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_v_2_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_v_2_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_v_2_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Complex Order Message: A New Complex Order message contains the details required to enter an
-- order on a complex instrument created with previously entered New Complex Instrument message
-- request

cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_message = {}

-- Calculate size of: New Complex Order Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.side.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.price.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_inst.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.ord_type.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.time_in_force.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.capacity.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_inst.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.account.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.prevent_match.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.expire_time.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.target_party_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.attributed_quote.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.auction_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.drill_thru_protection.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.use_drill_thru_override.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_party_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_optional_data.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.client_id_attr.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.frequent_trader_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.session_eligibility.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.max_floor.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.display_range.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.combo_order.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.compression.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_ex_destination.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_leg_short_sell.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_destination.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_routing_inst.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.order_origin.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.order_router_subsidy.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.price_type.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.strategy_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.tied_hedge.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.held.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_initiator.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_on_behalf_of_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_cnt.size

  -- Calculate field size from count
  local leg_position_effect_count = buffer(offset + index - 1, 1):uint()
  index = index + leg_position_effect_count * 1

  return index
end

-- Display: New Complex Order Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Complex Order Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_c1options_binaryorderentry_boe3_v1_1_31.side.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_c1options_binaryorderentry_boe3_v1_1_31.price.dissect(buffer, index, packet, parent)

  -- Exec Inst: Text
  index, exec_inst = cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_inst.dissect(buffer, index, packet, parent)

  -- Ord Type: Alphanumeric
  index, ord_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.ord_type.dissect(buffer, index, packet, parent)

  -- Time In Force: Alphanumeric
  index, time_in_force = cboe_c1options_binaryorderentry_boe3_v1_1_31.time_in_force.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.dissect(buffer, index, packet, parent)

  -- Capacity: Alpha
  index, capacity = cboe_c1options_binaryorderentry_boe3_v1_1_31.capacity.dissect(buffer, index, packet, parent)

  -- Routing Inst: Struct of 3 fields
  index, routing_inst = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_inst.dissect(buffer, index, packet, parent)

  -- Account: Text
  index, account = cboe_c1options_binaryorderentry_boe3_v1_1_31.account.dissect(buffer, index, packet, parent)

  -- Prevent Match: Struct of 3 fields
  index, prevent_match = cboe_c1options_binaryorderentry_boe3_v1_1_31.prevent_match.dissect(buffer, index, packet, parent)

  -- Expire Time: DateTime
  index, expire_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.expire_time.dissect(buffer, index, packet, parent)

  -- Cmta Number: Binary
  index, cmta_number = cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.dissect(buffer, index, packet, parent)

  -- Target Party Id: Alpha
  index, target_party_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.target_party_id.dissect(buffer, index, packet, parent)

  -- Attributed Quote: Alphanumeric
  index, attributed_quote = cboe_c1options_binaryorderentry_boe3_v1_1_31.attributed_quote.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.auction_id.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: Alpha
  index, routing_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Drill Thru Protection: BinaryPrice
  index, drill_thru_protection = cboe_c1options_binaryorderentry_boe3_v1_1_31.drill_thru_protection.dissect(buffer, index, packet, parent)

  -- Use Drill Thru Override: Text
  index, use_drill_thru_override = cboe_c1options_binaryorderentry_boe3_v1_1_31.use_drill_thru_override.dissect(buffer, index, packet, parent)

  -- Custom Group Id: Binary
  index, custom_group_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.dissect(buffer, index, packet, parent)

  -- Equity Party Id: Alpha
  index, equity_party_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_party_id.dissect(buffer, index, packet, parent)

  -- Clearing Optional Data: Text
  index, clearing_optional_data = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_optional_data.dissect(buffer, index, packet, parent)

  -- Client Id Attr: Text
  index, client_id_attr = cboe_c1options_binaryorderentry_boe3_v1_1_31.client_id_attr.dissect(buffer, index, packet, parent)

  -- Frequent Trader Id: Text
  index, frequent_trader_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.frequent_trader_id.dissect(buffer, index, packet, parent)

  -- Session Eligibility: Alpha
  index, session_eligibility = cboe_c1options_binaryorderentry_boe3_v1_1_31.session_eligibility.dissect(buffer, index, packet, parent)

  -- Max Floor: Binary
  index, max_floor = cboe_c1options_binaryorderentry_boe3_v1_1_31.max_floor.dissect(buffer, index, packet, parent)

  -- Display Range: Binary
  index, display_range = cboe_c1options_binaryorderentry_boe3_v1_1_31.display_range.dissect(buffer, index, packet, parent)

  -- Combo Order: Alpha
  index, combo_order = cboe_c1options_binaryorderentry_boe3_v1_1_31.combo_order.dissect(buffer, index, packet, parent)

  -- Compression: Alpha
  index, compression = cboe_c1options_binaryorderentry_boe3_v1_1_31.compression.dissect(buffer, index, packet, parent)

  -- Equity Ex Destination: Alphanumeric
  index, equity_ex_destination = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_ex_destination.dissect(buffer, index, packet, parent)

  -- Equity Leg Short Sell: Alphanumeric
  index, equity_leg_short_sell = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_leg_short_sell.dissect(buffer, index, packet, parent)

  -- Floor Destination: Text
  index, floor_destination = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_destination.dissect(buffer, index, packet, parent)

  -- Floor Routing Inst: Alphanumeric
  index, floor_routing_inst = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_routing_inst.dissect(buffer, index, packet, parent)

  -- Order Origin: Alphanumeric
  index, order_origin = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_origin.dissect(buffer, index, packet, parent)

  -- Order Router Subsidy: Alpha
  index, order_router_subsidy = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_router_subsidy.dissect(buffer, index, packet, parent)

  -- Price Type: Alphanumeric
  index, price_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.price_type.dissect(buffer, index, packet, parent)

  -- Strategy Id: Alphanumeric
  index, strategy_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.strategy_id.dissect(buffer, index, packet, parent)

  -- Tied Hedge: Alpha
  index, tied_hedge = cboe_c1options_binaryorderentry_boe3_v1_1_31.tied_hedge.dissect(buffer, index, packet, parent)

  -- Held: Alpha
  index, held = cboe_c1options_binaryorderentry_boe3_v1_1_31.held.dissect(buffer, index, packet, parent)

  -- Cross Initiator: Alpha
  index, cross_initiator = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_initiator.dissect(buffer, index, packet, parent)

  -- Cross On Behalf Of Id: Alpha
  index, cross_on_behalf_of_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_on_behalf_of_id.dissect(buffer, index, packet, parent)

  -- Scratch Pad: Binary
  index, scratch_pad = cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.dissect(buffer, index, packet, parent)

  -- Leg Cnt: Binary
  index, leg_cnt = cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_cnt.dissect(buffer, index, packet, parent)

  -- Repeating: Leg Position Effect
  for leg_position_effect_index = 1, leg_cnt do
    index, leg_position_effect = cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_position_effect.dissect(buffer, index, packet, parent, leg_position_effect_index)
  end

  return index
end

-- Dissect: New Complex Order Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.new_complex_order_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Complex Instrument Message: A New Complex Instrument message is used to request that the
-- system create a complex strategy.

cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_message = {}

-- Calculate size of: New Complex Instrument Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_cnt.size

  -- Calculate field size from count
  local complex_leg_count = buffer(offset + index - 1, 1):uint()
  index = index + complex_leg_count * 27

  return index
end

-- Display: New Complex Instrument Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Complex Instrument Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Scratch Pad: Binary
  index, scratch_pad = cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.dissect(buffer, index, packet, parent)

  -- Leg Cnt: Binary
  index, leg_cnt = cboe_c1options_binaryorderentry_boe3_v1_1_31.leg_cnt.dissect(buffer, index, packet, parent)

  -- Repeating: Complex Leg
  for complex_leg_index = 1, leg_cnt do
    index, complex_leg = cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_leg.dissect(buffer, index, packet, parent, complex_leg_index)
  end

  return index
end

-- Dissect: New Complex Instrument Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.new_complex_instrument_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Allocation

cboe_c1options_binaryorderentry_boe3_v1_1_31.allocation = {}

-- Size: Allocation
cboe_c1options_binaryorderentry_boe3_v1_1_31.allocation.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.side.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_qty.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.capacity.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.open_close.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.give_up_firm_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.account.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_optional_data.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.frequent_trader_id.size

-- Display: Allocation
cboe_c1options_binaryorderentry_boe3_v1_1_31.allocation.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Allocation
cboe_c1options_binaryorderentry_boe3_v1_1_31.allocation.fields = function(buffer, offset, packet, parent, allocation_index)
  local index = offset

  -- Implicit Allocation Index
  if allocation_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.allocation_index, allocation_index)
    tree.set_generated(iteration)
  end

  -- Side: Alphanumeric
  index, side = cboe_c1options_binaryorderentry_boe3_v1_1_31.side.dissect(buffer, index, packet, parent)

  -- Alloc Qty: Binary
  index, alloc_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_qty.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Capacity: Alpha
  index, capacity = cboe_c1options_binaryorderentry_boe3_v1_1_31.capacity.dissect(buffer, index, packet, parent)

  -- Open Close: Alphanumeric
  index, open_close = cboe_c1options_binaryorderentry_boe3_v1_1_31.open_close.dissect(buffer, index, packet, parent)

  -- Give Up Firm Id: Alpha
  index, give_up_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.give_up_firm_id.dissect(buffer, index, packet, parent)

  -- Account: Text
  index, account = cboe_c1options_binaryorderentry_boe3_v1_1_31.account.dissect(buffer, index, packet, parent)

  -- Cmta Number: Binary
  index, cmta_number = cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.dissect(buffer, index, packet, parent)

  -- Clearing Optional Data: Text
  index, clearing_optional_data = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_optional_data.dissect(buffer, index, packet, parent)

  -- Frequent Trader Id: Text
  index, frequent_trader_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.frequent_trader_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Allocation
cboe_c1options_binaryorderentry_boe3_v1_1_31.allocation.dissect = function(buffer, offset, packet, parent, allocation_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.allocation, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.allocation.fields(buffer, offset, packet, parent, allocation_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.allocation.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.allocation.fields(buffer, offset, packet, parent, allocation_index)
  end
end

-----------------------------------------------------------------------
-- New Order Cross Message: A New Order Cross message contains the details for both the agency
-- (initiating) and contra ide(s) of a cross order

cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_cross_message = {}

-- Calculate size of: New Order Cross Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_cross_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_type.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_prioritization.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.price.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.maturity_date.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.put_or_call.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_inst.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.attributed_quote.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.target_party_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.prevent_match.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.auto_match.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.auto_match_price.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.last_priority.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.client_id_attr.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_price.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_size.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_venue.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_transact_time.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_buy_clearing_firm.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_sell_clearing_firm.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.compression.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.order_router_subsidy.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_cnt.size

  -- Calculate field size from count
  local allocation_count = buffer(offset + index - 1, 1):uint()
  index = index + allocation_count * 77

  return index
end

-- Display: New Order Cross Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_cross_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Cross Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_cross_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cross Id: Text
  index, cross_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_id.dissect(buffer, index, packet, parent)

  -- Cross Type: Alphanumeric
  index, cross_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_type.dissect(buffer, index, packet, parent)

  -- Cross Prioritization: Alphanumeric
  index, cross_prioritization = cboe_c1options_binaryorderentry_boe3_v1_1_31.cross_prioritization.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_c1options_binaryorderentry_boe3_v1_1_31.price.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.dissect(buffer, index, packet, parent)

  -- Maturity Date: Date
  index, maturity_date = cboe_c1options_binaryorderentry_boe3_v1_1_31.maturity_date.dissect(buffer, index, packet, parent)

  -- Strike Price: BinaryPrice
  index, strike_price = cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.dissect(buffer, index, packet, parent)

  -- Put Or Call: Alphanumeric
  index, put_or_call = cboe_c1options_binaryorderentry_boe3_v1_1_31.put_or_call.dissect(buffer, index, packet, parent)

  -- Exec Inst: Text
  index, exec_inst = cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_inst.dissect(buffer, index, packet, parent)

  -- Attributed Quote: Alphanumeric
  index, attributed_quote = cboe_c1options_binaryorderentry_boe3_v1_1_31.attributed_quote.dissect(buffer, index, packet, parent)

  -- Target Party Id: Alpha
  index, target_party_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.target_party_id.dissect(buffer, index, packet, parent)

  -- Prevent Match: Struct of 3 fields
  index, prevent_match = cboe_c1options_binaryorderentry_boe3_v1_1_31.prevent_match.dissect(buffer, index, packet, parent)

  -- Auto Match: Alphanumeric
  index, auto_match = cboe_c1options_binaryorderentry_boe3_v1_1_31.auto_match.dissect(buffer, index, packet, parent)

  -- Auto Match Price: BinaryPrice
  index, auto_match_price = cboe_c1options_binaryorderentry_boe3_v1_1_31.auto_match_price.dissect(buffer, index, packet, parent)

  -- Last Priority: Alphanumeric
  index, last_priority = cboe_c1options_binaryorderentry_boe3_v1_1_31.last_priority.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: Alpha
  index, routing_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Client Id Attr: Text
  index, client_id_attr = cboe_c1options_binaryorderentry_boe3_v1_1_31.client_id_attr.dissect(buffer, index, packet, parent)

  -- Equity Trade Price: BinaryPrice
  index, equity_trade_price = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_price.dissect(buffer, index, packet, parent)

  -- Equity Trade Size: Binary
  index, equity_trade_size = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_size.dissect(buffer, index, packet, parent)

  -- Equity Trade Venue: Text
  index, equity_trade_venue = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_trade_venue.dissect(buffer, index, packet, parent)

  -- Equity Transact Time: DateTime
  index, equity_transact_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_transact_time.dissect(buffer, index, packet, parent)

  -- Equity Buy Clearing Firm: Text
  index, equity_buy_clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_buy_clearing_firm.dissect(buffer, index, packet, parent)

  -- Equity Sell Clearing Firm: Text
  index, equity_sell_clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.equity_sell_clearing_firm.dissect(buffer, index, packet, parent)

  -- Compression: Alpha
  index, compression = cboe_c1options_binaryorderentry_boe3_v1_1_31.compression.dissect(buffer, index, packet, parent)

  -- Order Router Subsidy: Alpha
  index, order_router_subsidy = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_router_subsidy.dissect(buffer, index, packet, parent)

  -- Scratch Pad: Binary
  index, scratch_pad = cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.dissect(buffer, index, packet, parent)

  -- Alloc Cnt: Binary
  index, alloc_cnt = cboe_c1options_binaryorderentry_boe3_v1_1_31.alloc_cnt.dissect(buffer, index, packet, parent)

  -- Repeating: Allocation
  for allocation_index = 1, alloc_cnt do
    index, allocation = cboe_c1options_binaryorderentry_boe3_v1_1_31.allocation.dissect(buffer, index, packet, parent, allocation_index)
  end

  return index
end

-- Dissect: New Order Cross Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_cross_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.new_order_cross_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_cross_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_cross_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_cross_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Order Short Message: Submission of a new simple (single leg) order to Cboe

cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_short_message = {}

-- Size: New Order Short Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_short_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.side.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_inst.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.ord_type.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.time_in_force.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.min_qty.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.max_floor.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.capacity.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_inst.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.account.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.display_indicator.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.prevent_match.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.open_close.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.session_eligibility.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.attributed_quote.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.rout_strategy.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.ex_destination.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.auction_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.frequent_trader_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.size

-- Display: New Order Short Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Short Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_c1options_binaryorderentry_boe3_v1_1_31.side.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_c1options_binaryorderentry_boe3_v1_1_31.price.dissect(buffer, index, packet, parent)

  -- Exec Inst: Text
  index, exec_inst = cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_inst.dissect(buffer, index, packet, parent)

  -- Ord Type: Alphanumeric
  index, ord_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.ord_type.dissect(buffer, index, packet, parent)

  -- Time In Force: Alphanumeric
  index, time_in_force = cboe_c1options_binaryorderentry_boe3_v1_1_31.time_in_force.dissect(buffer, index, packet, parent)

  -- Min Qty: Binary
  index, min_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.min_qty.dissect(buffer, index, packet, parent)

  -- Max Floor: Binary
  index, max_floor = cboe_c1options_binaryorderentry_boe3_v1_1_31.max_floor.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.dissect(buffer, index, packet, parent)

  -- Capacity: Alpha
  index, capacity = cboe_c1options_binaryorderentry_boe3_v1_1_31.capacity.dissect(buffer, index, packet, parent)

  -- Routing Inst: Struct of 3 fields
  index, routing_inst = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_inst.dissect(buffer, index, packet, parent)

  -- Account: Text
  index, account = cboe_c1options_binaryorderentry_boe3_v1_1_31.account.dissect(buffer, index, packet, parent)

  -- Display Indicator: Alphanumeric
  index, display_indicator = cboe_c1options_binaryorderentry_boe3_v1_1_31.display_indicator.dissect(buffer, index, packet, parent)

  -- Prevent Match: Struct of 3 fields
  index, prevent_match = cboe_c1options_binaryorderentry_boe3_v1_1_31.prevent_match.dissect(buffer, index, packet, parent)

  -- Open Close: Alphanumeric
  index, open_close = cboe_c1options_binaryorderentry_boe3_v1_1_31.open_close.dissect(buffer, index, packet, parent)

  -- Cmta Number: Binary
  index, cmta_number = cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.dissect(buffer, index, packet, parent)

  -- Session Eligibility: Alpha
  index, session_eligibility = cboe_c1options_binaryorderentry_boe3_v1_1_31.session_eligibility.dissect(buffer, index, packet, parent)

  -- Attributed Quote: Alphanumeric
  index, attributed_quote = cboe_c1options_binaryorderentry_boe3_v1_1_31.attributed_quote.dissect(buffer, index, packet, parent)

  -- Rout Strategy: Text
  index, rout_strategy = cboe_c1options_binaryorderentry_boe3_v1_1_31.rout_strategy.dissect(buffer, index, packet, parent)

  -- Ex Destination: Text
  index, ex_destination = cboe_c1options_binaryorderentry_boe3_v1_1_31.ex_destination.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.auction_id.dissect(buffer, index, packet, parent)

  -- Custom Group Id: Binary
  index, custom_group_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.dissect(buffer, index, packet, parent)

  -- Frequent Trader Id: Text
  index, frequent_trader_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.frequent_trader_id.dissect(buffer, index, packet, parent)

  -- Scratch Pad: Binary
  index, scratch_pad = cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Short Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.new_order_short_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_short_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Order Message: Submission of a new simple (single leg) order to Cboe

cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_message = {}

-- Size: New Order Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_message.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.side.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_inst.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.ord_type.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.time_in_force.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.min_qty.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.max_floor.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.capacity.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_inst.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.account.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.display_indicator.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.prevent_match.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.expire_time.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.maturity_date.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.put_or_call.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.open_close.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.target_party_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.session_eligibility.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.attributed_quote.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.display_range.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.rout_strategy.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.route_delivery_method.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.ex_destination.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.auction_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_optional_data.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.client_id_attr.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.frequent_trader_id.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.compression.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_destination.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_routing_inst.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_origin.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.order_router_subsidy.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.price_type.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.held.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.size

-- Display: New Order Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_c1options_binaryorderentry_boe3_v1_1_31.side.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_qty.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_account.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_c1options_binaryorderentry_boe3_v1_1_31.price.dissect(buffer, index, packet, parent)

  -- Exec Inst: Text
  index, exec_inst = cboe_c1options_binaryorderentry_boe3_v1_1_31.exec_inst.dissect(buffer, index, packet, parent)

  -- Ord Type: Alphanumeric
  index, ord_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.ord_type.dissect(buffer, index, packet, parent)

  -- Time In Force: Alphanumeric
  index, time_in_force = cboe_c1options_binaryorderentry_boe3_v1_1_31.time_in_force.dissect(buffer, index, packet, parent)

  -- Min Qty: Binary
  index, min_qty = cboe_c1options_binaryorderentry_boe3_v1_1_31.min_qty.dissect(buffer, index, packet, parent)

  -- Max Floor: Binary
  index, max_floor = cboe_c1options_binaryorderentry_boe3_v1_1_31.max_floor.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_c1options_binaryorderentry_boe3_v1_1_31.symbol.dissect(buffer, index, packet, parent)

  -- Capacity: Alpha
  index, capacity = cboe_c1options_binaryorderentry_boe3_v1_1_31.capacity.dissect(buffer, index, packet, parent)

  -- Routing Inst: Struct of 3 fields
  index, routing_inst = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_inst.dissect(buffer, index, packet, parent)

  -- Account: Text
  index, account = cboe_c1options_binaryorderentry_boe3_v1_1_31.account.dissect(buffer, index, packet, parent)

  -- Display Indicator: Alphanumeric
  index, display_indicator = cboe_c1options_binaryorderentry_boe3_v1_1_31.display_indicator.dissect(buffer, index, packet, parent)

  -- Prevent Match: Struct of 3 fields
  index, prevent_match = cboe_c1options_binaryorderentry_boe3_v1_1_31.prevent_match.dissect(buffer, index, packet, parent)

  -- Expire Time: DateTime
  index, expire_time = cboe_c1options_binaryorderentry_boe3_v1_1_31.expire_time.dissect(buffer, index, packet, parent)

  -- Maturity Date: Date
  index, maturity_date = cboe_c1options_binaryorderentry_boe3_v1_1_31.maturity_date.dissect(buffer, index, packet, parent)

  -- Strike Price: BinaryPrice
  index, strike_price = cboe_c1options_binaryorderentry_boe3_v1_1_31.strike_price.dissect(buffer, index, packet, parent)

  -- Put Or Call: Alphanumeric
  index, put_or_call = cboe_c1options_binaryorderentry_boe3_v1_1_31.put_or_call.dissect(buffer, index, packet, parent)

  -- Open Close: Alphanumeric
  index, open_close = cboe_c1options_binaryorderentry_boe3_v1_1_31.open_close.dissect(buffer, index, packet, parent)

  -- Cmta Number: Binary
  index, cmta_number = cboe_c1options_binaryorderentry_boe3_v1_1_31.cmta_number.dissect(buffer, index, packet, parent)

  -- Target Party Id: Alpha
  index, target_party_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.target_party_id.dissect(buffer, index, packet, parent)

  -- Session Eligibility: Alpha
  index, session_eligibility = cboe_c1options_binaryorderentry_boe3_v1_1_31.session_eligibility.dissect(buffer, index, packet, parent)

  -- Attributed Quote: Alphanumeric
  index, attributed_quote = cboe_c1options_binaryorderentry_boe3_v1_1_31.attributed_quote.dissect(buffer, index, packet, parent)

  -- Display Range: Binary
  index, display_range = cboe_c1options_binaryorderentry_boe3_v1_1_31.display_range.dissect(buffer, index, packet, parent)

  -- Stop Px: BinaryPrice
  index, stop_px = cboe_c1options_binaryorderentry_boe3_v1_1_31.stop_px.dissect(buffer, index, packet, parent)

  -- Rout Strategy: Text
  index, rout_strategy = cboe_c1options_binaryorderentry_boe3_v1_1_31.rout_strategy.dissect(buffer, index, packet, parent)

  -- Route Delivery Method: Text
  index, route_delivery_method = cboe_c1options_binaryorderentry_boe3_v1_1_31.route_delivery_method.dissect(buffer, index, packet, parent)

  -- Ex Destination: Text
  index, ex_destination = cboe_c1options_binaryorderentry_boe3_v1_1_31.ex_destination.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.auction_id.dissect(buffer, index, packet, parent)

  -- Routing Firm Id: Alpha
  index, routing_firm_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.routing_firm_id.dissect(buffer, index, packet, parent)

  -- Custom Group Id: Binary
  index, custom_group_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.custom_group_id.dissect(buffer, index, packet, parent)

  -- Clearing Optional Data: Text
  index, clearing_optional_data = cboe_c1options_binaryorderentry_boe3_v1_1_31.clearing_optional_data.dissect(buffer, index, packet, parent)

  -- Client Id Attr: Text
  index, client_id_attr = cboe_c1options_binaryorderentry_boe3_v1_1_31.client_id_attr.dissect(buffer, index, packet, parent)

  -- Frequent Trader Id: Text
  index, frequent_trader_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.frequent_trader_id.dissect(buffer, index, packet, parent)

  -- Compression: Alpha
  index, compression = cboe_c1options_binaryorderentry_boe3_v1_1_31.compression.dissect(buffer, index, packet, parent)

  -- Floor Destination: Text
  index, floor_destination = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_destination.dissect(buffer, index, packet, parent)

  -- Floor Routing Inst: Alphanumeric
  index, floor_routing_inst = cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_routing_inst.dissect(buffer, index, packet, parent)

  -- Order Origin: Alphanumeric
  index, order_origin = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_origin.dissect(buffer, index, packet, parent)

  -- Order Router Subsidy: Alpha
  index, order_router_subsidy = cboe_c1options_binaryorderentry_boe3_v1_1_31.order_router_subsidy.dissect(buffer, index, packet, parent)

  -- Price Type: Alphanumeric
  index, price_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.price_type.dissect(buffer, index, packet, parent)

  -- Held: Alpha
  index, held = cboe_c1options_binaryorderentry_boe3_v1_1_31.held.dissect(buffer, index, packet, parent)

  -- Scratch Pad: Binary
  index, scratch_pad = cboe_c1options_binaryorderentry_boe3_v1_1_31.scratch_pad.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.new_order_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Heartbeat: Boe3 client sends a heartbeat to indicate the connection is alive; carries no
-- payload

cboe_c1options_binaryorderentry_boe3_v1_1_31.client_heartbeat = {}

-- Display: Client Heartbeat
cboe_c1options_binaryorderentry_boe3_v1_1_31.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
cboe_c1options_binaryorderentry_boe3_v1_1_31.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Logout Request: Boe3 client requests session logout; server completes any in-flight messages then
-- closes. Carries no payload

cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_request = {}

-- Display: Logout Request
cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_request.display = function(packet, parent, length)
  return "Logout Request"
end


-- Dissect: Logout Request
cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_request.dissect = function(buffer, offset, packet, parent)
  local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_request.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Login Request Message: A Login Request message must be sent as the first message upon connection

cboe_c1options_binaryorderentry_boe3_v1_1_31.login_request_message = {}

-- Calculate size of: Login Request Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.login_request_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.session_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.session_sub_id.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.password.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.replay_instruction.size

  index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.number_of_units.size

  -- Calculate field size from count
  local unit_sequence_count = buffer(offset + index - 1, 1):uint()
  index = index + unit_sequence_count * 5

  return index
end

-- Display: Login Request Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.login_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.login_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: 4 Byte Ascii String Nullable
  index, session_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.session_id.dissect(buffer, index, packet, parent)

  -- Session Sub Id: 4 Byte Ascii String Nullable
  index, session_sub_id = cboe_c1options_binaryorderentry_boe3_v1_1_31.session_sub_id.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String Nullable
  index, password = cboe_c1options_binaryorderentry_boe3_v1_1_31.password.dissect(buffer, index, packet, parent)

  -- Replay Instruction: 1 Byte Ascii String Enum with 4 values
  index, replay_instruction = cboe_c1options_binaryorderentry_boe3_v1_1_31.replay_instruction.dissect(buffer, index, packet, parent)

  -- Number Of Units: 1 Byte Unsigned Fixed Width Integer
  index, number_of_units = cboe_c1options_binaryorderentry_boe3_v1_1_31.number_of_units.dissect(buffer, index, packet, parent)

  -- Repeating: Unit Sequence
  for unit_sequence_index = 1, number_of_units do
    index, unit_sequence = cboe_c1options_binaryorderentry_boe3_v1_1_31.unit_sequence.dissect(buffer, index, packet, parent, unit_sequence_index)
  end

  return index
end

-- Dissect: Login Request Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.login_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.login_request_message, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.login_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.login_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.login_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Firm Message: Branch

cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_message = {}

-- Dissect: Firm Message
cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_message.dissect = function(buffer, offset, packet, parent, firm_message_type)
  -- Dissect Login Request Message
  if firm_message_type == 1 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.login_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Logout Request
  if firm_message_type == 2 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.logout_request.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Client Heartbeat
  if firm_message_type == 3 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.client_heartbeat.dissect(buffer, offset, packet, parent)
  end
  -- Dissect New Order Message
  if firm_message_type == 0x07D1 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect New Order Short Message
  if firm_message_type == 0x07D2 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect New Order Cross Message
  if firm_message_type == 0x07D3 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_cross_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect New Complex Instrument Message
  if firm_message_type == 0x07D5 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_instrument_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect New Complex Order Message
  if firm_message_type == 0x07D6 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect New Complex Order V 2 Message
  if firm_message_type == 0x07E7 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_v_2_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect New Complex Order Short Message
  if firm_message_type == 0x07D7 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.new_complex_order_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect New Order Cross Multileg Message
  if firm_message_type == 0x07D8 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.new_order_cross_multileg_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Cancel Order Message
  if firm_message_type == 0x07DA then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.cancel_order_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Mass Cancel Order Message
  if firm_message_type == 0x07DF then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.mass_cancel_order_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Modify Order Message
  if firm_message_type == 0x07DB then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.modify_order_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Quote Update Message
  if firm_message_type == 0x07DC then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Quote Update Short Message
  if firm_message_type == 0x07DD then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.quote_update_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Complex Quote Update Message
  if firm_message_type == 0x07E1 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_update_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Complex Quote Update Short Message
  if firm_message_type == 0x07E2 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.complex_quote_update_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Purge Orders V 2 Message
  if firm_message_type == 0x07E5 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.purge_orders_v_2_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Reset Risk Message
  if firm_message_type == 0x07DE then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.reset_risk_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Floor Trade Confirmation Message
  if firm_message_type == 0x07E4 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.floor_trade_confirmation_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Floor Trade Message
  if firm_message_type == 0x07E3 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.add_floor_trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Delete Floor Trade Message
  if firm_message_type == 0x07E6 then
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.delete_floor_trade_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Firm Message Header: Message header of a packet sent by the firm

cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_message_header = {}

-- Size: Firm Message Header
cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_message_header.size =
  cboe_c1options_binaryorderentry_boe3_v1_1_31.start_of_message.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.message_length.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_message_type.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.matching_unit.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.reserved_field.size + 
  cboe_c1options_binaryorderentry_boe3_v1_1_31.sequence_number.size

-- Display: Firm Message Header
cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Firm Message Header
cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Start Of Message: 2 Byte Unsigned Fixed Width Integer
  index, start_of_message = cboe_c1options_binaryorderentry_boe3_v1_1_31.start_of_message.dissect(buffer, index, packet, parent)

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_c1options_binaryorderentry_boe3_v1_1_31.message_length.dissect(buffer, index, packet, parent)

  -- Firm Message Type: 2 Byte Unsigned Fixed Width Integer Enum with 23 values
  index, firm_message_type = cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_message_type.dissect(buffer, index, packet, parent)

  -- Matching Unit: 1 Byte Unsigned Fixed Width Integer
  index, matching_unit = cboe_c1options_binaryorderentry_boe3_v1_1_31.matching_unit.dissect(buffer, index, packet, parent)

  -- Reserved Field: 1 Byte
  if show.padding then
    index, reserved_field = cboe_c1options_binaryorderentry_boe3_v1_1_31.reserved_field.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_c1options_binaryorderentry_boe3_v1_1_31.reserved_field.size
  end

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = cboe_c1options_binaryorderentry_boe3_v1_1_31.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Firm Message Header
cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.fields.firm_message_header, buffer(offset, 0))
    local index = cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Firm Packet: Binary Order Entry Tcp Packet sent by the firm

cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_packet = {}

-- Verify required size of Tcp packet
cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_message_header.size
end

-- Dissect Firm Packet
cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Firm Message Header: Struct of 6 fields
  index, firm_message_header = cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Firm Message Type
  local firm_message_type = buffer(index - 8, 2):le_uint()

  -- Firm Message: Runtime Type with 23 branches
  index = cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_message.dissect(buffer, index, packet, parent, firm_message_type)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.init()
end

-- Connection roles for Cboe C1Options BinaryOrderEntry Boe3 1.1.31: Firm is the initiator, Exchange is the acceptor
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
cboe_c1options_binaryorderentry_boe3_v1_1_31.role = function(packet, buffer)
  if omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.acceptor_port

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
    if buffer ~= nil and not cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_packet.fingerprint(buffer) and cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.prefs.swap_sides then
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
cboe_c1options_binaryorderentry_boe3_v1_1_31.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Cboe C1Options BinaryOrderEntry Boe3 1.1.31
function omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.name

  local role = cboe_c1options_binaryorderentry_boe3_v1_1_31.role(packet, buffer)

  if role == "initiator" then
    local length = buffer:len()
    local index = 0

    -- Dissect each message the segment carries
    while index < length do
      local remaining = length - index

      -- The message length lives in the header: wait for the header before reading it
      if remaining < cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_message_header.size then
        packet.desegment_offset = index
        packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
        return length
      end

      local size = buffer(index + 2, 2):le_uint() + 2
      -- Stop where the size cannot hold what it is read from: no message after it can be found
      if size < 12 then
        parent:add_proto_expert_info(omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.experts.message_length_too_small, "Firm Packet of "..size.." bytes ends inside its Firm Message Header")
        return length
      end

      -- A message split across segments: ask TCP for exactly the bytes still missing
      if remaining < size then
        packet.desegment_offset = index
        packet.desegment_len = size - remaining
        return length
      end

      local protocol = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31, buffer(index, size), omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.description, "("..size.." Bytes)")
      cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_packet.dissect(buffer(index, size):tvb(), packet, protocol)
      tree.set_len(protocol, size)
      index = index + size
    end

    return index
  end

  local length = buffer:len()
  local index = 0

  -- Dissect each message the segment carries
  while index < length do
    local remaining = length - index

    -- The message length lives in the header: wait for the header before reading it
    if remaining < cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_message_header.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index + 2, 2):le_uint() + 2
    -- Stop where the size cannot hold what it is read from: no message after it can be found
    if size < 12 then
      parent:add_proto_expert_info(omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.experts.message_length_too_small, "Exchange Packet of "..size.." bytes ends inside its Exchange Message Header")
      return length
    end

    -- A message split across segments: ask TCP for exactly the bytes still missing
    if remaining < size then
      packet.desegment_offset = index
      packet.desegment_len = size - remaining
      return length
    end

    local protocol = tree.add(parent, omi_cboe_c1options_binaryorderentry_boe3_v1_1_31, buffer(index, size), omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.description, "("..size.." Bytes)")
    cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_packet.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Firm Packet: would its message dispatch accept this frame?
cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_packet.fingerprint = function(buffer)
  if buffer:len() < 6 then
    return false
  end

  local firm_message_type = buffer(4, 2):le_uint()

  -- Login Request Message
  if firm_message_type == 1 then
    return true
  end

  -- Logout Request
  if firm_message_type == 2 then
    return true
  end

  -- Client Heartbeat
  if firm_message_type == 3 then
    return true
  end

  -- New Order Message
  if firm_message_type == 0x07D1 then
    return true
  end

  -- New Order Short Message
  if firm_message_type == 0x07D2 then
    return true
  end

  -- New Order Cross Message
  if firm_message_type == 0x07D3 then
    return true
  end

  -- New Complex Instrument Message
  if firm_message_type == 0x07D5 then
    return true
  end

  -- New Complex Order Message
  if firm_message_type == 0x07D6 then
    return true
  end

  -- New Complex Order V 2 Message
  if firm_message_type == 0x07E7 then
    return true
  end

  -- New Complex Order Short Message
  if firm_message_type == 0x07D7 then
    return true
  end

  -- New Order Cross Multileg Message
  if firm_message_type == 0x07D8 then
    return true
  end

  -- Cancel Order Message
  if firm_message_type == 0x07DA then
    return true
  end

  -- Mass Cancel Order Message
  if firm_message_type == 0x07DF then
    return true
  end

  -- Modify Order Message
  if firm_message_type == 0x07DB then
    return true
  end

  -- Quote Update Message
  if firm_message_type == 0x07DC then
    return true
  end

  -- Quote Update Short Message
  if firm_message_type == 0x07DD then
    return true
  end

  -- Complex Quote Update Message
  if firm_message_type == 0x07E1 then
    return true
  end

  -- Complex Quote Update Short Message
  if firm_message_type == 0x07E2 then
    return true
  end

  -- Purge Orders V 2 Message
  if firm_message_type == 0x07E5 then
    return true
  end

  -- Reset Risk Message
  if firm_message_type == 0x07DE then
    return true
  end

  -- Floor Trade Confirmation Message
  if firm_message_type == 0x07E4 then
    return true
  end

  -- Add Floor Trade Message
  if firm_message_type == 0x07E3 then
    return true
  end

  -- Delete Floor Trade Message
  if firm_message_type == 0x07E6 then
    return true
  end

  return false
end

-- Fingerprint of Exchange Packet: would its message dispatch accept this frame?
cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_packet.fingerprint = function(buffer)
  if buffer:len() < 6 then
    return false
  end

  local exchange_message_type = buffer(4, 2):le_uint()

  -- Login Response Message
  if exchange_message_type == 501 then
    return true
  end

  -- Replay Complete
  if exchange_message_type == 502 then
    return true
  end

  -- Logout Response Message
  if exchange_message_type == 503 then
    return true
  end

  -- Server Heartbeat
  if exchange_message_type == 504 then
    return true
  end

  -- Order Acknowledgement Message
  if exchange_message_type == 0x09C5 then
    return true
  end

  -- Cross Order Acknowledgment Message
  if exchange_message_type == 0x09C6 then
    return true
  end

  -- Quote Update Acknowledgement Message
  if exchange_message_type == 0x09D5 then
    return true
  end

  -- Order Rejected Message
  if exchange_message_type == 0x09C7 then
    return true
  end

  -- Cross Order Rejected Message
  if exchange_message_type == 0x09C8 then
    return true
  end

  -- Quote Update Rejected Message
  if exchange_message_type == 0x09D6 then
    return true
  end

  -- Order Modified Message
  if exchange_message_type == 0x09CB then
    return true
  end

  -- Order Restated Message
  if exchange_message_type == 0x09CD then
    return true
  end

  -- Quote Restated Message
  if exchange_message_type == 0x09D9 then
    return true
  end

  -- Modify Rejected Message
  if exchange_message_type == 0x09CC then
    return true
  end

  -- Order Cancelled Message
  if exchange_message_type == 0x09D0 then
    return true
  end

  -- Quote Cancelled Message
  if exchange_message_type == 0x09D7 then
    return true
  end

  -- Cross Order Cancelled Message
  if exchange_message_type == 0x09D1 then
    return true
  end

  -- Cancel Rejected Message
  if exchange_message_type == 0x09D2 then
    return true
  end

  -- Order Execution Message
  if exchange_message_type == 0x09D3 then
    return true
  end

  -- Quote Execution Message
  if exchange_message_type == 0x09D8 then
    return true
  end

  -- Complex Quote Execution Message
  if exchange_message_type == 0x09E1 then
    return true
  end

  -- Trade Cancel Correct Message
  if exchange_message_type == 0x09D4 then
    return true
  end

  -- Purge Rejected Message
  if exchange_message_type == 0x09DE then
    return true
  end

  -- Reset Risk Acknowledgement Message
  if exchange_message_type == 0x09DA then
    return true
  end

  -- Mass Cancel Acknowledgment Message
  if exchange_message_type == 0x09DB then
    return true
  end

  -- Mass Cancel Rejected Message
  if exchange_message_type == 0x09DC then
    return true
  end

  -- Purge Acknowledgement Message
  if exchange_message_type == 0x09DD then
    return true
  end

  -- Purge Notification Message
  if exchange_message_type == 0x09DF then
    return true
  end

  -- New Complex Instrument Accepted Message
  if exchange_message_type == 0x09C9 then
    return true
  end

  -- New Complex Instrument Rejected Message
  if exchange_message_type == 0x09CA then
    return true
  end

  -- Carried Restatement Message
  if exchange_message_type == 0x09CE then
    return true
  end

  -- Done For Day Message
  if exchange_message_type == 0x09CF then
    return true
  end

  -- Floor Trade Notification Message
  if exchange_message_type == 0x09E2 then
    return true
  end

  -- Floor Trade Confirmation Rejected Message
  if exchange_message_type == 0x09E4 then
    return true
  end

  -- Add Floor Trade Rejected Message
  if exchange_message_type == 0x09E3 then
    return true
  end

  -- Delete Floor Trade Rejected Message
  if exchange_message_type == 0x09E5 then
    return true
  end

  -- Floor Order Represented Message
  if exchange_message_type == 0x09E7 then
    return true
  end

  -- Delete Floor Trade Acknowledgement Message
  if exchange_message_type == 0x09E6 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe C1Options BinaryOrderEntry Boe3 1.1.31 (Tcp)
local function omi_cboe_c1options_binaryorderentry_boe3_v1_1_31_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp firm packet message dispatch
  if not cboe_c1options_binaryorderentry_boe3_v1_1_31.firm_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31
  omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Cboe C1Options BinaryOrderEntry Boe3 1.1.31 (Tcp)
local function omi_cboe_c1options_binaryorderentry_boe3_v1_1_31_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp exchange packet message dispatch
  if not cboe_c1options_binaryorderentry_boe3_v1_1_31.exchange_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31
  omi_cboe_c1options_binaryorderentry_boe3_v1_1_31.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Cboe C1Options BinaryOrderEntry Boe3 1.1.31 (Tcp): apply the heuristic of the sender's connection role
local function omi_cboe_c1options_binaryorderentry_boe3_v1_1_31_tcp_heuristic(buffer, packet, parent)
  local role = cboe_c1options_binaryorderentry_boe3_v1_1_31.role(packet)
  local initiator = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31_tcp_initiator_heuristic
  local acceptor = omi_cboe_c1options_binaryorderentry_boe3_v1_1_31_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  cboe_c1options_binaryorderentry_boe3_v1_1_31.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  cboe_c1options_binaryorderentry_boe3_v1_1_31.swap(packet)

  return false
end

-- Register Heuristics for Cboe C1Options BinaryOrderEntry Boe3 1.1.31
omi_cboe_c1options_binaryorderentry_boe3_v1_1_31:register_heuristic("tcp", omi_cboe_c1options_binaryorderentry_boe3_v1_1_31_tcp_heuristic)

-- Register Cboe C1Options BinaryOrderEntry Boe3 1.1.31 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_cboe_c1options_binaryorderentry_boe3_v1_1_31)
