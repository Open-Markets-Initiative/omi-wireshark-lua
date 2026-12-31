-----------------------------------------------------------------------
-- Cboe DxeEquities BinaryOrderEntry Boe3 v1.4 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 1.4
--   Publication: Monday, November 23, 2026
--   Model: Cboe.DxeEquities.BinaryOrderEntry.Boe3.v1.4
--   Specification: Cboe_Europe_BOE3_Specification.pdf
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

-- Cboe DxeEquities BinaryOrderEntry Boe3 1.4 Protocol
local omi_cboe_dxeequities_binaryorderentry_boe3_v1_4 = Proto("Omi.Cboe.DxeEquities.BinaryOrderEntry.Boe3.v1.4", "Cboe DxeEquities BinaryOrderEntry Boe3 1.4")

-- Protocol table
local cboe_dxeequities_binaryorderentry_boe3_v1_4 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe DxeEquities BinaryOrderEntry Boe3 1.4 Fields
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.account = ProtoField.new("Account", "cboe.dxeequities.binaryorderentry.boe3.v1.4.account", ftypes.STRING, nil, nil, nil, "Account; may be made available in the clearing file")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.acknowledgement_style = ProtoField.new("Acknowledgement Style", "cboe.dxeequities.binaryorderentry.boe3.v1.4.acknowledgementstyle", ftypes.STRING, nil, nil, nil, "2nd character: Acknowledgement Style")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.algorithmic_indicator = ProtoField.new("Algorithmic Indicator", "cboe.dxeequities.binaryorderentry.boe3.v1.4.algorithmicindicator", ftypes.STRING, nil, nil, nil, "Whether an algorithm was involved in the investment decision or execution of this order")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.all_or_none = ProtoField.new("All Or None", "cboe.dxeequities.binaryorderentry.boe3.v1.4.allornone", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0200, "Bit 9: the remaining quantity executes in full in an auction or not at all")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.base_liquidity_indicator = ProtoField.new("Base Liquidity Indicator", "cboe.dxeequities.binaryorderentry.boe3.v1.4.baseliquidityindicator", ftypes.STRING, nil, nil, nil, "Whether the trade added or removed liquidity, or was routed to another market")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.book_inst = ProtoField.new("Book Inst", "cboe.dxeequities.binaryorderentry.boe3.v1.4.bookinst", ftypes.STRING, nil, nil, nil, "Per-book behaviour options")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.broker_preferencing = ProtoField.new("Broker Preferencing", "cboe.dxeequities.binaryorderentry.boe3.v1.4.brokerpreferencing", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0800, "Bit 11: Broker Preferencing")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.cancel_orig_on_reject = ProtoField.new("Cancel Orig On Reject", "cboe.dxeequities.binaryorderentry.boe3.v1.4.cancelorigonreject", ftypes.STRING, nil, nil, nil, "Handling of the original order on failure to modify")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.cancel_reason = ProtoField.new("Cancel Reason", "cboe.dxeequities.binaryorderentry.boe3.v1.4.cancelreason", ftypes.STRING, nil, nil, nil, "Reason for the order cancellation")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.cancel_reject_reason = ProtoField.new("Cancel Reject Reason", "cboe.dxeequities.binaryorderentry.boe3.v1.4.cancelrejectreason", ftypes.STRING, nil, nil, nil, "Reason for a cancel rejection")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.cancelled_order_count = ProtoField.new("Cancelled Order Count", "cboe.dxeequities.binaryorderentry.boe3.v1.4.cancelledordercount", ftypes.UINT32, nil, nil, nil, "Number of orders cancelled by this purge")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.capacity = ProtoField.new("Capacity", "cboe.dxeequities.binaryorderentry.boe3.v1.4.capacity", ftypes.STRING, nil, nil, nil, "Capacity of the order; sent on New Order only")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.ccp = ProtoField.new("Ccp", "cboe.dxeequities.binaryorderentry.boe3.v1.4.ccp", ftypes.STRING, nil, nil, nil, "The CCP handling the trade")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.cl_ord_id = ProtoField.new("Cl Ord Id", "cboe.dxeequities.binaryorderentry.boe3.v1.4.clordid", ftypes.STRING, nil, nil, nil, "Day-unique ID chosen by the client")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.clearing_account = ProtoField.new("Clearing Account", "cboe.dxeequities.binaryorderentry.boe3.v1.4.clearingaccount", ftypes.STRING, nil, nil, nil, "Supplemental identifier, recorded and made available in execution reports")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.clearing_firm = ProtoField.new("Clearing Firm", "cboe.dxeequities.binaryorderentry.boe3.v1.4.clearingfirm", ftypes.STRING, nil, nil, nil, "Firm that will clear the trade; if empty (all binary zero), a default is used")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.clearing_firm_filter = ProtoField.new("Clearing Firm Filter", "cboe.dxeequities.binaryorderentry.boe3.v1.4.clearingfirmfilter", ftypes.STRING, nil, nil, nil, "1st character: ClearingFirm filter")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.client_id = ProtoField.new("Client Id", "cboe.dxeequities.binaryorderentry.boe3.v1.4.clientid", ftypes.UINT32, nil, nil, nil, "Short code representing the client behind the order")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.client_qualified_role = ProtoField.new("Client Qualified Role", "cboe.dxeequities.binaryorderentry.boe3.v1.4.clientqualifiedrole", ftypes.UINT8, nil, nil, nil, "Required whenever a ClientID is specified")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.client_sequence = ProtoField.new("Client Sequence", "cboe.dxeequities.binaryorderentry.boe3.v1.4.clientsequence", ftypes.UINT32, nil, nil, nil, "Last inbound (TPH to CFE) message sequence number processed by CFE on this port.")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.contra_broker = ProtoField.new("Contra Broker", "cboe.dxeequities.binaryorderentry.boe3.v1.4.contrabroker", ftypes.STRING, nil, nil, nil, "Market of execution, by its ISO Market Identification Code (MIC)")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.dark_on_expiry = ProtoField.new("Dark On Expiry", "cboe.dxeequities.binaryorderentry.boe3.v1.4.darkonexpiry", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0100, "Bit 8: a Good For Auction order left unexecuted after a Periodic Auction is re-entered as a Dark midpoint peg IOC")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.display_indicator = ProtoField.new("Display Indicator", "cboe.dxeequities.binaryorderentry.boe3.v1.4.displayindicator", ftypes.STRING, nil, nil, nil, "Whether the order is visible")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.display_price = ProtoField.new("Display Price", "cboe.dxeequities.binaryorderentry.boe3.v1.4.displayprice", ftypes.DOUBLE, nil, nil, nil, "Price the order is displayed at; zero when the order is not booked")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.exchange_message_type = ProtoField.new("Message Type", "cboe.dxeequities.binaryorderentry.boe3.v1.4.exchangemessagetype", ftypes.UINT16, nil, nil, nil, "type of message")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.exec_id = ProtoField.new("Exec Id", "cboe.dxeequities.binaryorderentry.boe3.v1.4.execid", ftypes.UINT64, nil, nil, nil, "Execution ID, unique across all matching units on a given day")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.exec_inst = ProtoField.new("Exec Inst", "cboe.dxeequities.binaryorderentry.boe3.v1.4.execinst", ftypes.STRING, nil, nil, nil, "Execution instruction")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.exec_ref_id = ProtoField.new("Exec Ref Id", "cboe.dxeequities.binaryorderentry.boe3.v1.4.execrefid", ftypes.UINT64, nil, nil, nil, "ExecID of the fill being cancelled")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.executor_id = ProtoField.new("Executor Id", "cboe.dxeequities.binaryorderentry.boe3.v1.4.executorid", ftypes.UINT32, nil, nil, nil, "Short code representing the execution decision maker of the order")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.executor_qualified_role = ProtoField.new("Executor Qualified Role", "cboe.dxeequities.binaryorderentry.boe3.v1.4.executorqualifiedrole", ftypes.UINT8, nil, nil, nil, "Required whenever an ExecutorID is specified")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.expire_time_utc = ProtoField.new("Expire Time", "cboe.dxeequities.binaryorderentry.boe3.v1.4.expiretime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date and time (in UTC) that the order expires; required for GTD orders")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.expire_time = ProtoField.new("Expire Time", "cboe.dxeequities.binaryorderentry.boe3.v1.4.expiretime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date and time (in UTC) that the order expires; required for GTD orders")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.ext_exec_inst = ProtoField.new("Ext Exec Inst", "cboe.dxeequities.binaryorderentry.boe3.v1.4.extexecinst", ftypes.STRING, nil, nil, nil, "Extended execution instruction")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.fee_code = ProtoField.new("Fee Code", "cboe.dxeequities.binaryorderentry.boe3.v1.4.feecode", ftypes.STRING, nil, nil, nil, "Fee associated with an execution")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.firm_message_type = ProtoField.new("Message Type", "cboe.dxeequities.binaryorderentry.boe3.v1.4.firmmessagetype", ftypes.UINT16, nil, nil, nil, "type of message")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.in_flight = ProtoField.new("In Flight", "cboe.dxeequities.binaryorderentry.boe3.v1.4.inflight", ftypes.UINT16, nil, nil, nil, "Total number of messages received by the order handler which have not yet been acknowledged by the matching engine")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.instruction_details = ProtoField.new("Instruction Details", "cboe.dxeequities.binaryorderentry.boe3.v1.4.instructiondetails", ftypes.STRING, nil, nil, nil, "Characters after the 3rd; a fourth character is rejected")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.investor_id = ProtoField.new("Investor Id", "cboe.dxeequities.binaryorderentry.boe3.v1.4.investorid", ftypes.UINT32, nil, nil, nil, "Short code representing the investment decision maker of the order")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.investor_qualified_role = ProtoField.new("Investor Qualified Role", "cboe.dxeequities.binaryorderentry.boe3.v1.4.investorqualifiedrole", ftypes.UINT8, nil, nil, nil, "Required whenever an InvestorID is specified")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.last_mkt = ProtoField.new("Last Mkt", "cboe.dxeequities.binaryorderentry.boe3.v1.4.lastmkt", ftypes.STRING, nil, nil, nil, "Segment MIC of this fill")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.last_px = ProtoField.new("Last Px", "cboe.dxeequities.binaryorderentry.boe3.v1.4.lastpx", ftypes.DOUBLE, nil, nil, nil, "Price of this fill")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.last_shares = ProtoField.new("Last Shares", "cboe.dxeequities.binaryorderentry.boe3.v1.4.lastshares", ftypes.UINT32, nil, nil, nil, "Executed share quantity")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.leaves_qty = ProtoField.new("Leaves Qty", "cboe.dxeequities.binaryorderentry.boe3.v1.4.leavesqty", ftypes.UINT32, nil, nil, nil, "Quantity still open for further execution; if zero, the order is complete")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.liquidity_provision = ProtoField.new("Liquidity Provision", "cboe.dxeequities.binaryorderentry.boe3.v1.4.liquidityprovision", ftypes.STRING, nil, nil, nil, "Whether the order is related to liquidity provision activity, as defined by MiFID II")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.lock_auction = ProtoField.new("Lock Auction", "cboe.dxeequities.binaryorderentry.boe3.v1.4.lockauction", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0400, "Bit 10: the order cannot be cancelled while a Periodic Auction is active and it is priced at or through the indicative price")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.lockout_instruction = ProtoField.new("Lockout Instruction", "cboe.dxeequities.binaryorderentry.boe3.v1.4.lockoutinstruction", ftypes.STRING, nil, nil, nil, "3rd character: Lockout Instruction")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.lockout_reset = ProtoField.new("Lockout Reset", "cboe.dxeequities.binaryorderentry.boe3.v1.4.lockoutreset", ftypes.STRING, nil, nil, nil, "One lockout to release; codes may be combined, in any order")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.login_response_status = ProtoField.new("Login Response Status", "cboe.dxeequities.binaryorderentry.boe3.v1.4.loginresponsestatus", ftypes.STRING, nil, nil, nil, "Accepted, or the reason for the rejection.")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.login_response_text = ProtoField.new("Login Response Text", "cboe.dxeequities.binaryorderentry.boe3.v1.4.loginresponsetext", ftypes.STRING, nil, nil, nil, "Human-readable text with additional information about the reason for rejection. ASCII NUL (0x00) filled on the right, if necessary.")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.logout_reason = ProtoField.new("Logout Reason", "cboe.dxeequities.binaryorderentry.boe3.v1.4.logoutreason", ftypes.STRING, nil, nil, nil, "reason for the logout")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.logout_reason_text = ProtoField.new("Logout Reason Text", "cboe.dxeequities.binaryorderentry.boe3.v1.4.logoutreasontext", ftypes.STRING, nil, nil, nil, "Human-readable text with additional information about the reason for logout")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.mass_cancel_id = ProtoField.new("Mass Cancel Id", "cboe.dxeequities.binaryorderentry.boe3.v1.4.masscancelid", ftypes.STRING, nil, nil, nil, "Unique identifier for this purge request")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.mass_cancel_inst = ProtoField.new("Mass Cancel Inst", "cboe.dxeequities.binaryorderentry.boe3.v1.4.masscancelinst", ftypes.STRING)
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.matching_unit = ProtoField.new("Matching Unit", "cboe.dxeequities.binaryorderentry.boe3.v1.4.matchingunit", ftypes.UINT8, nil, nil, nil, "The matching unit which created this message. Matching units in BOE correspond to matching units on Multicast PITCH")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.max_floor = ProtoField.new("Max Floor", "cboe.dxeequities.binaryorderentry.boe3.v1.4.maxfloor", ftypes.UINT32, nil, nil, nil, "Portion of OrderQty to display; 0 displays the entire quantity")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.message_length = ProtoField.new("Message Length", "cboe.dxeequities.binaryorderentry.boe3.v1.4.messagelength", ftypes.UINT16, nil, nil, nil, "Number of bytes for the message, including this field but not including the two bytes of the StartOfMessage field")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.min_qty = ProtoField.new("Min Qty", "cboe.dxeequities.binaryorderentry.boe3.v1.4.minqty", ftypes.UINT32, nil, nil, nil, "Minimum fill quantity")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.modify_reject_reason = ProtoField.new("Modify Reject Reason", "cboe.dxeequities.binaryorderentry.boe3.v1.4.modifyrejectreason", ftypes.STRING, nil, nil, nil, "Reason for a modify rejection")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.mtp_modifier = ProtoField.new("Mtp Modifier", "cboe.dxeequities.binaryorderentry.boe3.v1.4.mtpmodifier", ftypes.STRING, nil, nil, nil, "1st character: MTP Modifier")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.number_of_units = ProtoField.new("Number Of Units", "cboe.dxeequities.binaryorderentry.boe3.v1.4.numberofunits", ftypes.UINT8, nil, nil, nil, "The number (possibly 0) of unit/sequence pairs to follow, one per unit from which the TPH has received messages over this port. The value must be 0 or 1 since all BOEv3 ports are associated to a single unit.")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.ord_type = ProtoField.new("Ord Type", "cboe.dxeequities.binaryorderentry.boe3.v1.4.ordtype", ftypes.STRING, nil, nil, nil, "Order type")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.order_id = ProtoField.new("Order Id", "cboe.dxeequities.binaryorderentry.boe3.v1.4.orderid", ftypes.UINT64, nil, nil, nil, "Order identifier supplied by Cboe")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.order_origination = ProtoField.new("Order Origination", "cboe.dxeequities.binaryorderentry.boe3.v1.4.orderorigination", ftypes.STRING, nil, nil, nil, "Whether DEA activity, as deemed by MiFID II, is involved in this order")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.order_qty = ProtoField.new("Order Qty", "cboe.dxeequities.binaryorderentry.boe3.v1.4.orderqty", ftypes.UINT32, nil, nil, nil, "Order quantity")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.order_reject_reason = ProtoField.new("Order Reject Reason", "cboe.dxeequities.binaryorderentry.boe3.v1.4.orderrejectreason", ftypes.STRING, nil, nil, nil, "Reason for an order rejection")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.order_restatement_reason = ProtoField.new("Order Restatement Reason", "cboe.dxeequities.binaryorderentry.boe3.v1.4.orderrestatementreason", ftypes.STRING, nil, nil, nil, "Reason for an Order Restated message")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.orig_cl_ord_id = ProtoField.new("Orig Cl Ord Id", "cboe.dxeequities.binaryorderentry.boe3.v1.4.origclordid", ftypes.STRING, nil, nil, nil, "ClOrdID of the original order")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.orig_time_utc = ProtoField.new("Orig Time", "cboe.dxeequities.binaryorderentry.boe3.v1.4.origtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date and time of the original trade, in UTC")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.orig_time = ProtoField.new("Orig Time", "cboe.dxeequities.binaryorderentry.boe3.v1.4.origtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date and time of the original trade, in UTC")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.password = ProtoField.new("Password", "cboe.dxeequities.binaryorderentry.boe3.v1.4.password", ftypes.STRING, nil, nil, nil, "The password associated with the SessionId and SessionSubId.")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.peg_difference = ProtoField.new("Peg Difference", "cboe.dxeequities.binaryorderentry.boe3.v1.4.pegdifference", ftypes.DOUBLE, nil, nil, nil, "Signed value added to the result of the peg calculation")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.post_only = ProtoField.new("Post Only", "cboe.dxeequities.binaryorderentry.boe3.v1.4.postonly", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "Bit 0: reject rather than remove visible liquidity")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.prevent_match = ProtoField.new("Prevent Match", "cboe.dxeequities.binaryorderentry.boe3.v1.4.preventmatch", ftypes.STRING)
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.price = ProtoField.new("Price", "cboe.dxeequities.binaryorderentry.boe3.v1.4.price", ftypes.DOUBLE, nil, nil, nil, "Limit price, or an optional cap price for pegged orders")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.purge_reject_reason = ProtoField.new("Purge Reject Reason", "cboe.dxeequities.binaryorderentry.boe3.v1.4.purgerejectreason", ftypes.STRING, nil, nil, nil, "Reason for a purge rejection")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.purge_reset = ProtoField.new("Purge Reset", "cboe.dxeequities.binaryorderentry.boe3.v1.4.purgereset", ftypes.STRING)
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.purge_reset_id = ProtoField.new("Purge Reset Id", "cboe.dxeequities.binaryorderentry.boe3.v1.4.purgeresetid", ftypes.STRING, nil, nil, nil, "Identifier for a Purge Reset request, returned on the Purge Reset Acknowledgement")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.purge_reset_result = ProtoField.new("Purge Reset Result", "cboe.dxeequities.binaryorderentry.boe3.v1.4.purgeresetresult", ftypes.STRING, nil, nil, nil, "Result of a Purge Reset request")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.replay_instruction = ProtoField.new("Replay Instruction", "cboe.dxeequities.binaryorderentry.boe3.v1.4.replayinstruction", ftypes.STRING, nil, nil, nil, "Controls replay behavior for unknown units.")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.reserved_bits_1_to_3 = ProtoField.new("Reserved Bits 1 To 3", "cboe.dxeequities.binaryorderentry.boe3.v1.4.reservedbits1to3", ftypes.UINT16, nil, base.DEC, 0x000E, "Bits 1-3: Lit book options, unused")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.reserved_bits_12_to_15 = ProtoField.new("Reserved Bits 12 To 15", "cboe.dxeequities.binaryorderentry.boe3.v1.4.reservedbits12to15", ftypes.UINT16, nil, base.DEC, 0xF000, "Bits 12-15: Reserved")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.reserved_bits_4_to_7 = ProtoField.new("Reserved Bits 4 To 7", "cboe.dxeequities.binaryorderentry.boe3.v1.4.reservedbits4to7", ftypes.UINT16, nil, base.DEC, 0x00F0, "Bits 4-7: Reserved")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.reserved_field = ProtoField.new("Reserved Field", "cboe.dxeequities.binaryorderentry.boe3.v1.4.reservedfield", ftypes.BYTES, nil, nil, nil, "Reserved header field")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.risk_group_id = ProtoField.new("Risk Group Id", "cboe.dxeequities.binaryorderentry.boe3.v1.4.riskgroupid", ftypes.UINT16, nil, nil, nil, "Custom risk group identifier")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.risk_group_id_cnt = ProtoField.new("Risk Group Id Cnt", "cboe.dxeequities.binaryorderentry.boe3.v1.4.riskgroupidcnt", ftypes.UINT8, nil, nil, nil, "Number of RiskGroupID entries to follow (0-10)")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.routing_inst_2 = ProtoField.new("Routing Inst 2", "cboe.dxeequities.binaryorderentry.boe3.v1.4.routinginst2", ftypes.UINT16, nil, nil, nil, "Sweep chain specifying the routing strategy; each nibble is a venue in sweep priority order, the lowest being the final resting book")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.secondary_order_id = ProtoField.new("Secondary Order Id", "cboe.dxeequities.binaryorderentry.boe3.v1.4.secondaryorderid", ftypes.UINT64, nil, nil, nil, "Alternative OrderID present on Cboe market data feeds, or OrderID of the contra side of a prevented match")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.sequence_number = ProtoField.new("Sequence Number", "cboe.dxeequities.binaryorderentry.boe3.v1.4.sequencenumber", ftypes.UINT32, nil, nil, nil, "Last Received Sequence number for the unit.")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.session_id = ProtoField.new("Session Id", "cboe.dxeequities.binaryorderentry.boe3.v1.4.sessionid", ftypes.STRING, nil, nil, nil, "Session Id as supplied by CFE")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.session_sub_id = ProtoField.new("Session Sub Id", "cboe.dxeequities.binaryorderentry.boe3.v1.4.sessionsubid", ftypes.STRING, nil, nil, nil, "Session Sub Id as supplied by CFE")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.side = ProtoField.new("Side", "cboe.dxeequities.binaryorderentry.boe3.v1.4.side", ftypes.STRING, nil, nil, nil, "Side of the order")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.start_of_message = ProtoField.new("Start Of Message", "cboe.dxeequities.binaryorderentry.boe3.v1.4.startofmessage", ftypes.UINT16, nil, nil, nil, "B0 E3 (58288)")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.sub_liquidity_indicator = ProtoField.new("Sub Liquidity Indicator", "cboe.dxeequities.binaryorderentry.boe3.v1.4.subliquidityindicator", ftypes.STRING, nil, nil, nil, "Additional information about an execution or an order acknowledgement; the meaning depends on the message and on BaseLiquidityIndicator")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.symbol = ProtoField.new("Symbol", "cboe.dxeequities.binaryorderentry.boe3.v1.4.symbol", ftypes.STRING, nil, nil, nil, "Uniform symbology identifier for the instrument")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.target_matching_unit = ProtoField.new("Target Matching Unit", "cboe.dxeequities.binaryorderentry.boe3.v1.4.targetmatchingunit", ftypes.UINT8, nil, nil, nil, "Matching unit the message is sent to; if zero, it is sent to all matching units")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.text = ProtoField.new("Text", "cboe.dxeequities.binaryorderentry.boe3.v1.4.text", ftypes.STRING, nil, nil, nil, "Human-readable text with more information about the reject reason")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.time_in_force = ProtoField.new("Time In Force", "cboe.dxeequities.binaryorderentry.boe3.v1.4.timeinforce", ftypes.STRING, nil, nil, nil, "How long the order is in force")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.trading_group_id = ProtoField.new("Trading Group Id", "cboe.dxeequities.binaryorderentry.boe3.v1.4.tradinggroupid", ftypes.STRING, nil, nil, nil, "3rd character: Trading Group ID (optional), Member specified alphanumeric value")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.transaction_time_utc = ProtoField.new("Transaction Time", "cboe.dxeequities.binaryorderentry.boe3.v1.4.transactiontime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time the event occurred in the Cboe matching engine")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.transaction_time = ProtoField.new("Transaction Time", "cboe.dxeequities.binaryorderentry.boe3.v1.4.transactiontime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time the event occurred in the Cboe matching engine")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.unique_id_level = ProtoField.new("Unique Id Level", "cboe.dxeequities.binaryorderentry.boe3.v1.4.uniqueidlevel", ftypes.STRING, nil, nil, nil, "2nd character: Unique ID Level")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.unit_number = ProtoField.new("Unit Number", "cboe.dxeequities.binaryorderentry.boe3.v1.4.unitnumber", ftypes.UINT8, nil, nil, nil, "A unit number.")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.unit_sequence = ProtoField.new("Unit Sequence", "cboe.dxeequities.binaryorderentry.boe3.v1.4.unitsequence", ftypes.STRING)
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.waiver_type = ProtoField.new("Waiver Type", "cboe.dxeequities.binaryorderentry.boe3.v1.4.waivertype", ftypes.STRING, nil, nil, nil, "The pre-trade transparency waiver the execution was made under")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.working_price = ProtoField.new("Working Price", "cboe.dxeequities.binaryorderentry.boe3.v1.4.workingprice", ftypes.DOUBLE, nil, nil, nil, "Price the order is working at; zero when the order is not booked")

