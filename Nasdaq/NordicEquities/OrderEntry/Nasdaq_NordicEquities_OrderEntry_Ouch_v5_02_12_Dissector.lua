-----------------------------------------------------------------------
-- Nasdaq NordicEquities OrderEntry Ouch v5.02.12 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 5.02.12
--   Publication: Friday, October 9, 2026
--   Model: Nasdaq.NordicEquities.OrderEntry.Ouch.v5.02.12
--   Specification: OUCH5-for-Nasdaq-Nordic-5.02.12.pdf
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

-- Nasdaq NordicEquities OrderEntry Ouch 5.02.12 Protocol
local omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12 = Proto("Omi.Nasdaq.NordicEquities.OrderEntry.Ouch.v5.02.12", "Nasdaq NordicEquities OrderEntry Ouch 5.02.12")

-- Protocol table
local nasdaq_nordicequities_orderentry_ouch_v5_02_12 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq NordicEquities OrderEntry Ouch 5.02.12 Fields
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.accepted_session = ProtoField.new("Accepted Session", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.add_or_remove = ProtoField.new("Add Or Remove", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.addorremove", ftypes.STRING, nil, nil, nil, "Whether the instruction is added or removed")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.algo_indicator = ProtoField.new("Algo Indicator", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.algoindicator", ftypes.STRING, nil, nil, nil, "Whether the order resulted from algorithmic trading")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.appendage_length = ProtoField.new("Appendage Length", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.appendagelength", ftypes.UINT16, nil, nil, nil, "Remaining length of the TagValue element")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.broken_trade_reason = ProtoField.new("Broken Trade Reason", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.brokentradereason", ftypes.STRING, nil, nil, nil, "The reason the trade was broken")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.buy_sell_indicator = ProtoField.new("Buy Sell Indicator", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.buysellindicator", ftypes.STRING, nil, nil, nil, "The type of order being entered")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.cancel_pending_reason = ProtoField.new("Cancel Pending Reason", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.cancelpendingreason", ftypes.STRING, nil, nil, nil, "Reason the order was pended")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.cancel_reason = ProtoField.new("Cancel Reason", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.cancelreason", ftypes.STRING, nil, nil, nil, "Reason the order was reduced or cancelled")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.cancel_rejected_reason = ProtoField.new("Cancel Rejected Reason", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.cancelrejectedreason", ftypes.UINT16, nil, nil, nil, "The reason the cancel was rejected")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.capacity = ProtoField.new("Capacity", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.capacity", ftypes.STRING, nil, nil, nil, "Trading capacity of the order")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.clearing_account = ProtoField.new("Clearing Account", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.clearingaccount", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.clearing_account_type = ProtoField.new("Clearing Account Type", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.clearingaccounttype", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.clearing_account_type_value = ProtoField.new("Clearing Account Type Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.clearingaccounttypevalue", ftypes.STRING, nil, nil, nil, "Account type used for the order when submitted to clearing")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.clearing_account_value = ProtoField.new("Clearing Account Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.clearingaccountvalue", ftypes.STRING, nil, nil, nil, "Supplemental accounting information forwarded to the Ccp")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.clearing_firm = ProtoField.new("Clearing Firm", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.clearingfirm", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.clearing_firm_value = ProtoField.new("Clearing Firm Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.clearingfirmvalue", ftypes.STRING, nil, nil, nil, "User supplied clearing firm, pass through field")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.client_identification = ProtoField.new("Client Identification", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.clientidentification", ftypes.UINT8, {[0]="None", [1]="Lei Firm", [3]="Natural Person"}, base.DEC, 0x03)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.client_identifier = ProtoField.new("Client Identifier", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.clientidentifier", ftypes.UINT32, nil, nil, nil, "Short code representing the client behind the order")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.client_packet_type = ProtoField.new("Packet Type", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the client")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.client_reference = ProtoField.new("Client Reference", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.clientreference", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.client_reference_value = ProtoField.new("Client Reference Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.clientreferencevalue", ftypes.STRING, nil, nil, nil, "User supplied client reference, returned unchanged")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.conditional_type = ProtoField.new("Conditional Type", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.conditionaltype", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.conditional_type_value = ProtoField.new("Conditional Type Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.conditionaltypevalue", ftypes.STRING, nil, nil, nil, "PureStream order type")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.contra_firm = ProtoField.new("Contra Firm", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.contrafirm", ftypes.STRING, nil, nil, nil, "The Mpid of the counterparty")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.cross_type = ProtoField.new("Cross Type", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.crosstype", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.cross_type_value = ProtoField.new("Cross Type Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.crosstypevalue", ftypes.STRING, nil, nil, nil, "The cross the order is intended for")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.cum_rate = ProtoField.new("Cum Rate", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.cumrate", ftypes.UINT16, nil, nil, nil, "Current cumulative streaming Ltr the order is achieving")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.cumulative_quantity = ProtoField.new("Cumulative Quantity", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.cumulativequantity", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.cumulative_quantity_value = ProtoField.new("Cumulative Quantity Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.cumulativequantityvalue", ftypes.UINT32, nil, nil, nil, "Previously executed quantity of the good till cancel order")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.customer_order_capacity = ProtoField.new("Customer Order Capacity", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.customerordercapacity", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.customer_order_capacity_value = ProtoField.new("Customer Order Capacity Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.customerordercapacityvalue", ftypes.STRING, nil, nil, nil, "Whether the order originates from a retail customer")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.dea_indicator = ProtoField.new("Dea Indicator", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.deaindicator", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.dea_indicator_value = ProtoField.new("Dea Indicator Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.deaindicatorvalue", ftypes.STRING, nil, nil, nil, "Origin of the order for direct electronic access reporting")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.debug_text = ProtoField.new("Debug Text", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.debugtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.decrement_quantity = ProtoField.new("Decrement Quantity", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.decrementquantity", ftypes.UINT32, nil, nil, nil, "Quantity just decremented from the order")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.display = ProtoField.new("Display", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.display", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.display_price = ProtoField.new("Display Price", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.displayprice", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.display_price_value = ProtoField.new("Display Price Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.displaypricevalue", ftypes.DOUBLE, nil, nil, nil, "Price of restated child order")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.display_quantity = ProtoField.new("Display Quantity", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.displayquantity", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.display_quantity_value = ProtoField.new("Display Quantity Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.displayquantityvalue", ftypes.UINT32, nil, nil, nil, "Quantity of restated child order")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.display_value = ProtoField.new("Display Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.displayvalue", ftypes.STRING, nil, nil, nil, "How the order is displayed")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.event_code = ProtoField.new("Event Code", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.eventcode", ftypes.STRING, nil, nil, nil, "System event code")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.executed_quantity = ProtoField.new("Executed Quantity", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.executedquantity", ftypes.UINT32, nil, nil, nil, "Incremental quantity executed")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.execution_decision_within_firm = ProtoField.new("Execution Decision Within Firm", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.executiondecisionwithinfirm", ftypes.UINT8, {[0]="None", [2]="Algo", [3]="Natural Person"}, base.DEC, 0x30)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.execution_price = ProtoField.new("Execution Price", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.executionprice", ftypes.DOUBLE, nil, nil, nil, "The price at which the shares executed")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.execution_within_firm = ProtoField.new("Execution Within Firm", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.executionwithinfirm", ftypes.UINT32, nil, nil, nil, "Short code for the execution decision maker")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.expire_time = ProtoField.new("Expire Time", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.expiretime", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.expire_time_value = ProtoField.new("Expire Time Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.expiretimevalue", ftypes.UINT16, nil, nil, nil, "Seconds the order should live before being cancelled")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.firm = ProtoField.new("Firm", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.firm", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.firm_up_id = ProtoField.new("Firm Up Id", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.firmupid", ftypes.STRING, nil, nil, nil, "Firm-Up ID")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.firm_up_id_value = ProtoField.new("Firm Up Id Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.firmupidvalue", ftypes.UINT32, nil, nil, nil, "UserRefNum of the Ioi that received a firm up request")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.firm_value = ProtoField.new("Firm Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.firmvalue", ftypes.STRING, nil, nil, nil, "The accepted firm for the order")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.instruction = ProtoField.new("Instruction", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.instruction", ftypes.STRING, nil, nil, nil, "Notification reason")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.instruction_status = ProtoField.new("Instruction Status", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.instructionstatus", ftypes.STRING, nil, nil, nil, "Whether the instruction was accepted or rejected")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.investment_decision_within_firm = ProtoField.new("Investment Decision Within Firm", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.investmentdecisionwithinfirm", ftypes.UINT8, {[0]="None", [2]="Algo", [3]="Natural Person"}, base.DEC, 0x0C)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.investment_decision_within_firm_short_code = ProtoField.new("Investment Decision Within Firm Short Code", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.investmentdecisionwithinfirmshortcode", ftypes.UINT32, nil, nil, nil, "Short code for the investment decision maker")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.last_market = ProtoField.new("Last Market", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.lastmarket", ftypes.UINT8, nil, nil, nil, "The execution venue")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.length = ProtoField.new("Length", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.length", ftypes.UINT8, nil, nil, nil, "Remaining length of this tag value element, the tag plus its value")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.liquidity_attributes = ProtoField.new("Liquidity Attributes", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.liquidityattributes", ftypes.STRING, nil, nil, nil, "Packed qualifier bits")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.liquidity_flag = ProtoField.new("Liquidity Flag", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.liquidityflag", ftypes.STRING, nil, nil, nil, "The type of trade")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.liquidity_indicator = ProtoField.new("Liquidity Indicator", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.liquidityindicator", ftypes.UINT8, {[0]="Added Liquidity", [1]="Removed Liquidity", [2]="Auction Liquidity", [3]="Reserved"}, base.DEC, 0x18)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.liquidity_internalized = ProtoField.new("Liquidity Internalized", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.liquidityinternalized", ftypes.UINT8, {[0]="Not Internalized", [1]="Internalized"}, base.DEC, 0x20)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.liquidity_provision_indicator = ProtoField.new("Liquidity Provision Indicator", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.liquidityprovisionindicator", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.liquidity_provision_indicator_value = ProtoField.new("Liquidity Provision Indicator Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.liquidityprovisionindicatorvalue", ftypes.STRING, nil, nil, nil, "Whether the order relates to liquidity provision activity")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.liquidity_self_trade = ProtoField.new("Liquidity Self Trade", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.liquidityselftrade", ftypes.UINT8, {[0]="Non Self Trade", [1]="Self Trade"}, base.DEC, 0x80)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.liquidity_top_of_book = ProtoField.new("Liquidity Top Of Book", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.liquiditytopofbook", ftypes.UINT8, {[0]="Not Top Of Book", [1]="Top Of Book"}, base.DEC, 0x40)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.match_number = ProtoField.new("Match Number", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.matchnumber", ftypes.UINT32, nil, nil, nil, "Day unique match number")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.max_floor = ProtoField.new("Max Floor", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.maxfloor", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.max_floor_value = ProtoField.new("Max Floor Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.maxfloorvalue", ftypes.UINT32, nil, nil, nil, "Displayed quantity for an iceberg order")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.max_rate = ProtoField.new("Max Rate", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.maxrate", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.max_rate_value = ProtoField.new("Max Rate Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.maxratevalue", ftypes.UINT16, nil, nil, nil, "PureStream maximum rate in the 1-500% range")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.min_rate = ProtoField.new("Min Rate", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.minrate", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.min_rate_value = ProtoField.new("Min Rate Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.minratevalue", ftypes.UINT16, nil, nil, nil, "PureStream minimum rate in the 1-500% range")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.minimum_quantity = ProtoField.new("Minimum Quantity", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.minimumquantity", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.minimum_quantity_value = ProtoField.new("Minimum Quantity Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.minimumquantityvalue", ftypes.UINT32, nil, nil, nil, "Minimum quantity that could be traded")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.mmo_refresh_reason = ProtoField.new("Mmo Refresh Reason", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.mmorefreshreason", ftypes.STRING, nil, nil, nil, "Protection that was triggered")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.new_user_ref_num = ProtoField.new("New User Ref Num", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.newuserrefnum", ftypes.UINT32, nil, nil, nil, "New sequence number for the replacement")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.next_user_ref_num = ProtoField.new("Next User Ref Num", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.nextuserrefnum", ftypes.UINT32, nil, nil, nil, "The next available UserRefNum")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.order_book = ProtoField.new("Order Book", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.orderbook", ftypes.UINT32, nil, nil, nil, "Order book id")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.order_condition = ProtoField.new("Order Condition", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.ordercondition", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.order_condition_value = ProtoField.new("Order Condition Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.orderconditionvalue", ftypes.STRING, nil, nil, nil, "Condition changing the behaviour of the order")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.order_reference = ProtoField.new("Order Reference", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.orderreference", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.order_reference_number = ProtoField.new("Order Reference Number", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.orderreferencenumber", ftypes.UINT64, nil, nil, nil, "Day unique order reference number")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.order_reference_value = ProtoField.new("Order Reference Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.orderreferencevalue", ftypes.STRING, nil, nil, nil, "User supplied order reference, returned unchanged")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.orig_user_ref_num = ProtoField.new("Orig User Ref Num", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.origuserrefnum", ftypes.UINT32, nil, nil, nil, "Sequence number of the order being replaced")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.original_order_entry_date = ProtoField.new("Original Order Entry Date", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.originalorderentrydate", ftypes.UINT32)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.original_order_entry_date_value = ProtoField.new("Original Order Entry Date Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.originalorderentrydatevalue", ftypes.UINT32, nil, nil, nil, "Original order entry date for a good till cancel order")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.original_order_reference_number = ProtoField.new("Original Order Reference Number", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.originalorderreferencenumber", ftypes.UINT64)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.original_order_reference_number_value = ProtoField.new("Original Order Reference Number Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.originalorderreferencenumbervalue", ftypes.UINT64, nil, nil, nil, "Original order reference number for a good till cancel order")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.packet_length = ProtoField.new("Packet Length", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.packetlength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.party_role_qualifier = ProtoField.new("Party Role Qualifier", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.partyrolequalifier", ftypes.STRING, nil, nil, nil, "Packed qualifier bits")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.password = ProtoField.new("Password", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.peg_difference = ProtoField.new("Peg Difference", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.pegdifference", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.peg_difference_value = ProtoField.new("Peg Difference Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.pegdifferencevalue", ftypes.INT32, nil, nil, nil, "Ticks to offset the price from the peg target")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.peg_type = ProtoField.new("Peg Type", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.pegtype", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.peg_type_value = ProtoField.new("Peg Type Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.pegtypevalue", ftypes.STRING, nil, nil, nil, "The peg target, valid for any peggable order")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.pending_order_reason = ProtoField.new("Pending Order Reason", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.pendingorderreason", ftypes.STRING, nil, nil, nil, "Reason the order is pending")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.price = ProtoField.new("Price", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.price", ftypes.DOUBLE, nil, nil, nil, "The limit price of the order")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.quantity = ProtoField.new("Quantity", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.quantity", ftypes.UINT32, nil, nil, nil, "Total quantity entered")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.random_reserve = ProtoField.new("Random Reserve", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.randomreserve", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.random_reserve_value = ProtoField.new("Random Reserve Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.randomreservevalue", ftypes.UINT32, nil, nil, nil, "Range the display size is randomized by on refresh")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.reason = ProtoField.new("Reason", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.reason", ftypes.UINT16, nil, nil, nil, "The reason the Gtc order was cancelled")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.rejected_order_reason = ProtoField.new("Rejected Order Reason", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.rejectedorderreason", ftypes.UINT16, nil, nil, nil, "The reason the order was rejected")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.replace_pending_reason = ProtoField.new("Replace Pending Reason", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.replacependingreason", ftypes.STRING, nil, nil, nil, "Reason the order was pended")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.requested_session = ProtoField.new("Requested Session", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.reserved_13 = ProtoField.new("Reserved 13", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.reserved13", ftypes.UINT8, nil, base.DEC, 0x07)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.reserved_78 = ProtoField.new("Reserved 78", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.reserved78", ftypes.UINT8, nil, base.DEC, 0xC0)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.restate_reason = ProtoField.new("Restate Reason", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.restatereason", ftypes.STRING, nil, nil, nil, "The reason for this order being restated")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.secondary_order_reference_number = ProtoField.new("Secondary Order Reference Number", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.secondaryorderreferencenumber", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.secondary_order_reference_number_value = ProtoField.new("Secondary Order Reference Number Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.secondaryorderreferencenumbervalue", ftypes.UINT64, nil, nil, nil, "Alternative order reference used on the market data feeds")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying sequenced message type")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.server_packet_type = ProtoField.new("Packet Type", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the server")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.status = ProtoField.new("Status", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.status", ftypes.STRING, nil, nil, nil, "Whether the stream is on or off")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.stp_action = ProtoField.new("Stp Action", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.stpaction", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.stp_action_value = ProtoField.new("Stp Action Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.stpactionvalue", ftypes.STRING, nil, nil, nil, "Action taken when self trade prevention triggers")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.stp_level = ProtoField.new("Stp Level", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.stplevel", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.stp_level_value = ProtoField.new("Stp Level Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.stplevelvalue", ftypes.STRING, nil, nil, nil, "Scope of self trade prevention for the order")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.stp_trader_group = ProtoField.new("Stp Trader Group", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.stptradergroup", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.stp_trader_group_value = ProtoField.new("Stp Trader Group Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.stptradergroupvalue", ftypes.STRING, nil, nil, nil, "Client defined trader group for self trade prevention")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.tag = ProtoField.new("Tag", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.tag", ftypes.UINT8, nil, nil, nil, "Identifies the appendage carried by this element")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.tagvalue = ProtoField.new("TagValue", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.tagvalue", ftypes.STRING, nil, nil, nil, "Additional appendage tag value")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.target_strategy = ProtoField.new("Target Strategy", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.targetstrategy", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.target_strategy_value = ProtoField.new("Target Strategy Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.targetstrategyvalue", ftypes.STRING, nil, nil, nil, "The target strategy of the PureStream order")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.time_in_force = ProtoField.new("Time In Force", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.timeinforce", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.time_in_force_value = ProtoField.new("Time In Force Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.timeinforcevalue", ftypes.STRING, nil, nil, nil, "How long the order remains live")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.timestamp", ftypes.UINT64, nil, nil, nil, "Nanoseconds past midnight")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.trading_at_closing_price = ProtoField.new("Trading At Closing Price", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.tradingatclosingprice", ftypes.STRING)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.trading_at_closing_price_value = ProtoField.new("Trading At Closing Price Value", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.tradingatclosingpricevalue", ftypes.STRING, nil, nil, nil, "Whether the order participates in trading at closing price")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.trading_mode = ProtoField.new("Trading Mode", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.tradingmode", ftypes.STRING, nil, nil, nil, "Market model typology level 2")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.transaction_category = ProtoField.new("Transaction Category", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.transactioncategory", ftypes.STRING, nil, nil, nil, "Market model typology level 3.1")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.transaction_type_algo_indicator = ProtoField.new("Transaction Type Algo Indicator", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.transactiontypealgoindicator", ftypes.STRING, nil, nil, nil, "Market model typology level 3.9")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.transaction_type_benchmark_or_reference_price_indicator = ProtoField.new("Transaction Type Benchmark Or Reference Price Indicator", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.transactiontypebenchmarkorreferencepriceindicator", ftypes.STRING, nil, nil, nil, "Market model typology level 3.5")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying unsequenced message type")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.user = ProtoField.new("User", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.user", ftypes.STRING, nil, nil, nil, "Name of responsible trader")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.user_ref_num = ProtoField.new("User Ref Num", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.userrefnum", ftypes.UINT32, nil, nil, nil, "Sequence number, unique and strictly increasing for the day")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.username = ProtoField.new("Username", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.username", ftypes.STRING, nil, nil, nil, "Session username")

-- Nasdaq NordicEquities OrderEntry Ouch 5.02.12 Framing
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.client_packet = ProtoField.new("Packet", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.clientpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the client")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.client_packet_header = ProtoField.new("Packet Header", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.clientpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the client")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.client_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.clientsoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the client")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.server_packet = ProtoField.new("Packet", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.serverpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the server")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.server_packet_header = ProtoField.new("Packet Header", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.serverpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the server")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.server_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.serversoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the server")

-- Nasdaq NordicEquities OrderEntry 5.02.12 Application Messages
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.account_query_message = ProtoField.new("Account Query Message", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.accountquerymessage", ftypes.BYTES, nil, nil, nil, "Requests the next available UserRefNum when recovering state")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.account_query_response_message = ProtoField.new("Account Query Response Message", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.accountqueryresponsemessage", ftypes.STRING, nil, nil, nil, "Indicates the next available UserRefNum")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.broken_trade_message = ProtoField.new("Broken Trade Message", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.brokentrademessage", ftypes.STRING, nil, nil, nil, "An execution has been broken and cannot be reinstated")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.cancel_order_message = ProtoField.new("Cancel Order Message", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.cancelordermessage", ftypes.STRING, nil, nil, nil, "Requests that an order be cancelled or reduced")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.cancel_pending_message = ProtoField.new("Cancel Pending Message", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.cancelpendingmessage", ftypes.STRING, nil, nil, nil, "A cancel request cannot be applied immediately")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.cancel_rejected_message = ProtoField.new("Cancel Rejected Message", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.cancelrejectedmessage", ftypes.STRING, nil, nil, nil, "A cancel request has been rejected")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.cancelled_order_message = ProtoField.new("Cancelled Order Message", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.cancelledordermessage", ftypes.STRING, nil, nil, nil, "An order has been reduced or cancelled")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.enter_order_message = ProtoField.new("Enter Order Message", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.enterordermessage", ftypes.STRING, nil, nil, nil, "Enters a new order into Nasdaq Nordic")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.executed_order_message = ProtoField.new("Executed Order Message", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.executedordermessage", ftypes.STRING, nil, nil, nil, "An order has been executed in whole or in part")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.gtc_cancelled_message = ProtoField.new("Gtc Cancelled Message", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.gtccancelledmessage", ftypes.STRING, nil, nil, nil, "A Gtc order could not be restated in the morning")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.mmi_notification_request_message = ProtoField.new("Mmi Notification Request Message", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.mminotificationrequestmessage", ftypes.STRING, nil, nil, nil, "Requests a market making instruction notification")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.mmo_refresh_request_message = ProtoField.new("Mmo Refresh Request Message", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.mmorefreshrequestmessage", ftypes.STRING, nil, nil, nil, "Requests a market maker order refresh")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.order_accepted_message = ProtoField.new("Order Accepted Message", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.orderacceptedmessage", ftypes.STRING, nil, nil, nil, "Acknowledges receipt and acceptance of a valid Enter Order")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.order_replaced_message = ProtoField.new("Order Replaced Message", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.orderreplacedmessage", ftypes.STRING, nil, nil, nil, "Confirms that an order has been replaced")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.order_restated_message = ProtoField.new("Order Restated Message", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.orderrestatedmessage", ftypes.STRING, nil, nil, nil, "An order has been restated by the system")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.pending_order_message = ProtoField.new("Pending Order Message", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.pendingordermessage", ftypes.STRING, nil, nil, nil, "An order is pending while the system processes it")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.rejected_order_message = ProtoField.new("Rejected Order Message", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.rejectedordermessage", ftypes.STRING, nil, nil, nil, "An order has been rejected")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.replace_order_message = ProtoField.new("Replace Order Message", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.replaceordermessage", ftypes.STRING, nil, nil, nil, "Alters attributes of a live order in a single message")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.replace_pending_message = ProtoField.new("Replace Pending Message", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.replacependingmessage", ftypes.STRING, nil, nil, nil, "A replace request cannot be applied immediately")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.response_to_mmi_notification_message = ProtoField.new("Response To Mmi Notification Message", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.responsetomminotificationmessage", ftypes.STRING, nil, nil, nil, "Response to a market making instruction notification")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.stream_status_message = ProtoField.new("Stream Status Message", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.streamstatusmessage", ftypes.STRING, nil, nil, nil, "Sent whenever an indication of interest changes its streaming")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.systemeventmessage", ftypes.STRING, nil, nil, nil, "Signals an event affecting the entire Nasdaq Nordic system")

-- Nasdaq NordicEquities OrderEntry 5.02.12 Session Messages
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.clientheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.debug_packet = ProtoField.new("Debug Packet", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.endofsession", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server signals end of session; client may now disconnect. Carries no payload")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends a Login Accepted Packet in response to receiving a valid Login Request from the client")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends this packet in response to an invalid Login Request Packet from the client")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.login_request_packet = ProtoField.new("Login Request Packet", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.logout_request = ProtoField.new("Logout Request", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.logoutrequest", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.serverheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server")

-- Nasdaq NordicEquities OrderEntry Ouch 5.02.12 Generated Fields
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.sequenced_data_packet_sequence_number = ProtoField.new("Sequenced Data Packet Sequence Number", "nasdaq.nordicequities.orderentry.ouch.v5.02.12.sequenceddatapacketsequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.experts.not_a_number = ProtoExpert.new("nasdaq.nordicequities.orderentry.ouch.v5.02.12.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.experts.undecoded = ProtoExpert.new("nasdaq.nordicequities.orderentry.ouch.v5.02.12.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.experts.trailing_bytes = ProtoExpert.new("nasdaq.nordicequities.orderentry.ouch.v5.02.12.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.experts.packet_length_too_small = ProtoExpert.new("nasdaq.nordicequities.orderentry.ouch.v5.02.12.packetlengthtoosmall", "Packet Length too small to reach the end of its Client Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Nasdaq NordicEquities OrderEntry Ouch 5.02.12 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp_format = 3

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

-- Nasdaq NordicEquities OrderEntry Ouch 5.02.12 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.session_messages = true
show.sequences = true

-- Register Nasdaq NordicEquities OrderEntry Ouch 5.02.12 Show Options
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.prefs.show_headers then
    show.headers = omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.prefs.show_headers
  end
  if show.session_messages ~= omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.prefs.show_session_messages then
    show.session_messages = omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.prefs.show_session_messages
  end
  if show.structs ~= omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.prefs.show_structs then
    show.structs = omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.prefs.show_structs
  end
  if show.sequences ~= omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.prefs.show_sequences then
    show.sequences = omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.prefs.show_sequences
  end
  if nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp_format ~= omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.prefs.timestamp_format then
    nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp_format = omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.prefs.timestamp_format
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
nasdaq_nordicequities_orderentry_ouch_v5_02_12.conversation = {}
nasdaq_nordicequities_orderentry_ouch_v5_02_12.conversation.flows = {}

-- Revisit replay cursor for stream sequences: which frame is being
-- re-dissected and which memoized occurrence within it is next
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stream_frame = nil
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stream_occurrence = 0

-- Conversation key for the current packet (src/dst tuple)
nasdaq_nordicequities_orderentry_ouch_v5_02_12.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nasdaq_nordicequities_orderentry_ouch_v5_02_12.conversation.data = function(packet)
  local key = nasdaq_nordicequities_orderentry_ouch_v5_02_12.conversation.key(packet)
  local data = nasdaq_nordicequities_orderentry_ouch_v5_02_12.conversation.flows[key]
  if data == nil then
    data = { accepted_sequence_number = { last = nil, frames = {} }, sequence = { next = nil, frames = {} } }
    nasdaq_nordicequities_orderentry_ouch_v5_02_12.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nasdaq_nordicequities_orderentry_ouch_v5_02_12.conversation.current = nil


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
-- Nasdaq NordicEquities OrderEntry Ouch 5.02.12 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

nasdaq_nordicequities_orderentry_ouch_v5_02_12.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
nasdaq_nordicequities_orderentry_ouch_v5_02_12.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
nasdaq_nordicequities_orderentry_ouch_v5_02_12.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
nasdaq_nordicequities_orderentry_ouch_v5_02_12.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

nasdaq_nordicequities_orderentry_ouch_v5_02_12.accepted_session = {}

-- Size: Accepted Session
nasdaq_nordicequities_orderentry_ouch_v5_02_12.accepted_session.size = 10

-- Display: Accepted Session
nasdaq_nordicequities_orderentry_ouch_v5_02_12.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
nasdaq_nordicequities_orderentry_ouch_v5_02_12.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.accepted_session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Add Or Remove: Whether the instruction is added or removed

nasdaq_nordicequities_orderentry_ouch_v5_02_12.add_or_remove = {}

-- Size: Add Or Remove
nasdaq_nordicequities_orderentry_ouch_v5_02_12.add_or_remove.size = 1

-- Parse: Add Or Remove
nasdaq_nordicequities_orderentry_ouch_v5_02_12.add_or_remove.parse = TvbRange.string

-- Display: Add Or Remove
nasdaq_nordicequities_orderentry_ouch_v5_02_12.add_or_remove.display = function(value)
  return "Add Or Remove: "..value
end

-- Dissect: Add Or Remove
nasdaq_nordicequities_orderentry_ouch_v5_02_12.add_or_remove.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.add_or_remove.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.add_or_remove.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.add_or_remove.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.add_or_remove, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Algo Indicator: Whether the order resulted from algorithmic trading

nasdaq_nordicequities_orderentry_ouch_v5_02_12.algo_indicator = {}

-- Size: Algo Indicator
nasdaq_nordicequities_orderentry_ouch_v5_02_12.algo_indicator.size = 1

-- Parse: Algo Indicator
nasdaq_nordicequities_orderentry_ouch_v5_02_12.algo_indicator.parse = TvbRange.string

-- Display: Algo Indicator
nasdaq_nordicequities_orderentry_ouch_v5_02_12.algo_indicator.labels = {
  ["-"] = "Algo Indicator: No Algo (-)",
  ["H"] = "Algo Indicator: Algo (H)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.algo_indicator.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.algo_indicator.labels[value] or "Algo Indicator: Unknown("..value..")"
end

-- Dissect: Algo Indicator
nasdaq_nordicequities_orderentry_ouch_v5_02_12.algo_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.algo_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.algo_indicator.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.algo_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.algo_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Appendage Length: Remaining length of the TagValue element

nasdaq_nordicequities_orderentry_ouch_v5_02_12.appendage_length = {}

-- Size: Appendage Length
nasdaq_nordicequities_orderentry_ouch_v5_02_12.appendage_length.size = 2

-- Parse: Appendage Length
nasdaq_nordicequities_orderentry_ouch_v5_02_12.appendage_length.parse = TvbRange.uint

-- Display: Appendage Length
nasdaq_nordicequities_orderentry_ouch_v5_02_12.appendage_length.display = function(value)
  return "Appendage Length: "..value
end

-- Dissect: Appendage Length
nasdaq_nordicequities_orderentry_ouch_v5_02_12.appendage_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.appendage_length.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.appendage_length.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.appendage_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.appendage_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broken Trade Reason: The reason the trade was broken

nasdaq_nordicequities_orderentry_ouch_v5_02_12.broken_trade_reason = {}

-- Size: Broken Trade Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.broken_trade_reason.size = 1

-- Parse: Broken Trade Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.broken_trade_reason.parse = TvbRange.string

-- Display: Broken Trade Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.broken_trade_reason.labels = {
  ["E"] = "Broken Trade Reason: Erroneous (E)",
  ["C"] = "Broken Trade Reason: Consent (C)",
  ["S"] = "Broken Trade Reason: Supervisory (S)",
  ["X"] = "Broken Trade Reason: External (X)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.broken_trade_reason.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.broken_trade_reason.labels[value] or "Broken Trade Reason: Unknown("..value..")"
end

-- Dissect: Broken Trade Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.broken_trade_reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.broken_trade_reason.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.broken_trade_reason.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.broken_trade_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.broken_trade_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Buy Sell Indicator: The type of order being entered

nasdaq_nordicequities_orderentry_ouch_v5_02_12.buy_sell_indicator = {}

-- Size: Buy Sell Indicator
nasdaq_nordicequities_orderentry_ouch_v5_02_12.buy_sell_indicator.size = 1

-- Parse: Buy Sell Indicator
nasdaq_nordicequities_orderentry_ouch_v5_02_12.buy_sell_indicator.parse = TvbRange.string

-- Display: Buy Sell Indicator
nasdaq_nordicequities_orderentry_ouch_v5_02_12.buy_sell_indicator.labels = {
  ["B"] = "Buy Sell Indicator: Buy Order (B)",
  ["S"] = "Buy Sell Indicator: Sell Order (S)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.buy_sell_indicator.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.buy_sell_indicator.labels[value] or "Buy Sell Indicator: Unknown("..value..")"
end

-- Dissect: Buy Sell Indicator
nasdaq_nordicequities_orderentry_ouch_v5_02_12.buy_sell_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.buy_sell_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.buy_sell_indicator.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.buy_sell_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.buy_sell_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Pending Reason: Reason the order was pended

nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_pending_reason = {}

-- Size: Cancel Pending Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_pending_reason.size = 1

-- Parse: Cancel Pending Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_pending_reason.parse = TvbRange.string

-- Display: Cancel Pending Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_pending_reason.labels = {
  ["A"] = "Cancel Pending Reason: Cancel Pending Completion Of Auction On Demand (A)",
  ["S"] = "Cancel Pending Reason: System Processing (S)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_pending_reason.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_pending_reason.labels[value] or "Cancel Pending Reason: Unknown("..value..")"
end

-- Dissect: Cancel Pending Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_pending_reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_pending_reason.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_pending_reason.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_pending_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.cancel_pending_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Reason: Reason the order was reduced or cancelled

nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_reason = {}

-- Size: Cancel Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_reason.size = 1

-- Parse: Cancel Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_reason.parse = TvbRange.string

-- Display: Cancel Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_reason.labels = {
  ["U"] = "Cancel Reason: User Requested Cancel (U)",
  ["I"] = "Cancel Reason: Immediate Or Cancel Order (I)",
  ["T"] = "Cancel Reason: Timeout (T)",
  ["S"] = "Cancel Reason: Supervisory (S)",
  ["Q"] = "Cancel Reason: Self Match Prevention (Q)",
  ["L"] = "Cancel Reason: Hidden Peg Not Lis (L)",
  ["N"] = "Cancel Reason: Bad Quote (N)",
  ["R"] = "Cancel Reason: State Management (R)",
  ["F"] = "Cancel Reason: Pure Stream Firm Up Request (F)",
  ["P"] = "Cancel Reason: Price (P)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_reason.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_reason.labels[value] or "Cancel Reason: Unknown("..value..")"
end

-- Dissect: Cancel Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_reason.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_reason.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.cancel_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Rejected Reason: The reason the cancel was rejected

nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_rejected_reason = {}

-- Size: Cancel Rejected Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_rejected_reason.size = 2

-- Parse: Cancel Rejected Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_rejected_reason.parse = TvbRange.uint

-- Display: Cancel Rejected Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_rejected_reason.labels = {
  [1] = "Cancel Rejected Reason: Halted (1)",
  [2] = "Cancel Rejected Reason: Quantity Exceeds Configured Safety Threshold (2)",
  [3] = "Cancel Rejected Reason: Invalid Order Book Identity (3)",
  [4] = "Cancel Rejected Reason: Invalid Display Type (4)",
  [5] = "Cancel Rejected Reason: Nasdaq Nordic Is Closed (5)",
  [6] = "Cancel Rejected Reason: Firm Not Authorized (6)",
  [7] = "Cancel Rejected Reason: Outside Of Permitted Times For Requested Clearing Type (7)",
  [8] = "Cancel Rejected Reason: This Order Is Not Allowed In This Type Of Cross Stock Or Time Restrictions (8)",
  [9] = "Cancel Rejected Reason: Invalid Price (9)",
  [10] = "Cancel Rejected Reason: Invalid Minimum Quantity (10)",
  [11] = "Cancel Rejected Reason: Invalid User Id (11)",
  [12] = "Cancel Rejected Reason: Invalid Data (12)",
  [13] = "Cancel Rejected Reason: Unspecified Error (13)",
  [14] = "Cancel Rejected Reason: Invalid Side (14)",
  [15] = "Cancel Rejected Reason: Invalid Short Code (15)",
  [16] = "Cancel Rejected Reason: Outside Of Price Collar (16)",
  [17] = "Cancel Rejected Reason: Exceeds Maximum Order Quantity (17)",
  [18] = "Cancel Rejected Reason: Exceeds Maximum Order Value (18)",
  [19] = "Cancel Rejected Reason: Invalid Trading At Close (19)",
  [20] = "Cancel Rejected Reason: Exceeds Maximum Number Of Messages Per Second Configured For This Account (20)",
  [21] = "Cancel Rejected Reason: Test Mode (21)",
  [22] = "Cancel Rejected Reason: Dark Trading Capped (22)",
  [23] = "Cancel Rejected Reason: Gtc Not Allowed (23)",
  [24] = "Cancel Rejected Reason: Invalid Peg (24)",
  [25] = "Cancel Rejected Reason: Invalid Reserve (25)",
  [26] = "Cancel Rejected Reason: Invalid Gtc (26)",
  [27] = "Cancel Rejected Reason: Invalid Round Lot Quantity Below Round Lot Requirements (27)",
  [28] = "Cancel Rejected Reason: Invalid Destination (28)",
  [29] = "Cancel Rejected Reason: Invalid Tif (29)",
  [30] = "Cancel Rejected Reason: Invalid Firmup (30)",
  [31] = "Cancel Rejected Reason: Invalid Minrate (31)",
  [32] = "Cancel Rejected Reason: Invalid Maxrate (32)",
  [33] = "Cancel Rejected Reason: Insufficient Value (33)",
  [34] = "Cancel Rejected Reason: Good Player Blocked (34)",
  [35] = "Cancel Rejected Reason: Invalid Conditional Type (35)",
  [36] = "Cancel Rejected Reason: Invalid Avd (36)",
  [37] = "Cancel Rejected Reason: Invalid Order Condition (37)",
  [38] = "Cancel Rejected Reason: Bad Tif With Order Condition (38)",
  [39] = "Cancel Rejected Reason: Bad Peg Type With Order Condition (39)",
  [40] = "Cancel Rejected Reason: Invalid Cross For Order Condition (40)",
  [41] = "Cancel Rejected Reason: Order Condition Not Allowed (41)",
  [100] = "Cancel Rejected Reason: Cancel Requested On Unknown Order (100)",
  [101] = "Cancel Rejected Reason: Cancel Requested On Order That Already Has A Pending Cancel (101)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_rejected_reason.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_rejected_reason.labels[value] or "Cancel Rejected Reason: Unknown("..value..")"
end

-- Dissect: Cancel Rejected Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_rejected_reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_rejected_reason.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_rejected_reason.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_rejected_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.cancel_rejected_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Capacity: Trading capacity of the order

nasdaq_nordicequities_orderentry_ouch_v5_02_12.capacity = {}

-- Size: Capacity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.capacity.size = 1

-- Parse: Capacity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.capacity.parse = TvbRange.string

-- Display: Capacity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.capacity.labels = {
  ["1"] = "Capacity: Client (1)",
  ["2"] = "Capacity: Own Account (2)",
  ["3"] = "Capacity: Market Maker (3)",
  ["4"] = "Capacity: Issuer Holding (4)",
  ["6"] = "Capacity: Issue Price Stabilizing (6)",
  ["7"] = "Capacity: Riskless Principal (7)",
  ["8"] = "Capacity: Issuer Holding Deal (8)",
  ["9"] = "Capacity: Issue Price Stabilizing Deal (9)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.capacity.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.capacity.labels[value] or "Capacity: Unknown("..value..")"
end

-- Dissect: Capacity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.capacity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.capacity.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.capacity.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.capacity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Account Type Value: Account type used for the order when submitted to clearing

nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_type_value = {}

-- Size: Clearing Account Type Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_type_value.size = 1

-- Parse: Clearing Account Type Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_type_value.parse = TvbRange.string

-- Display: Clearing Account Type Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_type_value.labels = {
  ["1"] = "Clearing Account Type Value: Customer Client (1)",
  ["2"] = "Clearing Account Type Value: Firm House (2)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_type_value.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_type_value.labels[value] or "Clearing Account Type Value: Unknown("..value..")"
end

-- Dissect: Clearing Account Type Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_type_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_type_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_type_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_type_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.clearing_account_type_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Account Value: Supplemental accounting information forwarded to the Ccp

nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_value = {}

-- Size: Clearing Account Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_value.size = 12

-- Display: Clearing Account Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_value.display = function(value)
  return "Clearing Account Value: "..value
end

-- Dissect: Clearing Account Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_value.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.clearing_account_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Firm Value: User supplied clearing firm, pass through field

nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_firm_value = {}

-- Size: Clearing Firm Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_firm_value.size = 4

-- Display: Clearing Firm Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_firm_value.display = function(value)
  return "Clearing Firm Value: "..value
end

-- Dissect: Clearing Firm Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_firm_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_firm_value.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_firm_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.clearing_firm_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Identifier: Short code representing the client behind the order

nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_identifier = {}

-- Size: Client Identifier
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_identifier.size = 4

-- Parse: Client Identifier
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_identifier.parse = TvbRange.uint

-- Display: Client Identifier
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_identifier.display = function(value)
  return "Client Identifier: "..value
end

-- Dissect: Client Identifier
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_identifier.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_identifier.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_identifier.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_identifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.client_identifier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Packet Type: Code identifying this packet type sent by the client

nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet_type = {}

-- Size: Client Packet Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet_type.size = 1

-- Parse: Client Packet Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["L"] = "Packet Type: Login Request Packet (L)",
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Packet Type: Logout Request Packet (O)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet_type.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet_type.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Reference Value: User supplied client reference, returned unchanged

nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_reference_value = {}

-- Size: Client Reference Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_reference_value.size = 15

-- Display: Client Reference Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_reference_value.display = function(value)
  return "Client Reference Value: "..value
end

-- Dissect: Client Reference Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_reference_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_reference_value.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_reference_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.client_reference_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Conditional Type Value: PureStream order type

nasdaq_nordicequities_orderentry_ouch_v5_02_12.conditional_type_value = {}

-- Size: Conditional Type Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.conditional_type_value.size = 1

-- Parse: Conditional Type Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.conditional_type_value.parse = TvbRange.string

-- Display: Conditional Type Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.conditional_type_value.labels = {
  ["C"] = "Conditional Type Value: Conditional Order (C)",
  ["F"] = "Conditional Type Value: Firm Up Order (F)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.conditional_type_value.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.conditional_type_value.labels[value] or "Conditional Type Value: Unknown("..value..")"
end

-- Dissect: Conditional Type Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.conditional_type_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.conditional_type_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.conditional_type_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.conditional_type_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.conditional_type_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contra Firm: The Mpid of the counterparty

nasdaq_nordicequities_orderentry_ouch_v5_02_12.contra_firm = {}

-- Size: Contra Firm
nasdaq_nordicequities_orderentry_ouch_v5_02_12.contra_firm.size = 4

-- Display: Contra Firm
nasdaq_nordicequities_orderentry_ouch_v5_02_12.contra_firm.display = function(value)
  return "Contra Firm: "..value
end

-- Dissect: Contra Firm
nasdaq_nordicequities_orderentry_ouch_v5_02_12.contra_firm.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.contra_firm.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.contra_firm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.contra_firm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cross Type Value: The cross the order is intended for

nasdaq_nordicequities_orderentry_ouch_v5_02_12.cross_type_value = {}

-- Size: Cross Type Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cross_type_value.size = 1

-- Parse: Cross Type Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cross_type_value.parse = TvbRange.string

-- Display: Cross Type Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cross_type_value.labels = {
  ["C"] = "Cross Type Value: Closing Cross (C)",
  ["O"] = "Cross Type Value: Opening Cross (O)",
  ["I"] = "Cross Type Value: Scheduled Intraday Cross (I)",
  ["H"] = "Cross Type Value: Halt Cross (H)",
  ["A"] = "Cross Type Value: Auction On Demand (A)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.cross_type_value.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.cross_type_value.labels[value] or "Cross Type Value: Unknown("..value..")"
end

-- Dissect: Cross Type Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cross_type_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cross_type_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cross_type_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cross_type_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.cross_type_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cum Rate: Current cumulative streaming Ltr the order is achieving

nasdaq_nordicequities_orderentry_ouch_v5_02_12.cum_rate = {}

-- Size: Cum Rate
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cum_rate.size = 2

-- Parse: Cum Rate
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cum_rate.parse = TvbRange.uint

-- Display: Cum Rate
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cum_rate.display = function(value)
  return "Cum Rate: "..value
end

-- Dissect: Cum Rate
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cum_rate.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cum_rate.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cum_rate.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cum_rate.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.cum_rate, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cumulative Quantity Value: Previously executed quantity of the good till cancel order

nasdaq_nordicequities_orderentry_ouch_v5_02_12.cumulative_quantity_value = {}

-- Size: Cumulative Quantity Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cumulative_quantity_value.size = 4

-- Parse: Cumulative Quantity Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cumulative_quantity_value.parse = TvbRange.uint

-- Display: Cumulative Quantity Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cumulative_quantity_value.display = function(value)
  return "Cumulative Quantity Value: "..value
end

-- Dissect: Cumulative Quantity Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cumulative_quantity_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cumulative_quantity_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cumulative_quantity_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cumulative_quantity_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.cumulative_quantity_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Customer Order Capacity Value: Whether the order originates from a retail customer

nasdaq_nordicequities_orderentry_ouch_v5_02_12.customer_order_capacity_value = {}

-- Size: Customer Order Capacity Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.customer_order_capacity_value.size = 1

-- Parse: Customer Order Capacity Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.customer_order_capacity_value.parse = TvbRange.string

-- Display: Customer Order Capacity Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.customer_order_capacity_value.labels = {
  ["5"] = "Customer Order Capacity Value: Retail Customer (5)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.customer_order_capacity_value.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.customer_order_capacity_value.labels[value] or "Customer Order Capacity Value: Unknown("..value..")"
end

-- Dissect: Customer Order Capacity Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.customer_order_capacity_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.customer_order_capacity_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.customer_order_capacity_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.customer_order_capacity_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.customer_order_capacity_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Dea Indicator Value: Origin of the order for direct electronic access reporting

nasdaq_nordicequities_orderentry_ouch_v5_02_12.dea_indicator_value = {}

-- Size: Dea Indicator Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.dea_indicator_value.size = 1

-- Parse: Dea Indicator Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.dea_indicator_value.parse = TvbRange.string

-- Display: Dea Indicator Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.dea_indicator_value.labels = {
  ["1"] = "Dea Indicator Value: Order Received From A Customer (1)",
  ["2"] = "Dea Indicator Value: Order Received From Within The Firm (2)",
  ["3"] = "Dea Indicator Value: Order Received From Another Broker Dealer (3)",
  ["4"] = "Dea Indicator Value: Order Received From A Customer Or Originated With The Firm (4)",
  ["5"] = "Dea Indicator Value: Order Received From A Direct Access Or Sponsored Access Customer (5)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.dea_indicator_value.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.dea_indicator_value.labels[value] or "Dea Indicator Value: Unknown("..value..")"
end

-- Dissect: Dea Indicator Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.dea_indicator_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.dea_indicator_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.dea_indicator_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.dea_indicator_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.dea_indicator_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Debug Text: Free form human readable text

nasdaq_nordicequities_orderentry_ouch_v5_02_12.debug_text = {}

-- Display: Debug Text
nasdaq_nordicequities_orderentry_ouch_v5_02_12.debug_text.display = function(value)
  return "Debug Text: "..value
end

-- Dissect runtime sized field: Debug Text
nasdaq_nordicequities_orderentry_ouch_v5_02_12.debug_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.debug_text.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.debug_text, range, value, display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Decrement Quantity: Quantity just decremented from the order

nasdaq_nordicequities_orderentry_ouch_v5_02_12.decrement_quantity = {}

-- Size: Decrement Quantity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.decrement_quantity.size = 4

-- Parse: Decrement Quantity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.decrement_quantity.parse = TvbRange.uint

-- Display: Decrement Quantity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.decrement_quantity.display = function(value)
  return "Decrement Quantity: "..value
end

-- Dissect: Decrement Quantity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.decrement_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.decrement_quantity.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.decrement_quantity.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.decrement_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.decrement_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Display Price Value: Price of restated child order

nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_price_value = {}

-- Size: Display Price Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_price_value.size = 4

-- Parse: Display Price Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_price_value.parse = TvbRange.uint

-- Display: Display Price Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_price_value.display = function(value)
  return "Display Price Value: "..value
end

-- Translate: Display Price Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_price_value.translate = function(raw)
  return raw/10000
end

-- Dissect: Display Price Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_price_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_price_value.size
  local range = buffer(offset, length)
  local raw = nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_price_value.parse(range)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_price_value.translate(raw)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_price_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.display_price_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Display Quantity Value: Quantity of restated child order

nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_quantity_value = {}

-- Size: Display Quantity Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_quantity_value.size = 4

-- Parse: Display Quantity Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_quantity_value.parse = TvbRange.uint

-- Display: Display Quantity Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_quantity_value.display = function(value)
  return "Display Quantity Value: "..value
end

-- Dissect: Display Quantity Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_quantity_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_quantity_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_quantity_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_quantity_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.display_quantity_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Display Value: How the order is displayed

nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_value = {}

-- Size: Display Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_value.size = 1

-- Parse: Display Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_value.parse = TvbRange.string

-- Display: Display Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_value.labels = {
  ["Y"] = "Display Value: Display (Y)",
  ["N"] = "Display Value: Non Display (N)",
  ["A"] = "Display Value: Auction On Demand (A)",
  ["M"] = "Display Value: Nordic Mid (M)",
  ["S"] = "Display Value: Pure Stream (S)",
  ["V"] = "Display Value: Auction Volume Discovery (V)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_value.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_value.labels[value] or "Display Value: Unknown("..value..")"
end

-- Dissect: Display Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.display_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event Code: System event code

nasdaq_nordicequities_orderentry_ouch_v5_02_12.event_code = {}

-- Size: Event Code
nasdaq_nordicequities_orderentry_ouch_v5_02_12.event_code.size = 1

-- Parse: Event Code
nasdaq_nordicequities_orderentry_ouch_v5_02_12.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_nordicequities_orderentry_ouch_v5_02_12.event_code.labels = {
  ["S"] = "Event Code: Start Of Day (S)",
  ["E"] = "Event Code: End Of Day (E)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.event_code.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_nordicequities_orderentry_ouch_v5_02_12.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.event_code.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.event_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Executed Quantity: Incremental quantity executed

nasdaq_nordicequities_orderentry_ouch_v5_02_12.executed_quantity = {}

-- Size: Executed Quantity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.executed_quantity.size = 4

-- Parse: Executed Quantity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.executed_quantity.parse = TvbRange.uint

-- Display: Executed Quantity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.executed_quantity.display = function(value)
  return "Executed Quantity: "..value
end

-- Dissect: Executed Quantity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.executed_quantity.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.executed_quantity.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.executed_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Execution Price: The price at which the shares executed

nasdaq_nordicequities_orderentry_ouch_v5_02_12.execution_price = {}

-- Size: Execution Price
nasdaq_nordicequities_orderentry_ouch_v5_02_12.execution_price.size = 4

-- Parse: Execution Price
nasdaq_nordicequities_orderentry_ouch_v5_02_12.execution_price.parse = TvbRange.uint

-- Display: Execution Price
nasdaq_nordicequities_orderentry_ouch_v5_02_12.execution_price.display = function(value)
  return "Execution Price: "..value
end

-- Translate: Execution Price
nasdaq_nordicequities_orderentry_ouch_v5_02_12.execution_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Execution Price
nasdaq_nordicequities_orderentry_ouch_v5_02_12.execution_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.execution_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nordicequities_orderentry_ouch_v5_02_12.execution_price.parse(range)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.execution_price.translate(raw)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.execution_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.execution_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Execution Within Firm: Short code for the execution decision maker

nasdaq_nordicequities_orderentry_ouch_v5_02_12.execution_within_firm = {}

-- Size: Execution Within Firm
nasdaq_nordicequities_orderentry_ouch_v5_02_12.execution_within_firm.size = 4

-- Parse: Execution Within Firm
nasdaq_nordicequities_orderentry_ouch_v5_02_12.execution_within_firm.parse = TvbRange.uint

-- Display: Execution Within Firm
nasdaq_nordicequities_orderentry_ouch_v5_02_12.execution_within_firm.display = function(value)
  return "Execution Within Firm: "..value
end

-- Dissect: Execution Within Firm
nasdaq_nordicequities_orderentry_ouch_v5_02_12.execution_within_firm.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.execution_within_firm.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.execution_within_firm.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.execution_within_firm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.execution_within_firm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expire Time Value: Seconds the order should live before being cancelled

nasdaq_nordicequities_orderentry_ouch_v5_02_12.expire_time_value = {}

-- Size: Expire Time Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.expire_time_value.size = 2

-- Parse: Expire Time Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.expire_time_value.parse = TvbRange.uint

-- Display: Expire Time Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.expire_time_value.display = function(value)
  return "Expire Time Value: "..value
end

-- Dissect: Expire Time Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.expire_time_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.expire_time_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.expire_time_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.expire_time_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.expire_time_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Firm Up Id Value: UserRefNum of the Ioi that received a firm up request

nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_up_id_value = {}

-- Size: Firm Up Id Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_up_id_value.size = 4

-- Parse: Firm Up Id Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_up_id_value.parse = TvbRange.uint

-- Display: Firm Up Id Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_up_id_value.display = function(value)
  return "Firm Up Id Value: "..value
end

-- Dissect: Firm Up Id Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_up_id_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_up_id_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_up_id_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_up_id_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.firm_up_id_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Firm Value: The accepted firm for the order

nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_value = {}

-- Size: Firm Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_value.size = 4

-- Display: Firm Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_value.display = function(value)
  return "Firm Value: "..value
end

-- Dissect: Firm Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_value.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.firm_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instruction: Notification reason

nasdaq_nordicequities_orderentry_ouch_v5_02_12.instruction = {}

-- Size: Instruction
nasdaq_nordicequities_orderentry_ouch_v5_02_12.instruction.size = 1

-- Parse: Instruction
nasdaq_nordicequities_orderentry_ouch_v5_02_12.instruction.parse = TvbRange.string

-- Display: Instruction
nasdaq_nordicequities_orderentry_ouch_v5_02_12.instruction.display = function(value)
  return "Instruction: "..value
end

-- Dissect: Instruction
nasdaq_nordicequities_orderentry_ouch_v5_02_12.instruction.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.instruction.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.instruction.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instruction Status: Whether the instruction was accepted or rejected

nasdaq_nordicequities_orderentry_ouch_v5_02_12.instruction_status = {}

-- Size: Instruction Status
nasdaq_nordicequities_orderentry_ouch_v5_02_12.instruction_status.size = 1

-- Parse: Instruction Status
nasdaq_nordicequities_orderentry_ouch_v5_02_12.instruction_status.parse = TvbRange.string

-- Display: Instruction Status
nasdaq_nordicequities_orderentry_ouch_v5_02_12.instruction_status.display = function(value)
  return "Instruction Status: "..value
end

-- Dissect: Instruction Status
nasdaq_nordicequities_orderentry_ouch_v5_02_12.instruction_status.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.instruction_status.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.instruction_status.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.instruction_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.instruction_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Investment Decision Within Firm Short Code: Short code for the investment decision maker

nasdaq_nordicequities_orderentry_ouch_v5_02_12.investment_decision_within_firm_short_code = {}

-- Size: Investment Decision Within Firm Short Code
nasdaq_nordicequities_orderentry_ouch_v5_02_12.investment_decision_within_firm_short_code.size = 4

-- Parse: Investment Decision Within Firm Short Code
nasdaq_nordicequities_orderentry_ouch_v5_02_12.investment_decision_within_firm_short_code.parse = TvbRange.uint

-- Display: Investment Decision Within Firm Short Code
nasdaq_nordicequities_orderentry_ouch_v5_02_12.investment_decision_within_firm_short_code.display = function(value)
  return "Investment Decision Within Firm Short Code: "..value
end

-- Dissect: Investment Decision Within Firm Short Code
nasdaq_nordicequities_orderentry_ouch_v5_02_12.investment_decision_within_firm_short_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.investment_decision_within_firm_short_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.investment_decision_within_firm_short_code.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.investment_decision_within_firm_short_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.investment_decision_within_firm_short_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Market: The execution venue

nasdaq_nordicequities_orderentry_ouch_v5_02_12.last_market = {}

-- Size: Last Market
nasdaq_nordicequities_orderentry_ouch_v5_02_12.last_market.size = 1

-- Parse: Last Market
nasdaq_nordicequities_orderentry_ouch_v5_02_12.last_market.parse = TvbRange.uint

-- Display: Last Market
nasdaq_nordicequities_orderentry_ouch_v5_02_12.last_market.display = function(value)
  return "Last Market: "..value
end

-- Dissect: Last Market
nasdaq_nordicequities_orderentry_ouch_v5_02_12.last_market.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.last_market.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.last_market.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.last_market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.last_market, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Length: Remaining length of this tag value element, the tag plus its value

nasdaq_nordicequities_orderentry_ouch_v5_02_12.length = {}

-- Size: Length
nasdaq_nordicequities_orderentry_ouch_v5_02_12.length.size = 1

-- Parse: Length
nasdaq_nordicequities_orderentry_ouch_v5_02_12.length.parse = TvbRange.uint

-- Display: Length
nasdaq_nordicequities_orderentry_ouch_v5_02_12.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
nasdaq_nordicequities_orderentry_ouch_v5_02_12.length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.length.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.length.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Liquidity Flag: The type of trade

nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_flag = {}

-- Size: Liquidity Flag
nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_flag.size = 1

-- Parse: Liquidity Flag
nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_flag.parse = TvbRange.string

-- Display: Liquidity Flag
nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_flag.labels = {
  ["A"] = "Liquidity Flag: Continuous Market Trade (A)",
  ["C"] = "Liquidity Flag: Auction Trade (C)",
  ["P"] = "Liquidity Flag: Auction On Demand Trade (P)",
  ["G"] = "Liquidity Flag: Trading At Close Price (G)",
  ["M"] = "Liquidity Flag: Nordic Mid (M)",
  ["S"] = "Liquidity Flag: Pure Stream (S)",
  ["V"] = "Liquidity Flag: Auction Volume Discovery (V)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_flag.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_flag.labels[value] or "Liquidity Flag: Unknown("..value..")"
end

-- Dissect: Liquidity Flag
nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_flag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_flag.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_flag.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.liquidity_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Liquidity Provision Indicator Value: Whether the order relates to liquidity provision activity

nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_provision_indicator_value = {}

-- Size: Liquidity Provision Indicator Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_provision_indicator_value.size = 1

-- Parse: Liquidity Provision Indicator Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_provision_indicator_value.parse = TvbRange.string

-- Display: Liquidity Provision Indicator Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_provision_indicator_value.labels = {
  ["N"] = "Liquidity Provision Indicator Value: No Liquidity Provision (N)",
  ["Y"] = "Liquidity Provision Indicator Value: Liquidity Provision (Y)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_provision_indicator_value.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_provision_indicator_value.labels[value] or "Liquidity Provision Indicator Value: Unknown("..value..")"
end

-- Dissect: Liquidity Provision Indicator Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_provision_indicator_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_provision_indicator_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_provision_indicator_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_provision_indicator_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.liquidity_provision_indicator_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Match Number: Day unique match number

nasdaq_nordicequities_orderentry_ouch_v5_02_12.match_number = {}

-- Size: Match Number
nasdaq_nordicequities_orderentry_ouch_v5_02_12.match_number.size = 4

-- Parse: Match Number
nasdaq_nordicequities_orderentry_ouch_v5_02_12.match_number.parse = TvbRange.uint

-- Display: Match Number
nasdaq_nordicequities_orderentry_ouch_v5_02_12.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
nasdaq_nordicequities_orderentry_ouch_v5_02_12.match_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.match_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.match_number.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.match_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Max Floor Value: Displayed quantity for an iceberg order

nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_floor_value = {}

-- Size: Max Floor Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_floor_value.size = 4

-- Parse: Max Floor Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_floor_value.parse = TvbRange.uint

-- Display: Max Floor Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_floor_value.display = function(value)
  return "Max Floor Value: "..value
end

-- Dissect: Max Floor Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_floor_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_floor_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_floor_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_floor_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.max_floor_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Max Rate Value: PureStream maximum rate in the 1-500% range

nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_rate_value = {}

-- Size: Max Rate Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_rate_value.size = 2

-- Parse: Max Rate Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_rate_value.parse = TvbRange.uint

-- Display: Max Rate Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_rate_value.display = function(value)
  return "Max Rate Value: "..value
end

-- Dissect: Max Rate Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_rate_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_rate_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_rate_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_rate_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.max_rate_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Min Rate Value: PureStream minimum rate in the 1-500% range

nasdaq_nordicequities_orderentry_ouch_v5_02_12.min_rate_value = {}

-- Size: Min Rate Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.min_rate_value.size = 2

-- Parse: Min Rate Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.min_rate_value.parse = TvbRange.uint

-- Display: Min Rate Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.min_rate_value.display = function(value)
  return "Min Rate Value: "..value
end

-- Dissect: Min Rate Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.min_rate_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.min_rate_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.min_rate_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.min_rate_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.min_rate_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Minimum Quantity Value: Minimum quantity that could be traded

nasdaq_nordicequities_orderentry_ouch_v5_02_12.minimum_quantity_value = {}

-- Size: Minimum Quantity Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.minimum_quantity_value.size = 4

-- Parse: Minimum Quantity Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.minimum_quantity_value.parse = TvbRange.uint

-- Display: Minimum Quantity Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.minimum_quantity_value.display = function(value)
  return "Minimum Quantity Value: "..value
end

-- Dissect: Minimum Quantity Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.minimum_quantity_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.minimum_quantity_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.minimum_quantity_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.minimum_quantity_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.minimum_quantity_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mmo Refresh Reason: Protection that was triggered

nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmo_refresh_reason = {}

-- Size: Mmo Refresh Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmo_refresh_reason.size = 1

-- Parse: Mmo Refresh Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmo_refresh_reason.parse = TvbRange.string

-- Display: Mmo Refresh Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmo_refresh_reason.display = function(value)
  return "Mmo Refresh Reason: "..value
end

-- Dissect: Mmo Refresh Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmo_refresh_reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmo_refresh_reason.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmo_refresh_reason.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmo_refresh_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.mmo_refresh_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- New User Ref Num: New sequence number for the replacement

nasdaq_nordicequities_orderentry_ouch_v5_02_12.new_user_ref_num = {}

-- Size: New User Ref Num
nasdaq_nordicequities_orderentry_ouch_v5_02_12.new_user_ref_num.size = 4

-- Parse: New User Ref Num
nasdaq_nordicequities_orderentry_ouch_v5_02_12.new_user_ref_num.parse = TvbRange.uint

-- Display: New User Ref Num
nasdaq_nordicequities_orderentry_ouch_v5_02_12.new_user_ref_num.display = function(value)
  return "New User Ref Num: "..value
end

-- Dissect: New User Ref Num
nasdaq_nordicequities_orderentry_ouch_v5_02_12.new_user_ref_num.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.new_user_ref_num.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.new_user_ref_num.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.new_user_ref_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.new_user_ref_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Next User Ref Num: The next available UserRefNum

nasdaq_nordicequities_orderentry_ouch_v5_02_12.next_user_ref_num = {}

-- Size: Next User Ref Num
nasdaq_nordicequities_orderentry_ouch_v5_02_12.next_user_ref_num.size = 4

-- Parse: Next User Ref Num
nasdaq_nordicequities_orderentry_ouch_v5_02_12.next_user_ref_num.parse = TvbRange.uint

-- Display: Next User Ref Num
nasdaq_nordicequities_orderentry_ouch_v5_02_12.next_user_ref_num.display = function(value)
  return "Next User Ref Num: "..value
end

-- Dissect: Next User Ref Num
nasdaq_nordicequities_orderentry_ouch_v5_02_12.next_user_ref_num.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.next_user_ref_num.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.next_user_ref_num.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.next_user_ref_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.next_user_ref_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Book: Order book id

nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_book = {}

-- Size: Order Book
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_book.size = 4

-- Parse: Order Book
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_book.parse = TvbRange.uint

-- Display: Order Book
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_book.display = function(value)
  return "Order Book: "..value
end

-- Dissect: Order Book
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_book.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_book.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_book.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_book.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.order_book, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Condition Value: Condition changing the behaviour of the order

nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_condition_value = {}

-- Size: Order Condition Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_condition_value.size = 1

-- Parse: Order Condition Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_condition_value.parse = TvbRange.string

-- Display: Order Condition Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_condition_value.labels = {
  ["W"] = "Order Condition Value: Market Maker Order (W)",
  ["U"] = "Order Condition Value: Market Maker Order Refresh (U)",
  ["P"] = "Order Condition Value: Top Of Book (P)",
  ["Q"] = "Order Condition Value: Dark Lit Sweep Atomic (Q)",
  ["x"] = "Order Condition Value: Dark Periodic Lit Sweep Non Atomic (x)",
  ["y"] = "Order Condition Value: Dark Periodic Sweep Non Atomic (y)",
  ["z"] = "Order Condition Value: Dark Lit Sweep Non Atomic (z)",
  ["T"] = "Order Condition Value: Trade Now (T)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_condition_value.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_condition_value.labels[value] or "Order Condition Value: Unknown("..value..")"
end

-- Dissect: Order Condition Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_condition_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_condition_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_condition_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_condition_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.order_condition_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Reference Number: Day unique order reference number

nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference_number = {}

-- Size: Order Reference Number
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference_number.size = 8

-- Parse: Order Reference Number
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference_number.parse = TvbRange.uint64

-- Display: Order Reference Number
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference_number.display = function(value)
  return "Order Reference Number: "..value
end

-- Dissect: Order Reference Number
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference_number.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference_number.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.order_reference_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Reference Value: User supplied order reference, returned unchanged

nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference_value = {}

-- Size: Order Reference Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference_value.size = 10

-- Display: Order Reference Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference_value.display = function(value)
  return "Order Reference Value: "..value
end

-- Dissect: Order Reference Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference_value.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.order_reference_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Orig User Ref Num: Sequence number of the order being replaced

nasdaq_nordicequities_orderentry_ouch_v5_02_12.orig_user_ref_num = {}

-- Size: Orig User Ref Num
nasdaq_nordicequities_orderentry_ouch_v5_02_12.orig_user_ref_num.size = 4

-- Parse: Orig User Ref Num
nasdaq_nordicequities_orderentry_ouch_v5_02_12.orig_user_ref_num.parse = TvbRange.uint

-- Display: Orig User Ref Num
nasdaq_nordicequities_orderentry_ouch_v5_02_12.orig_user_ref_num.display = function(value)
  return "Orig User Ref Num: "..value
end

-- Dissect: Orig User Ref Num
nasdaq_nordicequities_orderentry_ouch_v5_02_12.orig_user_ref_num.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.orig_user_ref_num.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.orig_user_ref_num.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.orig_user_ref_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.orig_user_ref_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Original Order Entry Date Value: Original order entry date for a good till cancel order

nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_entry_date_value = {}

-- Size: Original Order Entry Date Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_entry_date_value.size = 4

-- Parse: Original Order Entry Date Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_entry_date_value.parse = TvbRange.uint

-- Display: Original Order Entry Date Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_entry_date_value.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Original Order Entry Date Value: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Original Order Entry Date Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_entry_date_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_entry_date_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_entry_date_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_entry_date_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.original_order_entry_date_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Original Order Reference Number Value: Original order reference number for a good till cancel
-- order

nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_reference_number_value = {}

-- Size: Original Order Reference Number Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_reference_number_value.size = 8

-- Parse: Original Order Reference Number Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_reference_number_value.parse = TvbRange.uint64

-- Display: Original Order Reference Number Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_reference_number_value.display = function(value)
  return "Original Order Reference Number Value: "..value
end

-- Dissect: Original Order Reference Number Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_reference_number_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_reference_number_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_reference_number_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_reference_number_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.original_order_reference_number_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Length: Length of data message not including this field

nasdaq_nordicequities_orderentry_ouch_v5_02_12.packet_length = {}

-- Size: Packet Length
nasdaq_nordicequities_orderentry_ouch_v5_02_12.packet_length.size = 2

-- Parse: Packet Length
nasdaq_nordicequities_orderentry_ouch_v5_02_12.packet_length.parse = TvbRange.uint

-- Display: Packet Length
nasdaq_nordicequities_orderentry_ouch_v5_02_12.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
nasdaq_nordicequities_orderentry_ouch_v5_02_12.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.packet_length.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.packet_length.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.packet_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Password: Login password

nasdaq_nordicequities_orderentry_ouch_v5_02_12.password = {}

-- Size: Password
nasdaq_nordicequities_orderentry_ouch_v5_02_12.password.size = 10

-- Display: Password
nasdaq_nordicequities_orderentry_ouch_v5_02_12.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
nasdaq_nordicequities_orderentry_ouch_v5_02_12.password.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.password, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Peg Difference Value: Ticks to offset the price from the peg target

nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_difference_value = {}

-- Size: Peg Difference Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_difference_value.size = 4

-- Parse: Peg Difference Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_difference_value.parse = TvbRange.int

-- Display: Peg Difference Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_difference_value.display = function(value)
  return "Peg Difference Value: "..value
end

-- Dissect: Peg Difference Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_difference_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_difference_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_difference_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_difference_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.peg_difference_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Peg Type Value: The peg target, valid for any peggable order

nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_type_value = {}

-- Size: Peg Type Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_type_value.size = 1

-- Parse: Peg Type Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_type_value.parse = TvbRange.string

-- Display: Peg Type Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_type_value.labels = {
  ["M"] = "Peg Type Value: Midpoint (M)",
  ["P"] = "Peg Type Value: Market (P)",
  ["R"] = "Peg Type Value: Primary (R)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_type_value.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_type_value.labels[value] or "Peg Type Value: Unknown("..value..")"
end

-- Dissect: Peg Type Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_type_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_type_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_type_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_type_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.peg_type_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pending Order Reason: Reason the order is pending

nasdaq_nordicequities_orderentry_ouch_v5_02_12.pending_order_reason = {}

-- Size: Pending Order Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.pending_order_reason.size = 1

-- Parse: Pending Order Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.pending_order_reason.parse = TvbRange.string

-- Display: Pending Order Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.pending_order_reason.labels = {
  ["S"] = "Pending Order Reason: System Processing (S)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.pending_order_reason.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.pending_order_reason.labels[value] or "Pending Order Reason: Unknown("..value..")"
end

-- Dissect: Pending Order Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.pending_order_reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.pending_order_reason.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.pending_order_reason.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.pending_order_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.pending_order_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: The limit price of the order

nasdaq_nordicequities_orderentry_ouch_v5_02_12.price = {}

-- Size: Price
nasdaq_nordicequities_orderentry_ouch_v5_02_12.price.size = 4

-- Parse: Price
nasdaq_nordicequities_orderentry_ouch_v5_02_12.price.parse = TvbRange.uint

-- Display: Price
nasdaq_nordicequities_orderentry_ouch_v5_02_12.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nasdaq_nordicequities_orderentry_ouch_v5_02_12.price.translate = function(raw)
  return raw/10000
end

-- Dissect: Price
nasdaq_nordicequities_orderentry_ouch_v5_02_12.price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.price.size
  local range = buffer(offset, length)
  local raw = nasdaq_nordicequities_orderentry_ouch_v5_02_12.price.parse(range)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.price.translate(raw)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity: Total quantity entered

nasdaq_nordicequities_orderentry_ouch_v5_02_12.quantity = {}

-- Size: Quantity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.quantity.size = 4

-- Parse: Quantity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.quantity.parse = TvbRange.uint

-- Display: Quantity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.quantity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.quantity.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.quantity.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Random Reserve Value: Range the display size is randomized by on refresh

nasdaq_nordicequities_orderentry_ouch_v5_02_12.random_reserve_value = {}

-- Size: Random Reserve Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.random_reserve_value.size = 4

-- Parse: Random Reserve Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.random_reserve_value.parse = TvbRange.uint

-- Display: Random Reserve Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.random_reserve_value.display = function(value)
  return "Random Reserve Value: "..value
end

-- Dissect: Random Reserve Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.random_reserve_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.random_reserve_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.random_reserve_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.random_reserve_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.random_reserve_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reason: The reason the Gtc order was cancelled

nasdaq_nordicequities_orderentry_ouch_v5_02_12.reason = {}

-- Size: Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.reason.size = 2

-- Parse: Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.reason.parse = TvbRange.uint

-- Display: Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.reason.labels = {
  [1] = "Reason: Halted (1)",
  [2] = "Reason: Quantity Exceeds Configured Safety Threshold (2)",
  [3] = "Reason: Invalid Order Book Identity (3)",
  [4] = "Reason: Invalid Display Type (4)",
  [5] = "Reason: Nasdaq Nordic Is Closed (5)",
  [6] = "Reason: Firm Not Authorized (6)",
  [7] = "Reason: Outside Of Permitted Times For Requested Clearing Type (7)",
  [8] = "Reason: This Order Is Not Allowed In This Type Of Cross Stock Or Time Restrictions (8)",
  [9] = "Reason: Invalid Price (9)",
  [10] = "Reason: Invalid Minimum Quantity (10)",
  [11] = "Reason: Invalid User Id (11)",
  [12] = "Reason: Invalid Data (12)",
  [13] = "Reason: Unspecified Error (13)",
  [14] = "Reason: Invalid Side (14)",
  [15] = "Reason: Invalid Short Code (15)",
  [16] = "Reason: Outside Of Price Collar (16)",
  [17] = "Reason: Exceeds Maximum Order Quantity (17)",
  [18] = "Reason: Exceeds Maximum Order Value (18)",
  [19] = "Reason: Invalid Trading At Close (19)",
  [20] = "Reason: Exceeds Maximum Number Of Messages Per Second Configured For This Account (20)",
  [21] = "Reason: Test Mode (21)",
  [22] = "Reason: Dark Trading Capped (22)",
  [23] = "Reason: Gtc Not Allowed (23)",
  [24] = "Reason: Invalid Peg (24)",
  [25] = "Reason: Invalid Reserve (25)",
  [26] = "Reason: Invalid Gtc (26)",
  [27] = "Reason: Invalid Round Lot Quantity Below Round Lot Requirements (27)",
  [28] = "Reason: Invalid Destination (28)",
  [29] = "Reason: Invalid Tif (29)",
  [30] = "Reason: Invalid Firmup (30)",
  [31] = "Reason: Invalid Minrate (31)",
  [32] = "Reason: Invalid Maxrate (32)",
  [33] = "Reason: Insufficient Value (33)",
  [34] = "Reason: Good Player Blocked (34)",
  [35] = "Reason: Invalid Conditional Type (35)",
  [36] = "Reason: Invalid Avd (36)",
  [37] = "Reason: Invalid Order Condition (37)",
  [38] = "Reason: Bad Tif With Order Condition (38)",
  [39] = "Reason: Bad Peg Type With Order Condition (39)",
  [40] = "Reason: Invalid Cross For Order Condition (40)",
  [41] = "Reason: Order Condition Not Allowed (41)",
  [100] = "Reason: Cancel Requested On Unknown Order (100)",
  [101] = "Reason: Cancel Requested On Order That Already Has A Pending Cancel (101)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.reason.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.reason.labels[value] or "Reason: Unknown("..value..")"
end

-- Dissect: Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.reason.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.reason.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reject Reason Code: Login Reject Codes

nasdaq_nordicequities_orderentry_ouch_v5_02_12.reject_reason_code = {}

-- Size: Reject Reason Code
nasdaq_nordicequities_orderentry_ouch_v5_02_12.reject_reason_code.size = 1

-- Parse: Reject Reason Code
nasdaq_nordicequities_orderentry_ouch_v5_02_12.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
nasdaq_nordicequities_orderentry_ouch_v5_02_12.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Not Authorized (A)",
  ["S"] = "Reject Reason Code: Session Not Available (S)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.reject_reason_code.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
nasdaq_nordicequities_orderentry_ouch_v5_02_12.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.reject_reason_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.reject_reason_code.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rejected Order Reason: The reason the order was rejected

nasdaq_nordicequities_orderentry_ouch_v5_02_12.rejected_order_reason = {}

-- Size: Rejected Order Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.rejected_order_reason.size = 2

-- Parse: Rejected Order Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.rejected_order_reason.parse = TvbRange.uint

-- Display: Rejected Order Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.rejected_order_reason.labels = {
  [1] = "Rejected Order Reason: Halted (1)",
  [2] = "Rejected Order Reason: Quantity Exceeds Configured Safety Threshold (2)",
  [3] = "Rejected Order Reason: Invalid Order Book Identity (3)",
  [4] = "Rejected Order Reason: Invalid Display Type (4)",
  [5] = "Rejected Order Reason: Nasdaq Nordic Is Closed (5)",
  [6] = "Rejected Order Reason: Firm Not Authorized (6)",
  [7] = "Rejected Order Reason: Outside Of Permitted Times For Requested Clearing Type (7)",
  [8] = "Rejected Order Reason: This Order Is Not Allowed In This Type Of Cross Stock Or Time Restrictions (8)",
  [9] = "Rejected Order Reason: Invalid Price (9)",
  [10] = "Rejected Order Reason: Invalid Minimum Quantity (10)",
  [11] = "Rejected Order Reason: Invalid User Id (11)",
  [12] = "Rejected Order Reason: Invalid Data (12)",
  [13] = "Rejected Order Reason: Unspecified Error (13)",
  [14] = "Rejected Order Reason: Invalid Side (14)",
  [15] = "Rejected Order Reason: Invalid Short Code (15)",
  [16] = "Rejected Order Reason: Outside Of Price Collar (16)",
  [17] = "Rejected Order Reason: Exceeds Maximum Order Quantity (17)",
  [18] = "Rejected Order Reason: Exceeds Maximum Order Value (18)",
  [19] = "Rejected Order Reason: Invalid Trading At Close (19)",
  [20] = "Rejected Order Reason: Exceeds Maximum Number Of Messages Per Second Configured For This Account (20)",
  [21] = "Rejected Order Reason: Test Mode (21)",
  [22] = "Rejected Order Reason: Dark Trading Capped (22)",
  [23] = "Rejected Order Reason: Gtc Not Allowed (23)",
  [24] = "Rejected Order Reason: Invalid Peg (24)",
  [25] = "Rejected Order Reason: Invalid Reserve (25)",
  [26] = "Rejected Order Reason: Invalid Gtc (26)",
  [27] = "Rejected Order Reason: Invalid Round Lot Quantity Below Round Lot Requirements (27)",
  [28] = "Rejected Order Reason: Invalid Destination (28)",
  [29] = "Rejected Order Reason: Invalid Tif (29)",
  [30] = "Rejected Order Reason: Invalid Firmup (30)",
  [31] = "Rejected Order Reason: Invalid Minrate (31)",
  [32] = "Rejected Order Reason: Invalid Maxrate (32)",
  [33] = "Rejected Order Reason: Insufficient Value (33)",
  [34] = "Rejected Order Reason: Good Player Blocked (34)",
  [35] = "Rejected Order Reason: Invalid Conditional Type (35)",
  [36] = "Rejected Order Reason: Invalid Avd (36)",
  [37] = "Rejected Order Reason: Invalid Order Condition (37)",
  [38] = "Rejected Order Reason: Bad Tif With Order Condition (38)",
  [39] = "Rejected Order Reason: Bad Peg Type With Order Condition (39)",
  [40] = "Rejected Order Reason: Invalid Cross For Order Condition (40)",
  [41] = "Rejected Order Reason: Order Condition Not Allowed (41)",
  [100] = "Rejected Order Reason: Cancel Requested On Unknown Order (100)",
  [101] = "Rejected Order Reason: Cancel Requested On Order That Already Has A Pending Cancel (101)",
  [2561] = "Rejected Order Reason: Prm Order Entry Disabled (2561)",
  [2562] = "Rejected Order Reason: Prm Invalid Symbol (2562)",
  [2563] = "Rejected Order Reason: Prm Restricted Symbol (2563)",
  [2564] = "Rejected Order Reason: Prm Fails Price Check (2564)",
  [2565] = "Rejected Order Reason: Prm Market Orders Not Allowed (2565)",
  [2566] = "Rejected Order Reason: Prm Surpasses Max Order Share Threshold (2566)",
  [2567] = "Rejected Order Reason: Prm Surpasses Max Order Value Threshold (2567)",
  [2568] = "Rejected Order Reason: Prm Surpasses Notional Value Threshold Future Use (2568)",
  [2569] = "Rejected Order Reason: Prm Over Total Risk Value (2569)",
  [2570] = "Rejected Order Reason: Prm Over Daily Trade One Sided Value (2570)",
  [2571] = "Rejected Order Reason: Prm Over Daily Trade Total Value (2571)",
  [2572] = "Rejected Order Reason: Prm Over Daily Open Order One Sided Value (2572)",
  [2573] = "Rejected Order Reason: Prm Over Daily Open Order Total Value (2573)",
  [2574] = "Rejected Order Reason: Prm Market Price Order Moves Auction Price Too Far (2574)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.rejected_order_reason.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.rejected_order_reason.labels[value] or "Rejected Order Reason: Unknown("..value..")"
end

-- Dissect: Rejected Order Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.rejected_order_reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.rejected_order_reason.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.rejected_order_reason.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.rejected_order_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.rejected_order_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replace Pending Reason: Reason the order was pended

nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_pending_reason = {}

-- Size: Replace Pending Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_pending_reason.size = 1

-- Parse: Replace Pending Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_pending_reason.parse = TvbRange.string

-- Display: Replace Pending Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_pending_reason.display = function(value)
  return "Replace Pending Reason: "..value
end

-- Dissect: Replace Pending Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_pending_reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_pending_reason.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_pending_reason.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_pending_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.replace_pending_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

nasdaq_nordicequities_orderentry_ouch_v5_02_12.requested_sequence_number = {}

-- Size: Requested Sequence Number
nasdaq_nordicequities_orderentry_ouch_v5_02_12.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
nasdaq_nordicequities_orderentry_ouch_v5_02_12.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
nasdaq_nordicequities_orderentry_ouch_v5_02_12.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

nasdaq_nordicequities_orderentry_ouch_v5_02_12.requested_session = {}

-- Size: Requested Session
nasdaq_nordicequities_orderentry_ouch_v5_02_12.requested_session.size = 10

-- Display: Requested Session
nasdaq_nordicequities_orderentry_ouch_v5_02_12.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
nasdaq_nordicequities_orderentry_ouch_v5_02_12.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.requested_session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Restate Reason: The reason for this order being restated

nasdaq_nordicequities_orderentry_ouch_v5_02_12.restate_reason = {}

-- Size: Restate Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.restate_reason.size = 1

-- Parse: Restate Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.restate_reason.parse = TvbRange.string

-- Display: Restate Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.restate_reason.labels = {
  ["R"] = "Restate Reason: Refresh Of Display (R)",
  ["P"] = "Restate Reason: Update Of Displayed Price (P)",
  ["B"] = "Restate Reason: Posted In Lit Orderbook (B)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.restate_reason.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.restate_reason.labels[value] or "Restate Reason: Unknown("..value..")"
end

-- Dissect: Restate Reason
nasdaq_nordicequities_orderentry_ouch_v5_02_12.restate_reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.restate_reason.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.restate_reason.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.restate_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.restate_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Secondary Order Reference Number Value: Alternative order reference used on the market data feeds

nasdaq_nordicequities_orderentry_ouch_v5_02_12.secondary_order_reference_number_value = {}

-- Size: Secondary Order Reference Number Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.secondary_order_reference_number_value.size = 8

-- Parse: Secondary Order Reference Number Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.secondary_order_reference_number_value.parse = TvbRange.uint64

-- Display: Secondary Order Reference Number Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.secondary_order_reference_number_value.display = function(value)
  return "Secondary Order Reference Number Value: "..value
end

-- Dissect: Secondary Order Reference Number Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.secondary_order_reference_number_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.secondary_order_reference_number_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.secondary_order_reference_number_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.secondary_order_reference_number_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.secondary_order_reference_number_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequenced Message Type: Value identifying sequenced message type

nasdaq_nordicequities_orderentry_ouch_v5_02_12.sequenced_message_type = {}

-- Size: Sequenced Message Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.sequenced_message_type.labels = {
  ["S"] = "Sequenced Message Type: System Event Message (S)",
  ["A"] = "Sequenced Message Type: Order Accepted Message (A)",
  ["U"] = "Sequenced Message Type: Order Replaced Message (U)",
  ["C"] = "Sequenced Message Type: Cancelled Order Message (C)",
  ["P"] = "Sequenced Message Type: Cancel Pending Message (P)",
  ["N"] = "Sequenced Message Type: Replace Pending Message (N)",
  ["E"] = "Sequenced Message Type: Executed Order Message (E)",
  ["B"] = "Sequenced Message Type: Broken Trade Message (B)",
  ["J"] = "Sequenced Message Type: Rejected Order Message (J)",
  ["I"] = "Sequenced Message Type: Cancel Rejected Message (I)",
  ["T"] = "Sequenced Message Type: Order Restated Message (T)",
  ["W"] = "Sequenced Message Type: Mmo Refresh Request Message (W)",
  ["Q"] = "Sequenced Message Type: Account Query Response Message (Q)",
  ["G"] = "Sequenced Message Type: Gtc Cancelled Message (G)",
  ["R"] = "Sequenced Message Type: Response To Mmi Notification Message (R)",
  ["M"] = "Sequenced Message Type: Pending Order Message (M)",
  ["D"] = "Sequenced Message Type: Stream Status Message (D)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.sequenced_message_type.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.sequenced_message_type.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Server Packet Type: Code identifying this packet type sent by the server

nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet_type = {}

-- Size: Server Packet Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet_type.size = 1

-- Parse: Server Packet Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["A"] = "Packet Type: Login Accepted Packet (A)",
  ["J"] = "Packet Type: Login Rejected Packet (J)",
  ["S"] = "Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Packet Type: Server Heartbeat Packet (H)",
  ["Z"] = "Packet Type: End Of Session Packet (Z)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet_type.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet_type.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Status: Whether the stream is on or off

nasdaq_nordicequities_orderentry_ouch_v5_02_12.status = {}

-- Size: Status
nasdaq_nordicequities_orderentry_ouch_v5_02_12.status.size = 1

-- Parse: Status
nasdaq_nordicequities_orderentry_ouch_v5_02_12.status.parse = TvbRange.string

-- Display: Status
nasdaq_nordicequities_orderentry_ouch_v5_02_12.status.labels = {
  ["O"] = "Status: Stream On (O)",
  ["X"] = "Status: Stream Off (X)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.status.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.status.labels[value] or "Status: Unknown("..value..")"
end

-- Dissect: Status
nasdaq_nordicequities_orderentry_ouch_v5_02_12.status.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.status.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.status.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stp Action Value: Action taken when self trade prevention triggers

nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_action_value = {}

-- Size: Stp Action Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_action_value.size = 1

-- Parse: Stp Action Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_action_value.parse = TvbRange.string

-- Display: Stp Action Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_action_value.labels = {
  ["1"] = "Stp Action Value: Cancel Passive Order (1)",
  ["2"] = "Stp Action Value: Cancel Aggressive Order (2)",
  ["3"] = "Stp Action Value: Cancel Both Orders (3)",
  ["4"] = "Stp Action Value: Create A Transfer Transaction (4)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_action_value.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_action_value.labels[value] or "Stp Action Value: Unknown("..value..")"
end

-- Dissect: Stp Action Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_action_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_action_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_action_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_action_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.stp_action_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stp Level Value: Scope of self trade prevention for the order

nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_level_value = {}

-- Size: Stp Level Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_level_value.size = 1

-- Parse: Stp Level Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_level_value.parse = TvbRange.string

-- Display: Stp Level Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_level_value.labels = {
  ["1"] = "Stp Level Value: Mpid And Trader (1)",
  ["2"] = "Stp Level Value: Mpid (2)",
  ["3"] = "Stp Level Value: Specified Trader Group (3)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_level_value.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_level_value.labels[value] or "Stp Level Value: Unknown("..value..")"
end

-- Dissect: Stp Level Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_level_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_level_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_level_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_level_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.stp_level_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stp Trader Group Value: Client defined trader group for self trade prevention

nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_trader_group_value = {}

-- Size: Stp Trader Group Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_trader_group_value.size = 2

-- Display: Stp Trader Group Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_trader_group_value.display = function(value)
  return "Stp Trader Group Value: "..value
end

-- Dissect: Stp Trader Group Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_trader_group_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_trader_group_value.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_trader_group_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.stp_trader_group_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tag: Identifies the appendage carried by this element

nasdaq_nordicequities_orderentry_ouch_v5_02_12.tag = {}

-- Size: Tag
nasdaq_nordicequities_orderentry_ouch_v5_02_12.tag.size = 1

-- Parse: Tag
nasdaq_nordicequities_orderentry_ouch_v5_02_12.tag.parse = TvbRange.uint

-- Display: Tag
nasdaq_nordicequities_orderentry_ouch_v5_02_12.tag.display = function(value)
  return "Tag: "..value
end

-- Dissect: Tag
nasdaq_nordicequities_orderentry_ouch_v5_02_12.tag.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.tag.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.tag.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.tag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.tag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Target Strategy Value: The target strategy of the PureStream order

nasdaq_nordicequities_orderentry_ouch_v5_02_12.target_strategy_value = {}

-- Size: Target Strategy Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.target_strategy_value.size = 1

-- Parse: Target Strategy Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.target_strategy_value.parse = TvbRange.string

-- Display: Target Strategy Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.target_strategy_value.labels = {
  ["0"] = "Target Strategy Value: Rate 5 To 15 Percent (0)",
  ["1"] = "Target Strategy Value: Rate 5 To 30 Percent (1)",
  ["5"] = "Target Strategy Value: Rate 10 To 200 Percent (5)",
  ["C"] = "Target Strategy Value: Custom (C)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.target_strategy_value.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.target_strategy_value.labels[value] or "Target Strategy Value: Unknown("..value..")"
end

-- Dissect: Target Strategy Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.target_strategy_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.target_strategy_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.target_strategy_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.target_strategy_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.target_strategy_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time In Force Value: How long the order remains live

nasdaq_nordicequities_orderentry_ouch_v5_02_12.time_in_force_value = {}

-- Size: Time In Force Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.time_in_force_value.size = 1

-- Parse: Time In Force Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.time_in_force_value.parse = TvbRange.string

-- Display: Time In Force Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.time_in_force_value.labels = {
  ["0"] = "Time In Force Value: Day (0)",
  ["1"] = "Time In Force Value: Gtc Good Till Cancelled (1)",
  ["3"] = "Time In Force Value: Ioc Immediate Or Cancel (3)",
  ["6"] = "Time In Force Value: Gtt Good Till Time (6)",
  ["B"] = "Time In Force Value: Gfa Good For Auction (B)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.time_in_force_value.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.time_in_force_value.labels[value] or "Time In Force Value: Unknown("..value..")"
end

-- Dissect: Time In Force Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.time_in_force_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.time_in_force_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.time_in_force_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.time_in_force_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.time_in_force_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Timestamp: Nanoseconds past midnight

nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp = {}

-- Size: Timestamp
nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.size = 8

-- Parse: Timestamp
nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.parse = TvbRange.uint64

-- Display: Timestamp
nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Timestamp
nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.timestamp, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading At Closing Price Value: Whether the order participates in trading at closing price

nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_at_closing_price_value = {}

-- Size: Trading At Closing Price Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_at_closing_price_value.size = 1

-- Parse: Trading At Closing Price Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_at_closing_price_value.parse = TvbRange.string

-- Display: Trading At Closing Price Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_at_closing_price_value.labels = {
  ["Y"] = "Trading At Closing Price Value: Participate In Trading At Closing Price (Y)",
  ["N"] = "Trading At Closing Price Value: Do Not Participate In Trading At Closing Price (N)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_at_closing_price_value.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_at_closing_price_value.labels[value] or "Trading At Closing Price Value: Unknown("..value..")"
end

-- Dissect: Trading At Closing Price Value
nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_at_closing_price_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_at_closing_price_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_at_closing_price_value.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_at_closing_price_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.trading_at_closing_price_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Mode: Market model typology level 2

nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_mode = {}

-- Size: Trading Mode
nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_mode.size = 1

-- Parse: Trading Mode
nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_mode.parse = TvbRange.string

-- Display: Trading Mode
nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_mode.labels = {
  ["O"] = "Trading Mode: Opening Auction (O)",
  ["K"] = "Trading Mode: Closing Auction (K)",
  ["I"] = "Trading Mode: Scheduled Intraday Auction (I)",
  ["U"] = "Trading Mode: Unscheduled Auction (U)",
  ["2"] = "Trading Mode: Continuous Trading (2)",
  ["3"] = "Trading Mode: At Market Close Trading (3)",
  ["P"] = "Trading Mode: On Demand Auction (P)",
  ["5"] = "Trading Mode: Trade Reporting On Exchange (5)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_mode.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_mode.labels[value] or "Trading Mode: Unknown("..value..")"
end

-- Dissect: Trading Mode
nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_mode.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_mode.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_mode.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_mode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.trading_mode, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transaction Category: Market model typology level 3.1

nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_category = {}

-- Size: Transaction Category
nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_category.size = 1

-- Parse: Transaction Category
nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_category.parse = TvbRange.string

-- Display: Transaction Category
nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_category.labels = {
  ["D"] = "Transaction Category: Dark Trade (D)",
  ["-"] = "Transaction Category: None Apply (-)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_category.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_category.labels[value] or "Transaction Category: Unknown("..value..")"
end

-- Dissect: Transaction Category
nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_category.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_category.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_category.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.transaction_category, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transaction Type Algo Indicator: Market model typology level 3.9

nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_type_algo_indicator = {}

-- Size: Transaction Type Algo Indicator
nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_type_algo_indicator.size = 1

-- Parse: Transaction Type Algo Indicator
nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_type_algo_indicator.parse = TvbRange.string

-- Display: Transaction Type Algo Indicator
nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_type_algo_indicator.labels = {
  ["H"] = "Transaction Type Algo Indicator: Algorithmic Trade (H)",
  ["-"] = "Transaction Type Algo Indicator: No Algorithmic Trade (-)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_type_algo_indicator.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_type_algo_indicator.labels[value] or "Transaction Type Algo Indicator: Unknown("..value..")"
end

-- Dissect: Transaction Type Algo Indicator
nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_type_algo_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_type_algo_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_type_algo_indicator.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_type_algo_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.transaction_type_algo_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transaction Type Benchmark Or Reference Price Indicator: Market model typology level 3.5

nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_type_benchmark_or_reference_price_indicator = {}

-- Size: Transaction Type Benchmark Or Reference Price Indicator
nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_type_benchmark_or_reference_price_indicator.size = 1

-- Parse: Transaction Type Benchmark Or Reference Price Indicator
nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_type_benchmark_or_reference_price_indicator.parse = TvbRange.string

-- Display: Transaction Type Benchmark Or Reference Price Indicator
nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_type_benchmark_or_reference_price_indicator.labels = {
  ["B"] = "Transaction Type Benchmark Or Reference Price Indicator: Benchmark Trade (B)",
  ["S"] = "Transaction Type Benchmark Or Reference Price Indicator: Reference Price Trade (S)",
  ["-"] = "Transaction Type Benchmark Or Reference Price Indicator: Not A Benchmark Or Reference Price Trade (-)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_type_benchmark_or_reference_price_indicator.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_type_benchmark_or_reference_price_indicator.labels[value] or "Transaction Type Benchmark Or Reference Price Indicator: Unknown("..value..")"
end

-- Dissect: Transaction Type Benchmark Or Reference Price Indicator
nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_type_benchmark_or_reference_price_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_type_benchmark_or_reference_price_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_type_benchmark_or_reference_price_indicator.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_type_benchmark_or_reference_price_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.transaction_type_benchmark_or_reference_price_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unsequenced Message Type: Value identifying unsequenced message type

nasdaq_nordicequities_orderentry_ouch_v5_02_12.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.unsequenced_message_type.labels = {
  ["O"] = "Unsequenced Message Type: Enter Order Message (O)",
  ["U"] = "Unsequenced Message Type: Replace Order Message (U)",
  ["X"] = "Unsequenced Message Type: Cancel Order Message (X)",
  ["Q"] = "Unsequenced Message Type: Account Query Message (Q)",
  ["M"] = "Unsequenced Message Type: Mmi Notification Request Message (M)",
}

nasdaq_nordicequities_orderentry_ouch_v5_02_12.unsequenced_message_type.display = function(value)
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.unsequenced_message_type.labels[value] or "Unsequenced Message Type: Unknown("..value..")"
end

-- Dissect: Unsequenced Message Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.unsequenced_message_type.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- User: Name of responsible trader

nasdaq_nordicequities_orderentry_ouch_v5_02_12.user = {}

-- Size: User
nasdaq_nordicequities_orderentry_ouch_v5_02_12.user.size = 6

-- Display: User
nasdaq_nordicequities_orderentry_ouch_v5_02_12.user.display = function(value)
  return "User: "..value
end

-- Dissect: User
nasdaq_nordicequities_orderentry_ouch_v5_02_12.user.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.user, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- User Ref Num: Sequence number, unique and strictly increasing for the day

nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num = {}

-- Size: User Ref Num
nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.size = 4

-- Parse: User Ref Num
nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.parse = TvbRange.uint

-- Display: User Ref Num
nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.display = function(value)
  return "User Ref Num: "..value
end

-- Dissect: User Ref Num
nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.user_ref_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Username: Session username

nasdaq_nordicequities_orderentry_ouch_v5_02_12.username = {}

-- Size: Username
nasdaq_nordicequities_orderentry_ouch_v5_02_12.username.size = 6

-- Display: Username
nasdaq_nordicequities_orderentry_ouch_v5_02_12.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
nasdaq_nordicequities_orderentry_ouch_v5_02_12.username.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.username, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq NordicEquities OrderEntry Ouch 5.02.12
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- End Of Session: SoupBinTCP server signals end of session; client may now disconnect. Carries no
-- payload

nasdaq_nordicequities_orderentry_ouch_v5_02_12.end_of_session = {}

-- Display: End Of Session
nasdaq_nordicequities_orderentry_ouch_v5_02_12.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_nordicequities_orderentry_ouch_v5_02_12.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Server Heartbeat: SoupBinTCP server sends a heartbeat to indicate the connection is alive;
-- carries no payload

nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_heartbeat = {}

-- Display: Server Heartbeat
nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Stream Status Message: Sent whenever an indication of interest changes its streaming

nasdaq_nordicequities_orderentry_ouch_v5_02_12.stream_status_message = {}

-- Size: Stream Status Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stream_status_message.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.cum_rate.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.status.size

-- Display: Stream Status Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stream_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stream Status Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stream_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.dissect(buffer, index, packet, parent)

  -- User Ref Num: UserRefNum
  index, user_ref_num = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.dissect(buffer, index, packet, parent)

  -- Cum Rate: Integer
  index, cum_rate = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cum_rate.dissect(buffer, index, packet, parent)

  -- Status: Alpha
  index, status = nasdaq_nordicequities_orderentry_ouch_v5_02_12.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stream Status Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stream_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.stream_status_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.stream_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.stream_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.stream_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Pending Order Message: An order is pending while the system processes it

nasdaq_nordicequities_orderentry_ouch_v5_02_12.pending_order_message = {}

-- Size: Pending Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.pending_order_message.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.pending_order_reason.size

-- Display: Pending Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.pending_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Pending Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.pending_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.dissect(buffer, index, packet, parent)

  -- User Ref Num: UserRefNum
  index, user_ref_num = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.dissect(buffer, index, packet, parent)

  -- Pending Order Reason: Alpha
  index, pending_order_reason = nasdaq_nordicequities_orderentry_ouch_v5_02_12.pending_order_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Pending Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.pending_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.pending_order_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.pending_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.pending_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.pending_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Firm

nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm = {}

-- Size: Firm
nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_value.size

-- Display: Firm
nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm.display = function(packet, parent, value, length)
  -- Check if struct has text
  if value == nil or value == '' then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Firm
nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Firm Value: Alpha
  index, firm_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_value.dissect(buffer, index, packet, parent)

  -- Struct text: the bytes the fields covered, trimmed at the first null
  local firm = ''
  if index > offset then
    local text = buffer(offset, index - offset)
    local tail = buffer(index - 1, 1):uint()
    if tail == 0 then
      firm = text:stringz()
    else
      firm = text:string()
    end
  end

  return index, firm
end

-- Dissect: Firm
nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.firm, buffer(offset, 0))
    local index, value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Response To Mmi Notification Message: Response to a market making instruction notification

nasdaq_nordicequities_orderentry_ouch_v5_02_12.response_to_mmi_notification_message = {}

-- Size: Response To Mmi Notification Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.response_to_mmi_notification_message.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_book.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.instruction.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.add_or_remove.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.user.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.instruction_status.size

-- Display: Response To Mmi Notification Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.response_to_mmi_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Response To Mmi Notification Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.response_to_mmi_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.dissect(buffer, index, packet, parent)

  -- User Ref Num: UserRefNum
  index, user_ref_num = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.dissect(buffer, index, packet, parent)

  -- Order Book: Integer
  index, order_book = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_book.dissect(buffer, index, packet, parent)

  -- Instruction: Alpha-numeric
  index, instruction = nasdaq_nordicequities_orderentry_ouch_v5_02_12.instruction.dissect(buffer, index, packet, parent)

  -- Add Or Remove: Alpha
  index, add_or_remove = nasdaq_nordicequities_orderentry_ouch_v5_02_12.add_or_remove.dissect(buffer, index, packet, parent)

  -- Firm: Struct of 1 fields
  index, firm = nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm.dissect(buffer, index, packet, parent)

  -- User: Alpha-numeric
  index, user = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user.dissect(buffer, index, packet, parent)

  -- Instruction Status: Alpha-numeric
  index, instruction_status = nasdaq_nordicequities_orderentry_ouch_v5_02_12.instruction_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Response To Mmi Notification Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.response_to_mmi_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.response_to_mmi_notification_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.response_to_mmi_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.response_to_mmi_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.response_to_mmi_notification_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Original Order Reference Number

nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_reference_number = {}

-- Size: Original Order Reference Number
nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_reference_number.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_reference_number_value.size

-- Display: Original Order Reference Number
nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_reference_number.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Original Order Reference Number
nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_reference_number.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Original Order Reference Number Value: Integer
  index, original_order_reference_number_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_reference_number_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Original Order Reference Number
nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_reference_number.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.original_order_reference_number, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_reference_number.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_reference_number.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_reference_number.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Original Order Entry Date

nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_entry_date = {}

-- Size: Original Order Entry Date
nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_entry_date.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_entry_date_value.size

-- Display: Original Order Entry Date
nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_entry_date.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Original Order Entry Date
nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_entry_date.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Original Order Entry Date Value: Date
  index, original_order_entry_date_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_entry_date_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Original Order Entry Date
nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_entry_date.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.original_order_entry_date, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_entry_date.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_entry_date.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_entry_date.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Gtc Cancelled Message: A Gtc order could not be restated in the morning

nasdaq_nordicequities_orderentry_ouch_v5_02_12.gtc_cancelled_message = {}

-- Size: Gtc Cancelled Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.gtc_cancelled_message.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_entry_date.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_reference_number.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.reason.size

-- Display: Gtc Cancelled Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.gtc_cancelled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Gtc Cancelled Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.gtc_cancelled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.dissect(buffer, index, packet, parent)

  -- Original Order Entry Date: Struct of 1 fields
  index, original_order_entry_date = nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_entry_date.dissect(buffer, index, packet, parent)

  -- Original Order Reference Number: Struct of 1 fields
  index, original_order_reference_number = nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_reference_number.dissect(buffer, index, packet, parent)

  -- Reason: Integer
  index, reason = nasdaq_nordicequities_orderentry_ouch_v5_02_12.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Gtc Cancelled Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.gtc_cancelled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.gtc_cancelled_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.gtc_cancelled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.gtc_cancelled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.gtc_cancelled_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Account Query Response Message: Indicates the next available UserRefNum

nasdaq_nordicequities_orderentry_ouch_v5_02_12.account_query_response_message = {}

-- Size: Account Query Response Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.account_query_response_message.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.next_user_ref_num.size

-- Display: Account Query Response Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.account_query_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Account Query Response Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.account_query_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.dissect(buffer, index, packet, parent)

  -- Next User Ref Num: UserRefNum
  index, next_user_ref_num = nasdaq_nordicequities_orderentry_ouch_v5_02_12.next_user_ref_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Account Query Response Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.account_query_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.account_query_response_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.account_query_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.account_query_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.account_query_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mmo Refresh Request Message: Requests a market maker order refresh

nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmo_refresh_request_message = {}

-- Size: Mmo Refresh Request Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmo_refresh_request_message.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_book.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmo_refresh_reason.size

-- Display: Mmo Refresh Request Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmo_refresh_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mmo Refresh Request Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmo_refresh_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.dissect(buffer, index, packet, parent)

  -- Firm: Struct of 1 fields
  index, firm = nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm.dissect(buffer, index, packet, parent)

  -- Order Book: Integer
  index, order_book = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_book.dissect(buffer, index, packet, parent)

  -- Mmo Refresh Reason: Alpha
  index, mmo_refresh_reason = nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmo_refresh_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mmo Refresh Request Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmo_refresh_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.mmo_refresh_request_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmo_refresh_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmo_refresh_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmo_refresh_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Firm Up Id: Firm-Up ID

nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_up_id = {}

-- Size: Firm Up Id
nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_up_id.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_up_id_value.size

-- Display: Firm Up Id
nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_up_id.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Firm Up Id
nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_up_id.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Firm Up Id Value: Integer
  index, firm_up_id_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_up_id_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Firm Up Id
nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_up_id.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.firm_up_id, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_up_id.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_up_id.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_up_id.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Conditional Type

nasdaq_nordicequities_orderentry_ouch_v5_02_12.conditional_type = {}

-- Size: Conditional Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.conditional_type.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.conditional_type_value.size

-- Display: Conditional Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.conditional_type.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Conditional Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.conditional_type.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Conditional Type Value: Alpha
  index, conditional_type_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.conditional_type_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Conditional Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.conditional_type.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.conditional_type, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.conditional_type.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.conditional_type.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.conditional_type.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Max Rate

nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_rate = {}

-- Size: Max Rate
nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_rate.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_rate_value.size

-- Display: Max Rate
nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_rate.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Max Rate
nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_rate.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Max Rate Value: Integer
  index, max_rate_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_rate_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Max Rate
nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_rate.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.max_rate, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_rate.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_rate.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_rate.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Min Rate

nasdaq_nordicequities_orderentry_ouch_v5_02_12.min_rate = {}

-- Size: Min Rate
nasdaq_nordicequities_orderentry_ouch_v5_02_12.min_rate.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.min_rate_value.size

-- Display: Min Rate
nasdaq_nordicequities_orderentry_ouch_v5_02_12.min_rate.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Min Rate
nasdaq_nordicequities_orderentry_ouch_v5_02_12.min_rate.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Min Rate Value: Integer
  index, min_rate_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.min_rate_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Min Rate
nasdaq_nordicequities_orderentry_ouch_v5_02_12.min_rate.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.min_rate, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.min_rate.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.min_rate.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.min_rate.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Target Strategy

nasdaq_nordicequities_orderentry_ouch_v5_02_12.target_strategy = {}

-- Size: Target Strategy
nasdaq_nordicequities_orderentry_ouch_v5_02_12.target_strategy.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.target_strategy_value.size

-- Display: Target Strategy
nasdaq_nordicequities_orderentry_ouch_v5_02_12.target_strategy.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Target Strategy
nasdaq_nordicequities_orderentry_ouch_v5_02_12.target_strategy.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Target Strategy Value: Alpha
  index, target_strategy_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.target_strategy_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Target Strategy
nasdaq_nordicequities_orderentry_ouch_v5_02_12.target_strategy.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.target_strategy, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.target_strategy.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.target_strategy.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.target_strategy.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Customer Order Capacity

nasdaq_nordicequities_orderentry_ouch_v5_02_12.customer_order_capacity = {}

-- Size: Customer Order Capacity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.customer_order_capacity.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.customer_order_capacity_value.size

-- Display: Customer Order Capacity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.customer_order_capacity.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Customer Order Capacity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.customer_order_capacity.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Customer Order Capacity Value: Alpha
  index, customer_order_capacity_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.customer_order_capacity_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Customer Order Capacity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.customer_order_capacity.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.customer_order_capacity, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.customer_order_capacity.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.customer_order_capacity.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.customer_order_capacity.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cumulative Quantity

nasdaq_nordicequities_orderentry_ouch_v5_02_12.cumulative_quantity = {}

-- Size: Cumulative Quantity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cumulative_quantity.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.cumulative_quantity_value.size

-- Display: Cumulative Quantity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cumulative_quantity.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cumulative Quantity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cumulative_quantity.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cumulative Quantity Value: Integer
  index, cumulative_quantity_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cumulative_quantity_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cumulative Quantity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cumulative_quantity.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.cumulative_quantity, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cumulative_quantity.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cumulative_quantity.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.cumulative_quantity.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Condition

nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_condition = {}

-- Size: Order Condition
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_condition.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_condition_value.size

-- Display: Order Condition
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_condition.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Condition
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_condition.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Condition Value: Alpha
  index, order_condition_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_condition_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Condition
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_condition.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.order_condition, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_condition.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_condition.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_condition.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trading At Closing Price

nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_at_closing_price = {}

-- Size: Trading At Closing Price
nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_at_closing_price.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_at_closing_price_value.size

-- Display: Trading At Closing Price
nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_at_closing_price.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading At Closing Price
nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_at_closing_price.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trading At Closing Price Value: Alpha
  index, trading_at_closing_price_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_at_closing_price_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading At Closing Price
nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_at_closing_price.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.trading_at_closing_price, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_at_closing_price.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_at_closing_price.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_at_closing_price.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Time In Force

nasdaq_nordicequities_orderentry_ouch_v5_02_12.time_in_force = {}

-- Size: Time In Force
nasdaq_nordicequities_orderentry_ouch_v5_02_12.time_in_force.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.time_in_force_value.size

-- Display: Time In Force
nasdaq_nordicequities_orderentry_ouch_v5_02_12.time_in_force.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Time In Force
nasdaq_nordicequities_orderentry_ouch_v5_02_12.time_in_force.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time In Force Value: Alphanumeric
  index, time_in_force_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.time_in_force_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Time In Force
nasdaq_nordicequities_orderentry_ouch_v5_02_12.time_in_force.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.time_in_force, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.time_in_force.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.time_in_force.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.time_in_force.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Stp Trader Group

nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_trader_group = {}

-- Size: Stp Trader Group
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_trader_group.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_trader_group_value.size

-- Display: Stp Trader Group
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_trader_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stp Trader Group
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_trader_group.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stp Trader Group Value: Alphanumeric
  index, stp_trader_group_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_trader_group_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stp Trader Group
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_trader_group.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.stp_trader_group, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_trader_group.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_trader_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_trader_group.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Stp Level

nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_level = {}

-- Size: Stp Level
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_level.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_level_value.size

-- Display: Stp Level
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_level.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stp Level
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_level.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stp Level Value: Alphanumeric
  index, stp_level_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_level_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stp Level
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_level.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.stp_level, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_level.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_level.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_level.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Stp Action

nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_action = {}

-- Size: Stp Action
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_action.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_action_value.size

-- Display: Stp Action
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_action.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stp Action
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_action.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stp Action Value: Alphanumeric
  index, stp_action_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_action_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stp Action
nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_action.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.stp_action, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_action.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_action.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_action.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Secondary Order Reference Number

nasdaq_nordicequities_orderentry_ouch_v5_02_12.secondary_order_reference_number = {}

-- Size: Secondary Order Reference Number
nasdaq_nordicequities_orderentry_ouch_v5_02_12.secondary_order_reference_number.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.secondary_order_reference_number_value.size

-- Display: Secondary Order Reference Number
nasdaq_nordicequities_orderentry_ouch_v5_02_12.secondary_order_reference_number.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Secondary Order Reference Number
nasdaq_nordicequities_orderentry_ouch_v5_02_12.secondary_order_reference_number.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Secondary Order Reference Number Value: Integer
  index, secondary_order_reference_number_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.secondary_order_reference_number_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Secondary Order Reference Number
nasdaq_nordicequities_orderentry_ouch_v5_02_12.secondary_order_reference_number.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.secondary_order_reference_number, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.secondary_order_reference_number.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.secondary_order_reference_number.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.secondary_order_reference_number.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Random Reserve

nasdaq_nordicequities_orderentry_ouch_v5_02_12.random_reserve = {}

-- Size: Random Reserve
nasdaq_nordicequities_orderentry_ouch_v5_02_12.random_reserve.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.random_reserve_value.size

-- Display: Random Reserve
nasdaq_nordicequities_orderentry_ouch_v5_02_12.random_reserve.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Random Reserve
nasdaq_nordicequities_orderentry_ouch_v5_02_12.random_reserve.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Random Reserve Value: Integer
  index, random_reserve_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.random_reserve_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Random Reserve
nasdaq_nordicequities_orderentry_ouch_v5_02_12.random_reserve.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.random_reserve, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.random_reserve.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.random_reserve.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.random_reserve.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Peg Type

nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_type = {}

-- Size: Peg Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_type.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_type_value.size

-- Display: Peg Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_type.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Peg Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_type.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Peg Type Value: Alpha
  index, peg_type_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_type_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Peg Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_type.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.peg_type, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_type.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_type.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_type.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Peg Difference

nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_difference = {}

-- Size: Peg Difference
nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_difference.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_difference_value.size

-- Display: Peg Difference
nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_difference.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Peg Difference
nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_difference.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Peg Difference Value: Signed Integer
  index, peg_difference_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_difference_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Peg Difference
nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_difference.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.peg_difference, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_difference.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_difference.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_difference.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Reference

nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference = {}

-- Size: Order Reference
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference_value.size

-- Display: Order Reference
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Reference
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Reference Value: Alpha
  index, order_reference_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Reference
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.order_reference, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Minimum Quantity

nasdaq_nordicequities_orderentry_ouch_v5_02_12.minimum_quantity = {}

-- Size: Minimum Quantity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.minimum_quantity.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.minimum_quantity_value.size

-- Display: Minimum Quantity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.minimum_quantity.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Minimum Quantity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.minimum_quantity.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Minimum Quantity Value: Integer
  index, minimum_quantity_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.minimum_quantity_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Minimum Quantity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.minimum_quantity.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.minimum_quantity, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.minimum_quantity.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.minimum_quantity.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.minimum_quantity.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Max Floor

nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_floor = {}

-- Size: Max Floor
nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_floor.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_floor_value.size

-- Display: Max Floor
nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_floor.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Max Floor
nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_floor.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Max Floor Value: Integer
  index, max_floor_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_floor_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Max Floor
nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_floor.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.max_floor, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_floor.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_floor.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_floor.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Liquidity Provision Indicator

nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_provision_indicator = {}

-- Size: Liquidity Provision Indicator
nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_provision_indicator.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_provision_indicator_value.size

-- Display: Liquidity Provision Indicator
nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_provision_indicator.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Liquidity Provision Indicator
nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_provision_indicator.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Liquidity Provision Indicator Value: Alpha
  index, liquidity_provision_indicator_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_provision_indicator_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Liquidity Provision Indicator
nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_provision_indicator.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.liquidity_provision_indicator, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_provision_indicator.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_provision_indicator.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_provision_indicator.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Expire Time

nasdaq_nordicequities_orderentry_ouch_v5_02_12.expire_time = {}

-- Size: Expire Time
nasdaq_nordicequities_orderentry_ouch_v5_02_12.expire_time.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.expire_time_value.size

-- Display: Expire Time
nasdaq_nordicequities_orderentry_ouch_v5_02_12.expire_time.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Expire Time
nasdaq_nordicequities_orderentry_ouch_v5_02_12.expire_time.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Expire Time Value: Integer
  index, expire_time_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.expire_time_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Expire Time
nasdaq_nordicequities_orderentry_ouch_v5_02_12.expire_time.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.expire_time, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.expire_time.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.expire_time.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.expire_time.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Display Quantity

nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_quantity = {}

-- Size: Display Quantity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_quantity.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_quantity_value.size

-- Display: Display Quantity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_quantity.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Display Quantity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_quantity.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Display Quantity Value: Integer
  index, display_quantity_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_quantity_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Display Quantity
nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_quantity.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.display_quantity, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_quantity.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_quantity.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_quantity.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Display Price

nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_price = {}

-- Size: Display Price
nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_price.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_price_value.size

-- Display: Display Price
nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_price.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Display Price
nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_price.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Display Price Value: Price
  index, display_price_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_price_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Display Price
nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_price.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.display_price, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_price.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_price.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_price.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Display

nasdaq_nordicequities_orderentry_ouch_v5_02_12.display = {}

-- Size: Display
nasdaq_nordicequities_orderentry_ouch_v5_02_12.display.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_value.size

-- Display: Display
nasdaq_nordicequities_orderentry_ouch_v5_02_12.display.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Display
nasdaq_nordicequities_orderentry_ouch_v5_02_12.display.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Display Value: Alpha
  index, display_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Display
nasdaq_nordicequities_orderentry_ouch_v5_02_12.display.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.display, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.display.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.display.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.display.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Dea Indicator

nasdaq_nordicequities_orderentry_ouch_v5_02_12.dea_indicator = {}

-- Size: Dea Indicator
nasdaq_nordicequities_orderentry_ouch_v5_02_12.dea_indicator.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.dea_indicator_value.size

-- Display: Dea Indicator
nasdaq_nordicequities_orderentry_ouch_v5_02_12.dea_indicator.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Dea Indicator
nasdaq_nordicequities_orderentry_ouch_v5_02_12.dea_indicator.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dea Indicator Value: Alpha
  index, dea_indicator_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.dea_indicator_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Dea Indicator
nasdaq_nordicequities_orderentry_ouch_v5_02_12.dea_indicator.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.dea_indicator, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.dea_indicator.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.dea_indicator.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.dea_indicator.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cross Type

nasdaq_nordicequities_orderentry_ouch_v5_02_12.cross_type = {}

-- Size: Cross Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cross_type.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.cross_type_value.size

-- Display: Cross Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cross_type.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cross Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cross_type.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cross Type Value: Alpha
  index, cross_type_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cross_type_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cross Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cross_type.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.cross_type, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cross_type.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cross_type.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.cross_type.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Reference

nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_reference = {}

-- Size: Client Reference
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_reference.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_reference_value.size

-- Display: Client Reference
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_reference.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Reference
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_reference.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Reference Value: Alpha
  index, client_reference_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_reference_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Reference
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_reference.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.client_reference, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_reference.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_reference.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_reference.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Clearing Firm

nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_firm = {}

-- Size: Clearing Firm
nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_firm.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_firm_value.size

-- Display: Clearing Firm
nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_firm.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Clearing Firm
nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_firm.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Clearing Firm Value: Alpha
  index, clearing_firm_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_firm_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Clearing Firm
nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_firm.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.clearing_firm, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_firm.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_firm.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_firm.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Clearing Account Type

nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_type = {}

-- Size: Clearing Account Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_type.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_type_value.size

-- Display: Clearing Account Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_type.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Clearing Account Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_type.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Clearing Account Type Value: Alphanumeric
  index, clearing_account_type_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_type_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Clearing Account Type
nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_type.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.clearing_account_type, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_type.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_type.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_type.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Clearing Account

nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account = {}

-- Size: Clearing Account
nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_value.size

-- Display: Clearing Account
nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Clearing Account
nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Clearing Account Value: Alpha
  index, clearing_account_value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Clearing Account
nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.clearing_account, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Value Payload: Branch

nasdaq_nordicequities_orderentry_ouch_v5_02_12.value_payload = {}

-- Dispatch: Value Payload
nasdaq_nordicequities_orderentry_ouch_v5_02_12.value_payload.dispatch = {
  [1] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account.dissect,
  [2] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_account_type.dissect,
  [3] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.clearing_firm.dissect,
  [4] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_reference.dissect,
  [5] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cross_type.dissect,
  [6] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.dea_indicator.dissect,
  [7] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.display.dissect,
  [8] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_price.dissect,
  [9] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.display_quantity.dissect,
  [10] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.expire_time.dissect,
  [11] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm.dissect,
  [12] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_provision_indicator.dissect,
  [13] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_floor.dissect,
  [14] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.minimum_quantity.dissect,
  [15] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference.dissect,
  [16] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_entry_date.dissect,
  [17] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.original_order_reference_number.dissect,
  [18] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_difference.dissect,
  [19] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.peg_type.dissect,
  [20] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.random_reserve.dissect,
  [21] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.secondary_order_reference_number.dissect,
  [22] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_action.dissect,
  [23] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_level.dissect,
  [24] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.stp_trader_group.dissect,
  [25] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.time_in_force.dissect,
  [26] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_at_closing_price.dissect,
  [27] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_condition.dissect,
  [28] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cumulative_quantity.dissect,
  [29] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.customer_order_capacity.dissect,
  [30] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.target_strategy.dissect,
  [31] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.min_rate.dissect,
  [32] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.max_rate.dissect,
  [33] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.conditional_type.dissect,
  [34] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm_up_id.dissect,
}

-- Dissect: Value Payload
nasdaq_nordicequities_orderentry_ouch_v5_02_12.value_payload.dissect = function(buffer, offset, packet, parent, tag)
  local dissect = nasdaq_nordicequities_orderentry_ouch_v5_02_12.value_payload.dispatch[tag]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- TagValue: Additional appendage tag value

nasdaq_nordicequities_orderentry_ouch_v5_02_12.tagvalue = {}

-- Display: TagValue
nasdaq_nordicequities_orderentry_ouch_v5_02_12.tagvalue.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: TagValue
nasdaq_nordicequities_orderentry_ouch_v5_02_12.tagvalue.fields = function(buffer, offset, packet, parent, size_of_tagvalue)
  local index = offset

  -- Length: 1 Byte Unsigned Fixed Width Integer
  index, length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.length.dissect(buffer, index, packet, parent)

  -- Tag: 1 Byte Unsigned Fixed Width Integer
  index, tag = nasdaq_nordicequities_orderentry_ouch_v5_02_12.tag.dissect(buffer, index, packet, parent)

  -- Value Payload: Runtime Type with 34 branches
  index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.value_payload.dissect(buffer, index, packet, parent, tag)

  return index
end

-- Dissect: TagValue
nasdaq_nordicequities_orderentry_ouch_v5_02_12.tagvalue.dissect = function(buffer, offset, packet, parent, size_of_tagvalue)
  local index = offset + size_of_tagvalue

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.tagvalue, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_nordicequities_orderentry_ouch_v5_02_12.tagvalue.fields, bounded, offset, packet, parent, size_of_tagvalue)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.experts.undecoded, "TagValue does not decode within its "..size_of_tagvalue.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "TagValue reads "..(failure - offset).." of its "..size_of_tagvalue.." bytes")
    end
    tree.set_len(parent, size_of_tagvalue)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.tagvalue.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_nordicequities_orderentry_ouch_v5_02_12.tagvalue.fields, bounded, offset, packet, parent, size_of_tagvalue)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.experts.undecoded, "TagValue does not decode within its "..size_of_tagvalue.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "TagValue reads "..(failure - offset).." of its "..size_of_tagvalue.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Order Restated Message: An order has been restated by the system

nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_restated_message = {}

-- Size: Order Restated Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_restated_message.size = function(buffer, offset)
  local index = 0

  return buffer:len() - (offset + index) 
end

-- Display: Order Restated Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_restated_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Restated Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_restated_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.dissect(buffer, index, packet, parent)

  -- User Ref Num: UserRefNum
  index, user_ref_num = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.dissect(buffer, index, packet, parent)

  -- Restate Reason: Alpha
  index, restate_reason = nasdaq_nordicequities_orderentry_ouch_v5_02_12.restate_reason.dissect(buffer, index, packet, parent)

  -- Appendage Length: Integer
  index, appendage_length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.appendage_length.dissect(buffer, index, packet, parent)

  -- Dependency for TagValue
  local end_of_payload = index + appendage_length

  -- TagValue: Struct of 3 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 1 > end_of_payload then
      parent:add_proto_expert_info(omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.experts.undecoded, "Length runs past the end of the payload")
      break
    end

    -- Dependency element: Length
    local length = buffer(index, 1):uint()

    -- Runtime Size Of: TagValue
    local size_of_tagvalue = length + 1

    -- TagValue: Struct of 3 fields
    index, tagvalue = nasdaq_nordicequities_orderentry_ouch_v5_02_12.tagvalue.dissect(buffer, index, packet, parent, size_of_tagvalue)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end

-- Dissect: Order Restated Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_restated_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.order_restated_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_restated_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_restated_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_restated_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cancel Rejected Message: A cancel request has been rejected

nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_rejected_message = {}

-- Size: Cancel Rejected Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_rejected_message.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_rejected_reason.size

-- Display: Cancel Rejected Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Rejected Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.dissect(buffer, index, packet, parent)

  -- User Ref Num: UserRefNum
  index, user_ref_num = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.dissect(buffer, index, packet, parent)

  -- Cancel Rejected Reason: Integer
  index, cancel_rejected_reason = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_rejected_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Rejected Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.cancel_rejected_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Rejected Order Message: An order has been rejected

nasdaq_nordicequities_orderentry_ouch_v5_02_12.rejected_order_message = {}

-- Size: Rejected Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.rejected_order_message.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.rejected_order_reason.size

-- Display: Rejected Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.rejected_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Rejected Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.rejected_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.dissect(buffer, index, packet, parent)

  -- User Ref Num: UserRefNum
  index, user_ref_num = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.dissect(buffer, index, packet, parent)

  -- Rejected Order Reason: Integer
  index, rejected_order_reason = nasdaq_nordicequities_orderentry_ouch_v5_02_12.rejected_order_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Rejected Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.rejected_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.rejected_order_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.rejected_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.rejected_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.rejected_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Broken Trade Message: An execution has been broken and cannot be reinstated

nasdaq_nordicequities_orderentry_ouch_v5_02_12.broken_trade_message = {}

-- Size: Broken Trade Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.broken_trade_message.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.match_number.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.broken_trade_reason.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_mode.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_category.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_type_algo_indicator.size

-- Display: Broken Trade Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.broken_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broken Trade Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.broken_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.dissect(buffer, index, packet, parent)

  -- User Ref Num: UserRefNum
  index, user_ref_num = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = nasdaq_nordicequities_orderentry_ouch_v5_02_12.match_number.dissect(buffer, index, packet, parent)

  -- Broken Trade Reason: Alpha
  index, broken_trade_reason = nasdaq_nordicequities_orderentry_ouch_v5_02_12.broken_trade_reason.dissect(buffer, index, packet, parent)

  -- Trading Mode: Alpha
  index, trading_mode = nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_mode.dissect(buffer, index, packet, parent)

  -- Transaction Category: Alpha
  index, transaction_category = nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_category.dissect(buffer, index, packet, parent)

  -- Transaction Type Algo Indicator: Alpha
  index, transaction_type_algo_indicator = nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_type_algo_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Broken Trade Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.broken_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.broken_trade_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.broken_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.broken_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.broken_trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Liquidity Attributes: Packed qualifier bits

nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_attributes = {}

-- Size: Liquidity Attributes
nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_attributes.size = 1

-- Parse: Liquidity Attributes
nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_attributes.parse = TvbRange.le_uint

-- Display: Liquidity Attributes
nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_attributes.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Liquidity Internalized flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Liquidity Internalized"
  end
  -- Is Liquidity Top Of Book flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Liquidity Top Of Book"
  end
  -- Is Liquidity Self Trade flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Liquidity Self Trade"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Liquidity Attributes
nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_attributes.bits = function(range, value, packet, parent)

  -- Reserved 13: 3 Bit
  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.reserved_13, range, value)

  -- Liquidity Indicator: 2 Bit Unsigned Fixed Width Integer Enum with 4 values
  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.liquidity_indicator, range, value)

  -- Liquidity Internalized: 1 Bit Enum with 2 values
  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.liquidity_internalized, range, value)

  -- Liquidity Top Of Book: 1 Bit Enum with 2 values
  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.liquidity_top_of_book, range, value)

  -- Liquidity Self Trade: 1 Bit Enum with 2 values
  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.liquidity_self_trade, range, value)
end

-- Dissect: Liquidity Attributes
nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_attributes.dissect = function(buffer, offset, packet, parent)
  local size = nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_attributes.size
  local range = buffer(offset, size)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_attributes.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_attributes.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.liquidity_attributes, range, display)

  if show.structs then
    nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_attributes.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Executed Order Message: An order has been executed in whole or in part

nasdaq_nordicequities_orderentry_ouch_v5_02_12.executed_order_message = {}

-- Size: Executed Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.executed_order_message.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.executed_quantity.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.execution_price.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_flag.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.match_number.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.contra_firm.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_mode.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_category.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_type_algo_indicator.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_attributes.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.last_market.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_type_benchmark_or_reference_price_indicator.size

-- Display: Executed Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.executed_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Executed Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.executed_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.dissect(buffer, index, packet, parent)

  -- User Ref Num: UserRefNum
  index, user_ref_num = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Integer
  index, executed_quantity = nasdaq_nordicequities_orderentry_ouch_v5_02_12.executed_quantity.dissect(buffer, index, packet, parent)

  -- Execution Price: Price
  index, execution_price = nasdaq_nordicequities_orderentry_ouch_v5_02_12.execution_price.dissect(buffer, index, packet, parent)

  -- Liquidity Flag: Alpha
  index, liquidity_flag = nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_flag.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = nasdaq_nordicequities_orderentry_ouch_v5_02_12.match_number.dissect(buffer, index, packet, parent)

  -- Contra Firm: Alpha
  index, contra_firm = nasdaq_nordicequities_orderentry_ouch_v5_02_12.contra_firm.dissect(buffer, index, packet, parent)

  -- Trading Mode: Alpha
  index, trading_mode = nasdaq_nordicequities_orderentry_ouch_v5_02_12.trading_mode.dissect(buffer, index, packet, parent)

  -- Transaction Category: Alpha
  index, transaction_category = nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_category.dissect(buffer, index, packet, parent)

  -- Transaction Type Algo Indicator: Alpha
  index, transaction_type_algo_indicator = nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_type_algo_indicator.dissect(buffer, index, packet, parent)

  -- Liquidity Attributes: Struct of 5 fields
  index, liquidity_attributes = nasdaq_nordicequities_orderentry_ouch_v5_02_12.liquidity_attributes.dissect(buffer, index, packet, parent)

  -- Last Market: Integer
  index, last_market = nasdaq_nordicequities_orderentry_ouch_v5_02_12.last_market.dissect(buffer, index, packet, parent)

  -- Transaction Type Benchmark Or Reference Price Indicator: Alpha
  index, transaction_type_benchmark_or_reference_price_indicator = nasdaq_nordicequities_orderentry_ouch_v5_02_12.transaction_type_benchmark_or_reference_price_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Executed Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.executed_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.executed_order_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.executed_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.executed_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.executed_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replace Pending Message: A replace request cannot be applied immediately

nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_pending_message = {}

-- Size: Replace Pending Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_pending_message.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.orig_user_ref_num.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_pending_reason.size

-- Display: Replace Pending Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_pending_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replace Pending Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_pending_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.dissect(buffer, index, packet, parent)

  -- Orig User Ref Num: UserRefNum
  index, orig_user_ref_num = nasdaq_nordicequities_orderentry_ouch_v5_02_12.orig_user_ref_num.dissect(buffer, index, packet, parent)

  -- User Ref Num: UserRefNum
  index, user_ref_num = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.dissect(buffer, index, packet, parent)

  -- Replace Pending Reason: Alpha
  index, replace_pending_reason = nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_pending_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replace Pending Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_pending_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.replace_pending_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_pending_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_pending_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_pending_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cancel Pending Message: A cancel request cannot be applied immediately

nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_pending_message = {}

-- Size: Cancel Pending Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_pending_message.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_pending_reason.size

-- Display: Cancel Pending Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_pending_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Pending Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_pending_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.dissect(buffer, index, packet, parent)

  -- User Ref Num: UserRefNum
  index, user_ref_num = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.dissect(buffer, index, packet, parent)

  -- Cancel Pending Reason: Alpha
  index, cancel_pending_reason = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_pending_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Pending Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_pending_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.cancel_pending_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_pending_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_pending_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_pending_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cancelled Order Message: An order has been reduced or cancelled

nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancelled_order_message = {}

-- Size: Cancelled Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancelled_order_message.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.decrement_quantity.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_reason.size

-- Display: Cancelled Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancelled_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancelled Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancelled_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.dissect(buffer, index, packet, parent)

  -- User Ref Num: UserRefNum
  index, user_ref_num = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.dissect(buffer, index, packet, parent)

  -- Decrement Quantity: Integer
  index, decrement_quantity = nasdaq_nordicequities_orderentry_ouch_v5_02_12.decrement_quantity.dissect(buffer, index, packet, parent)

  -- Cancel Reason: Alpha
  index, cancel_reason = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancelled Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancelled_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.cancelled_order_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancelled_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancelled_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancelled_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Replaced Message: Confirms that an order has been replaced

nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_replaced_message = {}

-- Size: Order Replaced Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_replaced_message.size = function(buffer, offset)
  local index = 0

  return buffer:len() - (offset + index) 
end

-- Display: Order Replaced Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_replaced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Replaced Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_replaced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.dissect(buffer, index, packet, parent)

  -- Orig User Ref Num: UserRefNum
  index, orig_user_ref_num = nasdaq_nordicequities_orderentry_ouch_v5_02_12.orig_user_ref_num.dissect(buffer, index, packet, parent)

  -- New User Ref Num: UserRefNum
  index, new_user_ref_num = nasdaq_nordicequities_orderentry_ouch_v5_02_12.new_user_ref_num.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_nordicequities_orderentry_ouch_v5_02_12.price.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference_number.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: Alpha
  index, buy_sell_indicator = nasdaq_nordicequities_orderentry_ouch_v5_02_12.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Order Book: Integer
  index, order_book = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_book.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = nasdaq_nordicequities_orderentry_ouch_v5_02_12.quantity.dissect(buffer, index, packet, parent)

  -- User: Alpha-numeric
  index, user = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user.dissect(buffer, index, packet, parent)

  -- Appendage Length: Integer
  index, appendage_length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.appendage_length.dissect(buffer, index, packet, parent)

  -- Dependency for TagValue
  local end_of_payload = index + appendage_length

  -- TagValue: Struct of 3 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 1 > end_of_payload then
      parent:add_proto_expert_info(omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.experts.undecoded, "Length runs past the end of the payload")
      break
    end

    -- Dependency element: Length
    local length = buffer(index, 1):uint()

    -- Runtime Size Of: TagValue
    local size_of_tagvalue = length + 1

    -- TagValue: Struct of 3 fields
    index, tagvalue = nasdaq_nordicequities_orderentry_ouch_v5_02_12.tagvalue.dissect(buffer, index, packet, parent, size_of_tagvalue)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end

-- Dissect: Order Replaced Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_replaced_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.order_replaced_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_replaced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_replaced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_replaced_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Party Role Qualifier: Packed qualifier bits

nasdaq_nordicequities_orderentry_ouch_v5_02_12.party_role_qualifier = {}

-- Size: Party Role Qualifier
nasdaq_nordicequities_orderentry_ouch_v5_02_12.party_role_qualifier.size = 1

-- Parse: Party Role Qualifier
nasdaq_nordicequities_orderentry_ouch_v5_02_12.party_role_qualifier.parse = TvbRange.le_uint

-- Display: Party Role Qualifier
nasdaq_nordicequities_orderentry_ouch_v5_02_12.party_role_qualifier.display = function(range, value, packet, parent)
  local flags = {}

  -- Client Identification: 2 Bits
  flags[#flags + 1] = "Client Identification: "..bit.rshift(bit.band(value, 0x03), 0)
  -- Investment Decision Within Firm: 2 Bits
  flags[#flags + 1] = "Investment Decision Within Firm: "..bit.rshift(bit.band(value, 0x0C), 2)
  -- Execution Decision Within Firm: 2 Bits
  flags[#flags + 1] = "Execution Decision Within Firm: "..bit.rshift(bit.band(value, 0x30), 4)

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Party Role Qualifier
nasdaq_nordicequities_orderentry_ouch_v5_02_12.party_role_qualifier.bits = function(range, value, packet, parent)

  -- Client Identification: 2 Bit Unsigned Fixed Width Integer Enum with 3 values
  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.client_identification, range, value)

  -- Investment Decision Within Firm: 2 Bit Unsigned Fixed Width Integer Enum with 3 values
  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.investment_decision_within_firm, range, value)

  -- Execution Decision Within Firm: 2 Bit Unsigned Fixed Width Integer Enum with 3 values
  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.execution_decision_within_firm, range, value)

  -- Reserved 78: 2 Bit
  tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.reserved_78, range, value)
end

-- Dissect: Party Role Qualifier
nasdaq_nordicequities_orderentry_ouch_v5_02_12.party_role_qualifier.dissect = function(buffer, offset, packet, parent)
  local size = nasdaq_nordicequities_orderentry_ouch_v5_02_12.party_role_qualifier.size
  local range = buffer(offset, size)
  local value = nasdaq_nordicequities_orderentry_ouch_v5_02_12.party_role_qualifier.parse(range)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.party_role_qualifier.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.party_role_qualifier, range, display)

  if show.structs then
    nasdaq_nordicequities_orderentry_ouch_v5_02_12.party_role_qualifier.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Order Accepted Message: Acknowledges receipt and acceptance of a valid Enter Order

nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_accepted_message = {}

-- Size: Order Accepted Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_accepted_message.size = function(buffer, offset)
  local index = 0

  return buffer:len() - (offset + index) 
end

-- Display: Order Accepted Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_accepted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Accepted Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_accepted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.dissect(buffer, index, packet, parent)

  -- User Ref Num: UserRefNum
  index, user_ref_num = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_nordicequities_orderentry_ouch_v5_02_12.price.dissect(buffer, index, packet, parent)

  -- Order Reference Number: Integer
  index, order_reference_number = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_reference_number.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: Alpha
  index, buy_sell_indicator = nasdaq_nordicequities_orderentry_ouch_v5_02_12.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Order Book: Integer
  index, order_book = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_book.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = nasdaq_nordicequities_orderentry_ouch_v5_02_12.quantity.dissect(buffer, index, packet, parent)

  -- User: Alpha-numeric
  index, user = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user.dissect(buffer, index, packet, parent)

  -- Execution Within Firm: Integer
  index, execution_within_firm = nasdaq_nordicequities_orderentry_ouch_v5_02_12.execution_within_firm.dissect(buffer, index, packet, parent)

  -- Investment Decision Within Firm Short Code: Integer
  index, investment_decision_within_firm_short_code = nasdaq_nordicequities_orderentry_ouch_v5_02_12.investment_decision_within_firm_short_code.dissect(buffer, index, packet, parent)

  -- Client Identifier: Integer
  index, client_identifier = nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_identifier.dissect(buffer, index, packet, parent)

  -- Party Role Qualifier: Struct of 4 fields
  index, party_role_qualifier = nasdaq_nordicequities_orderentry_ouch_v5_02_12.party_role_qualifier.dissect(buffer, index, packet, parent)

  -- Capacity: Alpha-numeric
  index, capacity = nasdaq_nordicequities_orderentry_ouch_v5_02_12.capacity.dissect(buffer, index, packet, parent)

  -- Algo Indicator: Alpha-numeric
  index, algo_indicator = nasdaq_nordicequities_orderentry_ouch_v5_02_12.algo_indicator.dissect(buffer, index, packet, parent)

  -- Appendage Length: Integer
  index, appendage_length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.appendage_length.dissect(buffer, index, packet, parent)

  -- Dependency for TagValue
  local end_of_payload = index + appendage_length

  -- TagValue: Struct of 3 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 1 > end_of_payload then
      parent:add_proto_expert_info(omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.experts.undecoded, "Length runs past the end of the payload")
      break
    end

    -- Dependency element: Length
    local length = buffer(index, 1):uint()

    -- Runtime Size Of: TagValue
    local size_of_tagvalue = length + 1

    -- TagValue: Struct of 3 fields
    index, tagvalue = nasdaq_nordicequities_orderentry_ouch_v5_02_12.tagvalue.dissect(buffer, index, packet, parent, size_of_tagvalue)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end

-- Dissect: Order Accepted Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_accepted_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.order_accepted_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_accepted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_accepted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_accepted_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- System Event Message: Signals an event affecting the entire Nasdaq Nordic system

nasdaq_nordicequities_orderentry_ouch_v5_02_12.system_event_message = {}

-- Size: System Event Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.system_event_message.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.event_code.size

-- Display: System Event Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Timestamp: Timestamp
  index, timestamp = nasdaq_nordicequities_orderentry_ouch_v5_02_12.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = nasdaq_nordicequities_orderentry_ouch_v5_02_12.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sequenced Message: The sequenced (server to client) message carried by the packet, opaque bytes
-- unless an application source dispatches it

nasdaq_nordicequities_orderentry_ouch_v5_02_12.sequenced_message = {}

-- Dispatch: Sequenced Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.sequenced_message.dispatch = {
  ["S"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.system_event_message.dissect,
  ["A"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_accepted_message.dissect,
  ["U"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_replaced_message.dissect,
  ["C"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancelled_order_message.dissect,
  ["P"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_pending_message.dissect,
  ["N"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_pending_message.dissect,
  ["E"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.executed_order_message.dissect,
  ["B"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.broken_trade_message.dissect,
  ["J"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.rejected_order_message.dissect,
  ["I"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_rejected_message.dissect,
  ["T"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_restated_message.dissect,
  ["W"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmo_refresh_request_message.dissect,
  ["Q"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.account_query_response_message.dissect,
  ["G"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.gtc_cancelled_message.dissect,
  ["R"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.response_to_mmi_notification_message.dissect,
  ["M"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.pending_order_message.dissect,
  ["D"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.stream_status_message.dissect,
}

-- Dissect: Sequenced Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = nasdaq_nordicequities_orderentry_ouch_v5_02_12.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol

nasdaq_nordicequities_orderentry_ouch_v5_02_12.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Sequenced Data Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Implicit Sequenced Data Packet Sequence Number
  local flow = nasdaq_nordicequities_orderentry_ouch_v5_02_12.conversation.current
  if flow ~= nil then
    local memo = flow.sequence.frames[packet.number]
    if not packet.visited then
      if flow.sequence.next == nil then
        flow.sequence.next = tonumber(nasdaq_nordicequities_orderentry_ouch_v5_02_12.accepted_sequence_number.current)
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
          local sequence = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    else
      if memo ~= nil and #memo > 0 then
        if nasdaq_nordicequities_orderentry_ouch_v5_02_12.stream_frame ~= packet.number or nasdaq_nordicequities_orderentry_ouch_v5_02_12.stream_occurrence >= #memo then
          nasdaq_nordicequities_orderentry_ouch_v5_02_12.stream_frame = packet.number
          nasdaq_nordicequities_orderentry_ouch_v5_02_12.stream_occurrence = 0
        end
        nasdaq_nordicequities_orderentry_ouch_v5_02_12.stream_occurrence = nasdaq_nordicequities_orderentry_ouch_v5_02_12.stream_occurrence + 1
        local value = memo[nasdaq_nordicequities_orderentry_ouch_v5_02_12.stream_occurrence]
        if show.sequences and value ~= nil then
          local sequence = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    end
  end

  -- Sequenced Message Type: 1 Byte Ascii String Enum with 17 values
  index, sequenced_message_type = nasdaq_nordicequities_orderentry_ouch_v5_02_12.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 17 branches
  index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = nasdaq_nordicequities_orderentry_ouch_v5_02_12.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.sequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_nordicequities_orderentry_ouch_v5_02_12.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_nordicequities_orderentry_ouch_v5_02_12.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-----------------------------------------------------------------------
-- Login Rejected Packet: The SoupBinTCP server sends this packet in response to an invalid Login
-- Request Packet from the client

nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_rejected_packet = {}

-- Size: Login Rejected Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_rejected_packet.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.reject_reason_code.size

-- Display: Login Rejected Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String Enum with 2 values
  index, reject_reason_code = nasdaq_nordicequities_orderentry_ouch_v5_02_12.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.login_rejected_packet, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Accepted Packet: The SoupBinTCP server sends a Login Accepted Packet in response to
-- receiving a valid Login Request from the client

nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_accepted_packet = {}

-- Size: Login Accepted Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_accepted_packet.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.accepted_session.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.accepted_sequence_number.size

-- Display: Login Accepted Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = nasdaq_nordicequities_orderentry_ouch_v5_02_12.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = nasdaq_nordicequities_orderentry_ouch_v5_02_12.accepted_sequence_number.dissect(buffer, index, packet, parent)

  -- Store Accepted Sequence Number Value
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.accepted_sequence_number.current = accepted_sequence_number

  if not packet.visited then
    nasdaq_nordicequities_orderentry_ouch_v5_02_12.conversation.current.accepted_sequence_number.last = accepted_sequence_number
  end

  return index
end

-- Dissect: Login Accepted Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.login_accepted_packet, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems

nasdaq_nordicequities_orderentry_ouch_v5_02_12.debug_packet = {}

-- Calculate size of: Debug Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Debug Text
  local packet_length = buffer(offset + index - 3, 2):uint()
  index = index + packet_length - 1

  return index
end

-- Display: Debug Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Debug Text
  local size_of_debug_text = packet_length - 1

  -- Debug Text: 0 Byte Ascii String
  index, debug_text = nasdaq_nordicequities_orderentry_ouch_v5_02_12.debug_text.dissect(buffer, index, packet, parent, size_of_debug_text)

  return index
end

-- Dissect: Debug Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.debug_packet, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Payload: Branch

nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_payload = {}

-- Dispatch: Server Payload
nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_payload.dispatch = {
  ["+"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.debug_packet.dissect,
  ["A"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_accepted_packet.dissect,
  ["J"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_rejected_packet.dissect,
  ["S"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.sequenced_data_packet.dissect,
  ["H"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_heartbeat.dissect,
  ["Z"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.end_of_session.dissect,
}

-- Dissect: Server Payload
nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Server Packet Header: Packet header of a packet sent by the server

nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet_header = {}

-- Size: Server Packet Header
nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet_header.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.packet_length.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet_type.size

-- Display: Server Packet Header
nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.packet_length.dissect(buffer, index, packet, parent)

  -- Server Packet Type: 1 Byte Ascii String Enum with 6 values
  index, server_packet_type = nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.server_packet_header, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the server

nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_soup_bin_tcp_packet = {}

-- Display: Server Soup Bin Tcp Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Soup Bin Tcp Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset

  -- Server Packet Header: Struct of 2 fields
  index, server_packet_header = nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 6 branches
  index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  return index
end

-- Dissect: Server Soup Bin Tcp Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset + size_of_server_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.server_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_soup_bin_tcp_packet)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Soup Bin Tcp Packet
local server_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet_header.size then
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

-----------------------------------------------------------------------
-- Server Packet: SoupBinTCP Packet sent by the server

nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet = {}

-- Verify required size of Tcp packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet_header.size
end

-- Dissect Server Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nasdaq_nordicequities_orderentry_ouch_v5_02_12.conversation.data(packet)
  if not packet.visited then
    data.accepted_sequence_number.frames[packet.number] = data.accepted_sequence_number.last
  end
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.accepted_sequence_number.current = data.accepted_sequence_number.frames[packet.number]
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.conversation.current = data

  local index = 0

  -- Dependency for Server Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Server Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_soup_bin_tcp_packet = server_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.experts.packet_length_too_small, "Server Soup Bin Tcp Packet of "..size_of_server_soup_bin_tcp_packet.." bytes ends inside its Server Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_soup_bin_tcp_packet):tvb()
      index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_server_soup_bin_tcp_packet)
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
-- Logout Request: SoupBinTCP client requests session logout; server completes any in-flight
-- messages then closes. Carries no payload

nasdaq_nordicequities_orderentry_ouch_v5_02_12.logout_request = {}

-- Display: Logout Request
nasdaq_nordicequities_orderentry_ouch_v5_02_12.logout_request.display = function(packet, parent, length)
  return "Logout Request"
end


-- Dissect: Logout Request
nasdaq_nordicequities_orderentry_ouch_v5_02_12.logout_request.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.logout_request.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Client Heartbeat: SoupBinTCP client sends a heartbeat to indicate the connection is alive;
-- carries no payload

nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_heartbeat = {}

-- Display: Client Heartbeat
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Mmi Notification Request Message: Requests a market making instruction notification

nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmi_notification_request_message = {}

-- Size: Mmi Notification Request Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmi_notification_request_message.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_book.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.instruction.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.add_or_remove.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.user.size

-- Display: Mmi Notification Request Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmi_notification_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mmi Notification Request Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmi_notification_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Ref Num: UserRefNum
  index, user_ref_num = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.dissect(buffer, index, packet, parent)

  -- Order Book: Integer
  index, order_book = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_book.dissect(buffer, index, packet, parent)

  -- Instruction: Alpha-numeric
  index, instruction = nasdaq_nordicequities_orderentry_ouch_v5_02_12.instruction.dissect(buffer, index, packet, parent)

  -- Add Or Remove: Alpha
  index, add_or_remove = nasdaq_nordicequities_orderentry_ouch_v5_02_12.add_or_remove.dissect(buffer, index, packet, parent)

  -- Firm: Struct of 1 fields
  index, firm = nasdaq_nordicequities_orderentry_ouch_v5_02_12.firm.dissect(buffer, index, packet, parent)

  -- User: Alpha-numeric
  index, user = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mmi Notification Request Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmi_notification_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.mmi_notification_request_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmi_notification_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmi_notification_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmi_notification_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Account Query Message: Requests the next available UserRefNum when recovering state

nasdaq_nordicequities_orderentry_ouch_v5_02_12.account_query_message = {}

-- Display: Account Query Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.account_query_message.display = function(packet, parent, length)
  return "Account Query Message"
end


-- Dissect: Account Query Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.account_query_message.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.account_query_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Cancel Order Message: Requests that an order be cancelled or reduced

nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_order_message = {}

-- Size: Cancel Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_order_message.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.quantity.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.user.size

-- Display: Cancel Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Ref Num: UserRefNum
  index, user_ref_num = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = nasdaq_nordicequities_orderentry_ouch_v5_02_12.quantity.dissect(buffer, index, packet, parent)

  -- User: Alpha-numeric
  index, user = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.cancel_order_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replace Order Message: Alters attributes of a live order in a single message

nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_order_message = {}

-- Size: Replace Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_order_message.size = function(buffer, offset)
  local index = 0

  return buffer:len() - (offset + index) 
end

-- Display: Replace Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replace Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig User Ref Num: UserRefNum
  index, orig_user_ref_num = nasdaq_nordicequities_orderentry_ouch_v5_02_12.orig_user_ref_num.dissect(buffer, index, packet, parent)

  -- New User Ref Num: UserRefNum
  index, new_user_ref_num = nasdaq_nordicequities_orderentry_ouch_v5_02_12.new_user_ref_num.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = nasdaq_nordicequities_orderentry_ouch_v5_02_12.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_nordicequities_orderentry_ouch_v5_02_12.price.dissect(buffer, index, packet, parent)

  -- User: Alpha-numeric
  index, user = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user.dissect(buffer, index, packet, parent)

  -- Appendage Length: Integer
  index, appendage_length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.appendage_length.dissect(buffer, index, packet, parent)

  -- Dependency for TagValue
  local end_of_payload = index + appendage_length

  -- TagValue: Struct of 3 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 1 > end_of_payload then
      parent:add_proto_expert_info(omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.experts.undecoded, "Length runs past the end of the payload")
      break
    end

    -- Dependency element: Length
    local length = buffer(index, 1):uint()

    -- Runtime Size Of: TagValue
    local size_of_tagvalue = length + 1

    -- TagValue: Struct of 3 fields
    index, tagvalue = nasdaq_nordicequities_orderentry_ouch_v5_02_12.tagvalue.dissect(buffer, index, packet, parent, size_of_tagvalue)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end

-- Dissect: Replace Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.replace_order_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Enter Order Message: Enters a new order into Nasdaq Nordic

nasdaq_nordicequities_orderentry_ouch_v5_02_12.enter_order_message = {}

-- Size: Enter Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.enter_order_message.size = function(buffer, offset)
  local index = 0

  return buffer:len() - (offset + index) 
end

-- Display: Enter Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.enter_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enter Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.enter_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Ref Num: UserRefNum
  index, user_ref_num = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user_ref_num.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: Alpha
  index, buy_sell_indicator = nasdaq_nordicequities_orderentry_ouch_v5_02_12.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Integer
  index, quantity = nasdaq_nordicequities_orderentry_ouch_v5_02_12.quantity.dissect(buffer, index, packet, parent)

  -- Order Book: Integer
  index, order_book = nasdaq_nordicequities_orderentry_ouch_v5_02_12.order_book.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_nordicequities_orderentry_ouch_v5_02_12.price.dissect(buffer, index, packet, parent)

  -- User: Alpha-numeric
  index, user = nasdaq_nordicequities_orderentry_ouch_v5_02_12.user.dissect(buffer, index, packet, parent)

  -- Execution Within Firm: Integer
  index, execution_within_firm = nasdaq_nordicequities_orderentry_ouch_v5_02_12.execution_within_firm.dissect(buffer, index, packet, parent)

  -- Investment Decision Within Firm Short Code: Integer
  index, investment_decision_within_firm_short_code = nasdaq_nordicequities_orderentry_ouch_v5_02_12.investment_decision_within_firm_short_code.dissect(buffer, index, packet, parent)

  -- Client Identifier: Integer
  index, client_identifier = nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_identifier.dissect(buffer, index, packet, parent)

  -- Party Role Qualifier: Struct of 4 fields
  index, party_role_qualifier = nasdaq_nordicequities_orderentry_ouch_v5_02_12.party_role_qualifier.dissect(buffer, index, packet, parent)

  -- Capacity: Alpha-numeric
  index, capacity = nasdaq_nordicequities_orderentry_ouch_v5_02_12.capacity.dissect(buffer, index, packet, parent)

  -- Algo Indicator: Alpha-numeric
  index, algo_indicator = nasdaq_nordicequities_orderentry_ouch_v5_02_12.algo_indicator.dissect(buffer, index, packet, parent)

  -- Appendage Length: Integer
  index, appendage_length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.appendage_length.dissect(buffer, index, packet, parent)

  -- Dependency for TagValue
  local end_of_payload = index + appendage_length

  -- TagValue: Struct of 3 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 1 > end_of_payload then
      parent:add_proto_expert_info(omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.experts.undecoded, "Length runs past the end of the payload")
      break
    end

    -- Dependency element: Length
    local length = buffer(index, 1):uint()

    -- Runtime Size Of: TagValue
    local size_of_tagvalue = length + 1

    -- TagValue: Struct of 3 fields
    index, tagvalue = nasdaq_nordicequities_orderentry_ouch_v5_02_12.tagvalue.dissect(buffer, index, packet, parent, size_of_tagvalue)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end

-- Dissect: Enter Order Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.enter_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.enter_order_message, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.enter_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.enter_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.enter_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Unsequenced Message: The unsequenced (client to server) message carried by the packet, opaque
-- bytes unless an application source dispatches it

nasdaq_nordicequities_orderentry_ouch_v5_02_12.unsequenced_message = {}

-- Dispatch: Unsequenced Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.unsequenced_message.dispatch = {
  ["O"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.enter_order_message.dissect,
  ["U"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.replace_order_message.dissect,
  ["X"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.cancel_order_message.dissect,
  ["Q"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.account_query_message.dissect,
  ["M"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.mmi_notification_request_message.dissect,
}

-- Dissect: Unsequenced Message
nasdaq_nordicequities_orderentry_ouch_v5_02_12.unsequenced_message.dissect = function(buffer, offset, packet, parent, unsequenced_message_type)
  local dissect = nasdaq_nordicequities_orderentry_ouch_v5_02_12.unsequenced_message.dispatch[unsequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server

nasdaq_nordicequities_orderentry_ouch_v5_02_12.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Unsequenced Data Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String Enum with 5 values
  index, unsequenced_message_type = nasdaq_nordicequities_orderentry_ouch_v5_02_12.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Unsequenced Message: Runtime Type with 5 branches
  index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.unsequenced_message.dissect(buffer, index, packet, parent, unsequenced_message_type)

  return index
end

-- Dissect: Unsequenced Data Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = nasdaq_nordicequities_orderentry_ouch_v5_02_12.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_nordicequities_orderentry_ouch_v5_02_12.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_nordicequities_orderentry_ouch_v5_02_12.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-----------------------------------------------------------------------
-- Login Request Packet: The SoupBinTCP client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server

nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_request_packet = {}

-- Size: Login Request Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_request_packet.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.username.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.password.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.requested_session.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.requested_sequence_number.size

-- Display: Login Request Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = nasdaq_nordicequities_orderentry_ouch_v5_02_12.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = nasdaq_nordicequities_orderentry_ouch_v5_02_12.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = nasdaq_nordicequities_orderentry_ouch_v5_02_12.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = nasdaq_nordicequities_orderentry_ouch_v5_02_12.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.login_request_packet, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Payload: Branch

nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_payload = {}

-- Dispatch: Client Payload
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_payload.dispatch = {
  ["+"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.debug_packet.dissect,
  ["L"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.login_request_packet.dissect,
  ["U"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.unsequenced_data_packet.dissect,
  ["R"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_heartbeat.dissect,
  ["O"] = nasdaq_nordicequities_orderentry_ouch_v5_02_12.logout_request.dissect,
}

-- Dissect: Client Payload
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Client Packet Header: Packet header of a packet sent by the client

nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet_header = {}

-- Size: Client Packet Header
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet_header.size =
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.packet_length.size + 
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet_type.size

-- Display: Client Packet Header
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nasdaq_nordicequities_orderentry_ouch_v5_02_12.packet_length.dissect(buffer, index, packet, parent)

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.client_packet_header, buffer(offset, 0))
    local index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the client

nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_soup_bin_tcp_packet = {}

-- Display: Client Soup Bin Tcp Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Soup Bin Tcp Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset

  -- Client Packet Header: Struct of 2 fields
  index, client_packet_header = nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 5 branches
  index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  return index
end

-- Dissect: Client Soup Bin Tcp Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset + size_of_client_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.fields.client_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_soup_bin_tcp_packet)
    local display = nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Soup Bin Tcp Packet
local client_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet_header.size then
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

-----------------------------------------------------------------------
-- Client Packet: SoupBinTCP Packet sent by the client

nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet = {}

-- Verify required size of Tcp packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet_header.size
end

-- Dissect Client Packet
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Client Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_soup_bin_tcp_packet = client_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.experts.packet_length_too_small, "Client Soup Bin Tcp Packet of "..size_of_client_soup_bin_tcp_packet.." bytes ends inside its Client Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_soup_bin_tcp_packet):tvb()
      index = nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_client_soup_bin_tcp_packet)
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
function omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.init()
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.accepted_sequence_number.current = nil
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.conversation.current = nil
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.conversation.flows = {}
end

-- Connection roles for Nasdaq NordicEquities OrderEntry Ouch 5.02.12: Client is the initiator, Server is the acceptor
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
nasdaq_nordicequities_orderentry_ouch_v5_02_12.role = function(packet, buffer)
  if omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.prefs.acceptor_port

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
    if buffer ~= nil and not nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet.fingerprint(buffer) and nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.prefs.swap_sides then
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
nasdaq_nordicequities_orderentry_ouch_v5_02_12.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Nasdaq NordicEquities OrderEntry Ouch 5.02.12
function omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.name

  local role = nasdaq_nordicequities_orderentry_ouch_v5_02_12.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12, buffer(), omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.description, "("..buffer:len().." Bytes)")
    return nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12, buffer(), omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.description, "("..buffer:len().." Bytes)")
  return nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet.fingerprint = function(buffer)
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
nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet.fingerprint = function(buffer)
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

-- Dissector Heuristic for Nasdaq NordicEquities OrderEntry Ouch 5.02.12 (Tcp)
local function omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not nasdaq_nordicequities_orderentry_ouch_v5_02_12.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12
  omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NordicEquities OrderEntry Ouch 5.02.12 (Tcp)
local function omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not nasdaq_nordicequities_orderentry_ouch_v5_02_12.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12
  omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NordicEquities OrderEntry Ouch 5.02.12 (Tcp): apply the heuristic of the sender's connection role
local function omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12_tcp_heuristic(buffer, packet, parent)
  local role = nasdaq_nordicequities_orderentry_ouch_v5_02_12.role(packet)
  local initiator = omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12_tcp_initiator_heuristic
  local acceptor = omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  nasdaq_nordicequities_orderentry_ouch_v5_02_12.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  nasdaq_nordicequities_orderentry_ouch_v5_02_12.swap(packet)

  return false
end

-- Register Heuristics for Nasdaq NordicEquities OrderEntry Ouch 5.02.12
omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12:register_heuristic("tcp", omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12_tcp_heuristic)

-- Register Nasdaq NordicEquities OrderEntry Ouch 5.02.12 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nasdaq_nordicequities_orderentry_ouch_v5_02_12)
