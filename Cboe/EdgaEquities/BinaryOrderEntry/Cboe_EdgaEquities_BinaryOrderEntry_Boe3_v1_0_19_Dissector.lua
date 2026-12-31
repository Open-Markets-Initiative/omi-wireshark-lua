-----------------------------------------------------------------------
-- Cboe EdgaEquities BinaryOrderEntry Boe3 v1.0.19 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 1.0.19
--   Since: 1.0.13
--   Publication: Wednesday, December 9, 2026
--   Model: Cboe.EdgaEquities.BinaryOrderEntry.Boe3.v1.0.19
--   Specification: technical-specifications-cboe-titanium-u-s-equities-boev3-specification (2026-12-09).pdf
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

-- Cboe EdgaEquities BinaryOrderEntry Boe3 1.0.19 Protocol
local omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19 = Proto("Omi.Cboe.EdgaEquities.BinaryOrderEntry.Boe3.v1.0.19", "Cboe EdgaEquities BinaryOrderEntry Boe3 1.0.19")

-- Protocol table
local cboe_edgaequities_binaryorderentry_boe3_v1_0_19 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe EdgaEquities BinaryOrderEntry Boe3 1.0.19 Fields
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.access_fee = ProtoField.new("Access Fee", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.accessfee", ftypes.DOUBLE, nil, nil, nil, "Transaction fee or rebate, inclusive of earned tiers, for the trade")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.account = ProtoField.new("Account", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.account", ftypes.STRING, nil, nil, nil, "Reflected back on execution reports associated with this order")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.acknowledgement_style = ProtoField.new("Acknowledgement Style", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.acknowledgementstyle", ftypes.STRING, nil, nil, nil, "2nd character: Acknowledgment Style")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.attributed_quote = ProtoField.new("Attributed Quote", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.attributedquote", ftypes.STRING, nil, nil, nil, "Allows for an order to be attributed to a firm's MPID or optionally RTAL (for retail firms) in Cboe market data feeds")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.base_liquidity_indicator = ProtoField.new("Base Liquidity Indicator", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.baseliquidityindicator", ftypes.STRING, nil, nil, nil, "Indicates whether the trade added or removed liquidity")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.cancel_orig_on_reject = ProtoField.new("Cancel Orig On Reject", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.cancelorigonreject", ftypes.STRING, nil, nil, nil, "Indicates handling of original order on failure to modify")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.cancel_reason = ProtoField.new("Cancel Reason", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.cancelreason", ftypes.STRING, nil, nil, nil, "Single character code for the cancellation reason")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.cancel_reject_reason = ProtoField.new("Cancel Reject Reason", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.cancelrejectreason", ftypes.STRING, nil, nil, nil, "Single character code for the cancellation Rejection reason")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.cancelled_order_count = ProtoField.new("Cancelled Order Count", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.cancelledordercount", ftypes.UINT32, nil, nil, nil, "Number of orders cancelled")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.capacity = ProtoField.new("Capacity", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.capacity", ftypes.STRING, nil, nil, nil, "Order capacity")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.cl_ord_id = ProtoField.new("Cl Ord Id", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.clordid", ftypes.STRING, nil, nil, nil, "ID chosen by the client")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.clearing_account = ProtoField.new("Clearing Account", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.clearingaccount", ftypes.STRING, nil, nil, nil, "Supplemental identifier")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.clearing_firm = ProtoField.new("Clearing Firm", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.clearingfirm", ftypes.STRING, nil, nil, nil, "MPID that will clear the trade")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.client_sequence = ProtoField.new("Client Sequence", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.clientsequence", ftypes.UINT32, nil, nil, nil, "Last inbound (TPH to CFE) message sequence number processed by CFE on this port.")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.cmc_match_qty = ProtoField.new("Cmc Match Qty", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.cmcmatchqty", ftypes.UINT32, nil, nil, nil, "Matched size for CMC matching session")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.cmc_sessions = ProtoField.new("Cmc Sessions", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.cmcsessions", ftypes.STRING, nil, nil, nil, "Specifies the range of CMC sessions the order is eligible to participate in")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.contra_broker = ProtoField.new("Contra Broker", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.contrabroker", ftypes.STRING, nil, nil, nil, "All externally matched (routed) executions will identify the away exchange")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.corrected_price = ProtoField.new("Corrected Price", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.correctedprice", ftypes.DOUBLE, nil, nil, nil, "For trade corrections, this is the new trade price")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.cross_trade_flag = ProtoField.new("Cross Trade Flag", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.crosstradeflag", ftypes.STRING, nil, nil, nil, "Used to set eligibility for Periodic Auctions")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.discretion_amount = ProtoField.new("Discretion Amount", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.discretionamount", ftypes.DOUBLE, nil, nil, nil, "Two implied decimal places (e.g., 10 = $0.10)")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.display_indicator = ProtoField.new("Display Indicator", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.displayindicator", ftypes.STRING, nil, nil, nil, "Re-pricing and display options")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.display_price = ProtoField.new("Display Price", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.displayprice", ftypes.DOUBLE, nil, nil, nil, "Only present when order is fully or partially booked")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.display_range = ProtoField.new("Display Range", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.displayrange", ftypes.UINT32, nil, nil, nil, "Used for random replenishment of reserve orders")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.ex_destination = ProtoField.new("Ex Destination", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.exdestination", ftypes.STRING, nil, nil, nil, "Used to specify the designated away venue for RoutStrategy = DIRC and for RoutingInst = A (Post to Away)")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.exchange_message_type = ProtoField.new("Message Type", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.exchangemessagetype", ftypes.UINT16, nil, nil, nil, "type of message")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.exec_id = ProtoField.new("Exec Id", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.execid", ftypes.UINT64, nil, nil, nil, "Execution ID. Unique across all matching units on a given day")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.exec_inst = ProtoField.new("Exec Inst", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.execinst", ftypes.STRING, nil, nil, nil, "Execution instruction")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.exec_ref_id = ProtoField.new("Exec Ref Id", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.execrefid", ftypes.UINT64, nil, nil, nil, "Refers to the ExecID of the fill being cancelled or corrected")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.expire_time_utc = ProtoField.new("Expire Time", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.expiretime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Required for TimeInForce = 6 orders, specifies the date-time (in UTC) that the order expires")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.expire_time = ProtoField.new("Expire Time", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.expiretime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Required for TimeInForce = 6 orders, specifies the date-time (in UTC) that the order expires")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.ext_exec_inst = ProtoField.new("Ext Exec Inst", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.extexecinst", ftypes.STRING, nil, nil, nil, "Extended execution instruction")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.fee_code = ProtoField.new("Fee Code", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.feecode", ftypes.STRING, nil, nil, nil, "Indicates fee associated with an execution")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.firm_message_type = ProtoField.new("Message Type", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.firmmessagetype", ftypes.UINT16, nil, nil, nil, "type of message")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.in_flight = ProtoField.new("In Flight", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.inflight", ftypes.UINT16, nil, nil, nil, "Total number of messages received by the order handler which have not yet been acknowledged by the matching engine")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.instruction_details = ProtoField.new("Instruction Details", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.instructiondetails", ftypes.STRING, nil, nil, nil, "Characters after the 3rd, not specified")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.last_px = ProtoField.new("Last Px", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.lastpx", ftypes.DOUBLE, nil, nil, nil, "Price of this fill")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.last_shares = ProtoField.new("Last Shares", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.lastshares", ftypes.UINT32, nil, nil, nil, "Executed share quantity")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.leaves_qty = ProtoField.new("Leaves Qty", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.leavesqty", ftypes.UINT32, nil, nil, nil, "Quantity still open for further execution")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.locate_broker = ProtoField.new("Locate Broker", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.locatebroker", ftypes.STRING, nil, nil, nil, "Used for short sale orders to identify the broker that the short seller has identified as the source from which they will borrow the securities they are selling short")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.locate_reqd = ProtoField.new("Locate Reqd", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.locatereqd", ftypes.STRING, nil, nil, nil, "Optional, only processed for Sell Short and Sell Short Exempt orders")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.lockout_instruction = ProtoField.new("Lockout Instruction", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.lockoutinstruction", ftypes.STRING, nil, nil, nil, "3rd character: Lockout Instruction")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.lockout_reset = ProtoField.new("Lockout Reset", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.lockoutreset", ftypes.STRING, nil, nil, nil, "One lockout to reset; codes may be combined, in any order")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.login_response_status = ProtoField.new("Login Response Status", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.loginresponsestatus", ftypes.STRING, nil, nil, nil, "Accepted, or the reason for the rejection.")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.login_response_text = ProtoField.new("Login Response Text", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.loginresponsetext", ftypes.STRING, nil, nil, nil, "Human-readable text with additional information about the reason for rejection. ASCII NUL (0x00) filled on the right, if necessary.")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.logout_reason = ProtoField.new("Logout Reason", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.logoutreason", ftypes.STRING, nil, nil, nil, "reason for the logout")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.logout_reason_text = ProtoField.new("Logout Reason Text", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.logoutreasontext", ftypes.STRING, nil, nil, nil, "Human-readable text with additional information about the reason for logout")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.mass_cancel_id = ProtoField.new("Mass Cancel Id", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.masscancelid", ftypes.STRING, nil, nil, nil, "Copied from the MassCancelID passed on the original Purge Orders message")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.mass_cancel_inst = ProtoField.new("Mass Cancel Inst", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.masscancelinst", ftypes.STRING)
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.matching_unit = ProtoField.new("Matching Unit", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.matchingunit", ftypes.UINT8, nil, nil, nil, "The matching unit which created this message. Matching units in BOE correspond to matching units on Multicast PITCH")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.max_floor = ProtoField.new("Max Floor", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.maxfloor", ftypes.UINT32, nil, nil, nil, "Portion of OrderQty to display")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.message_length = ProtoField.new("Message Length", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.messagelength", ftypes.UINT16, nil, nil, nil, "Number of bytes for the message, including this field but not including the two bytes of the StartOfMessage field")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.min_qty = ProtoField.new("Min Qty", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.minqty", ftypes.UINT32, nil, nil, nil, "Minimum fill quantity for non-routable hidden or non-routable IOC orders which only interact with liquidity on the target Cboe Exchange")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.modify_reject_reason = ProtoField.new("Modify Reject Reason", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.modifyrejectreason", ftypes.STRING, nil, nil, nil, "Single character code for the Modify Rejection reason")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.mpid_filter = ProtoField.new("Mpid Filter", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.mpidfilter", ftypes.STRING, nil, nil, nil, "1st character: MPID Filter")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.mtp_modifier = ProtoField.new("Mtp Modifier", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.mtpmodifier", ftypes.STRING, nil, nil, nil, "1st character: MTP Modifier")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.number_of_units = ProtoField.new("Number Of Units", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.numberofunits", ftypes.UINT8, nil, nil, nil, "The number (possibly 0) of unit/sequence pairs to follow, one per unit from which the TPH has received messages over this port. The value must be 0 or 1 since all BOEv3 ports are associated to a single unit.")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.ord_type = ProtoField.new("Ord Type", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.ordtype", ftypes.STRING, nil, nil, nil, "Order type")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.order_id = ProtoField.new("Order Id", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.orderid", ftypes.UINT64, nil, nil, nil, "Order identifier supplied by Cboe")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.order_qty = ProtoField.new("Order Qty", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.orderqty", ftypes.UINT32, nil, nil, nil, "Order quantity")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.order_reject_reason = ProtoField.new("Order Reject Reason", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.orderrejectreason", ftypes.STRING, nil, nil, nil, "Single character code for an order rejection reason")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.order_restatement_reason = ProtoField.new("Order Restatement Reason", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.orderrestatementreason", ftypes.STRING, nil, nil, nil, "The reason for this Order Restated message")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.orig_cl_ord_id = ProtoField.new("Orig Cl Ord Id", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.origclordid", ftypes.STRING, nil, nil, nil, "Corresponds to OrigClOrdID (41) in Cboe FIX")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.orig_time_utc = ProtoField.new("Orig Time", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.origtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The date and time of the original trade, in GMT")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.orig_time = ProtoField.new("Orig Time", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.origtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The date and time of the original trade, in GMT")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.password = ProtoField.new("Password", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.password", ftypes.STRING, nil, nil, nil, "The password associated with the SessionId and SessionSubId.")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.peg_difference = ProtoField.new("Peg Difference", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.pegdifference", ftypes.DOUBLE, nil, nil, nil, "Optional signed value added to the result of peg calculation")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.prevent_match = ProtoField.new("Prevent Match", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.preventmatch", ftypes.STRING)
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.price = ProtoField.new("Price", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.price", ftypes.DOUBLE, nil, nil, nil, "Limit price")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.purge_reject_reason = ProtoField.new("Purge Reject Reason", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.purgerejectreason", ftypes.STRING, nil, nil, nil, "Single character code for a purge rejection reason")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.replay_instruction = ProtoField.new("Replay Instruction", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.replayinstruction", ftypes.STRING, nil, nil, nil, "Controls replay behavior for unknown units.")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.reserved_field = ProtoField.new("Reserved Field", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.reservedfield", ftypes.BYTES, nil, nil, nil, "Reserved header field")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.risk_group_id = ProtoField.new("Risk Group Id", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.riskgroupid", ftypes.UINT16, nil, nil, nil, "Used to group orders for use in Purge Orders messages where multiple orders can be cancelled by specifying a list of RiskGroupIDs")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.risk_group_id_cnt = ProtoField.new("Risk Group Id Cnt", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.riskgroupidcnt", ftypes.UINT8, nil, nil, nil, "Number of repeating RiskGroupID values included in this message")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.risk_reset = ProtoField.new("Risk Reset", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.riskreset", ftypes.STRING)
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.risk_reset_result = ProtoField.new("Risk Reset Result", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.riskresetresult", ftypes.STRING, nil, nil, nil, "Result of a Reset Risk message")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.risk_status_id = ProtoField.new("Risk Status Id", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.riskstatusid", ftypes.STRING, nil, nil, nil, "User defined identifier of a Reset Risk message")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.rout_strategy = ProtoField.new("Rout Strategy", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.routstrategy", ftypes.STRING, nil, nil, nil, "Routing strategy")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.route_delivery_method = ProtoField.new("Route Delivery Method", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.routedeliverymethod", ftypes.STRING)
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.routing_inst = ProtoField.new("Routing Inst", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.routinginst", ftypes.STRING)
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.routing_modifier = ProtoField.new("Routing Modifier", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.routingmodifier", ftypes.STRING, nil, nil, nil, "2nd character, for use with RoutStrategy = DIRC, TRIM, SLIM, SLIM+ only")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.routing_reserved = ProtoField.new("Routing Reserved", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.routingreserved", ftypes.STRING, nil, nil, nil, "3rd and 4th characters, not specified")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.routing_type = ProtoField.new("Routing Type", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.routingtype", ftypes.STRING, nil, nil, nil, "1st character")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.secondary_order_id = ProtoField.new("Secondary Order Id", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.secondaryorderid", ftypes.UINT64, nil, nil, nil, "Denotes an alternative OrderID which is present on Cboe market data feeds")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.sequence_number = ProtoField.new("Sequence Number", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.sequencenumber", ftypes.UINT32, nil, nil, nil, "Last Received Sequence number for the unit.")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.session_id = ProtoField.new("Session Id", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.sessionid", ftypes.STRING, nil, nil, nil, "Session Id as supplied by CFE")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.session_sub_id = ProtoField.new("Session Sub Id", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.sessionsubid", ftypes.STRING, nil, nil, nil, "Session Sub Id as supplied by CFE")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.short_account = ProtoField.new("Short Account", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.shortaccount", ftypes.STRING, nil, nil, nil, "See Account")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.short_routing_inst = ProtoField.new("Short Routing Inst", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.shortroutinginst", ftypes.STRING, nil, nil, nil, "See RoutingInst, first character only")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.side = ProtoField.new("Side", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.side", ftypes.STRING, nil, nil, nil, "Side of the order")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.start_of_message = ProtoField.new("Start Of Message", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.startofmessage", ftypes.UINT16, nil, nil, nil, "B0 E3 (58288)")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.step_up_amount = ProtoField.new("Step Up Amount", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.stepupamount", ftypes.DOUBLE, nil, nil, nil, "StepUpAmount is implicitly added to bid prices and subtracted from offer prices for Enhanced RPI (Retail Price Improvement) orders")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.stop_px = ProtoField.new("Stop Px", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.stoppx", ftypes.DOUBLE, nil, nil, nil, "Stop price")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.sub_liquidity_indicator = ProtoField.new("Sub Liquidity Indicator", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.subliquidityindicator", ftypes.STRING, nil, nil, nil, "Additional information about an execution")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.symbol = ProtoField.new("Symbol", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.symbol", ftypes.STRING, nil, nil, nil, "Entire Cboe format")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.target_matching_unit = ProtoField.new("Target Matching Unit", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.targetmatchingunit", ftypes.UINT8, nil, nil, nil, "Matching unit number the Purge Orders message will be sent toward")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.text = ProtoField.new("Text", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.text", ftypes.STRING, nil, nil, nil, "Human readable text with more information about the reject reason")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.time_in_force = ProtoField.new("Time In Force", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.timeinforce", ftypes.STRING)
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.trading_group_id = ProtoField.new("Trading Group Id", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.tradinggroupid", ftypes.STRING, nil, nil, nil, "3rd character: Trading Group ID (optional), Member specified alphanumeric value")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.transaction_time_utc = ProtoField.new("Transaction Time", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.transactiontime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.transaction_time = ProtoField.new("Transaction Time", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.transactiontime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.unique_id_level = ProtoField.new("Unique Id Level", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.uniqueidlevel", ftypes.STRING, nil, nil, nil, "2nd character: Unique ID Level")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.unit_number = ProtoField.new("Unit Number", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.unitnumber", ftypes.UINT8, nil, nil, nil, "A unit number.")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.unit_sequence = ProtoField.new("Unit Sequence", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.unitsequence", ftypes.STRING)
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.working_price = ProtoField.new("Working Price", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.workingprice", ftypes.DOUBLE, nil, nil, nil, "If price had to be adjusted to a less aggressive value for some reason, then the adjusted price will be reported here, otherwise equals Price")

-- Cboe EdgaEquities BinaryOrderEntry Boe3 1.0.19 Framing
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.exchange_message_header = ProtoField.new("Message Header", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.exchangemessageheader", ftypes.STRING, nil, nil, nil, "Message header of a packet sent by the exchange")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.exchange_packet = ProtoField.new("Packet", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.exchangepacket", ftypes.STRING, nil, nil, nil, "Binary Order Entry Tcp Packet sent by the exchange")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.firm_message_header = ProtoField.new("Message Header", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.firmmessageheader", ftypes.STRING, nil, nil, nil, "Message header of a packet sent by the firm")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.firm_packet = ProtoField.new("Packet", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.firmpacket", ftypes.STRING, nil, nil, nil, "Binary Order Entry Tcp Packet sent by the firm")

-- Cboe EdgaEquities BinaryOrderEntry 1.0.19 Application Messages
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.cancel_order_us_equities_v_1 = ProtoField.new("Cancel Order Us Equities V 1", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.cancelorderusequitiesv1", ftypes.STRING, nil, nil, nil, "Request to cancel a single order")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.cancel_rejected_us_equities_v_1 = ProtoField.new("Cancel Rejected Us Equities V 1", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.cancelrejectedusequitiesv1", ftypes.STRING, nil, nil, nil, "A Cancel Rejected message is sent in response to a Cancel Order message to indicate that the cancellation cannot occur")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.modify_order_us_equities_v_1 = ProtoField.new("Modify Order Us Equities V 1", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.modifyorderusequitiesv1", ftypes.STRING, nil, nil, nil, "Request to modify an order")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.modify_rejected_us_equities_v_1 = ProtoField.new("Modify Rejected Us Equities V 1", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.modifyrejectedusequitiesv1", ftypes.STRING, nil, nil, nil, "User Modify Rejected messages are sent in response to a Modify Order message for an order which cannot be modified")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.new_order_short_us_equities_v_1 = ProtoField.new("New Order Short Us Equities V 1", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.newordershortusequitiesv1", ftypes.STRING, nil, nil, nil, "Submission of a new order to Cboe")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.new_order_us_equities_v_1 = ProtoField.new("New Order Us Equities V 1", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.neworderusequitiesv1", ftypes.STRING, nil, nil, nil, "Submission of a new order to Cboe")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.order_acknowledgement_us_equities_v_1 = ProtoField.new("Order Acknowledgement Us Equities V 1", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.orderacknowledgementusequitiesv1", ftypes.STRING, nil, nil, nil, "Order Acknowledgment messages are sent in response to New Order messages")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.order_cancelled_us_equities_v_1 = ProtoField.new("Order Cancelled Us Equities V 1", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.ordercancelledusequitiesv1", ftypes.STRING, nil, nil, nil, "This message indicates an order has been cancelled")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.order_execution_us_equities_v_1 = ProtoField.new("Order Execution Us Equities V 1", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.orderexecutionusequitiesv1", ftypes.STRING, nil, nil, nil, "An Order Execution message is sent for each fill on an order")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.order_modified_us_equities_v_1 = ProtoField.new("Order Modified Us Equities V 1", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.ordermodifiedusequitiesv1", ftypes.STRING, nil, nil, nil, "Order Modified messages are sent in response to a Modify Request message to indicate that the order has been successfully modified")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.order_rejected_us_equities_v_1 = ProtoField.new("Order Rejected Us Equities V 1", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.orderrejectedusequitiesv1", ftypes.STRING, nil, nil, nil, "Order Rejected messages are sent in response to a New Order message which must be rejected")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.order_restated_us_equities_v_1 = ProtoField.new("Order Restated Us Equities V 1", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.orderrestatedusequitiesv1", ftypes.STRING, nil, nil, nil, "Order Restated messages are sent to inform the Member that an order has been asynchronously modified for some reason without an explicit Modify Order message request having been sent")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.purge_acknowledgement_us_equities_v_1 = ProtoField.new("Purge Acknowledgement Us Equities V 1", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.purgeacknowledgementusequitiesv1", ftypes.STRING, nil, nil, nil, "A Purge Acknowledgment message is an unsequenced message sent when a Purge Orders message requesting an order purge has completed canceling all individual orders")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.purge_orders_us_equities_v_1 = ProtoField.new("Purge Orders Us Equities V 1", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.purgeordersusequitiesv1", ftypes.STRING, nil, nil, nil, "Request to cancel a group of orders across all of the firm's sessions")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.purge_rejected_us_equities_v_1 = ProtoField.new("Purge Rejected Us Equities V 1", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.purgerejectedusequitiesv1", ftypes.STRING, nil, nil, nil, "A Purge Rejected message is sent in response to a Purge Orders message to indicate that the mass cancellation cannot occur")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.reset_risk_acknowledgement_us_equities_v_1 = ProtoField.new("Reset Risk Acknowledgement Us Equities V 1", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.resetriskacknowledgementusequitiesv1", ftypes.STRING, nil, nil, nil, "Response to a Reset Risk message request")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.reset_risk_us_equities_v_1 = ProtoField.new("Reset Risk Us Equities V 1", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.resetriskusequitiesv1", ftypes.STRING, nil, nil, nil, "Reset or release Firm, Symbol, or Risk Group ID level lockout conditions resulting from risk profile trips or self-imposed lockouts issued via Purge Orders messages")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.trade_cancel_correct_us_equities_v_1 = ProtoField.new("Trade Cancel Correct Us Equities V 1", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.tradecancelcorrectusequitiesv1", ftypes.STRING, nil, nil, nil, "Used to relay a trade which has been cancelled (busted) or corrected (price change only)")

-- Cboe EdgaEquities BinaryOrderEntry 1.0.19 Session Messages
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.clientheartbeat", ftypes.BYTES, nil, nil, nil, "Boe3 client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.login_request_message = ProtoField.new("Login Request Message", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.loginrequestmessage", ftypes.STRING, nil, nil, nil, "A Login Request message must be sent as the first message upon connection")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.login_response_message = ProtoField.new("Login Response Message", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.loginresponsemessage", ftypes.STRING, nil, nil, nil, "A Login Response message is sent in response to a Login Request message")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.logout_request = ProtoField.new("Logout Request", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.logoutrequest", ftypes.BYTES, nil, nil, nil, "Boe3 client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.logout_response_message = ProtoField.new("Logout Response Message", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.logoutresponsemessage", ftypes.STRING, nil, nil, nil, "A Logout Response is usually sent in response to a Logout Request")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.replay_complete = ProtoField.new("Replay Complete", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.replaycomplete", ftypes.BYTES, nil, nil, nil, "Boe3 server signals that the replay of missed messages is complete; carries no payload")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.serverheartbeat", ftypes.BYTES, nil, nil, nil, "Boe3 server sends a heartbeat to indicate the connection is alive; carries no payload")

-- Cboe EdgaEquities BinaryOrderEntry Boe3 1.0.19 Generated Fields
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.lockout_reset_index = ProtoField.new("Lockout Reset Index", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.lockoutresetindex", ftypes.UINT16)
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.risk_group_id_index = ProtoField.new("Risk Group Id Index", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.riskgroupidindex", ftypes.UINT16)
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.unit_sequence_index = ProtoField.new("Unit Sequence Index", "cboe.edgaequities.binaryorderentry.boe3.v1.0.19.unitsequenceindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.experts.message_length_too_small = ProtoExpert.new("cboe.edgaequities.binaryorderentry.boe3.v1.0.19.messagelengthtoosmall", "Message Length too small to reach the end of its Firm Message Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Cboe EdgaEquities BinaryOrderEntry Boe3 1.0.19 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.timestamp_format = 3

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

-- Cboe EdgaEquities BinaryOrderEntry Boe3 1.0.19 Element Dissection Options
show.application_messages = true
show.headers = true
show.structs = true
show.session_messages = true
show.padding = false
show.indexes = true

-- Register Cboe EdgaEquities BinaryOrderEntry Boe3 1.0.19 Show Options
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.show_application_messages then
    show.application_messages = omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.show_headers then
    show.headers = omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.show_headers
  end
  if show.padding ~= omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.show_padding then
    show.padding = omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.show_padding
  end
  if show.session_messages ~= omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.show_session_messages then
    show.session_messages = omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.show_session_messages
  end
  if show.structs ~= omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.show_structs then
    show.structs = omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.show_indexes then
    show.indexes = omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.show_indexes
  end
  if cboe_edgaequities_binaryorderentry_boe3_v1_0_19.timestamp_format ~= omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.timestamp_format then
    cboe_edgaequities_binaryorderentry_boe3_v1_0_19.timestamp_format = omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.timestamp_format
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
-- Cboe EdgaEquities BinaryOrderEntry Boe3 1.0.19 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Access Fee: Transaction fee or rebate, inclusive of earned tiers, for the trade

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.access_fee = {}

-- Size: Access Fee
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.access_fee.size = 8

-- Parse: Access Fee
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.access_fee.parse = TvbRange.le_int64

-- Display: Access Fee
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.access_fee.display = function(value)
  return "Access Fee: "..value
end

-- Translate: Access Fee
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.access_fee.translate = function(raw)
  return raw:tonumber()/100000
end

-- Dissect: Access Fee
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.access_fee.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.access_fee.size
  local range = buffer(offset, length)
  local raw = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.access_fee.parse(range)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.access_fee.translate(raw)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.access_fee.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.access_fee, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Account: Reflected back on execution reports associated with this order

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.account = {}

-- Size: Account
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.account.size = 16

-- Display: Account
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Account: No Value"
  end

  return "Account: "..value
end

-- Dissect: Account
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.account.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.account.size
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

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.account.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Account: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.account, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Acknowledgement Style: 2nd character: Acknowledgment Style

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.acknowledgement_style = {}

-- Size: Acknowledgement Style
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.acknowledgement_style.size = 1

-- Display: Acknowledgement Style
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.acknowledgement_style.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Acknowledgement Style: No Value"
  end

  if value == "M" then
    return "Acknowledgement Style: Order Cancelled Messages (M)"
  end
  if value == "S" then
    return "Acknowledgement Style: Single Purge Acknowledgment (S)"
  end
  if value == "B" then
    return "Acknowledgement Style: Order Cancelled And Purge Acknowledgment (B)"
  end

  return "Acknowledgement Style: Unknown("..value..")"
end

-- Dissect: Acknowledgement Style
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.acknowledgement_style.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.acknowledgement_style.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.acknowledgement_style.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Acknowledgement Style: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.acknowledgement_style, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Attributed Quote: Allows for an order to be attributed to a firm's MPID or optionally RTAL (for
-- retail firms) in Cboe market data feeds

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.attributed_quote = {}

-- Size: Attributed Quote
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.attributed_quote.size = 1

-- Display: Attributed Quote
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.attributed_quote.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Attributed Quote: No Value"
  end

  if value == "N" then
    return "Attributed Quote: Do Not Attribute Firm Mpid To This Order (N)"
  end
  if value == "Y" then
    return "Attributed Quote: Attribute Firm Mpid To This Order (Y)"
  end
  if value == "R" then
    return "Attributed Quote: Attribute Rtal To This Order (R)"
  end

  return "Attributed Quote: Unknown("..value..")"
end

-- Dissect: Attributed Quote
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.attributed_quote.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.attributed_quote.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.attributed_quote.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Attributed Quote: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.attributed_quote, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Base Liquidity Indicator: Indicates whether the trade added or removed liquidity

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.base_liquidity_indicator = {}

-- Size: Base Liquidity Indicator
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.base_liquidity_indicator.size = 1

-- Display: Base Liquidity Indicator
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.base_liquidity_indicator.display = function(value)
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
  if value == "W" then
    return "Base Liquidity Indicator: Waiting For Execution At Pre Market Time (W)"
  end

  return "Base Liquidity Indicator: Unknown("..value..")"
end

-- Dissect: Base Liquidity Indicator
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.base_liquidity_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.base_liquidity_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.base_liquidity_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Base Liquidity Indicator: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.base_liquidity_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Orig On Reject: Indicates handling of original order on failure to modify

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_orig_on_reject = {}

-- Size: Cancel Orig On Reject
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_orig_on_reject.size = 1

-- Display: Cancel Orig On Reject
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_orig_on_reject.display = function(value)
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
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_orig_on_reject.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_orig_on_reject.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_orig_on_reject.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cancel Orig On Reject: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.cancel_orig_on_reject, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Reason: Single character code for the cancellation reason

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_reason = {}

-- Size: Cancel Reason
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_reason.size = 1

-- Display: Cancel Reason
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cancel Reason: No Value"
  end

  if value == "A" then
    return "Cancel Reason: Admin (A)"
  end
  if value == "C" then
    return "Cancel Reason: Capacity Undefined (C)"
  end
  if value == "D" then
    return "Cancel Reason: Duplicate Identifier Eg Cl Ord Id (D)"
  end
  if value == "E" then
    return "Cancel Reason: Size Reduction Due To Swp Restatement (E)"
  end
  if value == "F" then
    return "Cancel Reason: Failed To Quote (F)"
  end
  if value == "H" then
    return "Cancel Reason: Halted (H)"
  end
  if value == "I" then
    return "Cancel Reason: Incorrect Data Center (I)"
  end
  if value == "J" then
    return "Cancel Reason: Too Late To Cancel (J)"
  end
  if value == "K" then
    return "Cancel Reason: Order Rate Threshold Exceeded (K)"
  end
  if value == "L" then
    return "Cancel Reason: Order Would Lock Or Cross Nbbo (L)"
  end
  if value == "M" then
    return "Cancel Reason: Order Size Exceeded (M)"
  end
  if value == "N" then
    return "Cancel Reason: Ran Out Of Liquidity To Execute Against (N)"
  end
  if value == "O" then
    return "Cancel Reason: Cl Ord Id Doesnt Match A Known Order (O)"
  end
  if value == "P" then
    return "Cancel Reason: Cant Modify An Order That Is Pending Fill (P)"
  end
  if value == "Q" then
    return "Cancel Reason: Waiting For First Trade (Q)"
  end
  if value == "R" then
    return "Cancel Reason: Routing Unavailable (R)"
  end
  if value == "S" then
    return "Cancel Reason: Short Sale Price Violation (S)"
  end
  if value == "T" then
    return "Cancel Reason: Fill Would Trade Through The Nbbo (T)"
  end
  if value == "U" then
    return "Cancel Reason: User Requested (U)"
  end
  if value == "V" then
    return "Cancel Reason: Would Wash (V)"
  end
  if value == "W" then
    return "Cancel Reason: Add Liquidity Only Order Would Remove (W)"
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
    return "Cancel Reason: Risk Management Mpid Or Risk Group Id Level (f)"
  end
  if value == "m" then
    return "Cancel Reason: Market Access Risk Limit Exceeded (m)"
  end
  if value == "o" then
    return "Cancel Reason: Max Open Orders Count Exceeded (o)"
  end
  if value == "r" then
    return "Cancel Reason: Reserve Reload (r)"
  end
  if value == "s" then
    return "Cancel Reason: Risk Management Symbol Level (s)"
  end
  if value == "u" then
    return "Cancel Reason: Limit Up Limit Down Luld (u)"
  end
  if value == "w" then
    return "Cancel Reason: Would Remove On Unslide (w)"
  end
  if value == "x" then
    return "Cancel Reason: Crossed Market (x)"
  end
  if value == "y" then
    return "Cancel Reason: Order Received By Cboe During Replay (y)"
  end
  if value == "z" then
    return "Cancel Reason: Session End (z)"
  end

  return "Cancel Reason: Unknown("..value..")"
end

-- Dissect: Cancel Reason
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cancel Reason: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.cancel_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Reject Reason: Single character code for the cancellation Rejection reason

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_reject_reason = {}

-- Size: Cancel Reject Reason
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_reject_reason.size = 1

-- Display: Cancel Reject Reason
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cancel Reject Reason: No Value"
  end

  if value == "A" then
    return "Cancel Reject Reason: Admin (A)"
  end
  if value == "C" then
    return "Cancel Reject Reason: Capacity Undefined (C)"
  end
  if value == "D" then
    return "Cancel Reject Reason: Duplicate Identifier Eg Cl Ord Id (D)"
  end
  if value == "E" then
    return "Cancel Reject Reason: Size Reduction Due To Swp Restatement (E)"
  end
  if value == "F" then
    return "Cancel Reject Reason: Failed To Quote (F)"
  end
  if value == "H" then
    return "Cancel Reject Reason: Halted (H)"
  end
  if value == "I" then
    return "Cancel Reject Reason: Incorrect Data Center (I)"
  end
  if value == "J" then
    return "Cancel Reject Reason: Too Late To Cancel (J)"
  end
  if value == "K" then
    return "Cancel Reject Reason: Order Rate Threshold Exceeded (K)"
  end
  if value == "L" then
    return "Cancel Reject Reason: Order Would Lock Or Cross Nbbo (L)"
  end
  if value == "M" then
    return "Cancel Reject Reason: Order Size Exceeded (M)"
  end
  if value == "N" then
    return "Cancel Reject Reason: Ran Out Of Liquidity To Execute Against (N)"
  end
  if value == "O" then
    return "Cancel Reject Reason: Cl Ord Id Doesnt Match A Known Order (O)"
  end
  if value == "P" then
    return "Cancel Reject Reason: Cant Modify An Order That Is Pending Fill (P)"
  end
  if value == "Q" then
    return "Cancel Reject Reason: Waiting For First Trade (Q)"
  end
  if value == "R" then
    return "Cancel Reject Reason: Routing Unavailable (R)"
  end
  if value == "S" then
    return "Cancel Reject Reason: Short Sale Price Violation (S)"
  end
  if value == "T" then
    return "Cancel Reject Reason: Fill Would Trade Through The Nbbo (T)"
  end
  if value == "U" then
    return "Cancel Reject Reason: User Requested (U)"
  end
  if value == "V" then
    return "Cancel Reject Reason: Would Wash (V)"
  end
  if value == "W" then
    return "Cancel Reject Reason: Add Liquidity Only Order Would Remove (W)"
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
    return "Cancel Reject Reason: Risk Management Mpid Or Risk Group Id Level (f)"
  end
  if value == "m" then
    return "Cancel Reject Reason: Market Access Risk Limit Exceeded (m)"
  end
  if value == "o" then
    return "Cancel Reject Reason: Max Open Orders Count Exceeded (o)"
  end
  if value == "r" then
    return "Cancel Reject Reason: Reserve Reload (r)"
  end
  if value == "s" then
    return "Cancel Reject Reason: Risk Management Symbol Level (s)"
  end
  if value == "u" then
    return "Cancel Reject Reason: Limit Up Limit Down Luld (u)"
  end
  if value == "w" then
    return "Cancel Reject Reason: Would Remove On Unslide (w)"
  end
  if value == "x" then
    return "Cancel Reject Reason: Crossed Market (x)"
  end
  if value == "y" then
    return "Cancel Reject Reason: Order Received By Cboe During Replay (y)"
  end
  if value == "z" then
    return "Cancel Reject Reason: Session End (z)"
  end

  return "Cancel Reject Reason: Unknown("..value..")"
end

-- Dissect: Cancel Reject Reason
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cancel Reject Reason: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.cancel_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancelled Order Count: Number of orders cancelled

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancelled_order_count = {}

-- Size: Cancelled Order Count
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancelled_order_count.size = 4

-- Parse: Cancelled Order Count
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancelled_order_count.parse = TvbRange.le_uint

-- Display: Cancelled Order Count
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancelled_order_count.display = function(value)
  return "Cancelled Order Count: "..value
end

-- Dissect: Cancelled Order Count
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancelled_order_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancelled_order_count.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancelled_order_count.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancelled_order_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.cancelled_order_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Capacity: Order capacity

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.capacity = {}

-- Size: Capacity
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.capacity.size = 1

-- Display: Capacity
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.capacity.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Capacity: Not Set"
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
  if value == 0 then
    return "Capacity: Not Set"
  end

  return "Capacity: Unknown("..value..")"
end

-- Dissect: Capacity
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.capacity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.capacity.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.capacity.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Capacity: Not Set"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.capacity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cl Ord Id: ID chosen by the client

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id = {}

-- Size: Cl Ord Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.size = 20

-- Display: Cl Ord Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cl Ord Id: No Value"
  end

  return "Cl Ord Id: "..value
end

-- Dissect: Cl Ord Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.size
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

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cl Ord Id: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.cl_ord_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Account: Supplemental identifier

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_account = {}

-- Size: Clearing Account
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_account.size = 4

-- Display: Clearing Account
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Clearing Account: No Value"
  end

  return "Clearing Account: "..value
end

-- Dissect: Clearing Account
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_account.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_account.size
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

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_account.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Clearing Account: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.clearing_account, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Firm: MPID that will clear the trade

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm = {}

-- Size: Clearing Firm
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.size = 4

-- Display: Clearing Firm
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Clearing Firm: No Value"
  end

  return "Clearing Firm: "..value
end

-- Dissect: Clearing Firm
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.size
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

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Clearing Firm: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.clearing_firm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Sequence: Last inbound (TPH to CFE) message sequence number processed by CFE on this port.

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.client_sequence = {}

-- Size: Client Sequence
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.client_sequence.size = 4

-- Parse: Client Sequence
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.client_sequence.parse = TvbRange.le_uint

-- Display: Client Sequence
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.client_sequence.display = function(value)
  return "Client Sequence: "..value
end

-- Dissect: Client Sequence
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.client_sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.client_sequence.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.client_sequence.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.client_sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.client_sequence, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cmc Match Qty: Matched size for CMC matching session

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cmc_match_qty = {}

-- Size: Cmc Match Qty
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cmc_match_qty.size = 4

-- Parse: Cmc Match Qty
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cmc_match_qty.parse = TvbRange.le_uint

-- Display: Cmc Match Qty
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cmc_match_qty.display = function(value)
  return "Cmc Match Qty: "..value
end

-- Dissect: Cmc Match Qty
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cmc_match_qty.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cmc_match_qty.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cmc_match_qty.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cmc_match_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.cmc_match_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cmc Sessions: Specifies the range of CMC sessions the order is eligible to participate in

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cmc_sessions = {}

-- Size: Cmc Sessions
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cmc_sessions.size = 2

-- Display: Cmc Sessions
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cmc_sessions.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cmc Sessions: No Value"
  end

  return "Cmc Sessions: "..value
end

-- Dissect: Cmc Sessions
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cmc_sessions.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cmc_sessions.size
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

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cmc_sessions.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cmc Sessions: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.cmc_sessions, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contra Broker: All externally matched (routed) executions will identify the away exchange

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.contra_broker = {}

-- Size: Contra Broker
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.contra_broker.size = 4

-- Display: Contra Broker
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.contra_broker.labels = {
  ["AMEX"] = "Contra Broker: Routed To Nyse American (AMEX)",
  ["ARCA"] = "Contra Broker: Routed To Nyse Arca (ARCA)",
  ["BEX"] = "Contra Broker: Routed To Nasdaq Texas (BEX)",
  ["CHX"] = "Contra Broker: Routed To Nyse Texas (CHX)",
  ["ICRS"] = "Contra Broker: Routed To Intelligent Cross Pending Approval (ICRS)",
  ["IEX"] = "Contra Broker: Routed To Investors Exchange (IEX)",
  ["INET"] = "Contra Broker: Routed To Nasdaq (INET)",
  ["LTSE"] = "Contra Broker: Routed To Long Term Stock Exchange (LTSE)",
  ["MEMX"] = "Contra Broker: Routed To Members Exchange (MEMX)",
  ["NYSE"] = "Contra Broker: Routed To Nyse (NYSE)",
  ["PERL"] = "Contra Broker: Routed To Miax Pearl Exchange (PERL)",
  ["PSX"] = "Contra Broker: Routed To Nasdaq Psx (PSX)",
  ["NSX"] = "Contra Broker: Routed To Nyse National (NSX)",
  ["DRT"] = "Contra Broker: Routed To Drt Pool (DRT)",
  ["TFXE"] = "Contra Broker: Routed To 24 X (TFXE)",
  ["TXSE"] = "Contra Broker: Routed To Texas Stock Exchange (TXSE)",
  ["BATS"] = "Contra Broker: Routed To Cboe Bzx Exchange (BATS)",
  ["BYXX"] = "Contra Broker: Routed To Cboe Byx Exchange (BYXX)",
  ["EDGA"] = "Contra Broker: Routed To Cboe Edga Exchange (EDGA)",
  ["EDGX"] = "Contra Broker: Routed To Cboe Edgx Exchange (EDGX)",
}

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.contra_broker.display = function(value)
  return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.contra_broker.labels[value] or "Contra Broker: Unknown("..value..")"
end

-- Dissect: Contra Broker
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.contra_broker.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.contra_broker.size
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

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.contra_broker.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Contra Broker: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.contra_broker, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Corrected Price: For trade corrections, this is the new trade price

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.corrected_price = {}

-- Size: Corrected Price
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.corrected_price.size = 8

-- Parse: Corrected Price
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.corrected_price.parse = TvbRange.le_int64

-- Display: Corrected Price
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.corrected_price.display = function(value)
  return "Corrected Price: "..value
end

-- Translate: Corrected Price
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.corrected_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Corrected Price
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.corrected_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.corrected_price.size
  local range = buffer(offset, length)
  local raw = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.corrected_price.parse(range)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.corrected_price.translate(raw)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.corrected_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.corrected_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cross Trade Flag: Used to set eligibility for Periodic Auctions

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cross_trade_flag = {}

-- Size: Cross Trade Flag
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cross_trade_flag.size = 1

-- Display: Cross Trade Flag
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cross_trade_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cross Trade Flag: No Value"
  end

  if value == "0" then
    return "Cross Trade Flag: None To Override Port Setting As Necessary (0)"
  end
  if value == "1" then
    return "Cross Trade Flag: Periodic Auction Only (1)"
  end
  if value == "2" then
    return "Cross Trade Flag: Periodic Auction Eligible (2)"
  end

  return "Cross Trade Flag: Unknown("..value..")"
end

-- Dissect: Cross Trade Flag
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cross_trade_flag.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cross_trade_flag.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cross_trade_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cross Trade Flag: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.cross_trade_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Discretion Amount: Two implied decimal places (e.g., 10 = $0.10)

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.discretion_amount = {}

-- Size: Discretion Amount
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.discretion_amount.size = 2

-- Parse: Discretion Amount
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.discretion_amount.parse = TvbRange.le_int

-- Display: Discretion Amount
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.discretion_amount.display = function(value)
  return "Discretion Amount: "..value
end

-- Translate: Discretion Amount
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.discretion_amount.translate = function(raw)
  return raw/100
end

-- Dissect: Discretion Amount
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.discretion_amount.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.discretion_amount.size
  local range = buffer(offset, length)
  local raw = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.discretion_amount.parse(range)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.discretion_amount.translate(raw)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.discretion_amount.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.discretion_amount, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Display Indicator: Re-pricing and display options

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_indicator = {}

-- Size: Display Indicator
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_indicator.size = 1

-- Display: Display Indicator
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_indicator.display = function(value)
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
    return "Display Indicator: Cancel Back The Order If It Cannot Be Booked And Displayed Without Adjustment (R)"
  end
  if value == "r" then
    return "Display Indicator: Hidden Cancel Back The Order If It Cannot Be Booked Without Adjustment (r)"
  end
  if value == "S" then
    return "Display Indicator: Display Price Sliding (S)"
  end
  if value == "L" then
    return "Display Indicator: Display Price Sliding But Cancel Back If Order Crosses The Nbbo On Entry (L)"
  end
  if value == "M" then
    return "Display Indicator: Multiple Display Price Sliding (M)"
  end
  if value == "h" then
    return "Display Indicator: Hidden Multiple Price Slide (h)"
  end
  if value == "v" then
    return "Display Indicator: Visible (v)"
  end
  if value == "I" then
    return "Display Indicator: Invisible (I)"
  end
  if value == "N" then
    return "Display Indicator: No Rescrape At Limit (N)"
  end

  return "Display Indicator: Unknown("..value..")"
end

-- Dissect: Display Indicator
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Display Indicator: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.display_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Display Price: Only present when order is fully or partially booked

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_price = {}

-- Size: Display Price
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_price.size = 8

-- Parse: Display Price
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_price.parse = TvbRange.le_int64

-- Display: Display Price
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_price.display = function(value)
  return "Display Price: "..value
end

-- Translate: Display Price
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Display Price
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_price.size
  local range = buffer(offset, length)
  local raw = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_price.parse(range)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_price.translate(raw)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.display_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Display Range: Used for random replenishment of reserve orders

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_range = {}

-- Size: Display Range
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_range.size = 4

-- Parse: Display Range
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_range.parse = TvbRange.le_uint

-- Display: Display Range
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_range.display = function(value)
  return "Display Range: "..value
end

-- Dissect: Display Range
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_range.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_range.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_range.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_range.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.display_range, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ex Destination: Used to specify the designated away venue for RoutStrategy = DIRC and for
-- RoutingInst = A (Post to Away)

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ex_destination = {}

-- Size: Ex Destination
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ex_destination.size = 1

-- Display: Ex Destination
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ex_destination.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Ex Destination: No Value"
  end

  if value == "A" then
    return "Ex Destination: Nyse American (A)"
  end
  if value == "B" then
    return "Ex Destination: Nasdaq Texas (B)"
  end
  if value == "C" then
    return "Ex Destination: Nyse National (C)"
  end
  if value == "F" then
    return "Ex Destination: Texas Stock Exchange (F)"
  end
  if value == "G" then
    return "Ex Destination: 24X (G)"
  end
  if value == "H" then
    return "Ex Destination: Miax Pearl (H)"
  end
  if value == "I" then
    return "Ex Destination: Investors Exchange (I)"
  end
  if value == "J" then
    return "Ex Destination: Edga (J)"
  end
  if value == "K" then
    return "Ex Destination: Edgx (K)"
  end
  if value == "L" then
    return "Ex Destination: Long Term Stock Exchange (L)"
  end
  if value == "M" then
    return "Ex Destination: Nyse Texas (M)"
  end
  if value == "N" then
    return "Ex Destination: Nyse (N)"
  end
  if value == "P" then
    return "Ex Destination: Nyse Arca (P)"
  end
  if value == "Q" then
    return "Ex Destination: Nasdaq (Q)"
  end
  if value == "T" then
    return "Ex Destination: Intelligent Cross Pending Approval (T)"
  end
  if value == "U" then
    return "Ex Destination: Memx (U)"
  end
  if value == "X" then
    return "Ex Destination: Nasdaq Psx (X)"
  end
  if value == "Y" then
    return "Ex Destination: Byx (Y)"
  end
  if value == "Z" then
    return "Ex Destination: Bzx (Z)"
  end

  return "Ex Destination: Unknown("..value..")"
end

-- Dissect: Ex Destination
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ex_destination.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ex_destination.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ex_destination.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Ex Destination: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.ex_destination, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exchange Message Type: type of message

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_message_type = {}

-- Size: Exchange Message Type
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_message_type.size = 2

-- Parse: Exchange Message Type
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_message_type.parse = TvbRange.le_uint

-- Display: Exchange Message Type
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_message_type.display = function(value)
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
  if value == 0x1195 then
    return "Message Type: Order Acknowledgement Us Equities V 1 (0x1195)"
  end
  if value == 0x1196 then
    return "Message Type: Order Rejected Us Equities V 1 (0x1196)"
  end
  if value == 0x1197 then
    return "Message Type: Order Modified Us Equities V 1 (0x1197)"
  end
  if value == 0x1199 then
    return "Message Type: Order Restated Us Equities V 1 (0x1199)"
  end
  if value == 0x1198 then
    return "Message Type: Modify Rejected Us Equities V 1 (0x1198)"
  end
  if value == 0x119A then
    return "Message Type: Order Cancelled Us Equities V 1 (0x119A)"
  end
  if value == 0x119B then
    return "Message Type: Cancel Rejected Us Equities V 1 (0x119B)"
  end
  if value == 0x119C then
    return "Message Type: Order Execution Us Equities V 1 (0x119C)"
  end
  if value == 0x119D then
    return "Message Type: Trade Cancel Correct Us Equities V 1 (0x119D)"
  end
  if value == 0x11A0 then
    return "Message Type: Purge Rejected Us Equities V 1 (0x11A0)"
  end
  if value == 0x119E then
    return "Message Type: Reset Risk Acknowledgement Us Equities V 1 (0x119E)"
  end
  if value == 0x119F then
    return "Message Type: Purge Acknowledgement Us Equities V 1 (0x119F)"
  end

  return "Message Type: Unknown("..value..")"
end

-- Dissect: Exchange Message Type
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_message_type.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_message_type.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.exchange_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Id: Execution ID. Unique across all matching units on a given day

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_id = {}

-- Size: Exec Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_id.size = 8

-- Parse: Exec Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_id.parse = TvbRange.le_uint64

-- Display: Exec Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_id.display = function(value)
  return "Exec Id: "..value
end

-- Dissect: Exec Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_id.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_id.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.exec_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Inst: Execution instruction

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_inst = {}

-- Size: Exec Inst
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_inst.size = 1

-- Display: Exec Inst
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_inst.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Exec Inst: No Value"
  end

  if value == "f" then
    return "Exec Inst: Intermarket Sweep Directed Or Book Post Only (f)"
  end
  if value == "P" then
    return "Exec Inst: Market Peg Peg Buy Sell To Nbbo Offer Bid (P)"
  end
  if value == "Q" then
    return "Exec Inst: Market Maker Peg (Q)"
  end
  if value == "R" then
    return "Exec Inst: Primary Peg Peg Buy Sell To Nbb Bid Offer (R)"
  end
  if value == "U" then
    return "Exec Inst: Supplemental Peg Order (U)"
  end
  if value == "M" then
    return "Exec Inst: Midpoint Peg To Nbbo Midpoint (M)"
  end
  if value == "m" then
    return "Exec Inst: Midpoint Peg To Nbbo Midpoint But Do Not Match When Nbbo Is Locked (m)"
  end
  if value == "L" then
    return "Exec Inst: Alternate Midpoint Less Aggressive Of Midpoint And 1 Tick Inside Nbbo (L)"
  end
  if value == "d" then
    return "Exec Inst: Midpoint Discretionary Order (d)"
  end
  if value == "e" then
    return "Exec Inst: Midpoint Discretionary Order With Quote Depletion Protection (e)"
  end
  if value == "r" then
    return "Exec Inst: Late For Use With Auction Only Orders (r)"
  end
  if value == "o" then
    return "Exec Inst: Listing Market Opening For Rooc Rout Strategy Only (o)"
  end
  if value == "c" then
    return "Exec Inst: Listing Market Close For Rooc Rout Strategy Only (c)"
  end
  if value == "a" then
    return "Exec Inst: Both Listing Market Open And Close (a)"
  end

  return "Exec Inst: Unknown("..value..")"
end

-- Dissect: Exec Inst
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_inst.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_inst.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_inst.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Exec Inst: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.exec_inst, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Ref Id: Refers to the ExecID of the fill being cancelled or corrected

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_ref_id = {}

-- Size: Exec Ref Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_ref_id.size = 8

-- Parse: Exec Ref Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_ref_id.parse = TvbRange.le_uint64

-- Display: Exec Ref Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_ref_id.display = function(value)
  return "Exec Ref Id: "..value
end

-- Dissect: Exec Ref Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_ref_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_ref_id.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_ref_id.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_ref_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.exec_ref_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expire Time: Required for TimeInForce = 6 orders, specifies the date-time (in UTC) that the order
-- expires

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.expire_time = {}

-- Size: Expire Time
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.expire_time.size = 8

-- Parse: Expire Time
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.expire_time.parse = TvbRange.le_uint64

-- Dissect: Expire Time
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.expire_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.expire_time.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.expire_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.expire_time
  if cboe_edgaequities_binaryorderentry_boe3_v1_0_19.timestamp_format == 3 then field = omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.expire_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ext Exec Inst: Extended execution instruction

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ext_exec_inst = {}

-- Size: Ext Exec Inst
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ext_exec_inst.size = 1

-- Display: Ext Exec Inst
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ext_exec_inst.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Ext Exec Inst: No Value"
  end

  if value == "N" then
    return "Ext Exec Inst: None (N)"
  end
  if value == "R" then
    return "Ext Exec Inst: Retail Order Eligible For Retail Rebate (R)"
  end
  if value == "P" then
    return "Ext Exec Inst: Retail Order Price Improvement Only (P)"
  end
  if value == "T" then
    return "Ext Exec Inst: Retail Price Improving Order (T)"
  end
  if value == "X" then
    return "Ext Exec Inst: Retail Priority Order Eligible For Retail Priority And Retail Rebate Rate (X)"
  end

  return "Ext Exec Inst: Unknown("..value..")"
end

-- Dissect: Ext Exec Inst
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ext_exec_inst.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ext_exec_inst.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ext_exec_inst.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Ext Exec Inst: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.ext_exec_inst, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fee Code: Indicates fee associated with an execution

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fee_code = {}

-- Size: Fee Code
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fee_code.size = 2

-- Display: Fee Code
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fee_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Fee Code: No Value"
  end

  return "Fee Code: "..value
end

-- Dissect: Fee Code
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fee_code.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fee_code.size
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

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fee_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Fee Code: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.fee_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Firm Message Type: type of message

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_message_type = {}

-- Size: Firm Message Type
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_message_type.size = 2

-- Parse: Firm Message Type
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_message_type.parse = TvbRange.le_uint

-- Display: Firm Message Type
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_message_type.display = function(value)
  if value == 1 then
    return "Message Type: Login Request Message (1)"
  end
  if value == 2 then
    return "Message Type: Logout Request Message (2)"
  end
  if value == 3 then
    return "Message Type: Client Heartbeat Message (3)"
  end
  if value == 0x0FA1 then
    return "Message Type: New Order Us Equities V 1 (0x0FA1)"
  end
  if value == 0x0FA6 then
    return "Message Type: New Order Short Us Equities V 1 (0x0FA6)"
  end
  if value == 0x0FA3 then
    return "Message Type: Cancel Order Us Equities V 1 (0x0FA3)"
  end
  if value == 0x0FA2 then
    return "Message Type: Modify Order Us Equities V 1 (0x0FA2)"
  end
  if value == 0x0FA5 then
    return "Message Type: Purge Orders Us Equities V 1 (0x0FA5)"
  end
  if value == 0x0FA4 then
    return "Message Type: Reset Risk Us Equities V 1 (0x0FA4)"
  end

  return "Message Type: Unknown("..value..")"
end

-- Dissect: Firm Message Type
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_message_type.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_message_type.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.firm_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- In Flight: Total number of messages received by the order handler which have not yet been
-- acknowledged by the matching engine

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight = {}

-- Size: In Flight
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.size = 2

-- Parse: In Flight
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.parse = TvbRange.le_uint

-- Display: In Flight
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.display = function(value)
  return "In Flight: "..value
end

-- Dissect: In Flight
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.in_flight, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instruction Details: Characters after the 3rd, not specified

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.instruction_details = {}

-- Size: Instruction Details
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.instruction_details.size = 5

-- Display: Instruction Details
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.instruction_details.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Instruction Details: No Value"
  end

  return "Instruction Details: "..value
end

-- Dissect: Instruction Details
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.instruction_details.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.instruction_details.size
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

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.instruction_details.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Instruction Details: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.instruction_details, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Px: Price of this fill

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_px = {}

-- Size: Last Px
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_px.size = 8

-- Parse: Last Px
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_px.parse = TvbRange.le_int64

-- Display: Last Px
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_px.display = function(value)
  return "Last Px: "..value
end

-- Translate: Last Px
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_px.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Last Px
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_px.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_px.size
  local range = buffer(offset, length)
  local raw = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_px.parse(range)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_px.translate(raw)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.last_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Shares: Executed share quantity

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_shares = {}

-- Size: Last Shares
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_shares.size = 4

-- Parse: Last Shares
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_shares.parse = TvbRange.le_uint

-- Display: Last Shares
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_shares.display = function(value)
  return "Last Shares: "..value
end

-- Dissect: Last Shares
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_shares.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_shares.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_shares.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.last_shares, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leaves Qty: Quantity still open for further execution

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.leaves_qty = {}

-- Size: Leaves Qty
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.leaves_qty.size = 4

-- Parse: Leaves Qty
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.leaves_qty.parse = TvbRange.le_uint

-- Display: Leaves Qty
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.leaves_qty.display = function(value)
  return "Leaves Qty: "..value
end

-- Dissect: Leaves Qty
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.leaves_qty.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.leaves_qty.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.leaves_qty.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.leaves_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.leaves_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Locate Broker: Used for short sale orders to identify the broker that the short seller has
-- identified as the source from which they will borrow the securities they are selling short

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.locate_broker = {}

-- Size: Locate Broker
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.locate_broker.size = 4

-- Display: Locate Broker
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.locate_broker.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Locate Broker: No Value"
  end

  return "Locate Broker: "..value
end

-- Dissect: Locate Broker
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.locate_broker.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.locate_broker.size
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

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.locate_broker.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Locate Broker: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.locate_broker, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Locate Reqd: Optional, only processed for Sell Short and Sell Short Exempt orders

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.locate_reqd = {}

-- Size: Locate Reqd
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.locate_reqd.size = 1

-- Display: Locate Reqd
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.locate_reqd.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Locate Reqd: No Value"
  end

  if value == "N" then
    return "Locate Reqd: Client Affirms Ability To Borrow Default (N)"
  end
  if value == "Y" then
    return "Locate Reqd: Client Does Not Affirm Ability To Borrow Results In Reject (Y)"
  end

  return "Locate Reqd: Unknown("..value..")"
end

-- Dissect: Locate Reqd
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.locate_reqd.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.locate_reqd.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.locate_reqd.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Locate Reqd: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.locate_reqd, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lockout Instruction: 3rd character: Lockout Instruction

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.lockout_instruction = {}

-- Size: Lockout Instruction
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.lockout_instruction.size = 1

-- Display: Lockout Instruction
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.lockout_instruction.display = function(value)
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
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.lockout_instruction.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.lockout_instruction.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.lockout_instruction.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Lockout Instruction: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.lockout_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lockout Reset: One lockout to reset; codes may be combined, in any order

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.lockout_reset = {}

-- Size: Lockout Reset
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.lockout_reset.size = 1

-- Display: Lockout Reset
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.lockout_reset.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Lockout Reset: No Value"
  end

  if value == "S" then
    return "Lockout Reset: Symbol (S)"
  end
  if value == "F" then
    return "Lockout Reset: Mpid (F)"
  end
  if value == "C" then
    return "Lockout Reset: Risk Group Id (C)"
  end

  return "Lockout Reset: Unknown("..value..")"
end

-- Dissect: Lockout Reset
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.lockout_reset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.lockout_reset.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.lockout_reset.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Lockout Reset: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.lockout_reset, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Login Response Status: Accepted, or the reason for the rejection.

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_status = {}

-- Size: Login Response Status
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_status.size = 1

-- Parse: Login Response Status
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_status.parse = TvbRange.string

-- Display: Login Response Status
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_status.labels = {
  ["A"] = "Login Response Status: Accepted (A)",
  ["B"] = "Login Response Status: Session In Use (B)",
  ["D"] = "Login Response Status: Disabled (D)",
  ["I"] = "Login Response Status: Invalid Unit (I)",
  ["M"] = "Login Response Status: Invalid Message (M)",
  ["N"] = "Login Response Status: Not Authorized (N)",
  ["Q"] = "Login Response Status: Sequence Ahead (Q)",
  ["S"] = "Login Response Status: Invalid Session (S)",
  ["X"] = "Login Response Status: Invalid Replay Instruction (X)",
}

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_status.display = function(value)
  return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_status.labels[value] or "Login Response Status: Unknown("..value..")"
end

-- Dissect: Login Response Status
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_status.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_status.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.login_response_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Login Response Text: Human-readable text with additional information about the reason for
-- rejection. ASCII NUL (0x00) filled on the right, if necessary.

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_text = {}

-- Size: Login Response Text
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_text.size = 60

-- Display: Login Response Text
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Login Response Text: No Value"
  end

  return "Login Response Text: "..value
end

-- Dissect: Login Response Text
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_text.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_text.size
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

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_text.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Login Response Text: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.login_response_text, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Logout Reason: reason for the logout

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_reason = {}

-- Size: Logout Reason
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_reason.size = 1

-- Parse: Logout Reason
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_reason.parse = TvbRange.string

-- Display: Logout Reason
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_reason.labels = {
  ["U"] = "Logout Reason: User Requested (U)",
  ["A"] = "Logout Reason: Administrative (A)",
  ["!"] = "Logout Reason: Protocol Violation (!)",
}

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_reason.display = function(value)
  return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_reason.labels[value] or "Logout Reason: Unknown("..value..")"
end

-- Dissect: Logout Reason
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_reason.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_reason.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.logout_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Logout Reason Text: Human-readable text with additional information about the reason for logout

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_reason_text = {}

-- Size: Logout Reason Text
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_reason_text.size = 60

-- Display: Logout Reason Text
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_reason_text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Logout Reason Text: No Value"
  end

  return "Logout Reason Text: "..value
end

-- Dissect: Logout Reason Text
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_reason_text.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_reason_text.size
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

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_reason_text.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Logout Reason Text: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.logout_reason_text, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Id: Copied from the MassCancelID passed on the original Purge Orders message

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mass_cancel_id = {}

-- Size: Mass Cancel Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mass_cancel_id.size = 20

-- Display: Mass Cancel Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mass_cancel_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mass Cancel Id: No Value"
  end

  return "Mass Cancel Id: "..value
end

-- Dissect: Mass Cancel Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mass_cancel_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mass_cancel_id.size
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

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mass_cancel_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mass Cancel Id: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.mass_cancel_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Matching Unit: The matching unit which created this message. Matching units in BOE correspond to
-- matching units on Multicast PITCH

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.matching_unit = {}

-- Size: Matching Unit
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.matching_unit.size = 1

-- Parse: Matching Unit
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.matching_unit.parse = TvbRange.uint

-- Display: Matching Unit
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.matching_unit.display = function(value)
  return "Matching Unit: "..value
end

-- Dissect: Matching Unit
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.matching_unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.matching_unit.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.matching_unit.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.matching_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.matching_unit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Max Floor: Portion of OrderQty to display

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.max_floor = {}

-- Size: Max Floor
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.max_floor.size = 4

-- Parse: Max Floor
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.max_floor.parse = TvbRange.le_uint

-- Display: Max Floor
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.max_floor.display = function(value)
  return "Max Floor: "..value
end

-- Dissect: Max Floor
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.max_floor.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.max_floor.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.max_floor.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.max_floor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.max_floor, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Length: Number of bytes for the message, including this field but not including the two
-- bytes of the StartOfMessage field

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.message_length = {}

-- Size: Message Length
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.message_length.size = 2

-- Parse: Message Length
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.message_length.parse = TvbRange.le_uint

-- Display: Message Length
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.message_length.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.message_length.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Min Qty: Minimum fill quantity for non-routable hidden or non-routable IOC orders which only
-- interact with liquidity on the target Cboe Exchange

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.min_qty = {}

-- Size: Min Qty
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.min_qty.size = 4

-- Parse: Min Qty
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.min_qty.parse = TvbRange.le_uint

-- Display: Min Qty
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.min_qty.display = function(value)
  return "Min Qty: "..value
end

-- Dissect: Min Qty
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.min_qty.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.min_qty.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.min_qty.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.min_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.min_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Modify Reject Reason: Single character code for the Modify Rejection reason

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.modify_reject_reason = {}

-- Size: Modify Reject Reason
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.modify_reject_reason.size = 1

-- Display: Modify Reject Reason
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.modify_reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Modify Reject Reason: No Value"
  end

  if value == "A" then
    return "Modify Reject Reason: Admin (A)"
  end
  if value == "C" then
    return "Modify Reject Reason: Capacity Undefined (C)"
  end
  if value == "D" then
    return "Modify Reject Reason: Duplicate Identifier Eg Cl Ord Id (D)"
  end
  if value == "E" then
    return "Modify Reject Reason: Size Reduction Due To Swp Restatement (E)"
  end
  if value == "F" then
    return "Modify Reject Reason: Failed To Quote (F)"
  end
  if value == "H" then
    return "Modify Reject Reason: Halted (H)"
  end
  if value == "I" then
    return "Modify Reject Reason: Incorrect Data Center (I)"
  end
  if value == "J" then
    return "Modify Reject Reason: Too Late To Cancel (J)"
  end
  if value == "K" then
    return "Modify Reject Reason: Order Rate Threshold Exceeded (K)"
  end
  if value == "L" then
    return "Modify Reject Reason: Order Would Lock Or Cross Nbbo (L)"
  end
  if value == "M" then
    return "Modify Reject Reason: Order Size Exceeded (M)"
  end
  if value == "N" then
    return "Modify Reject Reason: Ran Out Of Liquidity To Execute Against (N)"
  end
  if value == "O" then
    return "Modify Reject Reason: Cl Ord Id Doesnt Match A Known Order (O)"
  end
  if value == "P" then
    return "Modify Reject Reason: Cant Modify An Order That Is Pending Fill (P)"
  end
  if value == "Q" then
    return "Modify Reject Reason: Waiting For First Trade (Q)"
  end
  if value == "R" then
    return "Modify Reject Reason: Routing Unavailable (R)"
  end
  if value == "S" then
    return "Modify Reject Reason: Short Sale Price Violation (S)"
  end
  if value == "T" then
    return "Modify Reject Reason: Fill Would Trade Through The Nbbo (T)"
  end
  if value == "U" then
    return "Modify Reject Reason: User Requested (U)"
  end
  if value == "V" then
    return "Modify Reject Reason: Would Wash (V)"
  end
  if value == "W" then
    return "Modify Reject Reason: Add Liquidity Only Order Would Remove (W)"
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
    return "Modify Reject Reason: Risk Management Mpid Or Risk Group Id Level (f)"
  end
  if value == "m" then
    return "Modify Reject Reason: Market Access Risk Limit Exceeded (m)"
  end
  if value == "o" then
    return "Modify Reject Reason: Max Open Orders Count Exceeded (o)"
  end
  if value == "r" then
    return "Modify Reject Reason: Reserve Reload (r)"
  end
  if value == "s" then
    return "Modify Reject Reason: Risk Management Symbol Level (s)"
  end
  if value == "u" then
    return "Modify Reject Reason: Limit Up Limit Down Luld (u)"
  end
  if value == "w" then
    return "Modify Reject Reason: Would Remove On Unslide (w)"
  end
  if value == "x" then
    return "Modify Reject Reason: Crossed Market (x)"
  end
  if value == "y" then
    return "Modify Reject Reason: Order Received By Cboe During Replay (y)"
  end
  if value == "z" then
    return "Modify Reject Reason: Session End (z)"
  end

  return "Modify Reject Reason: Unknown("..value..")"
end

-- Dissect: Modify Reject Reason
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.modify_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.modify_reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.modify_reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Modify Reject Reason: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.modify_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mpid Filter: 1st character: MPID Filter

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mpid_filter = {}

-- Size: Mpid Filter
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mpid_filter.size = 1

-- Display: Mpid Filter
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mpid_filter.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Mpid Filter: No Value"
  end

  if value == "A" then
    return "Mpid Filter: No Filtering By Mpid (A)"
  end
  if value == "F" then
    return "Mpid Filter: Specified Clearing Firm (F)"
  end

  return "Mpid Filter: Unknown("..value..")"
end

-- Dissect: Mpid Filter
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mpid_filter.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mpid_filter.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mpid_filter.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mpid Filter: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.mpid_filter, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mtp Modifier: 1st character: MTP Modifier

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mtp_modifier = {}

-- Size: Mtp Modifier
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mtp_modifier.size = 1

-- Display: Mtp Modifier
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mtp_modifier.display = function(value)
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
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mtp_modifier.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mtp_modifier.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mtp_modifier.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mtp Modifier: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.mtp_modifier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Units: The number (possibly 0) of unit/sequence pairs to follow, one per unit from
-- which the TPH has received messages over this port. The value must be 0 or 1 since all BOEv3
-- ports are associated to a single unit.

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.number_of_units = {}

-- Size: Number Of Units
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.number_of_units.size = 1

-- Parse: Number Of Units
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.number_of_units.parse = TvbRange.uint

-- Display: Number Of Units
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.number_of_units.display = function(value)
  return "Number Of Units: "..value
end

-- Dissect: Number Of Units
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.number_of_units.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.number_of_units.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.number_of_units.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.number_of_units.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.number_of_units, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ord Type: Order type

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ord_type = {}

-- Size: Ord Type
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ord_type.size = 1

-- Display: Ord Type
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ord_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Ord Type: No Value"
  end

  if value == "1" then
    return "Ord Type: Market (1)"
  end
  if value == "2" then
    return "Ord Type: Limit Default (2)"
  end
  if value == "3" then
    return "Ord Type: Stop (3)"
  end
  if value == "4" then
    return "Ord Type: Stop Limit (4)"
  end
  if value == "P" then
    return "Ord Type: Pegged (P)"
  end

  return "Ord Type: Unknown("..value..")"
end

-- Dissect: Ord Type
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ord_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ord_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ord_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Ord Type: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.ord_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id: Order identifier supplied by Cboe

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_id = {}

-- Size: Order Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_id.size = 8

-- Parse: Order Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_id.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_id.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Qty: Order quantity

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_qty = {}

-- Size: Order Qty
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_qty.size = 4

-- Parse: Order Qty
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_qty.parse = TvbRange.le_uint

-- Display: Order Qty
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_qty.display = function(value)
  return "Order Qty: "..value
end

-- Dissect: Order Qty
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_qty.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_qty.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_qty.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.order_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Reject Reason: Single character code for an order rejection reason

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_reject_reason = {}

-- Size: Order Reject Reason
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_reject_reason.size = 1

-- Display: Order Reject Reason
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Order Reject Reason: No Value"
  end

  if value == "A" then
    return "Order Reject Reason: Admin (A)"
  end
  if value == "C" then
    return "Order Reject Reason: Capacity Undefined (C)"
  end
  if value == "D" then
    return "Order Reject Reason: Duplicate Identifier Eg Cl Ord Id (D)"
  end
  if value == "E" then
    return "Order Reject Reason: Size Reduction Due To Swp Restatement (E)"
  end
  if value == "F" then
    return "Order Reject Reason: Failed To Quote (F)"
  end
  if value == "H" then
    return "Order Reject Reason: Halted (H)"
  end
  if value == "I" then
    return "Order Reject Reason: Incorrect Data Center (I)"
  end
  if value == "J" then
    return "Order Reject Reason: Too Late To Cancel (J)"
  end
  if value == "K" then
    return "Order Reject Reason: Order Rate Threshold Exceeded (K)"
  end
  if value == "L" then
    return "Order Reject Reason: Order Would Lock Or Cross Nbbo (L)"
  end
  if value == "M" then
    return "Order Reject Reason: Order Size Exceeded (M)"
  end
  if value == "N" then
    return "Order Reject Reason: Ran Out Of Liquidity To Execute Against (N)"
  end
  if value == "O" then
    return "Order Reject Reason: Cl Ord Id Doesnt Match A Known Order (O)"
  end
  if value == "P" then
    return "Order Reject Reason: Cant Modify An Order That Is Pending Fill (P)"
  end
  if value == "Q" then
    return "Order Reject Reason: Waiting For First Trade (Q)"
  end
  if value == "R" then
    return "Order Reject Reason: Routing Unavailable (R)"
  end
  if value == "S" then
    return "Order Reject Reason: Short Sale Price Violation (S)"
  end
  if value == "T" then
    return "Order Reject Reason: Fill Would Trade Through The Nbbo (T)"
  end
  if value == "U" then
    return "Order Reject Reason: User Requested (U)"
  end
  if value == "V" then
    return "Order Reject Reason: Would Wash (V)"
  end
  if value == "W" then
    return "Order Reject Reason: Add Liquidity Only Order Would Remove (W)"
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
    return "Order Reject Reason: Risk Management Mpid Or Risk Group Id Level (f)"
  end
  if value == "m" then
    return "Order Reject Reason: Market Access Risk Limit Exceeded (m)"
  end
  if value == "o" then
    return "Order Reject Reason: Max Open Orders Count Exceeded (o)"
  end
  if value == "r" then
    return "Order Reject Reason: Reserve Reload (r)"
  end
  if value == "s" then
    return "Order Reject Reason: Risk Management Symbol Level (s)"
  end
  if value == "u" then
    return "Order Reject Reason: Limit Up Limit Down Luld (u)"
  end
  if value == "w" then
    return "Order Reject Reason: Would Remove On Unslide (w)"
  end
  if value == "x" then
    return "Order Reject Reason: Crossed Market (x)"
  end
  if value == "y" then
    return "Order Reject Reason: Order Received By Cboe During Replay (y)"
  end
  if value == "z" then
    return "Order Reject Reason: Session End (z)"
  end

  return "Order Reject Reason: Unknown("..value..")"
end

-- Dissect: Order Reject Reason
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Order Reject Reason: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.order_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Restatement Reason: The reason for this Order Restated message

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_restatement_reason = {}

-- Size: Order Restatement Reason
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_restatement_reason.size = 1

-- Display: Order Restatement Reason
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_restatement_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Order Restatement Reason: No Value"
  end

  if value == "C" then
    return "Order Restatement Reason: Cboe Market Close Cmc (C)"
  end
  if value == "L" then
    return "Order Restatement Reason: Reload (L)"
  end
  if value == "P" then
    return "Order Restatement Reason: Peg Or Price Sliding Reprice (P)"
  end
  if value == "Q" then
    return "Order Restatement Reason: Liquidity Updated (Q)"
  end
  if value == "R" then
    return "Order Restatement Reason: Reroute (R)"
  end
  if value == "S" then
    return "Order Restatement Reason: Reduction Of Order Qty Due To Swp (S)"
  end
  if value == "W" then
    return "Order Restatement Reason: Wash Or Mtp Decrement (W)"
  end

  return "Order Restatement Reason: Unknown("..value..")"
end

-- Dissect: Order Restatement Reason
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_restatement_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_restatement_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_restatement_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Order Restatement Reason: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.order_restatement_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Orig Cl Ord Id: Corresponds to OrigClOrdID (41) in Cboe FIX

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.orig_cl_ord_id = {}

-- Size: Orig Cl Ord Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.orig_cl_ord_id.size = 20

-- Display: Orig Cl Ord Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.orig_cl_ord_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Orig Cl Ord Id: No Value"
  end

  return "Orig Cl Ord Id: "..value
end

-- Dissect: Orig Cl Ord Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.orig_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.orig_cl_ord_id.size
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

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.orig_cl_ord_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Orig Cl Ord Id: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.orig_cl_ord_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Orig Time: The date and time of the original trade, in GMT

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.orig_time = {}

-- Size: Orig Time
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.orig_time.size = 8

-- Parse: Orig Time
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.orig_time.parse = TvbRange.le_uint64

-- Dissect: Orig Time
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.orig_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.orig_time.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.orig_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.orig_time
  if cboe_edgaequities_binaryorderentry_boe3_v1_0_19.timestamp_format == 3 then field = omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.orig_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Password: The password associated with the SessionId and SessionSubId.

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.password = {}

-- Size: Password
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.password.size = 10

-- Display: Password
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.password.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Password: No Value"
  end

  return "Password: "..value
end

-- Dissect: Password
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.password.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.password.size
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

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.password.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Password: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.password, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Peg Difference: Optional signed value added to the result of peg calculation

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.peg_difference = {}

-- Size: Peg Difference
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.peg_difference.size = 8

-- Parse: Peg Difference
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.peg_difference.parse = TvbRange.le_int64

-- Display: Peg Difference
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.peg_difference.display = function(value)
  return "Peg Difference: "..value
end

-- Translate: Peg Difference
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.peg_difference.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Peg Difference
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.peg_difference.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.peg_difference.size
  local range = buffer(offset, length)
  local raw = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.peg_difference.parse(range)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.peg_difference.translate(raw)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.peg_difference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.peg_difference, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: Limit price

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.price = {}

-- Size: Price
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.price.size = 8

-- Parse: Price
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.price.parse = TvbRange.le_int64

-- Display: Price
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Price
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.price.size
  local range = buffer(offset, length)
  local raw = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.price.parse(range)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.price.translate(raw)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Purge Reject Reason: Single character code for a purge rejection reason

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_reject_reason = {}

-- Size: Purge Reject Reason
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_reject_reason.size = 1

-- Display: Purge Reject Reason
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Purge Reject Reason: No Value"
  end

  if value == "A" then
    return "Purge Reject Reason: Admin (A)"
  end
  if value == "C" then
    return "Purge Reject Reason: Capacity Undefined (C)"
  end
  if value == "D" then
    return "Purge Reject Reason: Duplicate Identifier Eg Cl Ord Id (D)"
  end
  if value == "E" then
    return "Purge Reject Reason: Size Reduction Due To Swp Restatement (E)"
  end
  if value == "F" then
    return "Purge Reject Reason: Failed To Quote (F)"
  end
  if value == "H" then
    return "Purge Reject Reason: Halted (H)"
  end
  if value == "I" then
    return "Purge Reject Reason: Incorrect Data Center (I)"
  end
  if value == "J" then
    return "Purge Reject Reason: Too Late To Cancel (J)"
  end
  if value == "K" then
    return "Purge Reject Reason: Order Rate Threshold Exceeded (K)"
  end
  if value == "L" then
    return "Purge Reject Reason: Order Would Lock Or Cross Nbbo (L)"
  end
  if value == "M" then
    return "Purge Reject Reason: Order Size Exceeded (M)"
  end
  if value == "N" then
    return "Purge Reject Reason: Ran Out Of Liquidity To Execute Against (N)"
  end
  if value == "O" then
    return "Purge Reject Reason: Cl Ord Id Doesnt Match A Known Order (O)"
  end
  if value == "P" then
    return "Purge Reject Reason: Cant Modify An Order That Is Pending Fill (P)"
  end
  if value == "Q" then
    return "Purge Reject Reason: Waiting For First Trade (Q)"
  end
  if value == "R" then
    return "Purge Reject Reason: Routing Unavailable (R)"
  end
  if value == "S" then
    return "Purge Reject Reason: Short Sale Price Violation (S)"
  end
  if value == "T" then
    return "Purge Reject Reason: Fill Would Trade Through The Nbbo (T)"
  end
  if value == "U" then
    return "Purge Reject Reason: User Requested (U)"
  end
  if value == "V" then
    return "Purge Reject Reason: Would Wash (V)"
  end
  if value == "W" then
    return "Purge Reject Reason: Add Liquidity Only Order Would Remove (W)"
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
    return "Purge Reject Reason: Risk Management Mpid Or Risk Group Id Level (f)"
  end
  if value == "m" then
    return "Purge Reject Reason: Market Access Risk Limit Exceeded (m)"
  end
  if value == "o" then
    return "Purge Reject Reason: Max Open Orders Count Exceeded (o)"
  end
  if value == "r" then
    return "Purge Reject Reason: Reserve Reload (r)"
  end
  if value == "s" then
    return "Purge Reject Reason: Risk Management Symbol Level (s)"
  end
  if value == "u" then
    return "Purge Reject Reason: Limit Up Limit Down Luld (u)"
  end
  if value == "w" then
    return "Purge Reject Reason: Would Remove On Unslide (w)"
  end
  if value == "x" then
    return "Purge Reject Reason: Crossed Market (x)"
  end
  if value == "y" then
    return "Purge Reject Reason: Order Received By Cboe During Replay (y)"
  end
  if value == "z" then
    return "Purge Reject Reason: Session End (z)"
  end

  return "Purge Reject Reason: Unknown("..value..")"
end

-- Dissect: Purge Reject Reason
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Purge Reject Reason: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.purge_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replay Instruction: Controls replay behavior for unknown units.

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.replay_instruction = {}

-- Size: Replay Instruction
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.replay_instruction.size = 1

-- Parse: Replay Instruction
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.replay_instruction.parse = TvbRange.string

-- Display: Replay Instruction
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.replay_instruction.labels = {
  ["F"] = "Replay Instruction: Fail If Unit Not Specified (F)",
  ["R"] = "Replay Instruction: Replay Any Unspecified Unit From Zero (R)",
  ["S"] = "Replay Instruction: Skip Replay Of Unspecified Units (S)",
}

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.replay_instruction.display = function(value)
  return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.replay_instruction.labels[value] or "Replay Instruction: Unknown("..value..")"
end

-- Dissect: Replay Instruction
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.replay_instruction.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.replay_instruction.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.replay_instruction.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.replay_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.replay_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved Field: Reserved header field

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reserved_field = {}

-- Size: Reserved Field
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reserved_field.size = 1

-- Parse: Reserved Field
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reserved_field.parse = TvbRange.bytes

-- Display: Reserved Field
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reserved_field.display = function(value)
  return "Reserved Field: "..value
end

-- Dissect: Reserved Field
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reserved_field.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reserved_field.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reserved_field.parse(range):tohex(false, " ")
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reserved_field.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.reserved_field, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Risk Group Id: Used to group orders for use in Purge Orders messages where multiple orders can be
-- cancelled by specifying a list of RiskGroupIDs

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_group_id = {}

-- Size: Risk Group Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_group_id.size = 2

-- Parse: Risk Group Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_group_id.parse = TvbRange.le_uint

-- Display: Risk Group Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_group_id.display = function(value)
  return "Risk Group Id: "..value
end

-- Dissect: Risk Group Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_group_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_group_id.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_group_id.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_group_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.risk_group_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Risk Group Id Cnt: Number of repeating RiskGroupID values included in this message

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_group_id_cnt = {}

-- Size: Risk Group Id Cnt
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_group_id_cnt.size = 1

-- Parse: Risk Group Id Cnt
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_group_id_cnt.parse = TvbRange.uint

-- Display: Risk Group Id Cnt
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_group_id_cnt.display = function(value)
  return "Risk Group Id Cnt: "..value
end

-- Dissect: Risk Group Id Cnt
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_group_id_cnt.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_group_id_cnt.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_group_id_cnt.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_group_id_cnt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.risk_group_id_cnt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Risk Reset Result: Result of a Reset Risk message

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_reset_result = {}

-- Size: Risk Reset Result
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_reset_result.size = 1

-- Display: Risk Reset Result
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_reset_result.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Risk Reset Result: No Value"
  end

  if value == " " then
    return "Risk Reset Result: Ignored Exceeds 1 Reset Per 100 Milliseconds (<whitespace>)"
  end
  if value == "C" then
    return "Risk Reset Result: Rejected Exceeds Risk Group Id Limit (C)"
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
    return "Risk Reset Result: Rejected Exceeds Symbol Reset Limit (S)"
  end
  if value == "U" then
    return "Risk Reset Result: Rejected Invalid Symbol (U)"
  end
  if value == "Y" then
    return "Risk Reset Result: Success (Y)"
  end
  if value == "c" then
    return "Risk Reset Result: Rejected Invalid Clearing Firm (c)"
  end
  if value == "y" then
    return "Risk Reset Result: Rejected In Replay (y)"
  end

  return "Risk Reset Result: Unknown("..value..")"
end

-- Dissect: Risk Reset Result
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_reset_result.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_reset_result.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_reset_result.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 and range:raw() ~= "\32" then
    display = "Risk Reset Result: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.risk_reset_result, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Risk Status Id: User defined identifier of a Reset Risk message

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_status_id = {}

-- Size: Risk Status Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_status_id.size = 16

-- Display: Risk Status Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_status_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Risk Status Id: No Value"
  end

  return "Risk Status Id: "..value
end

-- Dissect: Risk Status Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_status_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_status_id.size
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

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_status_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Risk Status Id: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.risk_status_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rout Strategy: Routing strategy

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.rout_strategy = {}

-- Size: Rout Strategy
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.rout_strategy.size = 6

-- Display: Rout Strategy
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.rout_strategy.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Rout Strategy: No Value"
  end

  return "Rout Strategy: "..value
end

-- Dissect: Rout Strategy
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.rout_strategy.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.rout_strategy.size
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

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.rout_strategy.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Rout Strategy: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.rout_strategy, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Route Delivery Method

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.route_delivery_method = {}

-- Size: Route Delivery Method
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.route_delivery_method.size = 3

-- Display: Route Delivery Method
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.route_delivery_method.labels = {
  ["RTI"] = "Route Delivery Method: Route To Improve Default If Not Specified (RTI)",
  ["RTF"] = "Route Delivery Method: Route To Fill (RTF)",
}

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.route_delivery_method.display = function(value)
  return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.route_delivery_method.labels[value] or "Route Delivery Method: Unknown("..value..")"
end

-- Dissect: Route Delivery Method
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.route_delivery_method.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.route_delivery_method.size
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

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.route_delivery_method.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Route Delivery Method: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.route_delivery_method, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Routing Modifier: 2nd character, for use with RoutStrategy = DIRC, TRIM, SLIM, SLIM+ only

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_modifier = {}

-- Size: Routing Modifier
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_modifier.size = 1

-- Display: Routing Modifier
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_modifier.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Routing Modifier: No Value"
  end

  if value == "D" then
    return "Routing Modifier: Eligible To Route To Drt (D)"
  end
  if value == "L" then
    return "Routing Modifier: Route To Displayed Markets Only (L)"
  end

  return "Routing Modifier: Unknown("..value..")"
end

-- Dissect: Routing Modifier
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_modifier.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_modifier.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_modifier.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Routing Modifier: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.routing_modifier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Routing Reserved: 3rd and 4th characters, not specified

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_reserved = {}

-- Size: Routing Reserved
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_reserved.size = 2

-- Display: Routing Reserved
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_reserved.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Routing Reserved: No Value"
  end

  return "Routing Reserved: "..value
end

-- Dissect: Routing Reserved
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_reserved.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_reserved.size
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

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_reserved.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Routing Reserved: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.routing_reserved, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Routing Type: 1st character

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_type = {}

-- Size: Routing Type
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_type.size = 1

-- Display: Routing Type
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_type.display = function(value)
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
  if value == "K" then
    return "Routing Type: Super Aggressive When Odd Lot (K)"
  end
  if value == "A" then
    return "Routing Type: Post To Away (A)"
  end
  if value == "N" then
    return "Routing Type: Non Displayed Swap (N)"
  end

  return "Routing Type: Unknown("..value..")"
end

-- Dissect: Routing Type
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Routing Type: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.routing_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Secondary Order Id: Denotes an alternative OrderID which is present on Cboe market data feeds

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.secondary_order_id = {}

-- Size: Secondary Order Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.secondary_order_id.size = 8

-- Parse: Secondary Order Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.secondary_order_id.parse = TvbRange.le_uint64

-- Display: Secondary Order Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.secondary_order_id.display = function(value)
  return "Secondary Order Id: "..value
end

-- Dissect: Secondary Order Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.secondary_order_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.secondary_order_id.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.secondary_order_id.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.secondary_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.secondary_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: Last Received Sequence number for the unit.

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.sequence_number = {}

-- Size: Sequence Number
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.sequence_number.size = 4

-- Parse: Sequence Number
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.sequence_number.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.sequence_number.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Id: Session Id as supplied by CFE

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.session_id = {}

-- Size: Session Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.session_id.size = 4

-- Display: Session Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.session_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session Id: No Value"
  end

  return "Session Id: "..value
end

-- Dissect: Session Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.session_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.session_id.size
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

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.session_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Session Id: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Sub Id: Session Sub Id as supplied by CFE

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.session_sub_id = {}

-- Size: Session Sub Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.session_sub_id.size = 4

-- Display: Session Sub Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.session_sub_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session Sub Id: No Value"
  end

  return "Session Sub Id: "..value
end

-- Dissect: Session Sub Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.session_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.session_sub_id.size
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

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.session_sub_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Session Sub Id: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.session_sub_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Short Account: See Account

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.short_account = {}

-- Size: Short Account
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.short_account.size = 10

-- Display: Short Account
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.short_account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Short Account: No Value"
  end

  return "Short Account: "..value
end

-- Dissect: Short Account
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.short_account.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.short_account.size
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

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.short_account.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Short Account: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.short_account, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Short Routing Inst: See RoutingInst, first character only

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.short_routing_inst = {}

-- Size: Short Routing Inst
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.short_routing_inst.size = 1

-- Display: Short Routing Inst
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.short_routing_inst.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Short Routing Inst: No Value"
  end

  if value == "B" then
    return "Short Routing Inst: Book Only (B)"
  end
  if value == "P" then
    return "Short Routing Inst: Post Only (P)"
  end
  if value == "R" then
    return "Short Routing Inst: Routable (R)"
  end
  if value == "S" then
    return "Short Routing Inst: Super Aggressive (S)"
  end
  if value == "X" then
    return "Short Routing Inst: Aggressive (X)"
  end
  if value == "K" then
    return "Short Routing Inst: Super Aggressive When Odd Lot (K)"
  end
  if value == "A" then
    return "Short Routing Inst: Post To Away (A)"
  end
  if value == "N" then
    return "Short Routing Inst: Non Displayed Swap (N)"
  end

  return "Short Routing Inst: Unknown("..value..")"
end

-- Dissect: Short Routing Inst
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.short_routing_inst.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.short_routing_inst.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.short_routing_inst.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Short Routing Inst: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.short_routing_inst, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side: Side of the order

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.side = {}

-- Size: Side
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.side.size = 1

-- Display: Side
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.side.display = function(value)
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
    return "Side: Sell Short Client Affirms Ability To Borrow (5)"
  end
  if value == "6" then
    return "Side: Sell Short Exempt (6)"
  end

  return "Side: Unknown("..value..")"
end

-- Dissect: Side
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.side.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.side.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Side: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Start Of Message: B0 E3 (58288)

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.start_of_message = {}

-- Size: Start Of Message
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.start_of_message.size = 2

-- Parse: Start Of Message
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.start_of_message.parse = TvbRange.le_uint

-- Display: Start Of Message
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.start_of_message.display = function(value)
  return "Start Of Message: "..value
end

-- Dissect: Start Of Message
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.start_of_message.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.start_of_message.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.start_of_message.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.start_of_message.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.start_of_message, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Step Up Amount: StepUpAmount is implicitly added to bid prices and subtracted from offer prices
-- for Enhanced RPI (Retail Price Improvement) orders

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.step_up_amount = {}

-- Size: Step Up Amount
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.step_up_amount.size = 4

-- Parse: Step Up Amount
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.step_up_amount.parse = TvbRange.le_int

-- Display: Step Up Amount
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.step_up_amount.display = function(value)
  return "Step Up Amount: "..value
end

-- Translate: Step Up Amount
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.step_up_amount.translate = function(raw)
  return raw/1000000
end

-- Dissect: Step Up Amount
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.step_up_amount.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.step_up_amount.size
  local range = buffer(offset, length)
  local raw = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.step_up_amount.parse(range)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.step_up_amount.translate(raw)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.step_up_amount.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.step_up_amount, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stop Px: Stop price

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.stop_px = {}

-- Size: Stop Px
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.stop_px.size = 8

-- Parse: Stop Px
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.stop_px.parse = TvbRange.le_int64

-- Display: Stop Px
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.stop_px.display = function(value)
  return "Stop Px: "..value
end

-- Translate: Stop Px
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.stop_px.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Stop Px
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.stop_px.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.stop_px.size
  local range = buffer(offset, length)
  local raw = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.stop_px.parse(range)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.stop_px.translate(raw)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.stop_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.stop_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sub Liquidity Indicator: Additional information about an execution

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.sub_liquidity_indicator = {}

-- Size: Sub Liquidity Indicator
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.sub_liquidity_indicator.size = 1

-- Display: Sub Liquidity Indicator
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.sub_liquidity_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Sub Liquidity Indicator: No Additional Information"
  end

  if value == "E" then
    return "Sub Liquidity Indicator: Trade Added Rpi Liquidity Byx And Edgx Only (E)"
  end
  if value == "H" then
    return "Sub Liquidity Indicator: Trade Added Hidden Liquidity (H)"
  end
  if value == "I" then
    return "Sub Liquidity Indicator: Trade Added Hidden Liquidity That Was Price Improved (I)"
  end
  if value == "J" then
    return "Sub Liquidity Indicator: Execution From First Order To Join The Nbbo (J)"
  end
  if value == "P" then
    return "Sub Liquidity Indicator: Periodic Auction Byx Only (P)"
  end
  if value == "S" then
    return "Sub Liquidity Indicator: Nbbo Setter Fee Eligible (S)"
  end
  if value == "V" then
    return "Sub Liquidity Indicator: Visible Liquidity Add Trade That Was Price Improved (V)"
  end
  if value == "m" then
    return "Sub Liquidity Indicator: Midpoint Peg Order (m)"
  end
  if value == "s" then
    return "Sub Liquidity Indicator: Order Set The Nbbo But Is Not Fee Eligible (s)"
  end
  if value == 0 then
    return "Sub Liquidity Indicator: No Additional Information"
  end

  return "Sub Liquidity Indicator: Unknown("..value..")"
end

-- Dissect: Sub Liquidity Indicator
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.sub_liquidity_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.sub_liquidity_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.sub_liquidity_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Sub Liquidity Indicator: No Additional Information"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.sub_liquidity_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol: Entire Cboe format

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.symbol = {}

-- Size: Symbol
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.symbol.size = 8

-- Display: Symbol
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.symbol.size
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

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.symbol.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Symbol: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Target Matching Unit: Matching unit number the Purge Orders message will be sent toward

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.target_matching_unit = {}

-- Size: Target Matching Unit
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.target_matching_unit.size = 1

-- Parse: Target Matching Unit
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.target_matching_unit.parse = TvbRange.uint

-- Display: Target Matching Unit
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.target_matching_unit.display = function(value)
  return "Target Matching Unit: "..value
end

-- Dissect: Target Matching Unit
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.target_matching_unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.target_matching_unit.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.target_matching_unit.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.target_matching_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.target_matching_unit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Text: Human readable text with more information about the reject reason

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.text = {}

-- Size: Text
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.text.size = 60

-- Display: Text
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Text: No Value"
  end

  return "Text: "..value
end

-- Dissect: Text
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.text.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.text.size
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

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.text.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Text: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.text, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time In Force

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.time_in_force = {}

-- Size: Time In Force
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.time_in_force.size = 1

-- Display: Time In Force
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.time_in_force.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Time In Force: No Value"
  end

  if value == "0" then
    return "Time In Force: Day Default (0)"
  end
  if value == "1" then
    return "Time In Force: Gtc Allowed But Treated As Day (1)"
  end
  if value == "2" then
    return "Time In Force: At The Open Bzx Only And Cboe Listed Securities Only (2)"
  end
  if value == "3" then
    return "Time In Force: Ioc Portion Not Filled Immediately Is Cancelled (3)"
  end
  if value == "4" then
    return "Time In Force: Fok (4)"
  end
  if value == "5" then
    return "Time In Force: Gtx (5)"
  end
  if value == "6" then
    return "Time In Force: Gtd (6)"
  end
  if value == "7" then
    return "Time In Force: At The Close (7)"
  end
  if value == "E" then
    return "Time In Force: Pre Pre Market Trading Session Until End Of Regular Session (E)"
  end
  if value == "P" then
    return "Time In Force: Rtp Regular Hours And Post Market Session (P)"
  end
  if value == "R" then
    return "Time In Force: Rho Regular Hours Session Only (R)"
  end
  if value == "T" then
    return "Time In Force: Ptd (T)"
  end
  if value == "X" then
    return "Time In Force: Ptx Pre Market Trading Session Until End Of Post Market Session (X)"
  end

  return "Time In Force: Unknown("..value..")"
end

-- Dissect: Time In Force
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.time_in_force.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.time_in_force.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Time In Force: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.time_in_force, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Group Id: 3rd character: Trading Group ID (optional), Member specified alphanumeric value

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.trading_group_id = {}

-- Size: Trading Group Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.trading_group_id.size = 1

-- Display: Trading Group Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.trading_group_id.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trading Group Id: No Value"
  end

  return "Trading Group Id: "..value
end

-- Dissect: Trading Group Id
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.trading_group_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.trading_group_id.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.trading_group_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trading Group Id: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.trading_group_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transaction Time

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time = {}

-- Size: Transaction Time
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.size = 8

-- Parse: Transaction Time
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.parse = TvbRange.le_uint64

-- Dissect: Transaction Time
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.transaction_time
  if cboe_edgaequities_binaryorderentry_boe3_v1_0_19.timestamp_format == 3 then field = omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.transaction_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unique Id Level: 2nd character: Unique ID Level

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unique_id_level = {}

-- Size: Unique Id Level
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unique_id_level.size = 1

-- Display: Unique Id Level
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unique_id_level.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Unique Id Level: No Value"
  end

  if value == "F" then
    return "Unique Id Level: Firm (F)"
  end
  if value == "M" then
    return "Unique Id Level: Mpid (M)"
  end
  if value == "X" then
    return "Unique Id Level: Affiliate Or Sponsored Participant (X)"
  end

  return "Unique Id Level: Unknown("..value..")"
end

-- Dissect: Unique Id Level
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unique_id_level.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unique_id_level.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unique_id_level.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Unique Id Level: No Value"
  end

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.unique_id_level, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unit Number: A unit number.

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unit_number = {}

-- Size: Unit Number
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unit_number.size = 1

-- Parse: Unit Number
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unit_number.parse = TvbRange.uint

-- Display: Unit Number
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unit_number.display = function(value)
  return "Unit Number: "..value
end

-- Dissect: Unit Number
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unit_number.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unit_number.size
  local range = buffer(offset, length)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unit_number.parse(range)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unit_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.unit_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Working Price: If price had to be adjusted to a less aggressive value for some reason, then the
-- adjusted price will be reported here, otherwise equals Price

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.working_price = {}

-- Size: Working Price
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.working_price.size = 8

-- Parse: Working Price
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.working_price.parse = TvbRange.le_int64

-- Display: Working Price
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.working_price.display = function(value)
  return "Working Price: "..value
end

-- Translate: Working Price
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.working_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Working Price
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.working_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.working_price.size
  local range = buffer(offset, length)
  local raw = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.working_price.parse(range)
  local value = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.working_price.translate(raw)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.working_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.working_price, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Cboe EdgaEquities BinaryOrderEntry Boe3 1.0.19
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Purge Acknowledgement Us Equities V 1: A Purge Acknowledgment message is an unsequenced message
-- sent when a Purge Orders message requesting an order purge has completed canceling all individual
-- orders

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_acknowledgement_us_equities_v_1 = {}

-- Size: Purge Acknowledgement Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_acknowledgement_us_equities_v_1.size =
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mass_cancel_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancelled_order_count.size

-- Display: Purge Acknowledgement Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_acknowledgement_us_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Purge Acknowledgement Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_acknowledgement_us_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.dissect(buffer, index, packet, parent)

  -- Mass Cancel Id: Text
  index, mass_cancel_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mass_cancel_id.dissect(buffer, index, packet, parent)

  -- Cancelled Order Count: Binary
  index, cancelled_order_count = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancelled_order_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Purge Acknowledgement Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_acknowledgement_us_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.purge_acknowledgement_us_equities_v_1, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_acknowledgement_us_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_acknowledgement_us_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_acknowledgement_us_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Reset Risk Acknowledgement Us Equities V 1: Response to a Reset Risk message request

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reset_risk_acknowledgement_us_equities_v_1 = {}

-- Size: Reset Risk Acknowledgement Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reset_risk_acknowledgement_us_equities_v_1.size =
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_status_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_reset_result.size

-- Display: Reset Risk Acknowledgement Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reset_risk_acknowledgement_us_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reset Risk Acknowledgement Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reset_risk_acknowledgement_us_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.dissect(buffer, index, packet, parent)

  -- Risk Status Id: Text
  index, risk_status_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_status_id.dissect(buffer, index, packet, parent)

  -- Risk Reset Result: Text
  index, risk_reset_result = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_reset_result.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reset Risk Acknowledgement Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reset_risk_acknowledgement_us_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.reset_risk_acknowledgement_us_equities_v_1, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reset_risk_acknowledgement_us_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reset_risk_acknowledgement_us_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reset_risk_acknowledgement_us_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Purge Rejected Us Equities V 1: A Purge Rejected message is sent in response to a Purge Orders
-- message to indicate that the mass cancellation cannot occur

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_rejected_us_equities_v_1 = {}

-- Size: Purge Rejected Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_rejected_us_equities_v_1.size =
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mass_cancel_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_reject_reason.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.text.size

-- Display: Purge Rejected Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_rejected_us_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Purge Rejected Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_rejected_us_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.dissect(buffer, index, packet, parent)

  -- Mass Cancel Id: Text
  index, mass_cancel_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mass_cancel_id.dissect(buffer, index, packet, parent)

  -- Purge Reject Reason: Text
  index, purge_reject_reason = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Purge Rejected Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_rejected_us_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.purge_rejected_us_equities_v_1, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_rejected_us_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_rejected_us_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_rejected_us_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Cancel Correct Us Equities V 1: Used to relay a trade which has been cancelled (busted) or
-- corrected (price change only)

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.trade_cancel_correct_us_equities_v_1 = {}

-- Size: Trade Cancel Correct Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.trade_cancel_correct_us_equities_v_1.size =
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_ref_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.side.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.base_liquidity_indicator.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.sub_liquidity_indicator.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_account.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_shares.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_px.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.corrected_price.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.orig_time.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.symbol.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.capacity.size

-- Display: Trade Cancel Correct Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.trade_cancel_correct_us_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Correct Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.trade_cancel_correct_us_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_id.dissect(buffer, index, packet, parent)

  -- Exec Ref Id: Binary
  index, exec_ref_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_ref_id.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.side.dissect(buffer, index, packet, parent)

  -- Base Liquidity Indicator: Alphanumeric
  index, base_liquidity_indicator = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.base_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Sub Liquidity Indicator: Alphanumeric
  index, sub_liquidity_indicator = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.sub_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_account.dissect(buffer, index, packet, parent)

  -- Last Shares: Binary
  index, last_shares = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_shares.dissect(buffer, index, packet, parent)

  -- Last Px: BinaryPrice
  index, last_px = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_px.dissect(buffer, index, packet, parent)

  -- Corrected Price: BinaryPrice
  index, corrected_price = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.corrected_price.dissect(buffer, index, packet, parent)

  -- Orig Time: DateTime
  index, orig_time = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.orig_time.dissect(buffer, index, packet, parent)

  -- Symbol: Text
  index, symbol = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.symbol.dissect(buffer, index, packet, parent)

  -- Capacity: Alpha
  index, capacity = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.capacity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancel Correct Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.trade_cancel_correct_us_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.trade_cancel_correct_us_equities_v_1, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.trade_cancel_correct_us_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.trade_cancel_correct_us_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.trade_cancel_correct_us_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Execution Us Equities V 1: An Order Execution message is sent for each fill on an order

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_execution_us_equities_v_1 = {}

-- Size: Order Execution Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_execution_us_equities_v_1.size =
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_shares.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_px.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.leaves_qty.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.base_liquidity_indicator.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.sub_liquidity_indicator.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.contra_broker.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.side.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.symbol.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fee_code.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.access_fee.size

-- Display: Order Execution Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_execution_us_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Execution Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_execution_us_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Exec Id: Binary
  index, exec_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_id.dissect(buffer, index, packet, parent)

  -- Last Shares: Binary
  index, last_shares = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_shares.dissect(buffer, index, packet, parent)

  -- Last Px: BinaryPrice
  index, last_px = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_px.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Binary
  index, leaves_qty = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.leaves_qty.dissect(buffer, index, packet, parent)

  -- Base Liquidity Indicator: Alphanumeric
  index, base_liquidity_indicator = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.base_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Sub Liquidity Indicator: Alphanumeric
  index, sub_liquidity_indicator = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.sub_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Contra Broker: Alphanumeric
  index, contra_broker = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.contra_broker.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.side.dissect(buffer, index, packet, parent)

  -- Symbol: Text
  index, symbol = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.symbol.dissect(buffer, index, packet, parent)

  -- Fee Code: Alphanumeric
  index, fee_code = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fee_code.dissect(buffer, index, packet, parent)

  -- Access Fee: AccessFee
  index, access_fee = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.access_fee.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Execution Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_execution_us_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.order_execution_us_equities_v_1, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_execution_us_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_execution_us_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_execution_us_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cancel Rejected Us Equities V 1: A Cancel Rejected message is sent in response to a Cancel Order
-- message to indicate that the cancellation cannot occur

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_rejected_us_equities_v_1 = {}

-- Size: Cancel Rejected Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_rejected_us_equities_v_1.size =
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_reject_reason.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.text.size

-- Display: Cancel Rejected Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_rejected_us_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Rejected Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_rejected_us_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Cancel Reject Reason: Text
  index, cancel_reject_reason = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Rejected Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_rejected_us_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.cancel_rejected_us_equities_v_1, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_rejected_us_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_rejected_us_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_rejected_us_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Cancelled Us Equities V 1: This message indicates an order has been cancelled

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_cancelled_us_equities_v_1 = {}

-- Size: Order Cancelled Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_cancelled_us_equities_v_1.size =
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_reason.size

-- Display: Order Cancelled Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_cancelled_us_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancelled Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_cancelled_us_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Cancel Reason: Text
  index, cancel_reason = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancelled Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_cancelled_us_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.order_cancelled_us_equities_v_1, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_cancelled_us_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_cancelled_us_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_cancelled_us_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Modify Rejected Us Equities V 1: User Modify Rejected messages are sent in response to a Modify
-- Order message for an order which cannot be modified

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.modify_rejected_us_equities_v_1 = {}

-- Size: Modify Rejected Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.modify_rejected_us_equities_v_1.size =
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.orig_cl_ord_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.modify_reject_reason.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.text.size

-- Display: Modify Rejected Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.modify_rejected_us_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Rejected Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.modify_rejected_us_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Text
  index, orig_cl_ord_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Modify Reject Reason: Text
  index, modify_reject_reason = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.modify_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Rejected Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.modify_rejected_us_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.modify_rejected_us_equities_v_1, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.modify_rejected_us_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.modify_rejected_us_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.modify_rejected_us_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Restated Us Equities V 1: Order Restated messages are sent to inform the Member that an
-- order has been asynchronously modified for some reason without an explicit Modify Order message
-- request having been sent

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_restated_us_equities_v_1 = {}

-- Size: Order Restated Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_restated_us_equities_v_1.size =
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.symbol.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_restatement_reason.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_qty.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.price.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.leaves_qty.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_price.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.working_price.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.base_liquidity_indicator.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.secondary_order_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_shares.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_px.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cmc_match_qty.size

-- Display: Order Restated Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_restated_us_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Restated Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_restated_us_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.dissect(buffer, index, packet, parent)

  -- Symbol: Text
  index, symbol = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.symbol.dissect(buffer, index, packet, parent)

  -- Order Restatement Reason: Text
  index, order_restatement_reason = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_restatement_reason.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_qty.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.price.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Binary
  index, leaves_qty = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.leaves_qty.dissect(buffer, index, packet, parent)

  -- Display Price: BinaryPrice
  index, display_price = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_price.dissect(buffer, index, packet, parent)

  -- Working Price: BinaryPrice
  index, working_price = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.working_price.dissect(buffer, index, packet, parent)

  -- Base Liquidity Indicator: Alphanumeric
  index, base_liquidity_indicator = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.base_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Secondary Order Id: Binary
  index, secondary_order_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.secondary_order_id.dissect(buffer, index, packet, parent)

  -- Last Shares: Binary
  index, last_shares = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_shares.dissect(buffer, index, packet, parent)

  -- Last Px: BinaryPrice
  index, last_px = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.last_px.dissect(buffer, index, packet, parent)

  -- Cmc Match Qty: Binary
  index, cmc_match_qty = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cmc_match_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Restated Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_restated_us_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.order_restated_us_equities_v_1, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_restated_us_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_restated_us_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_restated_us_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Modified Us Equities V 1: Order Modified messages are sent in response to a Modify Request
-- message to indicate that the order has been successfully modified

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_modified_us_equities_v_1 = {}

-- Size: Order Modified Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_modified_us_equities_v_1.size =
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.orig_cl_ord_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.symbol.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.side.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.price.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ord_type.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.max_floor.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_qty.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.stop_px.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.leaves_qty.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_price.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.working_price.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.base_liquidity_indicator.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.secondary_order_id.size

-- Display: Order Modified Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_modified_us_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modified Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_modified_us_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Text
  index, orig_cl_ord_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.dissect(buffer, index, packet, parent)

  -- Symbol: Text
  index, symbol = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.symbol.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.side.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.price.dissect(buffer, index, packet, parent)

  -- Ord Type: Alphanumeric
  index, ord_type = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ord_type.dissect(buffer, index, packet, parent)

  -- Max Floor: Binary
  index, max_floor = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.max_floor.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_qty.dissect(buffer, index, packet, parent)

  -- Stop Px: BinaryPrice
  index, stop_px = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.stop_px.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Binary
  index, leaves_qty = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.leaves_qty.dissect(buffer, index, packet, parent)

  -- Display Price: BinaryPrice
  index, display_price = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_price.dissect(buffer, index, packet, parent)

  -- Working Price: BinaryPrice
  index, working_price = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.working_price.dissect(buffer, index, packet, parent)

  -- Base Liquidity Indicator: Alphanumeric
  index, base_liquidity_indicator = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.base_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Secondary Order Id: Binary
  index, secondary_order_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.secondary_order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Modified Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_modified_us_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.order_modified_us_equities_v_1, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_modified_us_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_modified_us_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_modified_us_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Rejected Us Equities V 1: Order Rejected messages are sent in response to a New Order
-- message which must be rejected

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_rejected_us_equities_v_1 = {}

-- Size: Order Rejected Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_rejected_us_equities_v_1.size =
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_reject_reason.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.text.size

-- Display: Order Rejected Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_rejected_us_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Rejected Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_rejected_us_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.dissect(buffer, index, packet, parent)

  -- Order Reject Reason: Text
  index, order_reject_reason = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Rejected Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_rejected_us_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.order_rejected_us_equities_v_1, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_rejected_us_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_rejected_us_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_rejected_us_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Acknowledgement Us Equities V 1: Order Acknowledgment messages are sent in response to New
-- Order messages

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_acknowledgement_us_equities_v_1 = {}

-- Size: Order Acknowledgement Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_acknowledgement_us_equities_v_1.size =
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.side.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.price.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ord_type.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.symbol.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.leaves_qty.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_price.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.working_price.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.base_liquidity_indicator.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.sub_liquidity_indicator.size

-- Display: Order Acknowledgement Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_acknowledgement_us_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Acknowledgement Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_acknowledgement_us_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- In Flight: Binary
  index, in_flight = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.in_flight.dissect(buffer, index, packet, parent)

  -- Transaction Time: DateTime
  index, transaction_time = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_id.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.side.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.price.dissect(buffer, index, packet, parent)

  -- Ord Type: Alphanumeric
  index, ord_type = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ord_type.dissect(buffer, index, packet, parent)

  -- Symbol: Text
  index, symbol = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.symbol.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Binary
  index, leaves_qty = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.leaves_qty.dissect(buffer, index, packet, parent)

  -- Display Price: BinaryPrice
  index, display_price = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_price.dissect(buffer, index, packet, parent)

  -- Working Price: BinaryPrice
  index, working_price = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.working_price.dissect(buffer, index, packet, parent)

  -- Base Liquidity Indicator: Alphanumeric
  index, base_liquidity_indicator = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.base_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Sub Liquidity Indicator: Alphanumeric
  index, sub_liquidity_indicator = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.sub_liquidity_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Acknowledgement Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_acknowledgement_us_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.order_acknowledgement_us_equities_v_1, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_acknowledgement_us_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_acknowledgement_us_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_acknowledgement_us_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Heartbeat: Boe3 server sends a heartbeat to indicate the connection is alive; carries no
-- payload

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.server_heartbeat = {}

-- Display: Server Heartbeat
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Logout Response Message: A Logout Response is usually sent in response to a Logout Request

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_response_message = {}

-- Size: Logout Response Message
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_response_message.size =
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_reason.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_reason_text.size

-- Display: Logout Response Message
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Response Message
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Logout Reason: 1 Byte Ascii String Enum with 3 values
  index, logout_reason = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_reason.dissect(buffer, index, packet, parent)

  -- Logout Reason Text: 60 Byte Ascii String Nullable
  index, logout_reason_text = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_reason_text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logout Response Message
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_response_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.logout_response_message, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replay Complete: Boe3 server signals that the replay of missed messages is complete; carries no
-- payload

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.replay_complete = {}

-- Display: Replay Complete
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.replay_complete.display = function(packet, parent, length)
  return "Replay Complete"
end


-- Dissect: Replay Complete
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.replay_complete.dissect = function(buffer, offset, packet, parent)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.replay_complete.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Unit Sequence

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unit_sequence = {}

-- Size: Unit Sequence
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unit_sequence.size =
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unit_number.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.sequence_number.size

-- Display: Unit Sequence
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unit_sequence.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Sequence
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unit_sequence.fields = function(buffer, offset, packet, parent, unit_sequence_index)
  local index = offset

  -- Implicit Unit Sequence Index
  if unit_sequence_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.unit_sequence_index, unit_sequence_index)
    tree.set_generated(iteration)
  end

  -- Unit Number: 1 Byte Unsigned Fixed Width Integer
  index, unit_number = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unit_number.dissect(buffer, index, packet, parent)

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unit Sequence
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unit_sequence.dissect = function(buffer, offset, packet, parent, unit_sequence_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.unit_sequence, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unit_sequence.fields(buffer, offset, packet, parent, unit_sequence_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unit_sequence.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unit_sequence.fields(buffer, offset, packet, parent, unit_sequence_index)
  end
end

-----------------------------------------------------------------------
-- Login Response Message: A Login Response message is sent in response to a Login Request message

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_message = {}

-- Calculate size of: Login Response Message
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_status.size

  index = index + cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_text.size

  index = index + cboe_edgaequities_binaryorderentry_boe3_v1_0_19.client_sequence.size

  index = index + cboe_edgaequities_binaryorderentry_boe3_v1_0_19.number_of_units.size

  -- Calculate field size from count
  local unit_sequence_count = buffer(offset + index - 1, 1):uint()
  index = index + unit_sequence_count * 5

  return index
end

-- Display: Login Response Message
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response Message
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Login Response Status: 1 Byte Ascii String Enum with 9 values
  index, login_response_status = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_status.dissect(buffer, index, packet, parent)

  -- Login Response Text: 60 Byte Ascii String Nullable
  index, login_response_text = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_text.dissect(buffer, index, packet, parent)

  -- Client Sequence: 4 Byte Unsigned Fixed Width Integer
  index, client_sequence = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.client_sequence.dissect(buffer, index, packet, parent)

  -- Number Of Units: 1 Byte Unsigned Fixed Width Integer
  index, number_of_units = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.number_of_units.dissect(buffer, index, packet, parent)

  -- Repeating: Unit Sequence
  for unit_sequence_index = 1, number_of_units do
    index, unit_sequence = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unit_sequence.dissect(buffer, index, packet, parent, unit_sequence_index)
  end

  return index
end

-- Dissect: Login Response Message
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.login_response_message, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Exchange Message: Branch

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_message = {}

-- Dissect: Exchange Message
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_message.dissect = function(buffer, offset, packet, parent, exchange_message_type)
  -- Dissect Login Response Message
  if exchange_message_type == 501 then
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Replay Complete
  if exchange_message_type == 502 then
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.replay_complete.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Logout Response Message
  if exchange_message_type == 503 then
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Server Heartbeat
  if exchange_message_type == 504 then
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.server_heartbeat.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Acknowledgement Us Equities V 1
  if exchange_message_type == 0x1195 then
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_acknowledgement_us_equities_v_1.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Rejected Us Equities V 1
  if exchange_message_type == 0x1196 then
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_rejected_us_equities_v_1.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Modified Us Equities V 1
  if exchange_message_type == 0x1197 then
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_modified_us_equities_v_1.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Restated Us Equities V 1
  if exchange_message_type == 0x1199 then
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_restated_us_equities_v_1.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Modify Rejected Us Equities V 1
  if exchange_message_type == 0x1198 then
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.modify_rejected_us_equities_v_1.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Cancelled Us Equities V 1
  if exchange_message_type == 0x119A then
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_cancelled_us_equities_v_1.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Cancel Rejected Us Equities V 1
  if exchange_message_type == 0x119B then
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_rejected_us_equities_v_1.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Execution Us Equities V 1
  if exchange_message_type == 0x119C then
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_execution_us_equities_v_1.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Cancel Correct Us Equities V 1
  if exchange_message_type == 0x119D then
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.trade_cancel_correct_us_equities_v_1.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Purge Rejected Us Equities V 1
  if exchange_message_type == 0x11A0 then
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_rejected_us_equities_v_1.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Reset Risk Acknowledgement Us Equities V 1
  if exchange_message_type == 0x119E then
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reset_risk_acknowledgement_us_equities_v_1.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Purge Acknowledgement Us Equities V 1
  if exchange_message_type == 0x119F then
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_acknowledgement_us_equities_v_1.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Exchange Message Header: Message header of a packet sent by the exchange

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_message_header = {}

-- Size: Exchange Message Header
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_message_header.size =
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.start_of_message.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.message_length.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_message_type.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.matching_unit.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reserved_field.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.sequence_number.size

-- Display: Exchange Message Header
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Exchange Message Header
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Start Of Message: 2 Byte Unsigned Fixed Width Integer
  index, start_of_message = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.start_of_message.dissect(buffer, index, packet, parent)

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.message_length.dissect(buffer, index, packet, parent)

  -- Exchange Message Type: 2 Byte Unsigned Fixed Width Integer Enum with 16 values
  index, exchange_message_type = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_message_type.dissect(buffer, index, packet, parent)

  -- Matching Unit: 1 Byte Unsigned Fixed Width Integer
  index, matching_unit = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.matching_unit.dissect(buffer, index, packet, parent)

  -- Reserved Field: 1 Byte
  if show.padding then
    index, reserved_field = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reserved_field.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reserved_field.size
  end

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Exchange Message Header
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.exchange_message_header, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Exchange Packet: Binary Order Entry Tcp Packet sent by the exchange

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_packet = {}

-- Verify required size of Tcp packet
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_message_header.size
end

-- Dissect Exchange Packet
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Exchange Message Header: Struct of 6 fields
  index, exchange_message_header = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Exchange Message Type
  local exchange_message_type = buffer(index - 8, 2):le_uint()

  -- Exchange Message: Runtime Type with 16 branches
  index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_message.dissect(buffer, index, packet, parent, exchange_message_type)

  return index
end

-----------------------------------------------------------------------
-- Risk Reset

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_reset = {}

-- Size: Risk Reset
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_reset.size =
  8 * cboe_edgaequities_binaryorderentry_boe3_v1_0_19.lockout_reset.size

-- Display: Risk Reset
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_reset.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Risk Reset
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_reset.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Array Of: Lockout Reset
  for lockout_reset_index = 1, 8 do
    index, lockout_reset = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.lockout_reset.dissect(buffer, index, packet, parent, lockout_reset_index)
  end

  return index
end

-- Dissect: Risk Reset
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_reset.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.risk_reset, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_reset.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_reset.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_reset.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Reset Risk Us Equities V 1: Reset or release Firm, Symbol, or Risk Group ID level lockout
-- conditions resulting from risk profile trips or self-imposed lockouts issued via Purge Orders
-- messages

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reset_risk_us_equities_v_1 = {}

-- Size: Reset Risk Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reset_risk_us_equities_v_1.size =
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_status_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_reset.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.symbol.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.target_matching_unit.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_group_id.size

-- Display: Reset Risk Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reset_risk_us_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reset Risk Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reset_risk_us_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Risk Status Id: Text
  index, risk_status_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_status_id.dissect(buffer, index, packet, parent)

  -- Risk Reset: Struct of 1 fields
  index, risk_reset = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_reset.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.dissect(buffer, index, packet, parent)

  -- Symbol: Text
  index, symbol = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.symbol.dissect(buffer, index, packet, parent)

  -- Target Matching Unit: Binary
  index, target_matching_unit = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.target_matching_unit.dissect(buffer, index, packet, parent)

  -- Risk Group Id: Binary
  index, risk_group_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_group_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reset Risk Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reset_risk_us_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.reset_risk_us_equities_v_1, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reset_risk_us_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reset_risk_us_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reset_risk_us_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Cancel Inst

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mass_cancel_inst = {}

-- Size: Mass Cancel Inst
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mass_cancel_inst.size =
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mpid_filter.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.acknowledgement_style.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.lockout_instruction.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.instruction_details.size

-- Display: Mass Cancel Inst
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mass_cancel_inst.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Inst
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mass_cancel_inst.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mpid Filter: Alphanumeric
  index, mpid_filter = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mpid_filter.dissect(buffer, index, packet, parent)

  -- Acknowledgement Style: Alphanumeric
  index, acknowledgement_style = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.acknowledgement_style.dissect(buffer, index, packet, parent)

  -- Lockout Instruction: Alphanumeric
  index, lockout_instruction = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.lockout_instruction.dissect(buffer, index, packet, parent)

  -- Instruction Details: Alphanumeric
  index, instruction_details = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.instruction_details.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Inst
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mass_cancel_inst.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.mass_cancel_inst, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mass_cancel_inst.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mass_cancel_inst.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mass_cancel_inst.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Purge Orders Us Equities V 1: Request to cancel a group of orders across all of the firm's
-- sessions

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_orders_us_equities_v_1 = {}

-- Calculate size of: Purge Orders Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_orders_us_equities_v_1.size = function(buffer, offset)
  local index = 0

  index = index + cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mass_cancel_id.size

  index = index + cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.size

  index = index + cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mass_cancel_inst.size

  index = index + cboe_edgaequities_binaryorderentry_boe3_v1_0_19.symbol.size

  index = index + cboe_edgaequities_binaryorderentry_boe3_v1_0_19.target_matching_unit.size

  index = index + cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_group_id_cnt.size

  -- Calculate field size from count
  local risk_group_id_count = buffer(offset + index - 1, 1):uint()
  index = index + risk_group_id_count * 2

  return index
end

-- Display: Purge Orders Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_orders_us_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Purge Orders Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_orders_us_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mass Cancel Id: Text
  index, mass_cancel_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mass_cancel_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.dissect(buffer, index, packet, parent)

  -- Mass Cancel Inst: Struct of 4 fields
  index, mass_cancel_inst = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mass_cancel_inst.dissect(buffer, index, packet, parent)

  -- Symbol: Text
  index, symbol = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.symbol.dissect(buffer, index, packet, parent)

  -- Target Matching Unit: Binary
  index, target_matching_unit = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.target_matching_unit.dissect(buffer, index, packet, parent)

  -- Risk Group Id Cnt: Binary
  index, risk_group_id_cnt = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_group_id_cnt.dissect(buffer, index, packet, parent)

  -- Repeating: Risk Group Id
  for risk_group_id_index = 1, risk_group_id_cnt do
    index, risk_group_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_group_id.dissect(buffer, index, packet, parent, risk_group_id_index)
  end

  return index
end

-- Dissect: Purge Orders Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_orders_us_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.purge_orders_us_equities_v_1, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_orders_us_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_orders_us_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_orders_us_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Modify Order Us Equities V 1: Request to modify an order

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.modify_order_us_equities_v_1 = {}

-- Size: Modify Order Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.modify_order_us_equities_v_1.size =
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.orig_cl_ord_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.symbol.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_qty.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.price.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ord_type.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.side.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.max_floor.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.stop_px.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_orig_on_reject.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.locate_broker.size

-- Display: Modify Order Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.modify_order_us_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.modify_order_us_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Text
  index, orig_cl_ord_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.dissect(buffer, index, packet, parent)

  -- Symbol: Text
  index, symbol = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.symbol.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_qty.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.price.dissect(buffer, index, packet, parent)

  -- Ord Type: Alphanumeric
  index, ord_type = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ord_type.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.side.dissect(buffer, index, packet, parent)

  -- Max Floor: Binary
  index, max_floor = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.max_floor.dissect(buffer, index, packet, parent)

  -- Stop Px: BinaryPrice
  index, stop_px = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.stop_px.dissect(buffer, index, packet, parent)

  -- Cancel Orig On Reject: Alpha
  index, cancel_orig_on_reject = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_orig_on_reject.dissect(buffer, index, packet, parent)

  -- Locate Broker: Alpha
  index, locate_broker = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.locate_broker.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.modify_order_us_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.modify_order_us_equities_v_1, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.modify_order_us_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.modify_order_us_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.modify_order_us_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cancel Order Us Equities V 1: Request to cancel a single order

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_order_us_equities_v_1 = {}

-- Size: Cancel Order Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_order_us_equities_v_1.size =
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.orig_cl_ord_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.size

-- Display: Cancel Order Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_order_us_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Order Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_order_us_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig Cl Ord Id: Text
  index, orig_cl_ord_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Order Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_order_us_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.cancel_order_us_equities_v_1, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_order_us_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_order_us_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_order_us_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Order Short Us Equities V 1: Submission of a new order to Cboe

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.new_order_short_us_equities_v_1 = {}

-- Size: New Order Short Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.new_order_short_us_equities_v_1.size =
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.side.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_qty.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_account.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.price.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_inst.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ord_type.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.time_in_force.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.symbol.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.capacity.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.short_routing_inst.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.short_account.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_indicator.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_group_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.locate_broker.size

-- Display: New Order Short Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.new_order_short_us_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Short Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.new_order_short_us_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.side.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_qty.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_account.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.price.dissect(buffer, index, packet, parent)

  -- Exec Inst: Text
  index, exec_inst = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_inst.dissect(buffer, index, packet, parent)

  -- Ord Type: Alphanumeric
  index, ord_type = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ord_type.dissect(buffer, index, packet, parent)

  -- Time In Force: Alphanumeric
  index, time_in_force = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.time_in_force.dissect(buffer, index, packet, parent)

  -- Symbol: Text
  index, symbol = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.symbol.dissect(buffer, index, packet, parent)

  -- Capacity: Alpha
  index, capacity = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.capacity.dissect(buffer, index, packet, parent)

  -- Short Routing Inst: Text
  index, short_routing_inst = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.short_routing_inst.dissect(buffer, index, packet, parent)

  -- Short Account: Text
  index, short_account = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.short_account.dissect(buffer, index, packet, parent)

  -- Display Indicator: Alphanumeric
  index, display_indicator = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_indicator.dissect(buffer, index, packet, parent)

  -- Risk Group Id: Binary
  index, risk_group_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_group_id.dissect(buffer, index, packet, parent)

  -- Locate Broker: Alpha
  index, locate_broker = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.locate_broker.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Short Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.new_order_short_us_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.new_order_short_us_equities_v_1, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.new_order_short_us_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.new_order_short_us_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.new_order_short_us_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Prevent Match

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prevent_match = {}

-- Size: Prevent Match
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prevent_match.size =
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mtp_modifier.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unique_id_level.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.trading_group_id.size

-- Display: Prevent Match
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prevent_match.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Prevent Match
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prevent_match.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mtp Modifier: Text
  index, mtp_modifier = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.mtp_modifier.dissect(buffer, index, packet, parent)

  -- Unique Id Level: Text
  index, unique_id_level = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unique_id_level.dissect(buffer, index, packet, parent)

  -- Trading Group Id: Alphanumeric
  index, trading_group_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.trading_group_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Prevent Match
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prevent_match.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.prevent_match, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prevent_match.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prevent_match.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prevent_match.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Routing Inst

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_inst = {}

-- Size: Routing Inst
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_inst.size =
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_type.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_modifier.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_reserved.size

-- Display: Routing Inst
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_inst.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Routing Inst
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_inst.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Routing Type: Text
  index, routing_type = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_type.dissect(buffer, index, packet, parent)

  -- Routing Modifier: Text
  index, routing_modifier = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_modifier.dissect(buffer, index, packet, parent)

  -- Routing Reserved: Text
  index, routing_reserved = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_reserved.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Routing Inst
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_inst.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.routing_inst, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_inst.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_inst.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_inst.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Order Us Equities V 1: Submission of a new order to Cboe

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.new_order_us_equities_v_1 = {}

-- Size: New Order Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.new_order_us_equities_v_1.size =
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.side.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_qty.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_account.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.price.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_inst.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ord_type.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.time_in_force.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.min_qty.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.max_floor.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.symbol.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.capacity.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_inst.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.account.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_indicator.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.discretion_amount.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.peg_difference.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prevent_match.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.locate_reqd.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.expire_time.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.attributed_quote.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ext_exec_inst.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_range.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.stop_px.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.rout_strategy.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.route_delivery_method.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ex_destination.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_group_id.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cross_trade_flag.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.locate_broker.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.step_up_amount.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cmc_sessions.size

-- Display: New Order Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.new_order_us_equities_v_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.new_order_us_equities_v_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.side.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.order_qty.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.clearing_account.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.price.dissect(buffer, index, packet, parent)

  -- Exec Inst: Text
  index, exec_inst = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exec_inst.dissect(buffer, index, packet, parent)

  -- Ord Type: Alphanumeric
  index, ord_type = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ord_type.dissect(buffer, index, packet, parent)

  -- Time In Force: Alphanumeric
  index, time_in_force = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.time_in_force.dissect(buffer, index, packet, parent)

  -- Min Qty: Binary
  index, min_qty = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.min_qty.dissect(buffer, index, packet, parent)

  -- Max Floor: Binary
  index, max_floor = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.max_floor.dissect(buffer, index, packet, parent)

  -- Symbol: Text
  index, symbol = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.symbol.dissect(buffer, index, packet, parent)

  -- Capacity: Alpha
  index, capacity = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.capacity.dissect(buffer, index, packet, parent)

  -- Routing Inst: Struct of 3 fields
  index, routing_inst = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.routing_inst.dissect(buffer, index, packet, parent)

  -- Account: Text
  index, account = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.account.dissect(buffer, index, packet, parent)

  -- Display Indicator: Alphanumeric
  index, display_indicator = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_indicator.dissect(buffer, index, packet, parent)

  -- Discretion Amount: Binary
  index, discretion_amount = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.discretion_amount.dissect(buffer, index, packet, parent)

  -- Peg Difference: BinaryPrice
  index, peg_difference = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.peg_difference.dissect(buffer, index, packet, parent)

  -- Prevent Match: Struct of 3 fields
  index, prevent_match = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prevent_match.dissect(buffer, index, packet, parent)

  -- Locate Reqd: Alpha
  index, locate_reqd = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.locate_reqd.dissect(buffer, index, packet, parent)

  -- Expire Time: DateTime
  index, expire_time = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.expire_time.dissect(buffer, index, packet, parent)

  -- Attributed Quote: Alphanumeric
  index, attributed_quote = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.attributed_quote.dissect(buffer, index, packet, parent)

  -- Ext Exec Inst: Text
  index, ext_exec_inst = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ext_exec_inst.dissect(buffer, index, packet, parent)

  -- Display Range: Binary
  index, display_range = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.display_range.dissect(buffer, index, packet, parent)

  -- Stop Px: BinaryPrice
  index, stop_px = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.stop_px.dissect(buffer, index, packet, parent)

  -- Rout Strategy: Text
  index, rout_strategy = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.rout_strategy.dissect(buffer, index, packet, parent)

  -- Route Delivery Method: Text
  index, route_delivery_method = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.route_delivery_method.dissect(buffer, index, packet, parent)

  -- Ex Destination: Text
  index, ex_destination = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.ex_destination.dissect(buffer, index, packet, parent)

  -- Risk Group Id: Binary
  index, risk_group_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.risk_group_id.dissect(buffer, index, packet, parent)

  -- Cross Trade Flag: Alphanumeric
  index, cross_trade_flag = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cross_trade_flag.dissect(buffer, index, packet, parent)

  -- Locate Broker: Alpha
  index, locate_broker = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.locate_broker.dissect(buffer, index, packet, parent)

  -- Step Up Amount: ShortBinaryPrice
  index, step_up_amount = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.step_up_amount.dissect(buffer, index, packet, parent)

  -- Cmc Sessions: Text
  index, cmc_sessions = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cmc_sessions.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Us Equities V 1
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.new_order_us_equities_v_1.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.new_order_us_equities_v_1, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.new_order_us_equities_v_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.new_order_us_equities_v_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.new_order_us_equities_v_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Heartbeat: Boe3 client sends a heartbeat to indicate the connection is alive; carries no
-- payload

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.client_heartbeat = {}

-- Display: Client Heartbeat
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Logout Request: Boe3 client requests session logout; server completes any in-flight messages then
-- closes. Carries no payload

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_request = {}

-- Display: Logout Request
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_request.display = function(packet, parent, length)
  return "Logout Request"
end


-- Dissect: Logout Request
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_request.dissect = function(buffer, offset, packet, parent)
  local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_request.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Login Request Message: A Login Request message must be sent as the first message upon connection

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_request_message = {}

-- Calculate size of: Login Request Message
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_request_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_edgaequities_binaryorderentry_boe3_v1_0_19.session_id.size

  index = index + cboe_edgaequities_binaryorderentry_boe3_v1_0_19.session_sub_id.size

  index = index + cboe_edgaequities_binaryorderentry_boe3_v1_0_19.password.size

  index = index + cboe_edgaequities_binaryorderentry_boe3_v1_0_19.replay_instruction.size

  index = index + cboe_edgaequities_binaryorderentry_boe3_v1_0_19.number_of_units.size

  -- Calculate field size from count
  local unit_sequence_count = buffer(offset + index - 1, 1):uint()
  index = index + unit_sequence_count * 5

  return index
end

-- Display: Login Request Message
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Message
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: 4 Byte Ascii String Nullable
  index, session_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.session_id.dissect(buffer, index, packet, parent)

  -- Session Sub Id: 4 Byte Ascii String Nullable
  index, session_sub_id = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.session_sub_id.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String Nullable
  index, password = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.password.dissect(buffer, index, packet, parent)

  -- Replay Instruction: 1 Byte Ascii String Enum with 3 values
  index, replay_instruction = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.replay_instruction.dissect(buffer, index, packet, parent)

  -- Number Of Units: 1 Byte Unsigned Fixed Width Integer
  index, number_of_units = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.number_of_units.dissect(buffer, index, packet, parent)

  -- Repeating: Unit Sequence
  for unit_sequence_index = 1, number_of_units do
    index, unit_sequence = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.unit_sequence.dissect(buffer, index, packet, parent, unit_sequence_index)
  end

  return index
end

-- Dissect: Login Request Message
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.login_request_message, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Firm Message: Branch

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_message = {}

-- Dissect: Firm Message
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_message.dissect = function(buffer, offset, packet, parent, firm_message_type)
  -- Dissect Login Request Message
  if firm_message_type == 1 then
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.login_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Logout Request
  if firm_message_type == 2 then
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.logout_request.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Client Heartbeat
  if firm_message_type == 3 then
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.client_heartbeat.dissect(buffer, offset, packet, parent)
  end
  -- Dissect New Order Us Equities V 1
  if firm_message_type == 0x0FA1 then
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.new_order_us_equities_v_1.dissect(buffer, offset, packet, parent)
  end
  -- Dissect New Order Short Us Equities V 1
  if firm_message_type == 0x0FA6 then
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.new_order_short_us_equities_v_1.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Cancel Order Us Equities V 1
  if firm_message_type == 0x0FA3 then
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.cancel_order_us_equities_v_1.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Modify Order Us Equities V 1
  if firm_message_type == 0x0FA2 then
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.modify_order_us_equities_v_1.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Purge Orders Us Equities V 1
  if firm_message_type == 0x0FA5 then
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.purge_orders_us_equities_v_1.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Reset Risk Us Equities V 1
  if firm_message_type == 0x0FA4 then
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reset_risk_us_equities_v_1.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Firm Message Header: Message header of a packet sent by the firm

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_message_header = {}

-- Size: Firm Message Header
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_message_header.size =
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.start_of_message.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.message_length.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_message_type.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.matching_unit.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reserved_field.size + 
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.sequence_number.size

-- Display: Firm Message Header
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Firm Message Header
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Start Of Message: 2 Byte Unsigned Fixed Width Integer
  index, start_of_message = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.start_of_message.dissect(buffer, index, packet, parent)

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.message_length.dissect(buffer, index, packet, parent)

  -- Firm Message Type: 2 Byte Unsigned Fixed Width Integer Enum with 9 values
  index, firm_message_type = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_message_type.dissect(buffer, index, packet, parent)

  -- Matching Unit: 1 Byte Unsigned Fixed Width Integer
  index, matching_unit = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.matching_unit.dissect(buffer, index, packet, parent)

  -- Reserved Field: 1 Byte
  if show.padding then
    index, reserved_field = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reserved_field.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgaequities_binaryorderentry_boe3_v1_0_19.reserved_field.size
  end

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Firm Message Header
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.fields.firm_message_header, buffer(offset, 0))
    local index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Firm Packet: Binary Order Entry Tcp Packet sent by the firm

cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_packet = {}

-- Verify required size of Tcp packet
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_message_header.size
end

-- Dissect Firm Packet
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Firm Message Header: Struct of 6 fields
  index, firm_message_header = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Firm Message Type
  local firm_message_type = buffer(index - 8, 2):le_uint()

  -- Firm Message: Runtime Type with 9 branches
  index = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_message.dissect(buffer, index, packet, parent, firm_message_type)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.init()
end

-- Connection roles for Cboe EdgaEquities BinaryOrderEntry Boe3 1.0.19: Firm is the initiator, Exchange is the acceptor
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
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.role = function(packet, buffer)
  if omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.acceptor_port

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
    if buffer ~= nil and not cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_packet.fingerprint(buffer) and cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.prefs.swap_sides then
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
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Cboe EdgaEquities BinaryOrderEntry Boe3 1.0.19
function omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.name

  local role = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.role(packet, buffer)

  if role == "initiator" then
    local length = buffer:len()
    local index = 0

    -- Dissect each message the segment carries
    while index < length do
      local remaining = length - index

      -- The message length lives in the header: wait for the header before reading it
      if remaining < cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_message_header.size then
        packet.desegment_offset = index
        packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
        return length
      end

      local size = buffer(index + 2, 2):le_uint() + 2
      -- Stop where the size cannot hold what it is read from: no message after it can be found
      if size < 12 then
        parent:add_proto_expert_info(omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.experts.message_length_too_small, "Firm Packet of "..size.." bytes ends inside its Firm Message Header")
        return length
      end

      -- A message split across segments: ask TCP for exactly the bytes still missing
      if remaining < size then
        packet.desegment_offset = index
        packet.desegment_len = size - remaining
        return length
      end

      local protocol = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19, buffer(index, size), omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.description, "("..size.." Bytes)")
      cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_packet.dissect(buffer(index, size):tvb(), packet, protocol)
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
    if remaining < cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_message_header.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index + 2, 2):le_uint() + 2
    -- Stop where the size cannot hold what it is read from: no message after it can be found
    if size < 12 then
      parent:add_proto_expert_info(omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.experts.message_length_too_small, "Exchange Packet of "..size.." bytes ends inside its Exchange Message Header")
      return length
    end

    -- A message split across segments: ask TCP for exactly the bytes still missing
    if remaining < size then
      packet.desegment_offset = index
      packet.desegment_len = size - remaining
      return length
    end

    local protocol = tree.add(parent, omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19, buffer(index, size), omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.description, "("..size.." Bytes)")
    cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_packet.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Firm Packet: would its message dispatch accept this frame?
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_packet.fingerprint = function(buffer)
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

  -- New Order Us Equities V 1
  if firm_message_type == 0x0FA1 then
    return true
  end

  -- New Order Short Us Equities V 1
  if firm_message_type == 0x0FA6 then
    return true
  end

  -- Cancel Order Us Equities V 1
  if firm_message_type == 0x0FA3 then
    return true
  end

  -- Modify Order Us Equities V 1
  if firm_message_type == 0x0FA2 then
    return true
  end

  -- Purge Orders Us Equities V 1
  if firm_message_type == 0x0FA5 then
    return true
  end

  -- Reset Risk Us Equities V 1
  if firm_message_type == 0x0FA4 then
    return true
  end

  return false
end

-- Fingerprint of Exchange Packet: would its message dispatch accept this frame?
cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_packet.fingerprint = function(buffer)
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

  -- Order Acknowledgement Us Equities V 1
  if exchange_message_type == 0x1195 then
    return true
  end

  -- Order Rejected Us Equities V 1
  if exchange_message_type == 0x1196 then
    return true
  end

  -- Order Modified Us Equities V 1
  if exchange_message_type == 0x1197 then
    return true
  end

  -- Order Restated Us Equities V 1
  if exchange_message_type == 0x1199 then
    return true
  end

  -- Modify Rejected Us Equities V 1
  if exchange_message_type == 0x1198 then
    return true
  end

  -- Order Cancelled Us Equities V 1
  if exchange_message_type == 0x119A then
    return true
  end

  -- Cancel Rejected Us Equities V 1
  if exchange_message_type == 0x119B then
    return true
  end

  -- Order Execution Us Equities V 1
  if exchange_message_type == 0x119C then
    return true
  end

  -- Trade Cancel Correct Us Equities V 1
  if exchange_message_type == 0x119D then
    return true
  end

  -- Purge Rejected Us Equities V 1
  if exchange_message_type == 0x11A0 then
    return true
  end

  -- Reset Risk Acknowledgement Us Equities V 1
  if exchange_message_type == 0x119E then
    return true
  end

  -- Purge Acknowledgement Us Equities V 1
  if exchange_message_type == 0x119F then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe EdgaEquities BinaryOrderEntry Boe3 1.0.19 (Tcp)
local function omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp firm packet message dispatch
  if not cboe_edgaequities_binaryorderentry_boe3_v1_0_19.firm_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19
  omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Cboe EdgaEquities BinaryOrderEntry Boe3 1.0.19 (Tcp)
local function omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp exchange packet message dispatch
  if not cboe_edgaequities_binaryorderentry_boe3_v1_0_19.exchange_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19
  omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Cboe EdgaEquities BinaryOrderEntry Boe3 1.0.19 (Tcp): apply the heuristic of the sender's connection role
local function omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19_tcp_heuristic(buffer, packet, parent)
  local role = cboe_edgaequities_binaryorderentry_boe3_v1_0_19.role(packet)
  local initiator = omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19_tcp_initiator_heuristic
  local acceptor = omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  cboe_edgaequities_binaryorderentry_boe3_v1_0_19.swap(packet)

  return false
end

-- Register Heuristics for Cboe EdgaEquities BinaryOrderEntry Boe3 1.0.19
omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19:register_heuristic("tcp", omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19_tcp_heuristic)

-- Register Cboe EdgaEquities BinaryOrderEntry Boe3 1.0.19 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_cboe_edgaequities_binaryorderentry_boe3_v1_0_19)