-- Cboe DxeEquities BinaryOrderEntry Boe3 1.4 Framing
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.exchange_message_header = ProtoField.new("Message Header", "cboe.dxeequities.binaryorderentry.boe3.v1.4.exchangemessageheader", ftypes.STRING, nil, nil, nil, "Message header of a packet sent by the exchange")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.exchange_packet = ProtoField.new("Packet", "cboe.dxeequities.binaryorderentry.boe3.v1.4.exchangepacket", ftypes.STRING, nil, nil, nil, "Binary Order Entry Tcp Packet sent by the exchange")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.firm_message_header = ProtoField.new("Message Header", "cboe.dxeequities.binaryorderentry.boe3.v1.4.firmmessageheader", ftypes.STRING, nil, nil, nil, "Message header of a packet sent by the firm")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.firm_packet = ProtoField.new("Packet", "cboe.dxeequities.binaryorderentry.boe3.v1.4.firmpacket", ftypes.STRING, nil, nil, nil, "Binary Order Entry Tcp Packet sent by the firm")

-- Cboe DxeEquities BinaryOrderEntry 1.4 Application Messages
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.cancel_order_eu_equities_v_1 = ProtoField.new("Cancel Order Eu Equities V 1", "cboe.dxeequities.binaryorderentry.boe3.v1.4.cancelordereuequitiesv1", ftypes.STRING, nil, nil, nil, "Requests cancellation of a resting order")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.cancel_rejected_eu_equities_v_1 = ProtoField.new("Cancel Rejected Eu Equities V 1", "cboe.dxeequities.binaryorderentry.boe3.v1.4.cancelrejectedeuequitiesv1", ftypes.STRING, nil, nil, nil, "Sent when a cancel request is rejected")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.done_for_day_eu_equities_v_1 = ProtoField.new("Done For Day Eu Equities V 1", "cboe.dxeequities.binaryorderentry.boe3.v1.4.donefordayeuequitiesv1", ftypes.STRING, nil, nil, nil, "Sent at the end of the trading day for each GTC or GTD order that persists to a later trading day")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.modify_order_eu_equities_v_1 = ProtoField.new("Modify Order Eu Equities V 1", "cboe.dxeequities.binaryorderentry.boe3.v1.4.modifyordereuequitiesv1", ftypes.STRING, nil, nil, nil, "Requests modification of the price, quantity, type or expiry of a resting order")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.modify_rejected_eu_equities_v_1 = ProtoField.new("Modify Rejected Eu Equities V 1", "cboe.dxeequities.binaryorderentry.boe3.v1.4.modifyrejectedeuequitiesv1", ftypes.STRING, nil, nil, nil, "Sent when a modify request is rejected")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.new_order_eu_equities_v_1 = ProtoField.new("New Order Eu Equities V 1", "cboe.dxeequities.binaryorderentry.boe3.v1.4.newordereuequitiesv1", ftypes.STRING, nil, nil, nil, "Submits a new order; every field is fixed and must be present")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.order_acknowledgement_eu_equities_v_1 = ProtoField.new("Order Acknowledgement Eu Equities V 1", "cboe.dxeequities.binaryorderentry.boe3.v1.4.orderacknowledgementeuequitiesv1", ftypes.STRING, nil, nil, nil, "Confirms that a new order has been accepted, or that a GTC or GTD order was carried from a previous day")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.order_cancelled_eu_equities_v_1 = ProtoField.new("Order Cancelled Eu Equities V 1", "cboe.dxeequities.binaryorderentry.boe3.v1.4.ordercancelledeuequitiesv1", ftypes.STRING, nil, nil, nil, "Confirms that an order has been cancelled, solicited or unsolicited")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.order_execution_eu_equities_v_1 = ProtoField.new("Order Execution Eu Equities V 1", "cboe.dxeequities.binaryorderentry.boe3.v1.4.orderexecutioneuequitiesv1", ftypes.STRING, nil, nil, nil, "Sent when an order is partially or fully executed")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.order_modified_eu_equities_v_1 = ProtoField.new("Order Modified Eu Equities V 1", "cboe.dxeequities.binaryorderentry.boe3.v1.4.ordermodifiedeuequitiesv1", ftypes.STRING, nil, nil, nil, "Confirms that an order has been modified")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.order_rejected_eu_equities_v_1 = ProtoField.new("Order Rejected Eu Equities V 1", "cboe.dxeequities.binaryorderentry.boe3.v1.4.orderrejectedeuequitiesv1", ftypes.STRING, nil, nil, nil, "Sent when a new order is rejected")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.order_restated_eu_equities_v_1 = ProtoField.new("Order Restated Eu Equities V 1", "cboe.dxeequities.binaryorderentry.boe3.v1.4.orderrestatedeuequitiesv1", ftypes.STRING, nil, nil, nil, "An order was modified without an explicit Modify Order request")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.purge_acknowledgement_eu_equities_v_1 = ProtoField.new("Purge Acknowledgement Eu Equities V 1", "cboe.dxeequities.binaryorderentry.boe3.v1.4.purgeacknowledgementeuequitiesv1", ftypes.STRING, nil, nil, nil, "Confirms that a purge request has been processed")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.purge_orders_eu_equities_v_1 = ProtoField.new("Purge Orders Eu Equities V 1", "cboe.dxeequities.binaryorderentry.boe3.v1.4.purgeorderseuequitiesv1", ftypes.STRING, nil, nil, nil, "Requests cancellation of a group of orders across all of the firm's sessions; accepted only on purge ports")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.purge_rejected_eu_equities_v_1 = ProtoField.new("Purge Rejected Eu Equities V 1", "cboe.dxeequities.binaryorderentry.boe3.v1.4.purgerejectedeuequitiesv1", ftypes.STRING, nil, nil, nil, "Sent when a purge request is rejected")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.purge_reset_acknowledgement_eu_equities_v_1 = ProtoField.new("Purge Reset Acknowledgement Eu Equities V 1", "cboe.dxeequities.binaryorderentry.boe3.v1.4.purgeresetacknowledgementeuequitiesv1", ftypes.STRING, nil, nil, nil, "Sent in response to every Purge Reset message")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.purge_reset_eu_equities_v_1 = ProtoField.new("Purge Reset Eu Equities V 1", "cboe.dxeequities.binaryorderentry.boe3.v1.4.purgereseteuequitiesv1", ftypes.STRING, nil, nil, nil, "Releases a self-imposed lockout set by a Purge Orders message")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.trade_cancel_correct_eu_equities_v_1 = ProtoField.new("Trade Cancel Correct Eu Equities V 1", "cboe.dxeequities.binaryorderentry.boe3.v1.4.tradecancelcorrecteuequitiesv1", ftypes.STRING, nil, nil, nil, "Sent when a previously reported execution is cancelled (busted); trade corrections are not supported in Europe")

-- Cboe DxeEquities BinaryOrderEntry 1.4 Session Messages
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "cboe.dxeequities.binaryorderentry.boe3.v1.4.clientheartbeat", ftypes.BYTES, nil, nil, nil, "Boe3 client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.login_request_message = ProtoField.new("Login Request Message", "cboe.dxeequities.binaryorderentry.boe3.v1.4.loginrequestmessage", ftypes.STRING, nil, nil, nil, "A Login Request message must be sent as the first message upon connection")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.login_response_message = ProtoField.new("Login Response Message", "cboe.dxeequities.binaryorderentry.boe3.v1.4.loginresponsemessage", ftypes.STRING, nil, nil, nil, "A Login Response message is sent in response to a Login Request message")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.logout_request = ProtoField.new("Logout Request", "cboe.dxeequities.binaryorderentry.boe3.v1.4.logoutrequest", ftypes.BYTES, nil, nil, nil, "Boe3 client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.logout_response_message = ProtoField.new("Logout Response Message", "cboe.dxeequities.binaryorderentry.boe3.v1.4.logoutresponsemessage", ftypes.STRING, nil, nil, nil, "A Logout Response is usually sent in response to a Logout Request")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.replay_complete = ProtoField.new("Replay Complete", "cboe.dxeequities.binaryorderentry.boe3.v1.4.replaycomplete", ftypes.BYTES, nil, nil, nil, "Boe3 server signals that the replay of missed messages is complete; carries no payload")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "cboe.dxeequities.binaryorderentry.boe3.v1.4.serverheartbeat", ftypes.BYTES, nil, nil, nil, "Boe3 server sends a heartbeat to indicate the connection is alive; carries no payload")

-- Cboe DxeEquities BinaryOrderEntry Boe3 1.4 Generated Fields
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.lockout_reset_index = ProtoField.new("Lockout Reset Index", "cboe.dxeequities.binaryorderentry.boe3.v1.4.lockoutresetindex", ftypes.UINT16)
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.risk_group_id_index = ProtoField.new("Risk Group Id Index", "cboe.dxeequities.binaryorderentry.boe3.v1.4.riskgroupidindex", ftypes.UINT16)
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.unit_sequence_index = ProtoField.new("Unit Sequence Index", "cboe.dxeequities.binaryorderentry.boe3.v1.4.unitsequenceindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.experts.message_length_too_small = ProtoExpert.new("cboe.dxeequities.binaryorderentry.boe3.v1.4.messagelengthtoosmall", "Message Length too small to reach the end of its Firm Message Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Cboe DxeEquities BinaryOrderEntry Boe3 1.4 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_dxeequities_binaryorderentry_boe3_v1_4.timestamp_format = 3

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

-- Cboe DxeEquities BinaryOrderEntry Boe3 1.4 Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.session_messages = true
show.padding = false
show.indexes = true

-- Register Cboe DxeEquities BinaryOrderEntry Boe3 1.4 Show Options
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.show_application_messages then
    show.application_messages = omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.show_headers then
    show.headers = omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.show_headers
  end
  if show.padding ~= omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.show_padding then
    show.padding = omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.show_padding
  end
  if show.session_messages ~= omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.show_session_messages then
    show.session_messages = omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.show_session_messages
  end
  if show.structs ~= omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.show_structs then
    show.structs = omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.show_indexes then
    show.indexes = omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.show_indexes
  end
  if cboe_dxeequities_binaryorderentry_boe3_v1_4.timestamp_format ~= omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.timestamp_format then
    cboe_dxeequities_binaryorderentry_boe3_v1_4.timestamp_format = omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.timestamp_format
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
-- Cboe DxeEquities BinaryOrderEntry Boe3 1.4 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Account: Account; may be made available in the clearing file

cboe_dxeequities_binaryorderentry_boe3_v1_4.account = {}

-- Size: Account
cboe_dxeequities_binaryorderentry_boe3_v1_4.account.size = 16

-- Display: Account
cboe_dxeequities_binaryorderentry_boe3_v1_4.account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Account: No Value"
  end

  return "Account: "..value
end

-- Dissect: Account
cboe_dxeequities_binaryorderentry_boe3_v1_4.account.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.account.size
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

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.account.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Account: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.account, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Acknowledgement Style: 2nd character: Acknowledgement Style

cboe_dxeequities_binaryorderentry_boe3_v1_4.acknowledgement_style = {}

-- Size: Acknowledgement Style
cboe_dxeequities_binaryorderentry_boe3_v1_4.acknowledgement_style.size = 1

-- Display: Acknowledgement Style
cboe_dxeequities_binaryorderentry_boe3_v1_4.acknowledgement_style.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Acknowledgement Style: No Value"
  end

  if value == "M" then
    return "Acknowledgement Style: Order Cancelled Messages (M)"
  end
  if value == "S" then
    return "Acknowledgement Style: Single Purge Acknowledgement (S)"
  end
  if value == "B" then
    return "Acknowledgement Style: Order Cancelled And Purge Acknowledgement (B)"
  end

  return "Acknowledgement Style: Unknown("..value..")"
end

-- Dissect: Acknowledgement Style
cboe_dxeequities_binaryorderentry_boe3_v1_4.acknowledgement_style.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.acknowledgement_style.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.acknowledgement_style.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Acknowledgement Style: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.acknowledgement_style, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Algorithmic Indicator: Whether an algorithm was involved in the investment decision or execution
-- of this order

cboe_dxeequities_binaryorderentry_boe3_v1_4.algorithmic_indicator = {}

-- Size: Algorithmic Indicator
cboe_dxeequities_binaryorderentry_boe3_v1_4.algorithmic_indicator.size = 1

-- Display: Algorithmic Indicator
cboe_dxeequities_binaryorderentry_boe3_v1_4.algorithmic_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Algorithmic Indicator: No Value"
  end

  if value == "N" then
    return "Algorithmic Indicator: No Algorithm (N)"
  end
  if value == "Y" then
    return "Algorithmic Indicator: Algorithm (Y)"
  end

  return "Algorithmic Indicator: Unknown("..value..")"
end

-- Dissect: Algorithmic Indicator
cboe_dxeequities_binaryorderentry_boe3_v1_4.algorithmic_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.algorithmic_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.algorithmic_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Algorithmic Indicator: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.algorithmic_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Base Liquidity Indicator: Whether the trade added or removed liquidity, or was routed to another
-- market

cboe_dxeequities_binaryorderentry_boe3_v1_4.base_liquidity_indicator = {}

-- Size: Base Liquidity Indicator
cboe_dxeequities_binaryorderentry_boe3_v1_4.base_liquidity_indicator.size = 1

-- Display: Base Liquidity Indicator
cboe_dxeequities_binaryorderentry_boe3_v1_4.base_liquidity_indicator.display = function(value)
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
    return "Base Liquidity Indicator: Auction Trade (C)"
  end

  return "Base Liquidity Indicator: Unknown("..value..")"
end

-- Dissect: Base Liquidity Indicator
cboe_dxeequities_binaryorderentry_boe3_v1_4.base_liquidity_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.base_liquidity_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.base_liquidity_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Base Liquidity Indicator: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.base_liquidity_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Orig On Reject: Handling of the original order on failure to modify

cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_orig_on_reject = {}

-- Size: Cancel Orig On Reject
cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_orig_on_reject.size = 1

-- Display: Cancel Orig On Reject
cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_orig_on_reject.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cancel Orig On Reject: No Value"
  end

  if value == "N" then
    return "Cancel Orig On Reject: Leave Original Order (N)"
  end
  if value == "Y" then
    return "Cancel Orig On Reject: Cancel Original Order (Y)"
  end

  return "Cancel Orig On Reject: Unknown("..value..")"
end

-- Dissect: Cancel Orig On Reject
cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_orig_on_reject.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_orig_on_reject.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_orig_on_reject.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cancel Orig On Reject: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.cancel_orig_on_reject, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Reason: Reason for the order cancellation

cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_reason = {}

-- Size: Cancel Reason
cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_reason.size = 1

-- Display: Cancel Reason
cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cancel Reason: No Value"
  end

  if value == " " then
    return "Cancel Reason: Success (<whitespace>)"
  end
  if value == "A" then
    return "Cancel Reason: Administrative Rejection (A)"
  end
  if value == "D" then
    return "Cancel Reason: Duplicate Identifier (D)"
  end
  if value == "H" then
    return "Cancel Reason: Halted (H)"
  end
  if value == "I" then
    return "Cancel Reason: Data Centre Inactive (I)"
  end
  if value == "K" then
    return "Cancel Reason: Order Rate Threshold Exceeded (K)"
  end
  if value == "L" then
    return "Cancel Reason: Would Lock Or Cross (L)"
  end
  if value == "M" then
    return "Cancel Reason: Order Price And Size Exceeded (M)"
  end
  if value == "N" then
    return "Cancel Reason: No Liquidity Available (N)"
  end
  if value == "O" then
    return "Cancel Reason: Unknown Order (O)"
  end
  if value == "T" then
    return "Cancel Reason: Would Trade Through (T)"
  end
  if value == "U" then
    return "Cancel Reason: User Requested (U)"
  end
  if value == "V" then
    return "Cancel Reason: Would Wash (V)"
  end
  if value == "W" then
    return "Cancel Reason: Add Liquidity Only Would Remove (W)"
  end
  if value == "X" then
    return "Cancel Reason: Order Expired (X)"
  end
  if value == "Y" then
    return "Cancel Reason: Symbol Not Supported (Y)"
  end
  if value == "Z" then
    return "Cancel Reason: Unforeseen Reason (Z)"
  end
  if value == "f" then
    return "Cancel Reason: Risk Management Firm Level (f)"
  end
  if value == "k" then
    return "Cancel Reason: Locked In Periodic Auction (k)"
  end
  if value == "l" then
    return "Cancel Reason: Large In Scale Check Failed (l)"
  end
  if value == "m" then
    return "Cancel Reason: Risk Limit Exceeded (m)"
  end
  if value == "o" then
    return "Cancel Reason: Max Open Orders Exceeded (o)"
  end
  if value == "p" then
    return "Cancel Reason: Static Collar Breach Or Volatility Interrupt (p)"
  end
  if value == "s" then
    return "Cancel Reason: Risk Management Symbol Level (s)"
  end
  if value == "v" then
    return "Cancel Reason: Double Volume Cap (v)"
  end
  if value == "y" then
    return "Cancel Reason: Received During Replay (y)"
  end
  if value == "z" then
    return "Cancel Reason: Session End (z)"
  end
  if value == "+" then
    return "Cancel Reason: Risk Management Efid Group Level (+)"
  end

  return "Cancel Reason: Unknown("..value..")"
end

-- Dissect: Cancel Reason
cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 and range:raw() ~= "\32" then
    display = "Cancel Reason: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.cancel_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Reject Reason: Reason for a cancel rejection

cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_reject_reason = {}

-- Size: Cancel Reject Reason
cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_reject_reason.size = 1

-- Display: Cancel Reject Reason
cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cancel Reject Reason: No Value"
  end

  if value == " " then
    return "Cancel Reject Reason: Success (<whitespace>)"
  end
  if value == "A" then
    return "Cancel Reject Reason: Administrative Rejection (A)"
  end
  if value == "D" then
    return "Cancel Reject Reason: Duplicate Identifier (D)"
  end
  if value == "H" then
    return "Cancel Reject Reason: Halted (H)"
  end
  if value == "I" then
    return "Cancel Reject Reason: Data Centre Inactive (I)"
  end
  if value == "K" then
    return "Cancel Reject Reason: Order Rate Threshold Exceeded (K)"
  end
  if value == "L" then
    return "Cancel Reject Reason: Would Lock Or Cross (L)"
  end
  if value == "M" then
    return "Cancel Reject Reason: Order Price And Size Exceeded (M)"
  end
  if value == "N" then
    return "Cancel Reject Reason: No Liquidity Available (N)"
  end
  if value == "O" then
    return "Cancel Reject Reason: Unknown Order (O)"
  end
  if value == "T" then
    return "Cancel Reject Reason: Would Trade Through (T)"
  end
  if value == "U" then
    return "Cancel Reject Reason: User Requested (U)"
  end
  if value == "V" then
    return "Cancel Reject Reason: Would Wash (V)"
  end
  if value == "W" then
    return "Cancel Reject Reason: Add Liquidity Only Would Remove (W)"
  end
  if value == "X" then
    return "Cancel Reject Reason: Order Expired (X)"
  end
  if value == "Y" then
    return "Cancel Reject Reason: Symbol Not Supported (Y)"
  end
  if value == "Z" then
    return "Cancel Reject Reason: Unforeseen Reason (Z)"
  end
  if value == "f" then
    return "Cancel Reject Reason: Risk Management Firm Level (f)"
  end
  if value == "k" then
    return "Cancel Reject Reason: Locked In Periodic Auction (k)"
  end
  if value == "l" then
    return "Cancel Reject Reason: Large In Scale Check Failed (l)"
  end
  if value == "m" then
    return "Cancel Reject Reason: Risk Limit Exceeded (m)"
  end
  if value == "o" then
    return "Cancel Reject Reason: Max Open Orders Exceeded (o)"
  end
  if value == "p" then
    return "Cancel Reject Reason: Static Collar Breach Or Volatility Interrupt (p)"
  end
  if value == "s" then
    return "Cancel Reject Reason: Risk Management Symbol Level (s)"
  end
  if value == "v" then
    return "Cancel Reject Reason: Double Volume Cap (v)"
  end
  if value == "y" then
    return "Cancel Reject Reason: Received During Replay (y)"
  end
  if value == "z" then
    return "Cancel Reject Reason: Session End (z)"
  end
  if value == "+" then
    return "Cancel Reject Reason: Risk Management Efid Group Level (+)"
  end

  return "Cancel Reject Reason: Unknown("..value..")"
end

-- Dissect: Cancel Reject Reason
cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 and range:raw() ~= "\32" then
    display = "Cancel Reject Reason: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.cancel_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancelled Order Count: Number of orders cancelled by this purge

cboe_dxeequities_binaryorderentry_boe3_v1_4.cancelled_order_count = {}

-- Size: Cancelled Order Count
cboe_dxeequities_binaryorderentry_boe3_v1_4.cancelled_order_count.size = 4

-- Parse: Cancelled Order Count
cboe_dxeequities_binaryorderentry_boe3_v1_4.cancelled_order_count.parse = TvbRange.le_uint

-- Display: Cancelled Order Count
cboe_dxeequities_binaryorderentry_boe3_v1_4.cancelled_order_count.display = function(value)
  return "Cancelled Order Count: "..value
end

-- Dissect: Cancelled Order Count
cboe_dxeequities_binaryorderentry_boe3_v1_4.cancelled_order_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.cancelled_order_count.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.cancelled_order_count.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.cancelled_order_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.cancelled_order_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Capacity: Capacity of the order; sent on New Order only

cboe_dxeequities_binaryorderentry_boe3_v1_4.capacity = {}

-- Size: Capacity
cboe_dxeequities_binaryorderentry_boe3_v1_4.capacity.size = 1

-- Display: Capacity
cboe_dxeequities_binaryorderentry_boe3_v1_4.capacity.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Capacity: No Value"
  end

  if value == "A" then
    return "Capacity: Agency (A)"
  end
  if value == "P" then
    return "Capacity: Principal (P)"
  end
  if value == "R" then
    return "Capacity: Riskless Principal (R)"
  end

  return "Capacity: Unknown("..value..")"
end

-- Dissect: Capacity
cboe_dxeequities_binaryorderentry_boe3_v1_4.capacity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.capacity.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.capacity.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Capacity: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.capacity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ccp: The CCP handling the trade

cboe_dxeequities_binaryorderentry_boe3_v1_4.ccp = {}

-- Size: Ccp
cboe_dxeequities_binaryorderentry_boe3_v1_4.ccp.size = 1

-- Display: Ccp
cboe_dxeequities_binaryorderentry_boe3_v1_4.ccp.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Ccp: No Value"
  end

  if value == "E" then
    return "Ccp: Cboe Clear (E)"
  end
  if value == "L" then
    return "Ccp: Lch Ltd (L)"
  end
  if value == "X" then
    return "Ccp: Six X Clear (X)"
  end
  if value == "N" then
    return "Ccp: None (N)"
  end

  return "Ccp: Unknown("..value..")"
end

-- Dissect: Ccp
cboe_dxeequities_binaryorderentry_boe3_v1_4.ccp.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.ccp.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.ccp.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Ccp: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.ccp, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cl Ord Id: Day-unique ID chosen by the client

cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id = {}

-- Size: Cl Ord Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.size = 20

-- Display: Cl Ord Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cl Ord Id: No Value"
  end

  return "Cl Ord Id: "..value
end

-- Dissect: Cl Ord Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.size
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

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cl Ord Id: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.cl_ord_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Account: Supplemental identifier, recorded and made available in execution reports

cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_account = {}

-- Size: Clearing Account
cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_account.size = 4

-- Display: Clearing Account
cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Clearing Account: No Value"
  end

  return "Clearing Account: "..value
end

-- Dissect: Clearing Account
cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_account.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_account.size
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

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_account.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Clearing Account: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.clearing_account, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Firm: Firm that will clear the trade; if empty (all binary zero), a default is used

cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm = {}

-- Size: Clearing Firm
cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.size = 4

-- Display: Clearing Firm
cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Clearing Firm: No Value"
  end

  return "Clearing Firm: "..value
end

-- Dissect: Clearing Firm
cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.size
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

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Clearing Firm: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.clearing_firm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Firm Filter: 1st character: ClearingFirm filter

cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm_filter = {}

-- Size: Clearing Firm Filter
cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm_filter.size = 1

-- Display: Clearing Firm Filter
cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm_filter.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Clearing Firm Filter: No Value"
  end

  if value == "A" then
    return "Clearing Firm Filter: No Filtering (A)"
  end
  if value == "F" then
    return "Clearing Firm Filter: Specified Clearing Firm (F)"
  end

  return "Clearing Firm Filter: Unknown("..value..")"
end

-- Dissect: Clearing Firm Filter
cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm_filter.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm_filter.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm_filter.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Clearing Firm Filter: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.clearing_firm_filter, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Id: Short code representing the client behind the order

cboe_dxeequities_binaryorderentry_boe3_v1_4.client_id = {}

-- Size: Client Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.client_id.size = 4

-- Parse: Client Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.client_id.parse = TvbRange.le_uint

-- Display: Client Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.client_id.labels = {
  [0] = "Client Id: None (0)",
  [1] = "Client Id: Aggregation (1)",
  [2] = "Client Id: Pending Allocation (2)",
}

cboe_dxeequities_binaryorderentry_boe3_v1_4.client_id.display = function(value)
  return cboe_dxeequities_binaryorderentry_boe3_v1_4.client_id.labels[value] or "Client Id: "..value
end

-- Dissect: Client Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.client_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.client_id.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.client_id.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.client_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.client_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Qualified Role: Required whenever a ClientID is specified

cboe_dxeequities_binaryorderentry_boe3_v1_4.client_qualified_role = {}

-- Size: Client Qualified Role
cboe_dxeequities_binaryorderentry_boe3_v1_4.client_qualified_role.size = 1

-- Parse: Client Qualified Role
cboe_dxeequities_binaryorderentry_boe3_v1_4.client_qualified_role.parse = TvbRange.uint

-- Display: Client Qualified Role
cboe_dxeequities_binaryorderentry_boe3_v1_4.client_qualified_role.labels = {
  [0] = "Client Qualified Role: None (0)",
  [23] = "Client Qualified Role: Firm Or Legal Entity (23)",
  [24] = "Client Qualified Role: Natural Person (24)",
}

cboe_dxeequities_binaryorderentry_boe3_v1_4.client_qualified_role.display = function(value)
  return cboe_dxeequities_binaryorderentry_boe3_v1_4.client_qualified_role.labels[value] or "Client Qualified Role: Unknown("..value..")"
end

-- Dissect: Client Qualified Role
cboe_dxeequities_binaryorderentry_boe3_v1_4.client_qualified_role.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.client_qualified_role.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.client_qualified_role.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.client_qualified_role.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.client_qualified_role, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Sequence: Last inbound (TPH to CFE) message sequence number processed by CFE on this port.

cboe_dxeequities_binaryorderentry_boe3_v1_4.client_sequence = {}

-- Size: Client Sequence
cboe_dxeequities_binaryorderentry_boe3_v1_4.client_sequence.size = 4

-- Parse: Client Sequence
cboe_dxeequities_binaryorderentry_boe3_v1_4.client_sequence.parse = TvbRange.le_uint

-- Display: Client Sequence
cboe_dxeequities_binaryorderentry_boe3_v1_4.client_sequence.display = function(value)
  return "Client Sequence: "..value
end

-- Dissect: Client Sequence
cboe_dxeequities_binaryorderentry_boe3_v1_4.client_sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.client_sequence.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.client_sequence.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.client_sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.client_sequence, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contra Broker: Market of execution, by its ISO Market Identification Code (MIC)

cboe_dxeequities_binaryorderentry_boe3_v1_4.contra_broker = {}

-- Size: Contra Broker
cboe_dxeequities_binaryorderentry_boe3_v1_4.contra_broker.size = 4

-- Display: Contra Broker
cboe_dxeequities_binaryorderentry_boe3_v1_4.contra_broker.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Contra Broker: No Value"
  end

  return "Contra Broker: "..value
end

-- Dissect: Contra Broker
cboe_dxeequities_binaryorderentry_boe3_v1_4.contra_broker.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.contra_broker.size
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

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.contra_broker.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Contra Broker: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.contra_broker, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Display Indicator: Whether the order is visible

cboe_dxeequities_binaryorderentry_boe3_v1_4.display_indicator = {}

-- Size: Display Indicator
cboe_dxeequities_binaryorderentry_boe3_v1_4.display_indicator.size = 1

-- Display: Display Indicator
cboe_dxeequities_binaryorderentry_boe3_v1_4.display_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Display Indicator: No Value"
  end

  if value == "V" then
    return "Display Indicator: Visible (V)"
  end
  if value == "I" then
    return "Display Indicator: Invisible (I)"
  end

  return "Display Indicator: Unknown("..value..")"
end

-- Dissect: Display Indicator
cboe_dxeequities_binaryorderentry_boe3_v1_4.display_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.display_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.display_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Display Indicator: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.display_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Display Price: Price the order is displayed at; zero when the order is not booked

cboe_dxeequities_binaryorderentry_boe3_v1_4.display_price = {}

-- Size: Display Price
cboe_dxeequities_binaryorderentry_boe3_v1_4.display_price.size = 8

-- Parse: Display Price
cboe_dxeequities_binaryorderentry_boe3_v1_4.display_price.parse = TvbRange.le_int64

-- Display: Display Price
cboe_dxeequities_binaryorderentry_boe3_v1_4.display_price.display = function(value)
  return "Display Price: "..value
end

-- Translate: Display Price
cboe_dxeequities_binaryorderentry_boe3_v1_4.display_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Display Price
cboe_dxeequities_binaryorderentry_boe3_v1_4.display_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.display_price.size
  local range = buffer(offset, length)
  local raw = cboe_dxeequities_binaryorderentry_boe3_v1_4.display_price.parse(range)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.display_price.translate(raw)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.display_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.display_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exchange Message Type: type of message

cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message_type = {}

-- Size: Exchange Message Type
cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message_type.size = 2

-- Parse: Exchange Message Type
cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message_type.parse = TvbRange.le_uint

-- Display: Exchange Message Type
cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message_type.labels = {
  [501] = "Message Type: Login Response Message (501)",
  [502] = "Message Type: Replay Complete Message (502)",
  [503] = "Message Type: Logout Response Message (503)",
  [504] = "Message Type: Server Heartbeat Message (504)",
  [7501] = "Message Type: Order Acknowledgement Eu Equities V 1 (7501)",
  [7502] = "Message Type: Order Rejected Eu Equities V 1 (7502)",
  [7506] = "Message Type: Order Cancelled Eu Equities V 1 (7506)",
  [7507] = "Message Type: Cancel Rejected Eu Equities V 1 (7507)",
  [7503] = "Message Type: Order Modified Eu Equities V 1 (7503)",
  [7504] = "Message Type: Modify Rejected Eu Equities V 1 (7504)",
  [7505] = "Message Type: Order Execution Eu Equities V 1 (7505)",
  [7509] = "Message Type: Purge Acknowledgement Eu Equities V 1 (7509)",
  [7510] = "Message Type: Purge Rejected Eu Equities V 1 (7510)",
  [7511] = "Message Type: Order Restated Eu Equities V 1 (7511)",
  [7508] = "Message Type: Trade Cancel Correct Eu Equities V 1 (7508)",
  [7512] = "Message Type: Done For Day Eu Equities V 1 (7512)",
  [7513] = "Message Type: Purge Reset Acknowledgement Eu Equities V 1 (7513)",
}

cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message_type.display = function(value)
  return cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Exchange Message Type
cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message_type.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message_type.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.exchange_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Id: Execution ID, unique across all matching units on a given day

cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_id = {}

-- Size: Exec Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_id.size = 8

-- Parse: Exec Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_id.parse = TvbRange.le_uint64

-- Display: Exec Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_id.display = function(value)
  return "Exec Id: "..value
end

-- Dissect: Exec Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_id.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_id.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.exec_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Inst: Execution instruction

cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_inst = {}

-- Size: Exec Inst
cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_inst.size = 1

-- Display: Exec Inst
cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_inst.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Exec Inst: No Special Handling"
  end

  if value == "P" then
    return "Exec Inst: Market Peg (P)"
  end
  if value == "R" then
    return "Exec Inst: Primary Peg (R)"
  end
  if value == "M" then
    return "Exec Inst: Midpoint (M)"
  end
  if value == "L" then
    return "Exec Inst: Alternate Midpoint (L)"
  end
  if value == "G" then
    return "Exec Inst: Guarded Midpoint (G)"
  end
  if value == 0 then
    return "Exec Inst: No Special Handling"
  end

  return "Exec Inst: Unknown("..value..")"
end

-- Dissect: Exec Inst
cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_inst.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_inst.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_inst.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Exec Inst: No Special Handling"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.exec_inst, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Ref Id: ExecID of the fill being cancelled

cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_ref_id = {}

-- Size: Exec Ref Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_ref_id.size = 8

-- Parse: Exec Ref Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_ref_id.parse = TvbRange.le_uint64

-- Display: Exec Ref Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_ref_id.display = function(value)
  return "Exec Ref Id: "..value
end

-- Dissect: Exec Ref Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_ref_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_ref_id.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_ref_id.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_ref_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.exec_ref_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Executor Id: Short code representing the execution decision maker of the order

cboe_dxeequities_binaryorderentry_boe3_v1_4.executor_id = {}

-- Size: Executor Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.executor_id.size = 4

-- Parse: Executor Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.executor_id.parse = TvbRange.le_uint

-- Display: Executor Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.executor_id.labels = {
  [3] = "Executor Id: Client (3)",
}

cboe_dxeequities_binaryorderentry_boe3_v1_4.executor_id.display = function(value)
  return cboe_dxeequities_binaryorderentry_boe3_v1_4.executor_id.labels[value] or "Executor Id: "..value
end

-- Dissect: Executor Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.executor_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.executor_id.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.executor_id.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.executor_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.executor_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Executor Qualified Role: Required whenever an ExecutorID is specified

cboe_dxeequities_binaryorderentry_boe3_v1_4.executor_qualified_role = {}

-- Size: Executor Qualified Role
cboe_dxeequities_binaryorderentry_boe3_v1_4.executor_qualified_role.size = 1

-- Parse: Executor Qualified Role
cboe_dxeequities_binaryorderentry_boe3_v1_4.executor_qualified_role.parse = TvbRange.uint

-- Display: Executor Qualified Role
cboe_dxeequities_binaryorderentry_boe3_v1_4.executor_qualified_role.labels = {
  [0] = "Executor Qualified Role: None (0)",
  [22] = "Executor Qualified Role: Algorithm (22)",
  [24] = "Executor Qualified Role: Natural Person (24)",
}

cboe_dxeequities_binaryorderentry_boe3_v1_4.executor_qualified_role.display = function(value)
  return cboe_dxeequities_binaryorderentry_boe3_v1_4.executor_qualified_role.labels[value] or "Executor Qualified Role: Unknown("..value..")"
end

-- Dissect: Executor Qualified Role
cboe_dxeequities_binaryorderentry_boe3_v1_4.executor_qualified_role.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.executor_qualified_role.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.executor_qualified_role.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.executor_qualified_role.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.executor_qualified_role, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expire Time: Date and time (in UTC) that the order expires; required for GTD orders

cboe_dxeequities_binaryorderentry_boe3_v1_4.expire_time = {}

-- Size: Expire Time
cboe_dxeequities_binaryorderentry_boe3_v1_4.expire_time.size = 8

-- Parse: Expire Time
cboe_dxeequities_binaryorderentry_boe3_v1_4.expire_time.parse = TvbRange.le_uint64

-- Dissect: Expire Time
cboe_dxeequities_binaryorderentry_boe3_v1_4.expire_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.expire_time.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.expire_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.expire_time
  if cboe_dxeequities_binaryorderentry_boe3_v1_4.timestamp_format == 3 then field = omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.expire_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ext Exec Inst: Extended execution instruction

cboe_dxeequities_binaryorderentry_boe3_v1_4.ext_exec_inst = {}

-- Size: Ext Exec Inst
cboe_dxeequities_binaryorderentry_boe3_v1_4.ext_exec_inst.size = 1

-- Display: Ext Exec Inst
cboe_dxeequities_binaryorderentry_boe3_v1_4.ext_exec_inst.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Ext Exec Inst: No Value"
  end

  if value == "N" then
    return "Ext Exec Inst: None (N)"
  end
  if value == "R" then
    return "Ext Exec Inst: Retail Order (R)"
  end
  if value == "L" then
    return "Ext Exec Inst: Retail Liquidity Provision (L)"
  end

  return "Ext Exec Inst: Unknown("..value..")"
end

-- Dissect: Ext Exec Inst
cboe_dxeequities_binaryorderentry_boe3_v1_4.ext_exec_inst.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.ext_exec_inst.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.ext_exec_inst.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Ext Exec Inst: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.ext_exec_inst, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fee Code: Fee associated with an execution

cboe_dxeequities_binaryorderentry_boe3_v1_4.fee_code = {}

-- Size: Fee Code
cboe_dxeequities_binaryorderentry_boe3_v1_4.fee_code.size = 2

-- Display: Fee Code
cboe_dxeequities_binaryorderentry_boe3_v1_4.fee_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Fee Code: No Value"
  end

  return "Fee Code: "..value
end

-- Dissect: Fee Code
cboe_dxeequities_binaryorderentry_boe3_v1_4.fee_code.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.fee_code.size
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

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.fee_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Fee Code: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.fee_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Firm Message Type: type of message

cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message_type = {}

-- Size: Firm Message Type
cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message_type.size = 2

-- Parse: Firm Message Type
cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message_type.parse = TvbRange.le_uint

-- Display: Firm Message Type
cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message_type.labels = {
  [1] = "Message Type: Login Request Message (1)",
  [2] = "Message Type: Logout Request Message (2)",
  [3] = "Message Type: Client Heartbeat Message (3)",
  [7001] = "Message Type: New Order Eu Equities V 1 (7001)",
  [7003] = "Message Type: Cancel Order Eu Equities V 1 (7003)",
  [7002] = "Message Type: Modify Order Eu Equities V 1 (7002)",
  [7004] = "Message Type: Purge Orders Eu Equities V 1 (7004)",
  [7005] = "Message Type: Purge Reset Eu Equities V 1 (7005)",
}

cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message_type.display = function(value)
  return cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Firm Message Type
cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message_type.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message_type.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.firm_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- In Flight: Total number of messages received by the order handler which have not yet been
-- acknowledged by the matching engine

cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight = {}

-- Size: In Flight
cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.size = 2

-- Parse: In Flight
cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.parse = TvbRange.le_uint

-- Display: In Flight
cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.display = function(value)
  return "In Flight: "..value
end

-- Dissect: In Flight
cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.in_flight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instruction Details: Characters after the 3rd; a fourth character is rejected

cboe_dxeequities_binaryorderentry_boe3_v1_4.instruction_details = {}

-- Size: Instruction Details
cboe_dxeequities_binaryorderentry_boe3_v1_4.instruction_details.size = 13

-- Display: Instruction Details
cboe_dxeequities_binaryorderentry_boe3_v1_4.instruction_details.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Instruction Details: No Value"
  end

  return "Instruction Details: "..value
end

-- Dissect: Instruction Details
cboe_dxeequities_binaryorderentry_boe3_v1_4.instruction_details.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.instruction_details.size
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

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.instruction_details.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Instruction Details: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.instruction_details, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Investor Id: Short code representing the investment decision maker of the order

cboe_dxeequities_binaryorderentry_boe3_v1_4.investor_id = {}

-- Size: Investor Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.investor_id.size = 4

-- Parse: Investor Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.investor_id.parse = TvbRange.le_uint

-- Display: Investor Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.investor_id.display = function(value)
  return "Investor Id: "..value
end

-- Dissect: Investor Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.investor_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.investor_id.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.investor_id.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.investor_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.investor_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Investor Qualified Role: Required whenever an InvestorID is specified

cboe_dxeequities_binaryorderentry_boe3_v1_4.investor_qualified_role = {}

-- Size: Investor Qualified Role
cboe_dxeequities_binaryorderentry_boe3_v1_4.investor_qualified_role.size = 1

-- Parse: Investor Qualified Role
cboe_dxeequities_binaryorderentry_boe3_v1_4.investor_qualified_role.parse = TvbRange.uint

-- Display: Investor Qualified Role
cboe_dxeequities_binaryorderentry_boe3_v1_4.investor_qualified_role.labels = {
  [22] = "Investor Qualified Role: Algorithm (22)",
  [24] = "Investor Qualified Role: Natural Person (24)",
}

cboe_dxeequities_binaryorderentry_boe3_v1_4.investor_qualified_role.display = function(value)
  return cboe_dxeequities_binaryorderentry_boe3_v1_4.investor_qualified_role.labels[value] or "Investor Qualified Role: Unknown("..value..")"
end

-- Dissect: Investor Qualified Role
cboe_dxeequities_binaryorderentry_boe3_v1_4.investor_qualified_role.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.investor_qualified_role.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.investor_qualified_role.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.investor_qualified_role.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.investor_qualified_role, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Mkt: Segment MIC of this fill

cboe_dxeequities_binaryorderentry_boe3_v1_4.last_mkt = {}

-- Size: Last Mkt
cboe_dxeequities_binaryorderentry_boe3_v1_4.last_mkt.size = 4

-- Display: Last Mkt
cboe_dxeequities_binaryorderentry_boe3_v1_4.last_mkt.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Last Mkt: No Value"
  end

  return "Last Mkt: "..value
end

-- Dissect: Last Mkt
cboe_dxeequities_binaryorderentry_boe3_v1_4.last_mkt.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.last_mkt.size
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

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.last_mkt.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Last Mkt: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.last_mkt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Px: Price of this fill

cboe_dxeequities_binaryorderentry_boe3_v1_4.last_px = {}

-- Size: Last Px
cboe_dxeequities_binaryorderentry_boe3_v1_4.last_px.size = 8

-- Parse: Last Px
cboe_dxeequities_binaryorderentry_boe3_v1_4.last_px.parse = TvbRange.le_int64

-- Display: Last Px
cboe_dxeequities_binaryorderentry_boe3_v1_4.last_px.display = function(value)
  return "Last Px: "..value
end

-- Translate: Last Px
cboe_dxeequities_binaryorderentry_boe3_v1_4.last_px.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Last Px
cboe_dxeequities_binaryorderentry_boe3_v1_4.last_px.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.last_px.size
  local range = buffer(offset, length)
  local raw = cboe_dxeequities_binaryorderentry_boe3_v1_4.last_px.parse(range)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.last_px.translate(raw)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.last_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.last_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Shares: Executed share quantity

cboe_dxeequities_binaryorderentry_boe3_v1_4.last_shares = {}

-- Size: Last Shares
cboe_dxeequities_binaryorderentry_boe3_v1_4.last_shares.size = 4

-- Parse: Last Shares
cboe_dxeequities_binaryorderentry_boe3_v1_4.last_shares.parse = TvbRange.le_uint

-- Display: Last Shares
cboe_dxeequities_binaryorderentry_boe3_v1_4.last_shares.display = function(value)
  return "Last Shares: "..value
end

-- Dissect: Last Shares
cboe_dxeequities_binaryorderentry_boe3_v1_4.last_shares.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.last_shares.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.last_shares.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.last_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.last_shares, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leaves Qty: Quantity still open for further execution; if zero, the order is complete

cboe_dxeequities_binaryorderentry_boe3_v1_4.leaves_qty = {}

-- Size: Leaves Qty
cboe_dxeequities_binaryorderentry_boe3_v1_4.leaves_qty.size = 4

-- Parse: Leaves Qty
cboe_dxeequities_binaryorderentry_boe3_v1_4.leaves_qty.parse = TvbRange.le_uint

-- Display: Leaves Qty
cboe_dxeequities_binaryorderentry_boe3_v1_4.leaves_qty.display = function(value)
  return "Leaves Qty: "..value
end

-- Dissect: Leaves Qty
cboe_dxeequities_binaryorderentry_boe3_v1_4.leaves_qty.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.leaves_qty.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.leaves_qty.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.leaves_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.leaves_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Liquidity Provision: Whether the order is related to liquidity provision activity, as defined by
-- MiFID II

cboe_dxeequities_binaryorderentry_boe3_v1_4.liquidity_provision = {}

-- Size: Liquidity Provision
cboe_dxeequities_binaryorderentry_boe3_v1_4.liquidity_provision.size = 1

-- Display: Liquidity Provision
cboe_dxeequities_binaryorderentry_boe3_v1_4.liquidity_provision.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Liquidity Provision: No Value"
  end

  if value == "N" then
    return "Liquidity Provision: Not Liquidity Provision (N)"
  end
  if value == "Y" then
    return "Liquidity Provision: Liquidity Provision (Y)"
  end

  return "Liquidity Provision: Unknown("..value..")"
end

-- Dissect: Liquidity Provision
cboe_dxeequities_binaryorderentry_boe3_v1_4.liquidity_provision.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.liquidity_provision.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.liquidity_provision.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Liquidity Provision: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.liquidity_provision, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lockout Instruction: 3rd character: Lockout Instruction

cboe_dxeequities_binaryorderentry_boe3_v1_4.lockout_instruction = {}

-- Size: Lockout Instruction
cboe_dxeequities_binaryorderentry_boe3_v1_4.lockout_instruction.size = 1

-- Display: Lockout Instruction
cboe_dxeequities_binaryorderentry_boe3_v1_4.lockout_instruction.display = function(value)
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
cboe_dxeequities_binaryorderentry_boe3_v1_4.lockout_instruction.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.lockout_instruction.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.lockout_instruction.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Lockout Instruction: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.lockout_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lockout Reset: One lockout to release; codes may be combined, in any order

cboe_dxeequities_binaryorderentry_boe3_v1_4.lockout_reset = {}

-- Size: Lockout Reset
cboe_dxeequities_binaryorderentry_boe3_v1_4.lockout_reset.size = 1

-- Display: Lockout Reset
cboe_dxeequities_binaryorderentry_boe3_v1_4.lockout_reset.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Lockout Reset: No Value"
  end

  if value == "F" then
    return "Lockout Reset: Clearing Firm (F)"
  end
  if value == "S" then
    return "Lockout Reset: Symbol (S)"
  end
  if value == "C" then
    return "Lockout Reset: Risk Group Id (C)"
  end

  return "Lockout Reset: Unknown("..value..")"
end

-- Dissect: Lockout Reset
cboe_dxeequities_binaryorderentry_boe3_v1_4.lockout_reset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.lockout_reset.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.lockout_reset.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Lockout Reset: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.lockout_reset, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Login Response Status: Accepted, or the reason for the rejection.

cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_status = {}

-- Size: Login Response Status
cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_status.size = 1

-- Parse: Login Response Status
cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_status.parse = TvbRange.string

-- Display: Login Response Status
cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_status.labels = {
  ["A"] = "Login Response Status: Accepted (A)",
  ["B"] = "Login Response Status: Session In Use (B)",
  ["D"] = "Login Response Status: Disabled (D)",
  ["I"] = "Login Response Status: Invalid Unit (I)",
  ["M"] = "Login Response Status: Invalid Message (M)",
  ["N"] = "Login Response Status: Not Authorized (N)",
  ["Q"] = "Login Response Status: Sequence Ahead (Q)",
  ["S"] = "Login Response Status: Invalid Session (S)",
}

cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_status.display = function(value)
  return cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_status.labels[value] or "Login Response Status: Unknown("..value..")"
end

-- Dissect: Login Response Status
cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_status.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_status.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.login_response_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Login Response Text: Human-readable text with additional information about the reason for
-- rejection. ASCII NUL (0x00) filled on the right, if necessary.

cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_text = {}

-- Size: Login Response Text
cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_text.size = 60

-- Display: Login Response Text
cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Login Response Text: No Value"
  end

  return "Login Response Text: "..value
end

-- Dissect: Login Response Text
cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_text.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_text.size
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

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_text.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Login Response Text: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.login_response_text, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Logout Reason: reason for the logout

cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_reason = {}

-- Size: Logout Reason
cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_reason.size = 1

-- Parse: Logout Reason
cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_reason.parse = TvbRange.string

-- Display: Logout Reason
cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_reason.labels = {
  ["U"] = "Logout Reason: User Requested (U)",
  ["A"] = "Logout Reason: Administrative (A)",
  ["!"] = "Logout Reason: Protocol Violation (!)",
}

cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_reason.display = function(value)
  return cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_reason.labels[value] or "Logout Reason: Unknown("..value..")"
end

-- Dissect: Logout Reason
cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_reason.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_reason.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.logout_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Logout Reason Text: Human-readable text with additional information about the reason for logout

cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_reason_text = {}

-- Size: Logout Reason Text
cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_reason_text.size = 60

-- Display: Logout Reason Text
cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_reason_text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Logout Reason Text: No Value"
  end

  return "Logout Reason Text: "..value
end

-- Dissect: Logout Reason Text
cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_reason_text.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_reason_text.size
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

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_reason_text.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Logout Reason Text: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.logout_reason_text, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Id: Unique identifier for this purge request

cboe_dxeequities_binaryorderentry_boe3_v1_4.mass_cancel_id = {}

-- Size: Mass Cancel Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.mass_cancel_id.size = 20

-- Display: Mass Cancel Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.mass_cancel_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mass Cancel Id: No Value"
  end

  return "Mass Cancel Id: "..value
end

-- Dissect: Mass Cancel Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.mass_cancel_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.mass_cancel_id.size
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

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.mass_cancel_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mass Cancel Id: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.mass_cancel_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Matching Unit: The matching unit which created this message. Matching units in BOE correspond to
-- matching units on Multicast PITCH

cboe_dxeequities_binaryorderentry_boe3_v1_4.matching_unit = {}

-- Size: Matching Unit
cboe_dxeequities_binaryorderentry_boe3_v1_4.matching_unit.size = 1

-- Parse: Matching Unit
cboe_dxeequities_binaryorderentry_boe3_v1_4.matching_unit.parse = TvbRange.uint

-- Display: Matching Unit
cboe_dxeequities_binaryorderentry_boe3_v1_4.matching_unit.display = function(value)
  return "Matching Unit: "..value
end

-- Dissect: Matching Unit
cboe_dxeequities_binaryorderentry_boe3_v1_4.matching_unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.matching_unit.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.matching_unit.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.matching_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.matching_unit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Max Floor: Portion of OrderQty to display; 0 displays the entire quantity

cboe_dxeequities_binaryorderentry_boe3_v1_4.max_floor = {}

-- Size: Max Floor
cboe_dxeequities_binaryorderentry_boe3_v1_4.max_floor.size = 4

-- Parse: Max Floor
cboe_dxeequities_binaryorderentry_boe3_v1_4.max_floor.parse = TvbRange.le_uint

-- Display: Max Floor
cboe_dxeequities_binaryorderentry_boe3_v1_4.max_floor.display = function(value)
  return "Max Floor: "..value
end

-- Dissect: Max Floor
cboe_dxeequities_binaryorderentry_boe3_v1_4.max_floor.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.max_floor.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.max_floor.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.max_floor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.max_floor, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Length: Number of bytes for the message, including this field but not including the two
-- bytes of the StartOfMessage field

cboe_dxeequities_binaryorderentry_boe3_v1_4.message_length = {}

-- Size: Message Length
cboe_dxeequities_binaryorderentry_boe3_v1_4.message_length.size = 2

-- Parse: Message Length
cboe_dxeequities_binaryorderentry_boe3_v1_4.message_length.parse = TvbRange.le_uint

-- Display: Message Length
cboe_dxeequities_binaryorderentry_boe3_v1_4.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_dxeequities_binaryorderentry_boe3_v1_4.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.message_length.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.message_length.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Min Qty: Minimum fill quantity

cboe_dxeequities_binaryorderentry_boe3_v1_4.min_qty = {}

-- Size: Min Qty
cboe_dxeequities_binaryorderentry_boe3_v1_4.min_qty.size = 4

-- Parse: Min Qty
cboe_dxeequities_binaryorderentry_boe3_v1_4.min_qty.parse = TvbRange.le_uint

-- Display: Min Qty
cboe_dxeequities_binaryorderentry_boe3_v1_4.min_qty.display = function(value)
  return "Min Qty: "..value
end

-- Dissect: Min Qty
cboe_dxeequities_binaryorderentry_boe3_v1_4.min_qty.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.min_qty.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.min_qty.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.min_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.min_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Modify Reject Reason: Reason for a modify rejection

cboe_dxeequities_binaryorderentry_boe3_v1_4.modify_reject_reason = {}

-- Size: Modify Reject Reason
cboe_dxeequities_binaryorderentry_boe3_v1_4.modify_reject_reason.size = 1

-- Display: Modify Reject Reason
cboe_dxeequities_binaryorderentry_boe3_v1_4.modify_reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Modify Reject Reason: No Value"
  end

  if value == " " then
    return "Modify Reject Reason: Success (<whitespace>)"
  end
  if value == "A" then
    return "Modify Reject Reason: Administrative Rejection (A)"
  end
  if value == "D" then
    return "Modify Reject Reason: Duplicate Identifier (D)"
  end
  if value == "H" then
    return "Modify Reject Reason: Halted (H)"
  end
  if value == "I" then
    return "Modify Reject Reason: Data Centre Inactive (I)"
  end
  if value == "K" then
    return "Modify Reject Reason: Order Rate Threshold Exceeded (K)"
  end
  if value == "L" then
    return "Modify Reject Reason: Would Lock Or Cross (L)"
  end
  if value == "M" then
    return "Modify Reject Reason: Order Price And Size Exceeded (M)"
  end
  if value == "N" then
    return "Modify Reject Reason: No Liquidity Available (N)"
  end
  if value == "O" then
    return "Modify Reject Reason: Unknown Order (O)"
  end
  if value == "T" then
    return "Modify Reject Reason: Would Trade Through (T)"
  end
  if value == "U" then
    return "Modify Reject Reason: User Requested (U)"
  end
  if value == "V" then
    return "Modify Reject Reason: Would Wash (V)"
  end
  if value == "W" then
    return "Modify Reject Reason: Add Liquidity Only Would Remove (W)"
  end
  if value == "X" then
    return "Modify Reject Reason: Order Expired (X)"
  end
  if value == "Y" then
    return "Modify Reject Reason: Symbol Not Supported (Y)"
  end
  if value == "Z" then
    return "Modify Reject Reason: Unforeseen Reason (Z)"
  end
  if value == "f" then
    return "Modify Reject Reason: Risk Management Firm Level (f)"
  end
  if value == "k" then
    return "Modify Reject Reason: Locked In Periodic Auction (k)"
  end
  if value == "l" then
    return "Modify Reject Reason: Large In Scale Check Failed (l)"
  end
  if value == "m" then
    return "Modify Reject Reason: Risk Limit Exceeded (m)"
  end
  if value == "o" then
    return "Modify Reject Reason: Max Open Orders Exceeded (o)"
  end
  if value == "p" then
    return "Modify Reject Reason: Static Collar Breach Or Volatility Interrupt (p)"
  end
  if value == "s" then
    return "Modify Reject Reason: Risk Management Symbol Level (s)"
  end
  if value == "v" then
    return "Modify Reject Reason: Double Volume Cap (v)"
  end
  if value == "y" then
    return "Modify Reject Reason: Received During Replay (y)"
  end
  if value == "z" then
    return "Modify Reject Reason: Session End (z)"
  end
  if value == "+" then
    return "Modify Reject Reason: Risk Management Efid Group Level (+)"
  end

  return "Modify Reject Reason: Unknown("..value..")"
end

-- Dissect: Modify Reject Reason
cboe_dxeequities_binaryorderentry_boe3_v1_4.modify_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.modify_reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.modify_reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 and range:raw() ~= "\32" then
    display = "Modify Reject Reason: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.modify_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mtp Modifier: 1st character: MTP Modifier

cboe_dxeequities_binaryorderentry_boe3_v1_4.mtp_modifier = {}

-- Size: Mtp Modifier
cboe_dxeequities_binaryorderentry_boe3_v1_4.mtp_modifier.size = 1

-- Display: Mtp Modifier
cboe_dxeequities_binaryorderentry_boe3_v1_4.mtp_modifier.display = function(value)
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
  if value == "D" then
    return "Mtp Modifier: Decrement Larger Cancel Smaller (D)"
  end
  if value == "d" then
    return "Mtp Modifier: Decrement Larger Cancel Smaller Leaves Qty Only (d)"
  end

  return "Mtp Modifier: Unknown("..value..")"
end

-- Dissect: Mtp Modifier
cboe_dxeequities_binaryorderentry_boe3_v1_4.mtp_modifier.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.mtp_modifier.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.mtp_modifier.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mtp Modifier: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.mtp_modifier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Units: The number (possibly 0) of unit/sequence pairs to follow, one per unit from
-- which the TPH has received messages over this port. The value must be 0 or 1 since all BOEv3
-- ports are associated to a single unit.

cboe_dxeequities_binaryorderentry_boe3_v1_4.number_of_units = {}

-- Size: Number Of Units
cboe_dxeequities_binaryorderentry_boe3_v1_4.number_of_units.size = 1

-- Parse: Number Of Units
cboe_dxeequities_binaryorderentry_boe3_v1_4.number_of_units.parse = TvbRange.uint

-- Display: Number Of Units
cboe_dxeequities_binaryorderentry_boe3_v1_4.number_of_units.display = function(value)
  return "Number Of Units: "..value
end

-- Dissect: Number Of Units
cboe_dxeequities_binaryorderentry_boe3_v1_4.number_of_units.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.number_of_units.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.number_of_units.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.number_of_units.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.number_of_units, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ord Type: Order type

cboe_dxeequities_binaryorderentry_boe3_v1_4.ord_type = {}

-- Size: Ord Type
cboe_dxeequities_binaryorderentry_boe3_v1_4.ord_type.size = 1

-- Display: Ord Type
cboe_dxeequities_binaryorderentry_boe3_v1_4.ord_type.display = function(value)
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
  if value == "P" then
    return "Ord Type: Pegged (P)"
  end

  return "Ord Type: Unknown("..value..")"
end

-- Dissect: Ord Type
cboe_dxeequities_binaryorderentry_boe3_v1_4.ord_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.ord_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.ord_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Ord Type: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.ord_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id: Order identifier supplied by Cboe

cboe_dxeequities_binaryorderentry_boe3_v1_4.order_id = {}

-- Size: Order Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_id.size = 8

-- Parse: Order Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_id.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_id.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Origination: Whether DEA activity, as deemed by MiFID II, is involved in this order

cboe_dxeequities_binaryorderentry_boe3_v1_4.order_origination = {}

-- Size: Order Origination
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_origination.size = 1

-- Display: Order Origination
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_origination.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Order Origination: No Value"
  end

  if value == "0" then
    return "Order Origination: Non Dea (0)"
  end
  if value == "5" then
    return "Order Origination: Dea (5)"
  end

  return "Order Origination: Unknown("..value..")"
end

-- Dissect: Order Origination
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_origination.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_origination.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_origination.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Order Origination: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.order_origination, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Qty: Order quantity

cboe_dxeequities_binaryorderentry_boe3_v1_4.order_qty = {}

-- Size: Order Qty
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_qty.size = 4

-- Parse: Order Qty
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_qty.parse = TvbRange.le_uint

-- Display: Order Qty
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_qty.display = function(value)
  return "Order Qty: "..value
end

-- Dissect: Order Qty
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_qty.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_qty.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_qty.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.order_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Reject Reason: Reason for an order rejection

cboe_dxeequities_binaryorderentry_boe3_v1_4.order_reject_reason = {}

-- Size: Order Reject Reason
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_reject_reason.size = 1

-- Display: Order Reject Reason
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Order Reject Reason: No Value"
  end

  if value == " " then
    return "Order Reject Reason: Success (<whitespace>)"
  end
  if value == "A" then
    return "Order Reject Reason: Administrative Rejection (A)"
  end
  if value == "D" then
    return "Order Reject Reason: Duplicate Identifier (D)"
  end
  if value == "H" then
    return "Order Reject Reason: Halted (H)"
  end
  if value == "I" then
    return "Order Reject Reason: Data Centre Inactive (I)"
  end
  if value == "K" then
    return "Order Reject Reason: Order Rate Threshold Exceeded (K)"
  end
  if value == "L" then
    return "Order Reject Reason: Would Lock Or Cross (L)"
  end
  if value == "M" then
    return "Order Reject Reason: Order Price And Size Exceeded (M)"
  end
  if value == "N" then
    return "Order Reject Reason: No Liquidity Available (N)"
  end
  if value == "O" then
    return "Order Reject Reason: Unknown Order (O)"
  end
  if value == "T" then
    return "Order Reject Reason: Would Trade Through (T)"
  end
  if value == "U" then
    return "Order Reject Reason: User Requested (U)"
  end
  if value == "V" then
    return "Order Reject Reason: Would Wash (V)"
  end
  if value == "W" then
    return "Order Reject Reason: Add Liquidity Only Would Remove (W)"
  end
  if value == "X" then
    return "Order Reject Reason: Order Expired (X)"
  end
  if value == "Y" then
    return "Order Reject Reason: Symbol Not Supported (Y)"
  end
  if value == "Z" then
    return "Order Reject Reason: Unforeseen Reason (Z)"
  end
  if value == "f" then
    return "Order Reject Reason: Risk Management Firm Level (f)"
  end
  if value == "k" then
    return "Order Reject Reason: Locked In Periodic Auction (k)"
  end
  if value == "l" then
    return "Order Reject Reason: Large In Scale Check Failed (l)"
  end
  if value == "m" then
    return "Order Reject Reason: Risk Limit Exceeded (m)"
  end
  if value == "o" then
    return "Order Reject Reason: Max Open Orders Exceeded (o)"
  end
  if value == "p" then
    return "Order Reject Reason: Static Collar Breach Or Volatility Interrupt (p)"
  end
  if value == "s" then
    return "Order Reject Reason: Risk Management Symbol Level (s)"
  end
  if value == "v" then
    return "Order Reject Reason: Double Volume Cap (v)"
  end
  if value == "y" then
    return "Order Reject Reason: Received During Replay (y)"
  end
  if value == "z" then
    return "Order Reject Reason: Session End (z)"
  end
  if value == "+" then
    return "Order Reject Reason: Risk Management Efid Group Level (+)"
  end

  return "Order Reject Reason: Unknown("..value..")"
end

-- Dissect: Order Reject Reason
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 and range:raw() ~= "\32" then
    display = "Order Reject Reason: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.order_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Restatement Reason: Reason for an Order Restated message

cboe_dxeequities_binaryorderentry_boe3_v1_4.order_restatement_reason = {}

-- Size: Order Restatement Reason
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_restatement_reason.size = 1

-- Display: Order Restatement Reason
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_restatement_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Order Restatement Reason: No Value"
  end

  if value == "L" then
    return "Order Restatement Reason: Reload (L)"
  end
  if value == "Q" then
    return "Order Restatement Reason: Liquidity (Q)"
  end
  if value == "W" then
    return "Order Restatement Reason: Wash (W)"
  end

  return "Order Restatement Reason: Unknown("..value..")"
end

-- Dissect: Order Restatement Reason
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_restatement_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_restatement_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_restatement_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Order Restatement Reason: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.order_restatement_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Orig Cl Ord Id: ClOrdID of the original order

cboe_dxeequities_binaryorderentry_boe3_v1_4.orig_cl_ord_id = {}

-- Size: Orig Cl Ord Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.orig_cl_ord_id.size = 20

-- Display: Orig Cl Ord Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.orig_cl_ord_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Orig Cl Ord Id: No Value"
  end

  return "Orig Cl Ord Id: "..value
end

-- Dissect: Orig Cl Ord Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.orig_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.orig_cl_ord_id.size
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

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.orig_cl_ord_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Orig Cl Ord Id: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.orig_cl_ord_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Orig Time: Date and time of the original trade, in UTC

cboe_dxeequities_binaryorderentry_boe3_v1_4.orig_time = {}

-- Size: Orig Time
cboe_dxeequities_binaryorderentry_boe3_v1_4.orig_time.size = 8

-- Parse: Orig Time
cboe_dxeequities_binaryorderentry_boe3_v1_4.orig_time.parse = TvbRange.le_uint64

-- Dissect: Orig Time
cboe_dxeequities_binaryorderentry_boe3_v1_4.orig_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.orig_time.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.orig_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.orig_time
  if cboe_dxeequities_binaryorderentry_boe3_v1_4.timestamp_format == 3 then field = omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.orig_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Password: The password associated with the SessionId and SessionSubId.

cboe_dxeequities_binaryorderentry_boe3_v1_4.password = {}

-- Size: Password
cboe_dxeequities_binaryorderentry_boe3_v1_4.password.size = 10

-- Display: Password
cboe_dxeequities_binaryorderentry_boe3_v1_4.password.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Password: No Value"
  end

  return "Password: "..value
end

-- Dissect: Password
cboe_dxeequities_binaryorderentry_boe3_v1_4.password.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.password.size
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

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.password.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Password: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.password, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Peg Difference: Signed value added to the result of the peg calculation

cboe_dxeequities_binaryorderentry_boe3_v1_4.peg_difference = {}

-- Size: Peg Difference
cboe_dxeequities_binaryorderentry_boe3_v1_4.peg_difference.size = 8

-- Parse: Peg Difference
cboe_dxeequities_binaryorderentry_boe3_v1_4.peg_difference.parse = TvbRange.le_int64

-- Display: Peg Difference
cboe_dxeequities_binaryorderentry_boe3_v1_4.peg_difference.display = function(value)
  return "Peg Difference: "..value
end

-- Translate: Peg Difference
cboe_dxeequities_binaryorderentry_boe3_v1_4.peg_difference.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Peg Difference
cboe_dxeequities_binaryorderentry_boe3_v1_4.peg_difference.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.peg_difference.size
  local range = buffer(offset, length)
  local raw = cboe_dxeequities_binaryorderentry_boe3_v1_4.peg_difference.parse(range)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.peg_difference.translate(raw)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.peg_difference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.peg_difference, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: Limit price, or an optional cap price for pegged orders

cboe_dxeequities_binaryorderentry_boe3_v1_4.price = {}

-- Size: Price
cboe_dxeequities_binaryorderentry_boe3_v1_4.price.size = 8

-- Parse: Price
cboe_dxeequities_binaryorderentry_boe3_v1_4.price.parse = TvbRange.le_int64

-- Display: Price
cboe_dxeequities_binaryorderentry_boe3_v1_4.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
cboe_dxeequities_binaryorderentry_boe3_v1_4.price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price
cboe_dxeequities_binaryorderentry_boe3_v1_4.price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.price.size
  local range = buffer(offset, length)
  local raw = cboe_dxeequities_binaryorderentry_boe3_v1_4.price.parse(range)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.price.translate(raw)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Purge Reject Reason: Reason for a purge rejection

cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reject_reason = {}

-- Size: Purge Reject Reason
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reject_reason.size = 1

-- Display: Purge Reject Reason
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Purge Reject Reason: No Value"
  end

  if value == " " then
    return "Purge Reject Reason: Success (<whitespace>)"
  end
  if value == "A" then
    return "Purge Reject Reason: Administrative Rejection (A)"
  end
  if value == "D" then
    return "Purge Reject Reason: Duplicate Identifier (D)"
  end
  if value == "H" then
    return "Purge Reject Reason: Halted (H)"
  end
  if value == "I" then
    return "Purge Reject Reason: Data Centre Inactive (I)"
  end
  if value == "K" then
    return "Purge Reject Reason: Order Rate Threshold Exceeded (K)"
  end
  if value == "L" then
    return "Purge Reject Reason: Would Lock Or Cross (L)"
  end
  if value == "M" then
    return "Purge Reject Reason: Order Price And Size Exceeded (M)"
  end
  if value == "N" then
    return "Purge Reject Reason: No Liquidity Available (N)"
  end
  if value == "O" then
    return "Purge Reject Reason: Unknown Order (O)"
  end
  if value == "T" then
    return "Purge Reject Reason: Would Trade Through (T)"
  end
  if value == "U" then
    return "Purge Reject Reason: User Requested (U)"
  end
  if value == "V" then
    return "Purge Reject Reason: Would Wash (V)"
  end
  if value == "W" then
    return "Purge Reject Reason: Add Liquidity Only Would Remove (W)"
  end
  if value == "X" then
    return "Purge Reject Reason: Order Expired (X)"
  end
  if value == "Y" then
    return "Purge Reject Reason: Symbol Not Supported (Y)"
  end
  if value == "Z" then
    return "Purge Reject Reason: Unforeseen Reason (Z)"
  end
  if value == "f" then
    return "Purge Reject Reason: Risk Management Firm Level (f)"
  end
  if value == "k" then
    return "Purge Reject Reason: Locked In Periodic Auction (k)"
  end
  if value == "l" then
    return "Purge Reject Reason: Large In Scale Check Failed (l)"
  end
  if value == "m" then
    return "Purge Reject Reason: Risk Limit Exceeded (m)"
  end
  if value == "o" then
    return "Purge Reject Reason: Max Open Orders Exceeded (o)"
  end
  if value == "p" then
    return "Purge Reject Reason: Static Collar Breach Or Volatility Interrupt (p)"
  end
  if value == "s" then
    return "Purge Reject Reason: Risk Management Symbol Level (s)"
  end
  if value == "v" then
    return "Purge Reject Reason: Double Volume Cap (v)"
  end
  if value == "y" then
    return "Purge Reject Reason: Received During Replay (y)"
  end
  if value == "z" then
    return "Purge Reject Reason: Session End (z)"
  end
  if value == "+" then
    return "Purge Reject Reason: Risk Management Efid Group Level (+)"
  end

  return "Purge Reject Reason: Unknown("..value..")"
end

-- Dissect: Purge Reject Reason
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 and range:raw() ~= "\32" then
    display = "Purge Reject Reason: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.purge_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Purge Reset Id: Identifier for a Purge Reset request, returned on the Purge Reset Acknowledgement

cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_id = {}

-- Size: Purge Reset Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_id.size = 16

-- Display: Purge Reset Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Purge Reset Id: No Value"
  end

  return "Purge Reset Id: "..value
end

-- Dissect: Purge Reset Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_id.size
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

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Purge Reset Id: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.purge_reset_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Purge Reset Result: Result of a Purge Reset request

cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_result = {}

-- Size: Purge Reset Result
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_result.size = 1

-- Display: Purge Reset Result
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_result.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Purge Reset Result: No Value"
  end

  if value == "Y" then
    return "Purge Reset Result: Sent (Y)"
  end
  if value == " " then
    return "Purge Reset Result: Not Sent (<whitespace>)"
  end
  if value == "E" then
    return "Purge Reset Result: Empty Reset (E)"
  end
  if value == "c" then
    return "Purge Reset Result: Invalid Clearing Firm (c)"
  end
  if value == "U" then
    return "Purge Reset Result: Missing Or Unknown Symbol (U)"
  end
  if value == "M" then
    return "Purge Reset Result: Invalid Matching Unit (M)"
  end
  if value == "F" then
    return "Purge Reset Result: Clearing Firm Reset Rate Exceeded (F)"
  end
  if value == "S" then
    return "Purge Reset Result: Symbol Reset Rate Exceeded (S)"
  end
  if value == "C" then
    return "Purge Reset Result: Risk Group Id Reset Rate Exceeded (C)"
  end
  if value == "I" then
    return "Purge Reset Result: Data Centre Inactive (I)"
  end
  if value == "y" then
    return "Purge Reset Result: Rejected During Replay (y)"
  end

  return "Purge Reset Result: Unknown("..value..")"
end

-- Dissect: Purge Reset Result
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_result.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_result.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_result.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 and range:raw() ~= "\32" then
    display = "Purge Reset Result: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.purge_reset_result, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replay Instruction: Controls replay behavior for unknown units.

cboe_dxeequities_binaryorderentry_boe3_v1_4.replay_instruction = {}

-- Size: Replay Instruction
cboe_dxeequities_binaryorderentry_boe3_v1_4.replay_instruction.size = 1

-- Parse: Replay Instruction
cboe_dxeequities_binaryorderentry_boe3_v1_4.replay_instruction.parse = TvbRange.string

-- Display: Replay Instruction
cboe_dxeequities_binaryorderentry_boe3_v1_4.replay_instruction.labels = {
  ["F"] = "Replay Instruction: Fail If Unit Not Specified (F)",
  ["R"] = "Replay Instruction: Replay Any Unspecified Unit From Zero (R)",
  ["S"] = "Replay Instruction: Skip Replay Of Unspecified Units (S)",
}

cboe_dxeequities_binaryorderentry_boe3_v1_4.replay_instruction.display = function(value)
  return cboe_dxeequities_binaryorderentry_boe3_v1_4.replay_instruction.labels[value] or "Replay Instruction: Unknown("..value..")"
end

-- Dissect: Replay Instruction
cboe_dxeequities_binaryorderentry_boe3_v1_4.replay_instruction.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.replay_instruction.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.replay_instruction.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.replay_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.replay_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved Field: Reserved header field

cboe_dxeequities_binaryorderentry_boe3_v1_4.reserved_field = {}

-- Size: Reserved Field
cboe_dxeequities_binaryorderentry_boe3_v1_4.reserved_field.size = 1

-- Parse: Reserved Field
cboe_dxeequities_binaryorderentry_boe3_v1_4.reserved_field.parse = TvbRange.bytes

-- Display: Reserved Field
cboe_dxeequities_binaryorderentry_boe3_v1_4.reserved_field.display = function(value)
  return "Reserved Field: "..value
end

-- Dissect: Reserved Field
cboe_dxeequities_binaryorderentry_boe3_v1_4.reserved_field.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.reserved_field.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.reserved_field.parse(range):tohex(false, " ")
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.reserved_field.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.reserved_field, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Risk Group Id: Custom risk group identifier

cboe_dxeequities_binaryorderentry_boe3_v1_4.risk_group_id = {}

-- Size: Risk Group Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.risk_group_id.size = 2

-- Parse: Risk Group Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.risk_group_id.parse = TvbRange.le_uint

-- Display: Risk Group Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.risk_group_id.display = function(value)
  return "Risk Group Id: "..value
end

-- Dissect: Risk Group Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.risk_group_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.risk_group_id.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.risk_group_id.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.risk_group_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.risk_group_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Risk Group Id Cnt: Number of RiskGroupID entries to follow (0-10)

cboe_dxeequities_binaryorderentry_boe3_v1_4.risk_group_id_cnt = {}

-- Size: Risk Group Id Cnt
cboe_dxeequities_binaryorderentry_boe3_v1_4.risk_group_id_cnt.size = 1

-- Parse: Risk Group Id Cnt
cboe_dxeequities_binaryorderentry_boe3_v1_4.risk_group_id_cnt.parse = TvbRange.uint

-- Display: Risk Group Id Cnt
cboe_dxeequities_binaryorderentry_boe3_v1_4.risk_group_id_cnt.display = function(value)
  return "Risk Group Id Cnt: "..value
end

-- Dissect: Risk Group Id Cnt
cboe_dxeequities_binaryorderentry_boe3_v1_4.risk_group_id_cnt.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.risk_group_id_cnt.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.risk_group_id_cnt.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.risk_group_id_cnt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.risk_group_id_cnt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Routing Inst 2: Sweep chain specifying the routing strategy; each nibble is a venue in sweep
-- priority order, the lowest being the final resting book

cboe_dxeequities_binaryorderentry_boe3_v1_4.routing_inst_2 = {}

-- Size: Routing Inst 2
cboe_dxeequities_binaryorderentry_boe3_v1_4.routing_inst_2.size = 2

-- Parse: Routing Inst 2
cboe_dxeequities_binaryorderentry_boe3_v1_4.routing_inst_2.parse = TvbRange.le_uint

-- Display: Routing Inst 2
cboe_dxeequities_binaryorderentry_boe3_v1_4.routing_inst_2.display = function(value)
  if value == 0 then
    return "Routing Inst 2: Port Default (0)"
  end
  if value == 0x0001 then
    return "Routing Inst 2: Lit Only (0x0001)"
  end
  if value == 0x0002 then
    return "Routing Inst 2: Dark Only (0x0002)"
  end
  if value == 0x0003 then
    return "Routing Inst 2: Periodic Auction Book Only (0x0003)"
  end
  if value == 0x0004 then
    return "Routing Inst 2: Closing Cross Only (0x0004)"
  end
  if value == 0x0021 then
    return "Routing Inst 2: Dark Then Lit (0x0021)"
  end
  if value == 0x0023 then
    return "Routing Inst 2: Dark Then Pab (0x0023)"
  end
  if value == 0x0031 then
    return "Routing Inst 2: Pab Or Lit (0x0031)"
  end
  if value == 0x0231 then
    return "Routing Inst 2: Dark Then Pab Or Lit (0x0231)"
  end
  if value == 0x0052 then
    return "Routing Inst 2: Dark Sweep (0x0052)"
  end
  if value == 0x0051 then
    return "Routing Inst 2: Lit Sweep (0x0051)"
  end

  return "Routing Inst 2: Unknown("..value..")"
end

-- Dissect: Routing Inst 2
cboe_dxeequities_binaryorderentry_boe3_v1_4.routing_inst_2.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.routing_inst_2.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.routing_inst_2.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.routing_inst_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.routing_inst_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Secondary Order Id: Alternative OrderID present on Cboe market data feeds, or OrderID of the
-- contra side of a prevented match

cboe_dxeequities_binaryorderentry_boe3_v1_4.secondary_order_id = {}

-- Size: Secondary Order Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.secondary_order_id.size = 8

-- Parse: Secondary Order Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.secondary_order_id.parse = TvbRange.le_uint64

-- Display: Secondary Order Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.secondary_order_id.display = function(value)
  return "Secondary Order Id: "..value
end

-- Dissect: Secondary Order Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.secondary_order_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.secondary_order_id.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.secondary_order_id.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.secondary_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.secondary_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: Last Received Sequence number for the unit.

cboe_dxeequities_binaryorderentry_boe3_v1_4.sequence_number = {}

-- Size: Sequence Number
cboe_dxeequities_binaryorderentry_boe3_v1_4.sequence_number.size = 4

-- Parse: Sequence Number
cboe_dxeequities_binaryorderentry_boe3_v1_4.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
cboe_dxeequities_binaryorderentry_boe3_v1_4.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
cboe_dxeequities_binaryorderentry_boe3_v1_4.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.sequence_number.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.sequence_number.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Id: Session Id as supplied by CFE

cboe_dxeequities_binaryorderentry_boe3_v1_4.session_id = {}

-- Size: Session Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.session_id.size = 4

-- Display: Session Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.session_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session Id: No Value"
  end

  return "Session Id: "..value
end

-- Dissect: Session Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.session_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.session_id.size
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

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.session_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Session Id: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Sub Id: Session Sub Id as supplied by CFE

cboe_dxeequities_binaryorderentry_boe3_v1_4.session_sub_id = {}

-- Size: Session Sub Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.session_sub_id.size = 4

-- Display: Session Sub Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.session_sub_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session Sub Id: No Value"
  end

  return "Session Sub Id: "..value
end

-- Dissect: Session Sub Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.session_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.session_sub_id.size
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

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.session_sub_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Session Sub Id: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.session_sub_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side: Side of the order

cboe_dxeequities_binaryorderentry_boe3_v1_4.side = {}

-- Size: Side
cboe_dxeequities_binaryorderentry_boe3_v1_4.side.size = 1

-- Display: Side
cboe_dxeequities_binaryorderentry_boe3_v1_4.side.display = function(value)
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
    return "Side: Sell Short Exempt (6)"
  end
  if value == "H" then
    return "Side: Sell Undisclosed (H)"
  end

  return "Side: Unknown("..value..")"
end

-- Dissect: Side
cboe_dxeequities_binaryorderentry_boe3_v1_4.side.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.side.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Side: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Start Of Message: B0 E3 (58288)

cboe_dxeequities_binaryorderentry_boe3_v1_4.start_of_message = {}

-- Size: Start Of Message
cboe_dxeequities_binaryorderentry_boe3_v1_4.start_of_message.size = 2

-- Parse: Start Of Message
cboe_dxeequities_binaryorderentry_boe3_v1_4.start_of_message.parse = TvbRange.le_uint

-- Display: Start Of Message
cboe_dxeequities_binaryorderentry_boe3_v1_4.start_of_message.display = function(value)
  return "Start Of Message: "..value
end

-- Dissect: Start Of Message
cboe_dxeequities_binaryorderentry_boe3_v1_4.start_of_message.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.start_of_message.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.start_of_message.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.start_of_message.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.start_of_message, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sub Liquidity Indicator: Additional information about an execution or an order acknowledgement;
-- the meaning depends on the message and on BaseLiquidityIndicator

cboe_dxeequities_binaryorderentry_boe3_v1_4.sub_liquidity_indicator = {}

-- Size: Sub Liquidity Indicator
cboe_dxeequities_binaryorderentry_boe3_v1_4.sub_liquidity_indicator.size = 1

-- Display: Sub Liquidity Indicator
cboe_dxeequities_binaryorderentry_boe3_v1_4.sub_liquidity_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Sub Liquidity Indicator: No Additional Information"
  end

  if value == "R" then
    return "Sub Liquidity Indicator: Carried (R)"
  end
  if value == "S" then
    return "Sub Liquidity Indicator: Liquidity A Lps Bbo (S)"
  end
  if value == "J" then
    return "Sub Liquidity Indicator: Joined Best Price (J)"
  end
  if value == "K" then
    return "Sub Liquidity Indicator: Hidden Reserve (K)"
  end
  if value == "I" then
    return "Sub Liquidity Indicator: Hidden Price Improved (I)"
  end
  if value == "V" then
    return "Sub Liquidity Indicator: Visible Price Improved Or Volatility Auction (V)"
  end
  if value == "D" then
    return "Sub Liquidity Indicator: Dark Pool Execution (D)"
  end
  if value == "T" then
    return "Sub Liquidity Indicator: Dark Pool Ioc (T)"
  end
  if value == "P" then
    return "Sub Liquidity Indicator: Periodic Auction (P)"
  end
  if value == "C" then
    return "Sub Liquidity Indicator: Closing Cross (C)"
  end
  if value == "O" then
    return "Sub Liquidity Indicator: Opening Auction (O)"
  end
  if value == "e" then
    return "Sub Liquidity Indicator: Closing Auction (e)"
  end
  if value == "h" then
    return "Sub Liquidity Indicator: Halt Auction (h)"
  end
  if value == 0 then
    return "Sub Liquidity Indicator: No Additional Information"
  end

  return "Sub Liquidity Indicator: Unknown("..value..")"
end

-- Dissect: Sub Liquidity Indicator
cboe_dxeequities_binaryorderentry_boe3_v1_4.sub_liquidity_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.sub_liquidity_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.sub_liquidity_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Sub Liquidity Indicator: No Additional Information"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.sub_liquidity_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol: Uniform symbology identifier for the instrument

cboe_dxeequities_binaryorderentry_boe3_v1_4.symbol = {}

-- Size: Symbol
cboe_dxeequities_binaryorderentry_boe3_v1_4.symbol.size = 8

-- Display: Symbol
cboe_dxeequities_binaryorderentry_boe3_v1_4.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
cboe_dxeequities_binaryorderentry_boe3_v1_4.symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.symbol.size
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

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.symbol.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Symbol: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Target Matching Unit: Matching unit the message is sent to; if zero, it is sent to all matching
-- units

cboe_dxeequities_binaryorderentry_boe3_v1_4.target_matching_unit = {}

-- Size: Target Matching Unit
cboe_dxeequities_binaryorderentry_boe3_v1_4.target_matching_unit.size = 1

-- Parse: Target Matching Unit
cboe_dxeequities_binaryorderentry_boe3_v1_4.target_matching_unit.parse = TvbRange.uint

-- Display: Target Matching Unit
cboe_dxeequities_binaryorderentry_boe3_v1_4.target_matching_unit.display = function(value)
  return "Target Matching Unit: "..value
end

-- Dissect: Target Matching Unit
cboe_dxeequities_binaryorderentry_boe3_v1_4.target_matching_unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.target_matching_unit.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.target_matching_unit.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.target_matching_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.target_matching_unit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Text: Human-readable text with more information about the reject reason

cboe_dxeequities_binaryorderentry_boe3_v1_4.text = {}

-- Size: Text
cboe_dxeequities_binaryorderentry_boe3_v1_4.text.size = 60

-- Display: Text
cboe_dxeequities_binaryorderentry_boe3_v1_4.text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Text: No Value"
  end

  return "Text: "..value
end

-- Dissect: Text
cboe_dxeequities_binaryorderentry_boe3_v1_4.text.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.text.size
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

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.text.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Text: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.text, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time In Force: How long the order is in force

cboe_dxeequities_binaryorderentry_boe3_v1_4.time_in_force = {}

-- Size: Time In Force
cboe_dxeequities_binaryorderentry_boe3_v1_4.time_in_force.size = 1

-- Display: Time In Force
cboe_dxeequities_binaryorderentry_boe3_v1_4.time_in_force.display = function(value)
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
  if value == "6" then
    return "Time In Force: Gtd (6)"
  end
  if value == "7" then
    return "Time In Force: At The Close (7)"
  end
  if value == "8" then
    return "Time In Force: Good For Auction (8)"
  end

  return "Time In Force: Unknown("..value..")"
end

-- Dissect: Time In Force
cboe_dxeequities_binaryorderentry_boe3_v1_4.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.time_in_force.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.time_in_force.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Time In Force: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.time_in_force, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Group Id: 3rd character: Trading Group ID (optional), Member specified alphanumeric value

cboe_dxeequities_binaryorderentry_boe3_v1_4.trading_group_id = {}

-- Size: Trading Group Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.trading_group_id.size = 1

-- Display: Trading Group Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.trading_group_id.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trading Group Id: No Value"
  end

  return "Trading Group Id: "..value
end

-- Dissect: Trading Group Id
cboe_dxeequities_binaryorderentry_boe3_v1_4.trading_group_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.trading_group_id.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.trading_group_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trading Group Id: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.trading_group_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transaction Time: The time the event occurred in the Cboe matching engine

cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time = {}

-- Size: Transaction Time
cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.size = 8

-- Parse: Transaction Time
cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.parse = TvbRange.le_uint64

-- Dissect: Transaction Time
cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.transaction_time
  if cboe_dxeequities_binaryorderentry_boe3_v1_4.timestamp_format == 3 then field = omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.transaction_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unique Id Level: 2nd character: Unique ID Level

cboe_dxeequities_binaryorderentry_boe3_v1_4.unique_id_level = {}

-- Size: Unique Id Level
cboe_dxeequities_binaryorderentry_boe3_v1_4.unique_id_level.size = 1

-- Display: Unique Id Level
cboe_dxeequities_binaryorderentry_boe3_v1_4.unique_id_level.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Unique Id Level: No Value"
  end

  if value == "N" then
    return "Unique Id Level: Do Not Prevent Match (N)"
  end
  if value == "F" then
    return "Unique Id Level: Participant (F)"
  end
  if value == "M" then
    return "Unique Id Level: Trading Firm (M)"
  end
  if value == "P" then
    return "Unique Id Level: Port Owner (P)"
  end

  return "Unique Id Level: Unknown("..value..")"
end

-- Dissect: Unique Id Level
cboe_dxeequities_binaryorderentry_boe3_v1_4.unique_id_level.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.unique_id_level.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.unique_id_level.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Unique Id Level: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.unique_id_level, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unit Number: A unit number.

cboe_dxeequities_binaryorderentry_boe3_v1_4.unit_number = {}

-- Size: Unit Number
cboe_dxeequities_binaryorderentry_boe3_v1_4.unit_number.size = 1

-- Parse: Unit Number
cboe_dxeequities_binaryorderentry_boe3_v1_4.unit_number.parse = TvbRange.uint

-- Display: Unit Number
cboe_dxeequities_binaryorderentry_boe3_v1_4.unit_number.display = function(value)
  return "Unit Number: "..value
end

-- Dissect: Unit Number
cboe_dxeequities_binaryorderentry_boe3_v1_4.unit_number.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.unit_number.size
  local range = buffer(offset, length)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.unit_number.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.unit_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.unit_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Waiver Type: The pre-trade transparency waiver the execution was made under

cboe_dxeequities_binaryorderentry_boe3_v1_4.waiver_type = {}

-- Size: Waiver Type
cboe_dxeequities_binaryorderentry_boe3_v1_4.waiver_type.size = 1

-- Display: Waiver Type
cboe_dxeequities_binaryorderentry_boe3_v1_4.waiver_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Waiver Type: No Value"
  end

  if value == "-" then
    return "Waiver Type: No Waiver (-)"
  end
  if value == "3" then
    return "Waiver Type: Reference Price (3)"
  end
  if value == "9" then
    return "Waiver Type: Large In Scale (9)"
  end
  if value == "A" then
    return "Waiver Type: Order Management Facility (A)"
  end

  return "Waiver Type: Unknown("..value..")"
end

-- Dissect: Waiver Type
cboe_dxeequities_binaryorderentry_boe3_v1_4.waiver_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.waiver_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.waiver_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Waiver Type: No Value"
  end

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.waiver_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Working Price: Price the order is working at; zero when the order is not booked

cboe_dxeequities_binaryorderentry_boe3_v1_4.working_price = {}

-- Size: Working Price
cboe_dxeequities_binaryorderentry_boe3_v1_4.working_price.size = 8

-- Parse: Working Price
cboe_dxeequities_binaryorderentry_boe3_v1_4.working_price.parse = TvbRange.le_int64

-- Display: Working Price
cboe_dxeequities_binaryorderentry_boe3_v1_4.working_price.display = function(value)
  return "Working Price: "..value
end

-- Translate: Working Price
cboe_dxeequities_binaryorderentry_boe3_v1_4.working_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Working Price
cboe_dxeequities_binaryorderentry_boe3_v1_4.working_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_dxeequities_binaryorderentry_boe3_v1_4.working_price.size
  local range = buffer(offset, length)
  local raw = cboe_dxeequities_binaryorderentry_boe3_v1_4.working_price.parse(range)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.working_price.translate(raw)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.working_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.working_price, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Cboe DxeEquities BinaryOrderEntry Boe3 1.4
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Purge Reset Acknowledgement Eu Equities V 1: Sent in response to every Purge Reset message

cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_acknowledgement_eu_equities_v_1 = {}

-- Size: Purge Reset Acknowledgement Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_acknowledgement_eu_equities_v_1.size =
  cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_result.size

-- Display: Purge Reset Acknowledgement Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_acknowledgement_eu_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Purge Reset Acknowledgement Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_acknowledgement_eu_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.dissect(buffer, index, packet, parent)

  -- Purge Reset Id: Text
  index, purge_reset_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_id.dissect(buffer, index, packet, parent)

  -- Purge Reset Result: Text
  index, purge_reset_result = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_result.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Purge Reset Acknowledgement Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_acknowledgement_eu_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.purge_reset_acknowledgement_eu_equities_v_1, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_acknowledgement_eu_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_acknowledgement_eu_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_acknowledgement_eu_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Done For Day Eu Equities V 1: Sent at the end of the trading day for each GTC or GTD order that
-- persists to a later trading day

cboe_dxeequities_binaryorderentry_boe3_v1_4.done_for_day_eu_equities_v_1 = {}

-- Size: Done For Day Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.done_for_day_eu_equities_v_1.size =
  cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.symbol.size

-- Display: Done For Day Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.done_for_day_eu_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Done For Day Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.done_for_day_eu_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_dxeequities_binaryorderentry_boe3_v1_4.symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Done For Day Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.done_for_day_eu_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.done_for_day_eu_equities_v_1, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.done_for_day_eu_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.done_for_day_eu_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.done_for_day_eu_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Cancel Correct Eu Equities V 1: Sent when a previously reported execution is cancelled
-- (busted); trade corrections are not supported in Europe

cboe_dxeequities_binaryorderentry_boe3_v1_4.trade_cancel_correct_eu_equities_v_1 = {}

-- Size: Trade Cancel Correct Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.trade_cancel_correct_eu_equities_v_1.size =
  cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.order_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_ref_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.orig_time.size

-- Display: Trade Cancel Correct Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.trade_cancel_correct_eu_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Correct Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.trade_cancel_correct_eu_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_id.dissect(buffer, index, packet, parent)

  -- Exec Ref Id: Binary
  index, exec_ref_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_ref_id.dissect(buffer, index, packet, parent)

  -- Orig Time: DateTime
  index, orig_time = cboe_dxeequities_binaryorderentry_boe3_v1_4.orig_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancel Correct Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.trade_cancel_correct_eu_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.trade_cancel_correct_eu_equities_v_1, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.trade_cancel_correct_eu_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.trade_cancel_correct_eu_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.trade_cancel_correct_eu_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Restated Eu Equities V 1: An order was modified without an explicit Modify Order request

cboe_dxeequities_binaryorderentry_boe3_v1_4.order_restated_eu_equities_v_1 = {}

-- Size: Order Restated Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_restated_eu_equities_v_1.size =
  cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.order_restatement_reason.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.base_liquidity_indicator.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.order_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.secondary_order_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.price.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.display_price.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.working_price.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.order_qty.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.leaves_qty.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.last_px.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.last_shares.size

-- Display: Order Restated Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_restated_eu_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Restated Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_restated_eu_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Restatement Reason: Text
  index, order_restatement_reason = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_restatement_reason.dissect(buffer, index, packet, parent)

  -- Base Liquidity Indicator: Text
  index, base_liquidity_indicator = cboe_dxeequities_binaryorderentry_boe3_v1_4.base_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_id.dissect(buffer, index, packet, parent)

  -- Secondary Order Id: Binary
  index, secondary_order_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.secondary_order_id.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_dxeequities_binaryorderentry_boe3_v1_4.price.dissect(buffer, index, packet, parent)

  -- Display Price: BinaryPrice
  index, display_price = cboe_dxeequities_binaryorderentry_boe3_v1_4.display_price.dissect(buffer, index, packet, parent)

  -- Working Price: BinaryPrice
  index, working_price = cboe_dxeequities_binaryorderentry_boe3_v1_4.working_price.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_qty.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Binary
  index, leaves_qty = cboe_dxeequities_binaryorderentry_boe3_v1_4.leaves_qty.dissect(buffer, index, packet, parent)

  -- Last Px: BinaryPrice
  index, last_px = cboe_dxeequities_binaryorderentry_boe3_v1_4.last_px.dissect(buffer, index, packet, parent)

  -- Last Shares: Binary
  index, last_shares = cboe_dxeequities_binaryorderentry_boe3_v1_4.last_shares.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Restated Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_restated_eu_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.order_restated_eu_equities_v_1, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_restated_eu_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_restated_eu_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.order_restated_eu_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Purge Rejected Eu Equities V 1: Sent when a purge request is rejected

cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_rejected_eu_equities_v_1 = {}

-- Size: Purge Rejected Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_rejected_eu_equities_v_1.size =
  cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.mass_cancel_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reject_reason.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.text.size

-- Display: Purge Rejected Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_rejected_eu_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Purge Rejected Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_rejected_eu_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.dissect(buffer, index, packet, parent)

  -- Mass Cancel Id: Text
  index, mass_cancel_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.mass_cancel_id.dissect(buffer, index, packet, parent)

  -- Purge Reject Reason: Text
  index, purge_reject_reason = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_dxeequities_binaryorderentry_boe3_v1_4.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Purge Rejected Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_rejected_eu_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.purge_rejected_eu_equities_v_1, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_rejected_eu_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_rejected_eu_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_rejected_eu_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Purge Acknowledgement Eu Equities V 1: Confirms that a purge request has been processed

cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_acknowledgement_eu_equities_v_1 = {}

-- Size: Purge Acknowledgement Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_acknowledgement_eu_equities_v_1.size =
  cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.mass_cancel_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.cancelled_order_count.size

-- Display: Purge Acknowledgement Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_acknowledgement_eu_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Purge Acknowledgement Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_acknowledgement_eu_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.dissect(buffer, index, packet, parent)

  -- Mass Cancel Id: Text
  index, mass_cancel_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.mass_cancel_id.dissect(buffer, index, packet, parent)

  -- Cancelled Order Count: Binary
  index, cancelled_order_count = cboe_dxeequities_binaryorderentry_boe3_v1_4.cancelled_order_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Purge Acknowledgement Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_acknowledgement_eu_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.purge_acknowledgement_eu_equities_v_1, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_acknowledgement_eu_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_acknowledgement_eu_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_acknowledgement_eu_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Execution Eu Equities V 1: Sent when an order is partially or fully executed

cboe_dxeequities_binaryorderentry_boe3_v1_4.order_execution_eu_equities_v_1 = {}

-- Size: Order Execution Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_execution_eu_equities_v_1.size =
  cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.order_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.secondary_order_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_account.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.symbol.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.last_shares.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.last_px.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.leaves_qty.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.side.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.base_liquidity_indicator.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.sub_liquidity_indicator.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.contra_broker.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.last_mkt.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.fee_code.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.ccp.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.waiver_type.size

-- Display: Order Execution Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_execution_eu_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Execution Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_execution_eu_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_id.dissect(buffer, index, packet, parent)

  -- Secondary Order Id: Binary
  index, secondary_order_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.secondary_order_id.dissect(buffer, index, packet, parent)

  -- Exec Id: Binary
  index, exec_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_account.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_dxeequities_binaryorderentry_boe3_v1_4.symbol.dissect(buffer, index, packet, parent)

  -- Last Shares: Binary
  index, last_shares = cboe_dxeequities_binaryorderentry_boe3_v1_4.last_shares.dissect(buffer, index, packet, parent)

  -- Last Px: BinaryPrice
  index, last_px = cboe_dxeequities_binaryorderentry_boe3_v1_4.last_px.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Binary
  index, leaves_qty = cboe_dxeequities_binaryorderentry_boe3_v1_4.leaves_qty.dissect(buffer, index, packet, parent)

  -- Side: Text
  index, side = cboe_dxeequities_binaryorderentry_boe3_v1_4.side.dissect(buffer, index, packet, parent)

  -- Base Liquidity Indicator: Text
  index, base_liquidity_indicator = cboe_dxeequities_binaryorderentry_boe3_v1_4.base_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Sub Liquidity Indicator: Text
  index, sub_liquidity_indicator = cboe_dxeequities_binaryorderentry_boe3_v1_4.sub_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Contra Broker: Alphanumeric
  index, contra_broker = cboe_dxeequities_binaryorderentry_boe3_v1_4.contra_broker.dissect(buffer, index, packet, parent)

  -- Last Mkt: Alphanumeric
  index, last_mkt = cboe_dxeequities_binaryorderentry_boe3_v1_4.last_mkt.dissect(buffer, index, packet, parent)

  -- Fee Code: Alphanumeric
  index, fee_code = cboe_dxeequities_binaryorderentry_boe3_v1_4.fee_code.dissect(buffer, index, packet, parent)

  -- Ccp: Alpha
  index, ccp = cboe_dxeequities_binaryorderentry_boe3_v1_4.ccp.dissect(buffer, index, packet, parent)

  -- Waiver Type: Text
  index, waiver_type = cboe_dxeequities_binaryorderentry_boe3_v1_4.waiver_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Execution Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_execution_eu_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.order_execution_eu_equities_v_1, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_execution_eu_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_execution_eu_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.order_execution_eu_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Modify Rejected Eu Equities V 1: Sent when a modify request is rejected

cboe_dxeequities_binaryorderentry_boe3_v1_4.modify_rejected_eu_equities_v_1 = {}

-- Size: Modify Rejected Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.modify_rejected_eu_equities_v_1.size =
  cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.orig_cl_ord_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.modify_reject_reason.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.text.size

-- Display: Modify Rejected Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.modify_rejected_eu_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Rejected Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.modify_rejected_eu_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Text
  index, orig_cl_ord_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Modify Reject Reason: Text
  index, modify_reject_reason = cboe_dxeequities_binaryorderentry_boe3_v1_4.modify_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_dxeequities_binaryorderentry_boe3_v1_4.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Rejected Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.modify_rejected_eu_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.modify_rejected_eu_equities_v_1, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.modify_rejected_eu_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.modify_rejected_eu_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.modify_rejected_eu_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Modified Eu Equities V 1: Confirms that an order has been modified

cboe_dxeequities_binaryorderentry_boe3_v1_4.order_modified_eu_equities_v_1 = {}

-- Size: Order Modified Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_modified_eu_equities_v_1.size =
  cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.orig_cl_ord_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.ord_type.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.base_liquidity_indicator.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.order_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.secondary_order_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.price.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.expire_time.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.display_price.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.working_price.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.order_qty.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.leaves_qty.size

-- Display: Order Modified Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_modified_eu_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modified Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_modified_eu_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Text
  index, orig_cl_ord_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Ord Type: Text
  index, ord_type = cboe_dxeequities_binaryorderentry_boe3_v1_4.ord_type.dissect(buffer, index, packet, parent)

  -- Base Liquidity Indicator: Text
  index, base_liquidity_indicator = cboe_dxeequities_binaryorderentry_boe3_v1_4.base_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_id.dissect(buffer, index, packet, parent)

  -- Secondary Order Id: Binary
  index, secondary_order_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.secondary_order_id.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_dxeequities_binaryorderentry_boe3_v1_4.price.dissect(buffer, index, packet, parent)

  -- Expire Time: DateTime
  index, expire_time = cboe_dxeequities_binaryorderentry_boe3_v1_4.expire_time.dissect(buffer, index, packet, parent)

  -- Display Price: BinaryPrice
  index, display_price = cboe_dxeequities_binaryorderentry_boe3_v1_4.display_price.dissect(buffer, index, packet, parent)

  -- Working Price: BinaryPrice
  index, working_price = cboe_dxeequities_binaryorderentry_boe3_v1_4.working_price.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_qty.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Binary
  index, leaves_qty = cboe_dxeequities_binaryorderentry_boe3_v1_4.leaves_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Modified Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_modified_eu_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.order_modified_eu_equities_v_1, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_modified_eu_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_modified_eu_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.order_modified_eu_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cancel Rejected Eu Equities V 1: Sent when a cancel request is rejected

cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_rejected_eu_equities_v_1 = {}

-- Size: Cancel Rejected Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_rejected_eu_equities_v_1.size =
  cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_reject_reason.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.text.size

-- Display: Cancel Rejected Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_rejected_eu_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Rejected Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_rejected_eu_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Cancel Reject Reason: Text
  index, cancel_reject_reason = cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_dxeequities_binaryorderentry_boe3_v1_4.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Rejected Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_rejected_eu_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.cancel_rejected_eu_equities_v_1, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_rejected_eu_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_rejected_eu_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_rejected_eu_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Cancelled Eu Equities V 1: Confirms that an order has been cancelled, solicited or
-- unsolicited

cboe_dxeequities_binaryorderentry_boe3_v1_4.order_cancelled_eu_equities_v_1 = {}

-- Size: Order Cancelled Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_cancelled_eu_equities_v_1.size =
  cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_reason.size

-- Display: Order Cancelled Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_cancelled_eu_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancelled Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_cancelled_eu_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Cancel Reason: Text
  index, cancel_reason = cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancelled Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_cancelled_eu_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.order_cancelled_eu_equities_v_1, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_cancelled_eu_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_cancelled_eu_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.order_cancelled_eu_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Rejected Eu Equities V 1: Sent when a new order is rejected

cboe_dxeequities_binaryorderentry_boe3_v1_4.order_rejected_eu_equities_v_1 = {}

-- Size: Order Rejected Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_rejected_eu_equities_v_1.size =
  cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.order_reject_reason.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.text.size

-- Display: Order Rejected Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_rejected_eu_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Rejected Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_rejected_eu_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Reject Reason: Text
  index, order_reject_reason = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_dxeequities_binaryorderentry_boe3_v1_4.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Rejected Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_rejected_eu_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.order_rejected_eu_equities_v_1, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_rejected_eu_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_rejected_eu_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.order_rejected_eu_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Acknowledgement Eu Equities V 1: Confirms that a new order has been accepted, or that a GTC
-- or GTD order was carried from a previous day

cboe_dxeequities_binaryorderentry_boe3_v1_4.order_acknowledgement_eu_equities_v_1 = {}

-- Size: Order Acknowledgement Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_acknowledgement_eu_equities_v_1.size =
  cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.order_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_account.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.symbol.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.order_qty.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.price.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.display_price.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.working_price.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.leaves_qty.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.side.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.ord_type.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.base_liquidity_indicator.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.sub_liquidity_indicator.size

-- Display: Order Acknowledgement Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_acknowledgement_eu_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Acknowledgement Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_acknowledgement_eu_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_dxeequities_binaryorderentry_boe3_v1_4.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_dxeequities_binaryorderentry_boe3_v1_4.transaction_time.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_account.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_dxeequities_binaryorderentry_boe3_v1_4.symbol.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_qty.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_dxeequities_binaryorderentry_boe3_v1_4.price.dissect(buffer, index, packet, parent)

  -- Display Price: BinaryPrice
  index, display_price = cboe_dxeequities_binaryorderentry_boe3_v1_4.display_price.dissect(buffer, index, packet, parent)

  -- Working Price: BinaryPrice
  index, working_price = cboe_dxeequities_binaryorderentry_boe3_v1_4.working_price.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Binary
  index, leaves_qty = cboe_dxeequities_binaryorderentry_boe3_v1_4.leaves_qty.dissect(buffer, index, packet, parent)

  -- Side: Text
  index, side = cboe_dxeequities_binaryorderentry_boe3_v1_4.side.dissect(buffer, index, packet, parent)

  -- Ord Type: Text
  index, ord_type = cboe_dxeequities_binaryorderentry_boe3_v1_4.ord_type.dissect(buffer, index, packet, parent)

  -- Base Liquidity Indicator: Text
  index, base_liquidity_indicator = cboe_dxeequities_binaryorderentry_boe3_v1_4.base_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Sub Liquidity Indicator: Text
  index, sub_liquidity_indicator = cboe_dxeequities_binaryorderentry_boe3_v1_4.sub_liquidity_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Acknowledgement Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.order_acknowledgement_eu_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.order_acknowledgement_eu_equities_v_1, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_acknowledgement_eu_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_acknowledgement_eu_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.order_acknowledgement_eu_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Heartbeat: Boe3 server sends a heartbeat to indicate the connection is alive; carries no
-- payload

cboe_dxeequities_binaryorderentry_boe3_v1_4.server_heartbeat = {}

-- Display: Server Heartbeat
cboe_dxeequities_binaryorderentry_boe3_v1_4.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
cboe_dxeequities_binaryorderentry_boe3_v1_4.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Logout Response Message: A Logout Response is usually sent in response to a Logout Request

cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_response_message = {}

-- Size: Logout Response Message
cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_response_message.size =
  cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_reason.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_reason_text.size

-- Display: Logout Response Message
cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Response Message
cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Logout Reason: 1 Byte Ascii String Enum with 3 values
  index, logout_reason = cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_reason.dissect(buffer, index, packet, parent)

  -- Logout Reason Text: 60 Byte Ascii String Nullable
  index, logout_reason_text = cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_reason_text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logout Response Message
cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_response_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.logout_response_message, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replay Complete: Boe3 server signals that the replay of missed messages is complete; carries no
-- payload

cboe_dxeequities_binaryorderentry_boe3_v1_4.replay_complete = {}

-- Display: Replay Complete
cboe_dxeequities_binaryorderentry_boe3_v1_4.replay_complete.display = function(packet, parent, length)
  return "Replay Complete"
end


-- Dissect: Replay Complete
cboe_dxeequities_binaryorderentry_boe3_v1_4.replay_complete.dissect = function(buffer, offset, packet, parent)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.replay_complete.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Unit Sequence

cboe_dxeequities_binaryorderentry_boe3_v1_4.unit_sequence = {}

-- Size: Unit Sequence
cboe_dxeequities_binaryorderentry_boe3_v1_4.unit_sequence.size =
  cboe_dxeequities_binaryorderentry_boe3_v1_4.unit_number.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.sequence_number.size

-- Display: Unit Sequence
cboe_dxeequities_binaryorderentry_boe3_v1_4.unit_sequence.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Sequence
cboe_dxeequities_binaryorderentry_boe3_v1_4.unit_sequence.fields = function(buffer, offset, packet, parent, unit_sequence_index)
  local index = offset

  -- Implicit Unit Sequence Index
  if unit_sequence_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.unit_sequence_index, unit_sequence_index)
    tree.set_generated(iteration)
  end

  -- Unit Number: 1 Byte Unsigned Fixed Width Integer
  index, unit_number = cboe_dxeequities_binaryorderentry_boe3_v1_4.unit_number.dissect(buffer, index, packet, parent)

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = cboe_dxeequities_binaryorderentry_boe3_v1_4.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unit Sequence
cboe_dxeequities_binaryorderentry_boe3_v1_4.unit_sequence.dissect = function(buffer, offset, packet, parent, unit_sequence_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.unit_sequence, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.unit_sequence.fields(buffer, offset, packet, parent, unit_sequence_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.unit_sequence.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.unit_sequence.fields(buffer, offset, packet, parent, unit_sequence_index)
  end
end

-----------------------------------------------------------------------
-- Login Response Message: A Login Response message is sent in response to a Login Request message

cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_message = {}

-- Calculate size of: Login Response Message
cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_status.size

  index = index + cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_text.size

  index = index + cboe_dxeequities_binaryorderentry_boe3_v1_4.client_sequence.size

  index = index + cboe_dxeequities_binaryorderentry_boe3_v1_4.number_of_units.size

  -- Calculate field size from count
  local unit_sequence_count = buffer(offset + index - 1, 1):uint()
  index = index + unit_sequence_count * 5

  return index
end

-- Display: Login Response Message
cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response Message
cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Login Response Status: 1 Byte Ascii String Enum with 8 values
  index, login_response_status = cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_status.dissect(buffer, index, packet, parent)

  -- Login Response Text: 60 Byte Ascii String Nullable
  index, login_response_text = cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_text.dissect(buffer, index, packet, parent)

  -- Client Sequence: 4 Byte Unsigned Fixed Width Integer
  index, client_sequence = cboe_dxeequities_binaryorderentry_boe3_v1_4.client_sequence.dissect(buffer, index, packet, parent)

  -- Number Of Units: 1 Byte Unsigned Fixed Width Integer
  index, number_of_units = cboe_dxeequities_binaryorderentry_boe3_v1_4.number_of_units.dissect(buffer, index, packet, parent)

  -- Repeating: Unit Sequence
  for unit_sequence_index = 1, number_of_units do
    index, unit_sequence = cboe_dxeequities_binaryorderentry_boe3_v1_4.unit_sequence.dissect(buffer, index, packet, parent, unit_sequence_index)
  end

  return index
end

-- Dissect: Login Response Message
cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.login_response_message, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Exchange Message: Branch

cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message = {}

-- Dispatch: Exchange Message
cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message.dispatch = {
  [501] = cboe_dxeequities_binaryorderentry_boe3_v1_4.login_response_message.dissect,
  [502] = cboe_dxeequities_binaryorderentry_boe3_v1_4.replay_complete.dissect,
  [503] = cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_response_message.dissect,
  [504] = cboe_dxeequities_binaryorderentry_boe3_v1_4.server_heartbeat.dissect,
  [7501] = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_acknowledgement_eu_equities_v_1.dissect,
  [7502] = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_rejected_eu_equities_v_1.dissect,
  [7506] = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_cancelled_eu_equities_v_1.dissect,
  [7507] = cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_rejected_eu_equities_v_1.dissect,
  [7503] = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_modified_eu_equities_v_1.dissect,
  [7504] = cboe_dxeequities_binaryorderentry_boe3_v1_4.modify_rejected_eu_equities_v_1.dissect,
  [7505] = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_execution_eu_equities_v_1.dissect,
  [7509] = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_acknowledgement_eu_equities_v_1.dissect,
  [7510] = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_rejected_eu_equities_v_1.dissect,
  [7511] = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_restated_eu_equities_v_1.dissect,
  [7508] = cboe_dxeequities_binaryorderentry_boe3_v1_4.trade_cancel_correct_eu_equities_v_1.dissect,
  [7512] = cboe_dxeequities_binaryorderentry_boe3_v1_4.done_for_day_eu_equities_v_1.dissect,
  [7513] = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_acknowledgement_eu_equities_v_1.dissect,
}

-- Dissect: Exchange Message
cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message.dissect = function(buffer, offset, packet, parent, exchange_message_type)
  local dissect = cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message.dispatch[exchange_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Exchange Message Header: Message header of a packet sent by the exchange

cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message_header = {}

-- Size: Exchange Message Header
cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message_header.size =
  cboe_dxeequities_binaryorderentry_boe3_v1_4.start_of_message.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.message_length.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message_type.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.matching_unit.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.reserved_field.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.sequence_number.size

-- Display: Exchange Message Header
cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Exchange Message Header
cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Start Of Message: 2 Byte Unsigned Fixed Width Integer
  index, start_of_message = cboe_dxeequities_binaryorderentry_boe3_v1_4.start_of_message.dissect(buffer, index, packet, parent)

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_dxeequities_binaryorderentry_boe3_v1_4.message_length.dissect(buffer, index, packet, parent)

  -- Exchange Message Type: 2 Byte Unsigned Fixed Width Integer Enum with 17 values
  index, exchange_message_type = cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message_type.dissect(buffer, index, packet, parent)

  -- Matching Unit: 1 Byte Unsigned Fixed Width Integer
  index, matching_unit = cboe_dxeequities_binaryorderentry_boe3_v1_4.matching_unit.dissect(buffer, index, packet, parent)

  -- Reserved Field: 1 Byte
  if show.padding then
    index, reserved_field = cboe_dxeequities_binaryorderentry_boe3_v1_4.reserved_field.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_dxeequities_binaryorderentry_boe3_v1_4.reserved_field.size
  end

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = cboe_dxeequities_binaryorderentry_boe3_v1_4.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Exchange Message Header
cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.exchange_message_header, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Exchange Packet: Binary Order Entry Tcp Packet sent by the exchange

cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_packet = {}

-- Verify required size of Tcp packet
cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message_header.size
end

-- Dissect Exchange Packet
cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Exchange Message Header: Struct of 6 fields
  index, exchange_message_header = cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Exchange Message Type
  local exchange_message_type = buffer(index - 8, 2):le_uint()

  -- Exchange Message: Runtime Type with 17 branches
  index = cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message.dissect(buffer, index, packet, parent, exchange_message_type)

  return index
end

-----------------------------------------------------------------------
-- Purge Reset

cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset = {}

-- Size: Purge Reset
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset.size =
  8 * cboe_dxeequities_binaryorderentry_boe3_v1_4.lockout_reset.size

-- Display: Purge Reset
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Purge Reset
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Array Of: Lockout Reset
  for lockout_reset_index = 1, 8 do
    index, lockout_reset = cboe_dxeequities_binaryorderentry_boe3_v1_4.lockout_reset.dissect(buffer, index, packet, parent, lockout_reset_index)
  end

  return index
end

-- Dissect: Purge Reset
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.purge_reset, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Purge Reset Eu Equities V 1: Releases a self-imposed lockout set by a Purge Orders message

cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_eu_equities_v_1 = {}

-- Size: Purge Reset Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_eu_equities_v_1.size =
  cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.symbol.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.target_matching_unit.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.risk_group_id.size

-- Display: Purge Reset Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_eu_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Purge Reset Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_eu_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Purge Reset Id: Text
  index, purge_reset_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_id.dissect(buffer, index, packet, parent)

  -- Purge Reset: Struct of 1 fields
  index, purge_reset = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_dxeequities_binaryorderentry_boe3_v1_4.symbol.dissect(buffer, index, packet, parent)

  -- Target Matching Unit: Binary
  index, target_matching_unit = cboe_dxeequities_binaryorderentry_boe3_v1_4.target_matching_unit.dissect(buffer, index, packet, parent)

  -- Risk Group Id: Binary
  index, risk_group_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.risk_group_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Purge Reset Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_eu_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.purge_reset_eu_equities_v_1, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_eu_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_eu_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_eu_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Cancel Inst

cboe_dxeequities_binaryorderentry_boe3_v1_4.mass_cancel_inst = {}

-- Size: Mass Cancel Inst
cboe_dxeequities_binaryorderentry_boe3_v1_4.mass_cancel_inst.size =
  cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm_filter.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.acknowledgement_style.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.lockout_instruction.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.instruction_details.size

-- Display: Mass Cancel Inst
cboe_dxeequities_binaryorderentry_boe3_v1_4.mass_cancel_inst.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Inst
cboe_dxeequities_binaryorderentry_boe3_v1_4.mass_cancel_inst.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Clearing Firm Filter: Text
  index, clearing_firm_filter = cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm_filter.dissect(buffer, index, packet, parent)

  -- Acknowledgement Style: Text
  index, acknowledgement_style = cboe_dxeequities_binaryorderentry_boe3_v1_4.acknowledgement_style.dissect(buffer, index, packet, parent)

  -- Lockout Instruction: Text
  index, lockout_instruction = cboe_dxeequities_binaryorderentry_boe3_v1_4.lockout_instruction.dissect(buffer, index, packet, parent)

  -- Instruction Details: Text
  index, instruction_details = cboe_dxeequities_binaryorderentry_boe3_v1_4.instruction_details.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Inst
cboe_dxeequities_binaryorderentry_boe3_v1_4.mass_cancel_inst.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.mass_cancel_inst, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.mass_cancel_inst.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.mass_cancel_inst.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.mass_cancel_inst.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Purge Orders Eu Equities V 1: Requests cancellation of a group of orders across all of the firm's
-- sessions; accepted only on purge ports

cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_orders_eu_equities_v_1 = {}

-- Calculate size of: Purge Orders Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_orders_eu_equities_v_1.size = function(buffer, offset)
  local index = 0

  index = index + cboe_dxeequities_binaryorderentry_boe3_v1_4.mass_cancel_id.size

  index = index + cboe_dxeequities_binaryorderentry_boe3_v1_4.mass_cancel_inst.size

  index = index + cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.size

  index = index + cboe_dxeequities_binaryorderentry_boe3_v1_4.symbol.size

  index = index + cboe_dxeequities_binaryorderentry_boe3_v1_4.target_matching_unit.size

  index = index + cboe_dxeequities_binaryorderentry_boe3_v1_4.risk_group_id_cnt.size

  -- Calculate field size from count
  local risk_group_id_count = buffer(offset + index - 1, 1):uint()
  index = index + risk_group_id_count * 2

  return index
end

-- Display: Purge Orders Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_orders_eu_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Purge Orders Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_orders_eu_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mass Cancel Id: Text
  index, mass_cancel_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.mass_cancel_id.dissect(buffer, index, packet, parent)

  -- Mass Cancel Inst: Struct of 4 fields
  index, mass_cancel_inst = cboe_dxeequities_binaryorderentry_boe3_v1_4.mass_cancel_inst.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_dxeequities_binaryorderentry_boe3_v1_4.symbol.dissect(buffer, index, packet, parent)

  -- Target Matching Unit: Binary
  index, target_matching_unit = cboe_dxeequities_binaryorderentry_boe3_v1_4.target_matching_unit.dissect(buffer, index, packet, parent)

  -- Risk Group Id Cnt: Binary
  index, risk_group_id_cnt = cboe_dxeequities_binaryorderentry_boe3_v1_4.risk_group_id_cnt.dissect(buffer, index, packet, parent)

  -- Repeating: Risk Group Id
  for risk_group_id_index = 1, risk_group_id_cnt do
    index, risk_group_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.risk_group_id.dissect(buffer, index, packet, parent, risk_group_id_index)
  end

  return index
end

-- Dissect: Purge Orders Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_orders_eu_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.purge_orders_eu_equities_v_1, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_orders_eu_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_orders_eu_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_orders_eu_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Modify Order Eu Equities V 1: Requests modification of the price, quantity, type or expiry of a
-- resting order

cboe_dxeequities_binaryorderentry_boe3_v1_4.modify_order_eu_equities_v_1 = {}

-- Size: Modify Order Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.modify_order_eu_equities_v_1.size =
  cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.orig_cl_ord_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.symbol.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.price.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.expire_time.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.order_qty.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.ord_type.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_orig_on_reject.size

-- Display: Modify Order Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.modify_order_eu_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.modify_order_eu_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Text
  index, orig_cl_ord_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_dxeequities_binaryorderentry_boe3_v1_4.symbol.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_dxeequities_binaryorderentry_boe3_v1_4.price.dissect(buffer, index, packet, parent)

  -- Expire Time: DateTime
  index, expire_time = cboe_dxeequities_binaryorderentry_boe3_v1_4.expire_time.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_qty.dissect(buffer, index, packet, parent)

  -- Ord Type: Text
  index, ord_type = cboe_dxeequities_binaryorderentry_boe3_v1_4.ord_type.dissect(buffer, index, packet, parent)

  -- Cancel Orig On Reject: Text
  index, cancel_orig_on_reject = cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_orig_on_reject.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.modify_order_eu_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.modify_order_eu_equities_v_1, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.modify_order_eu_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.modify_order_eu_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.modify_order_eu_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cancel Order Eu Equities V 1: Requests cancellation of a resting order

cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_order_eu_equities_v_1 = {}

-- Size: Cancel Order Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_order_eu_equities_v_1.size =
  cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.orig_cl_ord_id.size

-- Display: Cancel Order Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_order_eu_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Order Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_order_eu_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Text
  index, orig_cl_ord_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Order Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_order_eu_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.cancel_order_eu_equities_v_1, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_order_eu_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_order_eu_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_order_eu_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Prevent Match

cboe_dxeequities_binaryorderentry_boe3_v1_4.prevent_match = {}

-- Size: Prevent Match
cboe_dxeequities_binaryorderentry_boe3_v1_4.prevent_match.size =
  cboe_dxeequities_binaryorderentry_boe3_v1_4.mtp_modifier.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.unique_id_level.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.trading_group_id.size

-- Display: Prevent Match
cboe_dxeequities_binaryorderentry_boe3_v1_4.prevent_match.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Prevent Match
cboe_dxeequities_binaryorderentry_boe3_v1_4.prevent_match.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mtp Modifier: Text
  index, mtp_modifier = cboe_dxeequities_binaryorderentry_boe3_v1_4.mtp_modifier.dissect(buffer, index, packet, parent)

  -- Unique Id Level: Text
  index, unique_id_level = cboe_dxeequities_binaryorderentry_boe3_v1_4.unique_id_level.dissect(buffer, index, packet, parent)

  -- Trading Group Id: Text
  index, trading_group_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.trading_group_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Prevent Match
cboe_dxeequities_binaryorderentry_boe3_v1_4.prevent_match.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.prevent_match, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.prevent_match.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.prevent_match.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.prevent_match.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Book Inst: Per-book behaviour options

cboe_dxeequities_binaryorderentry_boe3_v1_4.book_inst = {}

-- Size: Book Inst
cboe_dxeequities_binaryorderentry_boe3_v1_4.book_inst.size = 2

-- Parse: Book Inst
cboe_dxeequities_binaryorderentry_boe3_v1_4.book_inst.parse = TvbRange.le_uint

-- Display: Book Inst
cboe_dxeequities_binaryorderentry_boe3_v1_4.book_inst.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Post Only flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Post Only"
  end
  -- Is Dark On Expiry flag set?
  if bit.band(value, 0x0100) ~= 0 then
    flags[#flags + 1] = "Dark On Expiry"
  end
  -- Is All Or None flag set?
  if bit.band(value, 0x0200) ~= 0 then
    flags[#flags + 1] = "All Or None"
  end
  -- Is Lock Auction flag set?
  if bit.band(value, 0x0400) ~= 0 then
    flags[#flags + 1] = "Lock Auction"
  end
  -- Is Broker Preferencing flag set?
  if bit.band(value, 0x0800) ~= 0 then
    flags[#flags + 1] = "Broker Preferencing"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Book Inst
cboe_dxeequities_binaryorderentry_boe3_v1_4.book_inst.bits = function(range, value, packet, parent)

  -- Post Only: 1 Bit
  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.post_only, range, value)

  -- Reserved Bits 1 To 3: 3 Bit
  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.reserved_bits_1_to_3, range, value)

  -- Reserved Bits 4 To 7: 4 Bit
  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.reserved_bits_4_to_7, range, value)

  -- Dark On Expiry: 1 Bit
  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.dark_on_expiry, range, value)

  -- All Or None: 1 Bit
  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.all_or_none, range, value)

  -- Lock Auction: 1 Bit
  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.lock_auction, range, value)

  -- Broker Preferencing: 1 Bit
  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.broker_preferencing, range, value)

  -- Reserved Bits 12 To 15: 4 Bit
  tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.reserved_bits_12_to_15, range, value)
end

-- Dissect: Book Inst
cboe_dxeequities_binaryorderentry_boe3_v1_4.book_inst.dissect = function(buffer, offset, packet, parent)
  local size = cboe_dxeequities_binaryorderentry_boe3_v1_4.book_inst.size
  local range = buffer(offset, size)
  local value = cboe_dxeequities_binaryorderentry_boe3_v1_4.book_inst.parse(range)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.book_inst.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.book_inst, range, display)

  if show.structs then
    cboe_dxeequities_binaryorderentry_boe3_v1_4.book_inst.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- New Order Eu Equities V 1: Submits a new order; every field is fixed and must be present

cboe_dxeequities_binaryorderentry_boe3_v1_4.new_order_eu_equities_v_1 = {}

-- Size: New Order Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.new_order_eu_equities_v_1.size =
  cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_account.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.symbol.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.price.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.order_qty.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.min_qty.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.max_floor.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.peg_difference.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.expire_time.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.routing_inst_2.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.book_inst.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.side.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.ord_type.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.time_in_force.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_inst.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.ext_exec_inst.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.display_indicator.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.capacity.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.liquidity_provision.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.account.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.client_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.investor_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.executor_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.risk_group_id.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.client_qualified_role.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.investor_qualified_role.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.executor_qualified_role.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.order_origination.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.algorithmic_indicator.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.prevent_match.size

-- Display: New Order Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.new_order_eu_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.new_order_eu_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_dxeequities_binaryorderentry_boe3_v1_4.clearing_account.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_dxeequities_binaryorderentry_boe3_v1_4.symbol.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_dxeequities_binaryorderentry_boe3_v1_4.price.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_qty.dissect(buffer, index, packet, parent)

  -- Min Qty: Binary
  index, min_qty = cboe_dxeequities_binaryorderentry_boe3_v1_4.min_qty.dissect(buffer, index, packet, parent)

  -- Max Floor: Binary
  index, max_floor = cboe_dxeequities_binaryorderentry_boe3_v1_4.max_floor.dissect(buffer, index, packet, parent)

  -- Peg Difference: BinaryPrice
  index, peg_difference = cboe_dxeequities_binaryorderentry_boe3_v1_4.peg_difference.dissect(buffer, index, packet, parent)

  -- Expire Time: DateTime
  index, expire_time = cboe_dxeequities_binaryorderentry_boe3_v1_4.expire_time.dissect(buffer, index, packet, parent)

  -- Routing Inst 2: Binary
  index, routing_inst_2 = cboe_dxeequities_binaryorderentry_boe3_v1_4.routing_inst_2.dissect(buffer, index, packet, parent)

  -- Book Inst: Struct of 8 fields
  index, book_inst = cboe_dxeequities_binaryorderentry_boe3_v1_4.book_inst.dissect(buffer, index, packet, parent)

  -- Side: Text
  index, side = cboe_dxeequities_binaryorderentry_boe3_v1_4.side.dissect(buffer, index, packet, parent)

  -- Ord Type: Text
  index, ord_type = cboe_dxeequities_binaryorderentry_boe3_v1_4.ord_type.dissect(buffer, index, packet, parent)

  -- Time In Force: Text
  index, time_in_force = cboe_dxeequities_binaryorderentry_boe3_v1_4.time_in_force.dissect(buffer, index, packet, parent)

  -- Exec Inst: Text
  index, exec_inst = cboe_dxeequities_binaryorderentry_boe3_v1_4.exec_inst.dissect(buffer, index, packet, parent)

  -- Ext Exec Inst: Text
  index, ext_exec_inst = cboe_dxeequities_binaryorderentry_boe3_v1_4.ext_exec_inst.dissect(buffer, index, packet, parent)

  -- Display Indicator: Text
  index, display_indicator = cboe_dxeequities_binaryorderentry_boe3_v1_4.display_indicator.dissect(buffer, index, packet, parent)

  -- Capacity: Alpha
  index, capacity = cboe_dxeequities_binaryorderentry_boe3_v1_4.capacity.dissect(buffer, index, packet, parent)

  -- Liquidity Provision: Text
  index, liquidity_provision = cboe_dxeequities_binaryorderentry_boe3_v1_4.liquidity_provision.dissect(buffer, index, packet, parent)

  -- Account: Text
  index, account = cboe_dxeequities_binaryorderentry_boe3_v1_4.account.dissect(buffer, index, packet, parent)

  -- Client Id: Binary
  index, client_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.client_id.dissect(buffer, index, packet, parent)

  -- Investor Id: Binary
  index, investor_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.investor_id.dissect(buffer, index, packet, parent)

  -- Executor Id: Binary
  index, executor_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.executor_id.dissect(buffer, index, packet, parent)

  -- Risk Group Id: Binary
  index, risk_group_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.risk_group_id.dissect(buffer, index, packet, parent)

  -- Client Qualified Role: Binary
  index, client_qualified_role = cboe_dxeequities_binaryorderentry_boe3_v1_4.client_qualified_role.dissect(buffer, index, packet, parent)

  -- Investor Qualified Role: Binary
  index, investor_qualified_role = cboe_dxeequities_binaryorderentry_boe3_v1_4.investor_qualified_role.dissect(buffer, index, packet, parent)

  -- Executor Qualified Role: Binary
  index, executor_qualified_role = cboe_dxeequities_binaryorderentry_boe3_v1_4.executor_qualified_role.dissect(buffer, index, packet, parent)

  -- Order Origination: Text
  index, order_origination = cboe_dxeequities_binaryorderentry_boe3_v1_4.order_origination.dissect(buffer, index, packet, parent)

  -- Algorithmic Indicator: Text
  index, algorithmic_indicator = cboe_dxeequities_binaryorderentry_boe3_v1_4.algorithmic_indicator.dissect(buffer, index, packet, parent)

  -- Prevent Match: Struct of 3 fields
  index, prevent_match = cboe_dxeequities_binaryorderentry_boe3_v1_4.prevent_match.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Eu Equities V 1
cboe_dxeequities_binaryorderentry_boe3_v1_4.new_order_eu_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.new_order_eu_equities_v_1, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.new_order_eu_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.new_order_eu_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.new_order_eu_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Heartbeat: Boe3 client sends a heartbeat to indicate the connection is alive; carries no
-- payload

cboe_dxeequities_binaryorderentry_boe3_v1_4.client_heartbeat = {}

-- Display: Client Heartbeat
cboe_dxeequities_binaryorderentry_boe3_v1_4.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
cboe_dxeequities_binaryorderentry_boe3_v1_4.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Logout Request: Boe3 client requests session logout; server completes any in-flight messages then
-- closes. Carries no payload

cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_request = {}

-- Display: Logout Request
cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_request.display = function(packet, parent, length)
  return "Logout Request"
end


-- Dissect: Logout Request
cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_request.dissect = function(buffer, offset, packet, parent)
  local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_request.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Login Request Message: A Login Request message must be sent as the first message upon connection

cboe_dxeequities_binaryorderentry_boe3_v1_4.login_request_message = {}

-- Calculate size of: Login Request Message
cboe_dxeequities_binaryorderentry_boe3_v1_4.login_request_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_dxeequities_binaryorderentry_boe3_v1_4.session_id.size

  index = index + cboe_dxeequities_binaryorderentry_boe3_v1_4.session_sub_id.size

  index = index + cboe_dxeequities_binaryorderentry_boe3_v1_4.password.size

  index = index + cboe_dxeequities_binaryorderentry_boe3_v1_4.replay_instruction.size

  index = index + cboe_dxeequities_binaryorderentry_boe3_v1_4.number_of_units.size

  -- Calculate field size from count
  local unit_sequence_count = buffer(offset + index - 1, 1):uint()
  index = index + unit_sequence_count * 5

  return index
end

-- Display: Login Request Message
cboe_dxeequities_binaryorderentry_boe3_v1_4.login_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Message
cboe_dxeequities_binaryorderentry_boe3_v1_4.login_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: 4 Byte Ascii String Nullable
  index, session_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.session_id.dissect(buffer, index, packet, parent)

  -- Session Sub Id: 4 Byte Ascii String Nullable
  index, session_sub_id = cboe_dxeequities_binaryorderentry_boe3_v1_4.session_sub_id.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String Nullable
  index, password = cboe_dxeequities_binaryorderentry_boe3_v1_4.password.dissect(buffer, index, packet, parent)

  -- Replay Instruction: 1 Byte Ascii String Enum with 3 values
  index, replay_instruction = cboe_dxeequities_binaryorderentry_boe3_v1_4.replay_instruction.dissect(buffer, index, packet, parent)

  -- Number Of Units: 1 Byte Unsigned Fixed Width Integer
  index, number_of_units = cboe_dxeequities_binaryorderentry_boe3_v1_4.number_of_units.dissect(buffer, index, packet, parent)

  -- Repeating: Unit Sequence
  for unit_sequence_index = 1, number_of_units do
    index, unit_sequence = cboe_dxeequities_binaryorderentry_boe3_v1_4.unit_sequence.dissect(buffer, index, packet, parent, unit_sequence_index)
  end

  return index
end

-- Dissect: Login Request Message
cboe_dxeequities_binaryorderentry_boe3_v1_4.login_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.login_request_message, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.login_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.login_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.login_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Firm Message: Branch

cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message = {}

-- Dispatch: Firm Message
cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message.dispatch = {
  [1] = cboe_dxeequities_binaryorderentry_boe3_v1_4.login_request_message.dissect,
  [2] = cboe_dxeequities_binaryorderentry_boe3_v1_4.logout_request.dissect,
  [3] = cboe_dxeequities_binaryorderentry_boe3_v1_4.client_heartbeat.dissect,
  [7001] = cboe_dxeequities_binaryorderentry_boe3_v1_4.new_order_eu_equities_v_1.dissect,
  [7003] = cboe_dxeequities_binaryorderentry_boe3_v1_4.cancel_order_eu_equities_v_1.dissect,
  [7002] = cboe_dxeequities_binaryorderentry_boe3_v1_4.modify_order_eu_equities_v_1.dissect,
  [7004] = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_orders_eu_equities_v_1.dissect,
  [7005] = cboe_dxeequities_binaryorderentry_boe3_v1_4.purge_reset_eu_equities_v_1.dissect,
}

-- Dissect: Firm Message
cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message.dissect = function(buffer, offset, packet, parent, firm_message_type)
  local dissect = cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message.dispatch[firm_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Firm Message Header: Message header of a packet sent by the firm

cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message_header = {}

-- Size: Firm Message Header
cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message_header.size =
  cboe_dxeequities_binaryorderentry_boe3_v1_4.start_of_message.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.message_length.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message_type.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.matching_unit.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.reserved_field.size + 
  cboe_dxeequities_binaryorderentry_boe3_v1_4.sequence_number.size

-- Display: Firm Message Header
cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Firm Message Header
cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Start Of Message: 2 Byte Unsigned Fixed Width Integer
  index, start_of_message = cboe_dxeequities_binaryorderentry_boe3_v1_4.start_of_message.dissect(buffer, index, packet, parent)

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_dxeequities_binaryorderentry_boe3_v1_4.message_length.dissect(buffer, index, packet, parent)

  -- Firm Message Type: 2 Byte Unsigned Fixed Width Integer Enum with 8 values
  index, firm_message_type = cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message_type.dissect(buffer, index, packet, parent)

  -- Matching Unit: 1 Byte Unsigned Fixed Width Integer
  index, matching_unit = cboe_dxeequities_binaryorderentry_boe3_v1_4.matching_unit.dissect(buffer, index, packet, parent)

  -- Reserved Field: 1 Byte
  if show.padding then
    index, reserved_field = cboe_dxeequities_binaryorderentry_boe3_v1_4.reserved_field.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_dxeequities_binaryorderentry_boe3_v1_4.reserved_field.size
  end

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = cboe_dxeequities_binaryorderentry_boe3_v1_4.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Firm Message Header
cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.fields.firm_message_header, buffer(offset, 0))
    local index = cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Firm Packet: Binary Order Entry Tcp Packet sent by the firm

cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_packet = {}

-- Verify required size of Tcp packet
cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message_header.size
end

-- Dissect Firm Packet
cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Firm Message Header: Struct of 6 fields
  index, firm_message_header = cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Firm Message Type
  local firm_message_type = buffer(index - 8, 2):le_uint()

  -- Firm Message: Runtime Type with 8 branches
  index = cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message.dissect(buffer, index, packet, parent, firm_message_type)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.init()
end

-- Connection roles for Cboe DxeEquities BinaryOrderEntry Boe3 1.4: Firm is the initiator, Exchange is the acceptor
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
cboe_dxeequities_binaryorderentry_boe3_v1_4.role = function(packet, buffer)
  if omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.acceptor_port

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
    if buffer ~= nil and not cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_packet.fingerprint(buffer) and cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.prefs.swap_sides then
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
cboe_dxeequities_binaryorderentry_boe3_v1_4.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Cboe DxeEquities BinaryOrderEntry Boe3 1.4
function omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.name

  local role = cboe_dxeequities_binaryorderentry_boe3_v1_4.role(packet, buffer)

  if role == "initiator" then
    local length = buffer:len()
    local index = 0

    -- Dissect each message the segment carries
    while index < length do
      local remaining = length - index

      -- The message length lives in the header: wait for the header before reading it
      if remaining < cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_message_header.size then
        packet.desegment_offset = index
        packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
        return length
      end

      local size = buffer(index + 2, 2):le_uint() + 2
      -- Stop where the size cannot hold what it is read from: no message after it can be found
      if size < 12 then
        parent:add_proto_expert_info(omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.experts.message_length_too_small, "Firm Packet of "..size.." bytes ends inside its Firm Message Header")
        return length
      end

      -- A message split across segments: ask TCP for exactly the bytes still missing
      if remaining < size then
        packet.desegment_offset = index
        packet.desegment_len = size - remaining
        return length
      end

      local protocol = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4, buffer(index, size), omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.description, "("..size.." Bytes)")
      cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_packet.dissect(buffer(index, size):tvb(), packet, protocol)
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
    if remaining < cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_message_header.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index + 2, 2):le_uint() + 2
    -- Stop where the size cannot hold what it is read from: no message after it can be found
    if size < 12 then
      parent:add_proto_expert_info(omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.experts.message_length_too_small, "Exchange Packet of "..size.." bytes ends inside its Exchange Message Header")
      return length
    end

    -- A message split across segments: ask TCP for exactly the bytes still missing
    if remaining < size then
      packet.desegment_offset = index
      packet.desegment_len = size - remaining
      return length
    end

    local protocol = tree.add(parent, omi_cboe_dxeequities_binaryorderentry_boe3_v1_4, buffer(index, size), omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.description, "("..size.." Bytes)")
    cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_packet.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Firm Packet: would its message dispatch accept this frame?
cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_packet.fingerprint = function(buffer)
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

  -- New Order Eu Equities V 1
  if firm_message_type == 7001 then
    return true
  end

  -- Cancel Order Eu Equities V 1
  if firm_message_type == 7003 then
    return true
  end

  -- Modify Order Eu Equities V 1
  if firm_message_type == 7002 then
    return true
  end

  -- Purge Orders Eu Equities V 1
  if firm_message_type == 7004 then
    return true
  end

  -- Purge Reset Eu Equities V 1
  if firm_message_type == 7005 then
    return true
  end

  return false
end

-- Fingerprint of Exchange Packet: would its message dispatch accept this frame?
cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_packet.fingerprint = function(buffer)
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

  -- Order Acknowledgement Eu Equities V 1
  if exchange_message_type == 7501 then
    return true
  end

  -- Order Rejected Eu Equities V 1
  if exchange_message_type == 7502 then
    return true
  end

  -- Order Cancelled Eu Equities V 1
  if exchange_message_type == 7506 then
    return true
  end

  -- Cancel Rejected Eu Equities V 1
  if exchange_message_type == 7507 then
    return true
  end

  -- Order Modified Eu Equities V 1
  if exchange_message_type == 7503 then
    return true
  end

  -- Modify Rejected Eu Equities V 1
  if exchange_message_type == 7504 then
    return true
  end

  -- Order Execution Eu Equities V 1
  if exchange_message_type == 7505 then
    return true
  end

  -- Purge Acknowledgement Eu Equities V 1
  if exchange_message_type == 7509 then
    return true
  end

  -- Purge Rejected Eu Equities V 1
  if exchange_message_type == 7510 then
    return true
  end

  -- Order Restated Eu Equities V 1
  if exchange_message_type == 7511 then
    return true
  end

  -- Trade Cancel Correct Eu Equities V 1
  if exchange_message_type == 7508 then
    return true
  end

  -- Done For Day Eu Equities V 1
  if exchange_message_type == 7512 then
    return true
  end

  -- Purge Reset Acknowledgement Eu Equities V 1
  if exchange_message_type == 7513 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe DxeEquities BinaryOrderEntry Boe3 1.4 (Tcp)
local function omi_cboe_dxeequities_binaryorderentry_boe3_v1_4_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp firm packet message dispatch
  if not cboe_dxeequities_binaryorderentry_boe3_v1_4.firm_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_dxeequities_binaryorderentry_boe3_v1_4
  omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Cboe DxeEquities BinaryOrderEntry Boe3 1.4 (Tcp)
local function omi_cboe_dxeequities_binaryorderentry_boe3_v1_4_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp exchange packet message dispatch
  if not cboe_dxeequities_binaryorderentry_boe3_v1_4.exchange_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_dxeequities_binaryorderentry_boe3_v1_4
  omi_cboe_dxeequities_binaryorderentry_boe3_v1_4.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Cboe DxeEquities BinaryOrderEntry Boe3 1.4 (Tcp): apply the heuristic of the sender's connection role
local function omi_cboe_dxeequities_binaryorderentry_boe3_v1_4_tcp_heuristic(buffer, packet, parent)
  local role = cboe_dxeequities_binaryorderentry_boe3_v1_4.role(packet)
  local initiator = omi_cboe_dxeequities_binaryorderentry_boe3_v1_4_tcp_initiator_heuristic
  local acceptor = omi_cboe_dxeequities_binaryorderentry_boe3_v1_4_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  cboe_dxeequities_binaryorderentry_boe3_v1_4.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  cboe_dxeequities_binaryorderentry_boe3_v1_4.swap(packet)

  return false
end

-- Register Heuristics for Cboe DxeEquities BinaryOrderEntry Boe3 1.4
omi_cboe_dxeequities_binaryorderentry_boe3_v1_4:register_heuristic("tcp", omi_cboe_dxeequities_binaryorderentry_boe3_v1_4_tcp_heuristic)

-- Register Cboe DxeEquities BinaryOrderEntry Boe3 1.4 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_cboe_dxeequities_binaryorderentry_boe3_v1_4)
