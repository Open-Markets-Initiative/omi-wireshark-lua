-----------------------------------------------------------------------
-- Cboe CfeFutures BinaryOrderEntry Boe3 v1.1.38 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 1.1.38
--   Publication: Tuesday, September 29, 2026
--   Model: Cboe.CfeFutures.BinaryOrderEntry.Boe3.v1.1.38
--   Specification: technical-specifications-cboe-titanium-cboe-futures-exchange-boev3-specification.pdf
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

-- Cboe CfeFutures BinaryOrderEntry Boe3 1.1.38 Protocol
local omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38 = Proto("Omi.Cboe.CfeFutures.BinaryOrderEntry.Boe3.v1.1.38", "Cboe CfeFutures BinaryOrderEntry Boe3 1.1.38")

-- Protocol table
local cboe_cfefutures_binaryorderentry_boe3_v1_1_38 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe CfeFutures BinaryOrderEntry Boe3 1.1.38 Fields
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.account = ProtoField.new("Account", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.account", ftypes.STRING, nil, nil, nil, "Unique account identifier associated with an order")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.acknowledgement_style = ProtoField.new("Acknowledgement Style", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.acknowledgementstyle", ftypes.STRING)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.base_liquidity_indicator = ProtoField.new("Base Liquidity Indicator", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.baseliquidityindicator", ftypes.STRING, nil, nil, nil, "Indicates whether the trade added or removed liquidity")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.cancel_orig_on_reject = ProtoField.new("Cancel Orig On Reject", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.cancelorigonreject", ftypes.STRING, nil, nil, nil, "Cancel original on reject")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.cancel_reason = ProtoField.new("Cancel Reason", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.cancelreason", ftypes.STRING)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.cancel_reject_reason = ProtoField.new("Cancel Reject Reason", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.cancelrejectreason", ftypes.STRING)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.cancelled_order_count = ProtoField.new("Cancelled Order Count", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.cancelledordercount", ftypes.UINT32, nil, nil, nil, "Number of orders cancelled")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.capacity = ProtoField.new("Capacity", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.capacity", ftypes.STRING)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.cl_ord_id = ProtoField.new("Cl Ord Id", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.clordid", ftypes.STRING, nil, nil, nil, "Unique Id chosen by the client")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.clearing_account = ProtoField.new("Clearing Account", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.clearingaccount", ftypes.STRING, nil, nil, nil, "Supplemental identifier")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.clearing_firm = ProtoField.new("Clearing Firm", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.clearingfirm", ftypes.STRING, nil, nil, nil, "EFID that will clear the trade")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.clearing_firm_filter = ProtoField.new("Clearing Firm Filter", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.clearingfirmfilter", ftypes.STRING)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.clearing_price = ProtoField.new("Clearing Price", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.clearingprice", ftypes.DOUBLE, nil, nil, nil, "Price as sent to clearing after applying post-close conversions to the original LastPx value")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.clearing_size = ProtoField.new("Clearing Size", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.clearingsize", ftypes.UINT32, nil, nil, nil, "Size to clear with OCC")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.clearing_symbol = ProtoField.new("Clearing Symbol", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.clearingsymbol", ftypes.STRING, nil, nil, nil, "Symbol as sent to clearing; after applying post-close conversions to the original Symbol")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.client_sequence = ProtoField.new("Client Sequence", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.clientsequence", ftypes.UINT32, nil, nil, nil, "Last inbound (TPH to CFE) message sequence number processed by CFE on this port.")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.cmta_number = ProtoField.new("Cmta Number", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.cmtanumber", ftypes.UINT32, nil, nil, nil, "CMTA Number of the firm that will clear the trade")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.complex_instrument_reject_reason = ProtoField.new("Complex Instrument Reject Reason", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.complexinstrumentrejectreason", ftypes.STRING)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.corrected_price = ProtoField.new("Corrected Price", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.correctedprice", ftypes.DOUBLE, nil, nil, nil, "For trade corrections, this is the new trade price")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.country_code = ProtoField.new("Country Code", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.countrycode", ftypes.STRING, nil, nil, nil, "Identifies the country code of the person or system submitting the order using the ISO 3166 two-character code")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.cti_code = ProtoField.new("Cti Code", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.cticode", ftypes.STRING)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.cum_qty = ProtoField.new("Cum Qty", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.cumqty", ftypes.UINT32, nil, nil, nil, "Total quantity filled")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.cust_order_handling_inst = ProtoField.new("Cust Order Handling Inst", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.custorderhandlinginst", ftypes.STRING, nil, nil, nil, "Execution source code provided during order entry to describe broker service")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.custom_group_id = ProtoField.new("Custom Group Id", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.customgroupid", ftypes.UINT16, nil, nil, nil, "Used to group orders for use in mass cancels where multiple orders can be cancelled by specifying a list of CustomGroupIds")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.custom_group_id_cnt = ProtoField.new("Custom Group Id Cnt", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.customgroupidcnt", ftypes.UINT8, nil, nil, nil, "Number of repeating CustomGroupId’s included in this message")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.exchange_message_type = ProtoField.new("Message Type", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.exchangemessagetype", ftypes.UINT16, nil, nil, nil, "type of message")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.exec_id = ProtoField.new("Exec Id", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.execid", ftypes.UINT64, nil, nil, nil, "Sent to the OCC in the Trade Id field")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.exec_ref_id = ProtoField.new("Exec Ref Id", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.execrefid", ftypes.UINT64, nil, nil, nil, "Refers to the ExecId of the fill being cancelled or corrected")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.expire_time_utc = ProtoField.new("Expire Time", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.expiretime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Required for TimeInForce = 6 orders, specifies the date-time (in UTC) that the order expires")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.expire_time = ProtoField.new("Expire Time", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.expiretime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Required for TimeInForce = 6 orders, specifies the date-time (in UTC) that the order expires")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.fee_code = ProtoField.new("Fee Code", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.feecode", ftypes.STRING, nil, nil, nil, "Indicates fee associated with an execution")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.firm_message_type = ProtoField.new("Message Type", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.firmmessagetype", ftypes.UINT16, nil, nil, nil, "type of message")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.frequent_trader_id = ProtoField.new("Frequent Trader Id", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.frequenttraderid", ftypes.STRING, nil, nil, nil, "Supplemental customer identifier used for billing related programs")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.gtc_order_filter = ProtoField.new("Gtc Order Filter", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.gtcorderfilter", ftypes.STRING)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.instruction_details = ProtoField.new("Instruction Details", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.instructiondetails", ftypes.STRING, nil, nil, nil, "Gtc Order Filter")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.instrument_type_filter = ProtoField.new("Instrument Type Filter", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.instrumenttypefilter", ftypes.STRING)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.last_px = ProtoField.new("Last Px", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.lastpx", ftypes.DOUBLE, nil, nil, nil, "Price of this fill")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.last_shares = ProtoField.new("Last Shares", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.lastshares", ftypes.UINT32, nil, nil, nil, "Executed contracts quantity")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.leaves_qty = ProtoField.new("Leaves Qty", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.leavesqty", ftypes.UINT32, nil, nil, nil, "Quantity still open for further execution")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.leg_cnt = ProtoField.new("Leg Cnt", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.legcnt", ftypes.UINT8, nil, nil, nil, "For complex orders, the number of legs of the complex instrument specified in the Symbol field")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.leg_position_effect = ProtoField.new("Leg Position Effect", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.legpositioneffect", ftypes.STRING, nil, nil, nil, "Indicates status of client position in the option for this leg")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.leg_ratio_qty = ProtoField.new("Leg Ratio Qty", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.legratioqty", ftypes.UINT32, nil, nil, nil, "Ratio of number of contracts in this leg per order quantity")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.leg_side = ProtoField.new("Leg Side", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.legside", ftypes.STRING, nil, nil, nil, "Side")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.leg_symbol = ProtoField.new("Leg Symbol", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.legsymbol", ftypes.STRING, nil, nil, nil, "The symbol id for the Simple Options on Futures instrument")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.lockout_instruction = ProtoField.new("Lockout Instruction", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.lockoutinstruction", ftypes.STRING)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.lockout_reset = ProtoField.new("Lockout Reset", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.lockoutreset", ftypes.STRING, nil, nil, nil, "One lockout to reset; codes may be combined, in any order")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.login_response_status = ProtoField.new("Login Response Status", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.loginresponsestatus", ftypes.STRING, nil, nil, nil, "Accepted, or the reason for the rejection.")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.login_response_text = ProtoField.new("Login Response Text", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.loginresponsetext", ftypes.STRING, nil, nil, nil, "Human-readable text with additional information about the reason for rejection. ASCII NUL (0x00) filled on the right, if necessary.")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.logout_reason = ProtoField.new("Logout Reason", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.logoutreason", ftypes.STRING, nil, nil, nil, "reason for the logout")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.logout_reason_text = ProtoField.new("Logout Reason Text", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.logoutreasontext", ftypes.STRING, nil, nil, nil, "Human-readable text with additional information about the reason for logout")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.manual_order_indicator = ProtoField.new("Manual Order Indicator", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.manualorderindicator", ftypes.STRING, nil, nil, nil, "Y=Manual order entry N =Automated order entry")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.mapped_symbol = ProtoField.new("Mapped Symbol", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.mappedsymbol", ftypes.STRING, nil, nil, nil, "The instrument's mapped symbol, or its product's name")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.mass_cancel_id = ProtoField.new("Mass Cancel Id", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.masscancelid", ftypes.STRING, nil, nil, nil, "User-defined identifier of the mass cancel or purge request")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.mass_cancel_inst = ProtoField.new("Mass Cancel Inst", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.masscancelinst", ftypes.STRING)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.mass_cancel_reject_reason = ProtoField.new("Mass Cancel Reject Reason", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.masscancelrejectreason", ftypes.STRING, nil, nil, nil, "Reason for the mass cancel rejection")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.matching_unit = ProtoField.new("Matching Unit", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.matchingunit", ftypes.UINT8, nil, nil, nil, "The matching unit which created this message. Matching units in BOE correspond to matching units on Multicast PITCH")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.maturity_date = ProtoField.new("Maturity Date", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.maturitydate", ftypes.UINT32, nil, nil, nil, "used to specify the expiration date of the symbol within the specified product class")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.message_length = ProtoField.new("Message Length", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.messagelength", ftypes.UINT16, nil, nil, nil, "Number of bytes for the message, including this field but not including the two bytes of the StartOfMessage field")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.min_qty = ProtoField.new("Min Qty", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.minqty", ftypes.UINT32, nil, nil, nil, "Minimum fill quantity for IOC orders")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.modify_reject_reason = ProtoField.new("Modify Reject Reason", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.modifyrejectreason", ftypes.STRING, nil, nil, nil, "SeeOrder Reason Codes on page 174")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.mtp_modifier = ProtoField.new("Mtp Modifier", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.mtpmodifier", ftypes.STRING, nil, nil, nil, "Instrument type filter")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.multileg_reporting_type = ProtoField.new("Multileg Reporting Type", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.multilegreportingtype", ftypes.STRING, nil, nil, nil, "Present on Order Execution and TAS Restatement messages representing either Spread orders or Simple orders that are part Spread execution")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.no_of_complex_instruments = ProtoField.new("No Of Complex Instruments", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.noofcomplexinstruments", ftypes.UINT32, nil, nil, nil, "Number of complex instruments")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.number_of_units = ProtoField.new("Number Of Units", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.numberofunits", ftypes.UINT8, nil, nil, nil, "The number (possibly 0) of unit/sequence pairs to follow, one per unit from which the TPH has received messages over this port. The value must be 0 or 1 since all BOEv3 ports are associated to a single unit.")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.oeo_id = ProtoField.new("Oeo Id", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.oeoid", ftypes.STRING, nil, nil, nil, "Identifies the Order Entry Operator responsible for this message")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.open_close = ProtoField.new("Open Close", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.openclose", ftypes.STRING, nil, nil, nil, "Indicates status of client position in a trade resulting from the order")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.option_leg = ProtoField.new("Option Leg", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.optionleg", ftypes.STRING)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.ord_type = ProtoField.new("Ord Type", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.ordtype", ftypes.STRING, nil, nil, nil, "Order type")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.order_id = ProtoField.new("Order Id", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.orderid", ftypes.UINT64, nil, nil, nil, "Order identifier supplied by CFE")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.order_qty = ProtoField.new("Order Qty", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.orderqty", ftypes.UINT32, nil, nil, nil, "Order quantity")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.order_reject_reason = ProtoField.new("Order Reject Reason", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.orderrejectreason", ftypes.STRING, nil, nil, nil, "Reason for the order rejection")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.orig_cl_ord_id = ProtoField.new("Orig Cl Ord Id", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.origclordid", ftypes.STRING, nil, nil, nil, "The ClOrdId of the original order")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.orig_time_utc = ProtoField.new("Orig Time", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.origtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The date and time of the original trade, in GMT")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.orig_time = ProtoField.new("Orig Time", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.origtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The date and time of the original trade, in GMT")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.password = ProtoField.new("Password", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.password", ftypes.STRING, nil, nil, nil, "The password associated with the SessionId and SessionSubId.")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.pending_status = ProtoField.new("Pending Status", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.pendingstatus", ftypes.STRING, nil, nil, nil, "Field is provided as a convenience to determine whether an Order Execution message is a preliminary notification representing a pending trade")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.prevent_match = ProtoField.new("Prevent Match", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.preventmatch", ftypes.STRING)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.price = ProtoField.new("Price", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.price", ftypes.DOUBLE, nil, nil, nil, "Limit price")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.product_name = ProtoField.new("Product Name", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.productname", ftypes.STRING, nil, nil, nil, "Used to specify product class (e")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.purge_reject_reason = ProtoField.new("Purge Reject Reason", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.purgerejectreason", ftypes.STRING, nil, nil, nil, "Reason for the purge rejection")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_cnt = ProtoField.new("Quote Cnt", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.quotecnt", ftypes.UINT8, nil, nil, nil, "Number of repeating groups included in this message")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_reject_reason = ProtoField.new("Quote Reject Reason", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.quoterejectreason", ftypes.STRING, nil, nil, nil, "Reason for the quote rejection")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_result = ProtoField.new("Quote Result", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.quoteresult", ftypes.STRING, nil, nil, nil, "Result of the quote request")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_symbol = ProtoField.new("Quote Symbol", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.quotesymbol", ftypes.STRING, nil, nil, nil, "CFE native identifier of the instrument being quoted")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_update_acknowledgement_group = ProtoField.new("Quote Update Acknowledgement Group", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.quoteupdateacknowledgementgroup", ftypes.STRING)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_update_group = ProtoField.new("Quote Update Group", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.quoteupdategroup", ftypes.STRING)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_update_id = ProtoField.new("Quote Update Id", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.quoteupdateid", ftypes.STRING, nil, nil, nil, "Id chosen by the client")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_update_option_group = ProtoField.new("Quote Update Option Group", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.quoteupdateoptiongroup", ftypes.STRING)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.replay_unspecified_unit = ProtoField.new("Replay Unspecified Unit", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.replayunspecifiedunit", ftypes.STRING, nil, nil, nil, "Controls replay behavior for unknown units.")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.request_received_time_utc = ProtoField.new("Request Received Time", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.requestreceivedtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The earliest timestamp, populated with nanosecond precision, recorded by CFE of the corresponding inbound message being acknowledged")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.request_received_time = ProtoField.new("Request Received Time", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.requestreceivedtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The earliest timestamp, populated with nanosecond precision, recorded by CFE of the corresponding inbound message being acknowledged")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.reserved_field = ProtoField.new("Reserved Field", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.reservedfield", ftypes.BYTES, nil, nil, nil, "Reserved header field")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.restatement_reason = ProtoField.new("Restatement Reason", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.restatementreason", ftypes.STRING, nil, nil, nil, "The reason for this Quote Restated message")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.risk_reset = ProtoField.new("Risk Reset", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.riskreset", ftypes.STRING)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.risk_reset_result = ProtoField.new("Risk Reset Result", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.riskresetresult", ftypes.STRING, nil, nil, nil, "Result of risk rest")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.risk_status_id = ProtoField.new("Risk Status Id", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.riskstatusid", ftypes.STRING, nil, nil, nil, "Unique identifier for this Reset Risk request")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.secondary_exec_id = ProtoField.new("Secondary Exec Id", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.secondaryexecid", ftypes.UINT64, nil, nil, nil, "Indicates whether an execution is a spread or a simple instrument execution that is part of a spread trade")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.security_desc = ProtoField.new("Security Desc", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.securitydesc", ftypes.STRING, nil, nil, nil, "The Options on Futures identifier name")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.security_type = ProtoField.new("Security Type", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.securitytype", ftypes.STRING, nil, nil, nil, "6th character: Security Type")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.sequence_number = ProtoField.new("Sequence Number", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.sequencenumber", ftypes.UINT32, nil, nil, nil, "Last Received Sequence number for the unit.")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.session_id = ProtoField.new("Session Id", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.sessionid", ftypes.STRING, nil, nil, nil, "Session Id as supplied by CFE")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.session_sub_id = ProtoField.new("Session Sub Id", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.sessionsubid", ftypes.STRING, nil, nil, nil, "Session Sub Id as supplied by CFE")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.side = ProtoField.new("Side", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.side", ftypes.STRING)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.size_modifier = ProtoField.new("Size Modifier", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.sizemodifier", ftypes.STRING, nil, nil, nil, "Controls the behavior of the quote OrderQty field")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.start_of_message = ProtoField.new("Start Of Message", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.startofmessage", ftypes.UINT16, nil, nil, nil, "B0 E3 (58288)")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.stop_px = ProtoField.new("Stop Px", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.stoppx", ftypes.DOUBLE, nil, nil, nil, "Stop price")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.sub_liquidity_indicator = ProtoField.new("Sub Liquidity Indicator", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.subliquidityindicator", ftypes.STRING, nil, nil, nil, "Additional information about the liquidity of an order")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.symbol = ProtoField.new("Symbol", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.symbol", ftypes.STRING, nil, nil, nil, "Simple Instruments can be specified by providing the mapped symbol format in the Symbol field or by providing the product name (e")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.symbol_fill = ProtoField.new("Symbol Fill", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.symbolfill", ftypes.STRING, nil, nil, nil, "The two bytes that fill a symbol's eight")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.text = ProtoField.new("Text", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.text", ftypes.STRING, nil, nil, nil, "Human readable text with more information")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.time_in_force = ProtoField.new("Time In Force", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.timeinforce", ftypes.STRING)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.trade_date = ProtoField.new("Trade Date", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.tradedate", ftypes.UINT32, nil, nil, nil, "Business date of the execution")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.trading_group_id = ProtoField.new("Trading Group Id", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.tradinggroupid", ftypes.STRING)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.transaction_time_utc = ProtoField.new("Transaction Time", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.transactiontime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time the event occurred in the CFE Matching Engine (not the time the message was sent)")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.transaction_time = ProtoField.new("Transaction Time", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.transactiontime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time the event occurred in the CFE Matching Engine (not the time the message was sent)")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.unique_id_level = ProtoField.new("Unique Id Level", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.uniqueidlevel", ftypes.STRING, nil, nil, nil, "Gtc Order Filter")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.unit_number = ProtoField.new("Unit Number", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.unitnumber", ftypes.UINT8, nil, nil, nil, "A unit number.")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.unit_sequence = ProtoField.new("Unit Sequence", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.unitsequence", ftypes.STRING)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.working_price = ProtoField.new("Working Price", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.workingprice", ftypes.DOUBLE, nil, nil, nil, "The price at which the quote is working on the order book")

-- Cboe CfeFutures BinaryOrderEntry Boe3 1.1.38 Framing
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.exchange_message_header = ProtoField.new("Message Header", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.exchangemessageheader", ftypes.STRING, nil, nil, nil, "Message header of a packet sent by the exchange")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.exchange_packet = ProtoField.new("Packet", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.exchangepacket", ftypes.STRING, nil, nil, nil, "Binary Order Entry Tcp Packet sent by the exchange")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.firm_message_header = ProtoField.new("Message Header", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.firmmessageheader", ftypes.STRING, nil, nil, nil, "Message header of a packet sent by the firm")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.firm_packet = ProtoField.new("Packet", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.firmpacket", ftypes.STRING, nil, nil, nil, "Binary Order Entry Tcp Packet sent by the firm")

-- Cboe CfeFutures BinaryOrderEntry 1.1.38 Application Messages
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.cancel_order = ProtoField.new("Cancel Order", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.cancelorder", ftypes.STRING, nil, nil, nil, "Request to cancel a single order or quote")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.cancel_rejected = ProtoField.new("Cancel Rejected", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.cancelrejected", ftypes.STRING, nil, nil, nil, "A Cancel Rejected message is sent in response to a Cancel Order message to indicate that the cancellation cannot occur")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.mass_cancel_acknowledgement = ProtoField.new("Mass Cancel Acknowledgement", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.masscancelacknowledgement", ftypes.STRING, nil, nil, nil, "A Mass Cancel Acknowledgment is an unsequenced message sent when a Cancel Order or Purge Orders message requesting a mass cancellation has completed cancelling all individual orders")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.mass_cancel_order = ProtoField.new("Mass Cancel Order", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.masscancelorder", ftypes.STRING, nil, nil, nil, "A Mass Cancel Order message is a request to cancel a group of orders or quotes")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.mass_cancel_rejected = ProtoField.new("Mass Cancel Rejected", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.masscancelrejected", ftypes.STRING, nil, nil, nil, "A Mass Cancel Rejected message is sent in response to a Mass Cancel Order message to indicate that the mass cancellation cannot occur")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.modify_order = ProtoField.new("Modify Order", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.modifyorder", ftypes.STRING, nil, nil, nil, "Request to modify an order")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.modify_rejected = ProtoField.new("Modify Rejected", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.modifyrejected", ftypes.STRING, nil, nil, nil, "Modify Rejected messages are sent in response to a Modify Order for an order which cannot be modified")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.new_complex_instrument_accepted_option = ProtoField.new("New Complex Instrument Accepted Option", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.newcomplexinstrumentacceptedoption", ftypes.STRING, nil, nil, nil, "The New Complex Instrument Acceptedmessage indicates acceptance of a complex strategy")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.new_complex_instrument_option = ProtoField.new("New Complex Instrument Option", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.newcomplexinstrumentoption", ftypes.STRING, nil, nil, nil, "A New Complex Instrument message is used to request that the system create a complex strategy")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.new_complex_instrument_rejected_option = ProtoField.new("New Complex Instrument Rejected Option", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.newcomplexinstrumentrejectedoption", ftypes.STRING, nil, nil, nil, "The New Complex Instrument Rejected indicates that a requested complex strategy has been rejected")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.new_order = ProtoField.new("New Order", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.neworder", ftypes.STRING, nil, nil, nil, "New order futures message")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.new_order_option = ProtoField.new("New Order Option", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.neworderoption", ftypes.STRING, nil, nil, nil, "New order option on futures message")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.order_acknowledgement = ProtoField.new("Order Acknowledgement", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.orderacknowledgement", ftypes.STRING, nil, nil, nil, "Order Acknowledgement messages are sent in response to a new order message")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.order_acknowledgement_option = ProtoField.new("Order Acknowledgement Option", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.orderacknowledgementoption", ftypes.STRING, nil, nil, nil, "Order Acknowledgement messages are sent in response to a new order message")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.order_cancelled = ProtoField.new("Order Cancelled", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.ordercancelled", ftypes.STRING, nil, nil, nil, "Order Cancelled message")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.order_execution = ProtoField.new("Order Execution", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.orderexecution", ftypes.STRING, nil, nil, nil, "AnOrder Executionis sent for each fill on an order")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.order_execution_option = ProtoField.new("Order Execution Option", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.orderexecutionoption", ftypes.STRING, nil, nil, nil, "An Order Execution is sent for each fill on an order")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.order_modified = ProtoField.new("Order Modified", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.ordermodified", ftypes.STRING, nil, nil, nil, "Order Modified messages are sent in response to a Modify Order to indicate that the orderhas been successfully modified")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.order_rejected = ProtoField.new("Order Rejected", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.orderrejected", ftypes.STRING, nil, nil, nil, "Order Rejected messages are sent in response to a New Order which must be rejected")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.purge_acknowledgement = ProtoField.new("Purge Acknowledgement", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.purgeacknowledgement", ftypes.STRING, nil, nil, nil, "A Purge Acknowledgment is an unsequenced message sent when a Purge Orders message requesting an order purge has completed cancelling all individual orders")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.purge_orders = ProtoField.new("Purge Orders", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.purgeorders", ftypes.STRING, nil, nil, nil, "Request to cancel a group of orders or quotes across all the TPH's sessions for that port’s matching unit")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.purge_rejected = ProtoField.new("Purge Rejected", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.purgerejected", ftypes.STRING, nil, nil, nil, "A Purge Rejected message is sent in response to a Purge Orders message to indicate that the mass cancellation cannot occur")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_cancelled = ProtoField.new("Quote Cancelled", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.quotecancelled", ftypes.STRING, nil, nil, nil, "A Quote Cancelled message will be sent to indicate an unsolicited cancellation of a quote entered with a Quote Update message")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_execution = ProtoField.new("Quote Execution", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.quoteexecution", ftypes.STRING, nil, nil, nil, "A Quote Execution message is used to indicate an execution has occurred on a resting quote")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_restated = ProtoField.new("Quote Restated", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.quoterestated", ftypes.STRING, nil, nil, nil, "Quote Restatedmessages are sent to inform the TPH that an order has been asynchronously modified for some reason by CFE")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_update = ProtoField.new("Quote Update", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.quoteupdate", ftypes.STRING, nil, nil, nil, "Request to enter or update one or more quotes")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_update_acknowledgement = ProtoField.new("Quote Update Acknowledgement", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.quoteupdateacknowledgement", ftypes.STRING, nil, nil, nil, "Quote Update Acknowledgment messages are sent in response to a Quote Update or Quote Update Option message")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_update_option = ProtoField.new("Quote Update Option", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.quoteupdateoption", ftypes.STRING, nil, nil, nil, "Request to enter or update one or more option quotes")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_update_rejected = ProtoField.new("Quote Update Rejected", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.quoteupdaterejected", ftypes.STRING, nil, nil, nil, "Quote Update Rejected messages are sent in response to a Quote Update or Quote Update Option message when the entire quote block is rejected by the order handler")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.reset_risk = ProtoField.new("Reset Risk", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.resetrisk", ftypes.STRING, nil, nil, nil, "Reset or release Firm/EFID, Product, or Custom Group Id level lockout conditions resulting from risk profile trips or self-imposed lockouts issued viaMass Cancel Order or Purge Orders messages")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.reset_risk_acknowledgement = ProtoField.new("Reset Risk Acknowledgement", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.resetriskacknowledgement", ftypes.STRING, nil, nil, nil, "Response to a Reset Risk request")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.tas_quote_restatement = ProtoField.new("Tas Quote Restatement", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.tasquoterestatement", ftypes.STRING, nil, nil, nil, "A TAS Quote Restatement is sent post-settlement time for each TAS quote execution during the associated business day to communicate the updated Price and Symbol associated with the cleared execution")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.tas_restatement = ProtoField.new("Tas Restatement", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.tasrestatement", ftypes.STRING, nil, nil, nil, "A Tas Restatement is sent post-settlement time for each TAS execution during the associated business day to communicate the updated Price and Symbol associated with the cleared execution")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.trade_cancel_correct = ProtoField.new("Trade Cancel Correct", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.tradecancelcorrect", ftypes.STRING, nil, nil, nil, "Used to provide notification that a trade has been cancelled or corrected")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.trade_cancel_correct_option = ProtoField.new("Trade Cancel Correct Option", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.tradecancelcorrectoption", ftypes.STRING, nil, nil, nil, "Used to provide notification that an option trade has been cancelled or corrected")

-- Cboe CfeFutures BinaryOrderEntry 1.1.38 Session Messages
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.clientheartbeat", ftypes.BYTES, nil, nil, nil, "Boe3 client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.login_request_message = ProtoField.new("Login Request Message", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.loginrequestmessage", ftypes.STRING, nil, nil, nil, "A Login Request message must be sent as the first message upon connection")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.login_response_message = ProtoField.new("Login Response Message", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.loginresponsemessage", ftypes.STRING, nil, nil, nil, "A Login Response message is sent in response to a Login Request message")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.logout_request = ProtoField.new("Logout Request", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.logoutrequest", ftypes.BYTES, nil, nil, nil, "Boe3 client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.logout_response_message = ProtoField.new("Logout Response Message", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.logoutresponsemessage", ftypes.STRING, nil, nil, nil, "A Logout Response is usually sent in response to a Logout Request")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.replay_complete = ProtoField.new("Replay Complete", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.replaycomplete", ftypes.BYTES, nil, nil, nil, "Boe3 server signals that the replay of missed messages is complete; carries no payload")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.serverheartbeat", ftypes.BYTES, nil, nil, nil, "Boe3 server sends a heartbeat to indicate the connection is alive; carries no payload")

-- Cboe CfeFutures BinaryOrderEntry Boe3 1.1.38 Generated Fields
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.custom_group_id_index = ProtoField.new("Custom Group Id Index", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.customgroupidindex", ftypes.UINT16)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.leg_position_effect_index = ProtoField.new("Leg Position Effect Index", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.legpositioneffectindex", ftypes.UINT16)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.lockout_reset_index = ProtoField.new("Lockout Reset Index", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.lockoutresetindex", ftypes.UINT16)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.option_leg_index = ProtoField.new("Option Leg Index", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.optionlegindex", ftypes.UINT16)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_update_acknowledgement_group_index = ProtoField.new("Quote Update Acknowledgement Group Index", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.quoteupdateacknowledgementgroupindex", ftypes.UINT16)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_update_group_index = ProtoField.new("Quote Update Group Index", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.quoteupdategroupindex", ftypes.UINT16)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_update_option_group_index = ProtoField.new("Quote Update Option Group Index", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.quoteupdateoptiongroupindex", ftypes.UINT16)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.unit_sequence_index = ProtoField.new("Unit Sequence Index", "cboe.cfefutures.binaryorderentry.boe3.v1.1.38.unitsequenceindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.experts.message_length_too_small = ProtoExpert.new("cboe.cfefutures.binaryorderentry.boe3.v1.1.38.messagelengthtoosmall", "Message Length too small to reach the end of its Firm Message Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Cboe CfeFutures BinaryOrderEntry Boe3 1.1.38 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.timestamp_format = 3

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

-- Cboe CfeFutures BinaryOrderEntry Boe3 1.1.38 Element Dissection Options
show.application_messages = true
show.headers = true
show.structs = true
show.session_messages = true
show.padding = false
show.indexes = true

-- Register Cboe CfeFutures BinaryOrderEntry Boe3 1.1.38 Show Options
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.show_application_messages then
    show.application_messages = omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.show_headers then
    show.headers = omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.show_headers
  end
  if show.padding ~= omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.show_padding then
    show.padding = omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.show_padding
  end
  if show.session_messages ~= omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.show_session_messages then
    show.session_messages = omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.show_session_messages
  end
  if show.structs ~= omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.show_structs then
    show.structs = omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.show_indexes then
    show.indexes = omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.show_indexes
  end
  if cboe_cfefutures_binaryorderentry_boe3_v1_1_38.timestamp_format ~= omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.timestamp_format then
    cboe_cfefutures_binaryorderentry_boe3_v1_1_38.timestamp_format = omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.timestamp_format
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
-- Cboe CfeFutures BinaryOrderEntry Boe3 1.1.38 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Account: Unique account identifier associated with an order

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.account = {}

-- Size: Account
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.account.size = 16

-- Display: Account
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Account: No Value"
  end

  return "Account: "..value
end

-- Dissect: Account
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.account.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.account.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.account.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Account: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.account, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Acknowledgement Style

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.acknowledgement_style = {}

-- Size: Acknowledgement Style
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.acknowledgement_style.size = 1

-- Display: Acknowledgement Style
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.acknowledgement_style.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Acknowledgement Style: No Value"
  end

  if value == "M" then
    return "Acknowledgement Style: Order Cancelled Messages Are Sent For Each Cancelled Order (M)"
  end
  if value == "S" then
    return "Acknowledgement Style: A Single Mass Cancel Acknowledgement Message Is Sent (S)"
  end
  if value == "B" then
    return "Acknowledgement Style: Both Individual Order Cancelled And Mass Cancel Acknowledgement Messages Will Be Sent (B)"
  end

  return "Acknowledgement Style: Unknown("..value..")"
end

-- Dissect: Acknowledgement Style
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.acknowledgement_style.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.acknowledgement_style.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.acknowledgement_style.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Acknowledgement Style: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.acknowledgement_style, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Base Liquidity Indicator: Indicates whether the trade added or removed liquidity

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.base_liquidity_indicator = {}

-- Size: Base Liquidity Indicator
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.base_liquidity_indicator.size = 1

-- Display: Base Liquidity Indicator
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.base_liquidity_indicator.display = function(value)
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
  if value == "C" then
    return "Base Liquidity Indicator: Market Opening Trade (C)"
  end

  return "Base Liquidity Indicator: Unknown("..value..")"
end

-- Dissect: Base Liquidity Indicator
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.base_liquidity_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.base_liquidity_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.base_liquidity_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Base Liquidity Indicator: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.base_liquidity_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Orig On Reject: Cancel original on reject

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_orig_on_reject = {}

-- Size: Cancel Orig On Reject
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_orig_on_reject.size = 1

-- Display: Cancel Orig On Reject
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_orig_on_reject.display = function(value)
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
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_orig_on_reject.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_orig_on_reject.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_orig_on_reject.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cancel Orig On Reject: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.cancel_orig_on_reject, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Reason

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_reason = {}

-- Size: Cancel Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_reason.size = 1

-- Display: Cancel Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cancel Reason: No Value"
  end

  if value == "A" then
    return "Cancel Reason: Admin (A)"
  end
  if value == "B" then
    return "Cancel Reason: Unknown Maturity Date (B)"
  end
  if value == "C" then
    return "Cancel Reason: Unknown Product Name (C)"
  end
  if value == "D" then
    return "Cancel Reason: Duplicate Identifier (D)"
  end
  if value == "H" then
    return "Cancel Reason: Halted (H)"
  end
  if value == "I" then
    return "Cancel Reason: Incorrect Data Center (I)"
  end
  if value == "K" then
    return "Cancel Reason: Order Rate Threshold Exceeded (K)"
  end
  if value == "M" then
    return "Cancel Reason: Liquidity Available Exceeds Order Size (M)"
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
  if value == "U" then
    return "Cancel Reason: User Requested (U)"
  end
  if value == "V" then
    return "Cancel Reason: Would Wash (V)"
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
  if value == "c" then
    return "Cancel Reason: Only Close Transactions Accepted (c)"
  end
  if value == "h" then
    return "Cancel Reason: Order Persisted (h)"
  end
  if value == "f" then
    return "Cancel Reason: Risk management EFID level or custom group Id level (f)"
  end
  if value == "m" then
    return "Cancel Reason: Market Access Risk Limit Exceeded (m)"
  end
  if value == "n" then
    return "Cancel Reason: Risk Management Configuration Is Insufficient (n)"
  end
  if value == "o" then
    return "Cancel Reason: Max Open Orders Count Exceeded (o)"
  end
  if value == "s" then
    return "Cancel Reason: Risk Management Product Level (s)"
  end
  if value == "u" then
    return "Cancel Reason: Limit Up Limit Down Luld (u)"
  end
  if value == "y" then
    return "Cancel Reason: Order Received By Cfe During Replay (y)"
  end
  if value == "z" then
    return "Cancel Reason: Session End (z)"
  end

  return "Cancel Reason: Unknown("..value..")"
end

-- Dissect: Cancel Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cancel Reason: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.cancel_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Reject Reason

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_reject_reason = {}

-- Size: Cancel Reject Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_reject_reason.size = 1

-- Display: Cancel Reject Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cancel Reject Reason: No Value"
  end

  if value == "A" then
    return "Cancel Reject Reason: Admin (A)"
  end
  if value == "B" then
    return "Cancel Reject Reason: Unknown Maturity Date (B)"
  end
  if value == "C" then
    return "Cancel Reject Reason: Unknown Product Name (C)"
  end
  if value == "D" then
    return "Cancel Reject Reason: Duplicate Identifier (D)"
  end
  if value == "H" then
    return "Cancel Reject Reason: Halted (H)"
  end
  if value == "I" then
    return "Cancel Reject Reason: Incorrect Data Center (I)"
  end
  if value == "K" then
    return "Cancel Reject Reason: Order Rate Threshold Exceeded (K)"
  end
  if value == "M" then
    return "Cancel Reject Reason: Liquidity Available Exceeds Order Size (M)"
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
  if value == "U" then
    return "Cancel Reject Reason: User Requested (U)"
  end
  if value == "V" then
    return "Cancel Reject Reason: Would Wash (V)"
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
  if value == "c" then
    return "Cancel Reject Reason: Only Close Transactions Accepted (c)"
  end
  if value == "h" then
    return "Cancel Reject Reason: Order Persisted (h)"
  end
  if value == "f" then
    return "Cancel Reject Reason: Risk management EFID level or custom group Id level (f)"
  end
  if value == "m" then
    return "Cancel Reject Reason: Market Access Risk Limit Exceeded (m)"
  end
  if value == "n" then
    return "Cancel Reject Reason: Risk Management Configuration Is Insufficient (n)"
  end
  if value == "o" then
    return "Cancel Reject Reason: Max Open Orders Count Exceeded (o)"
  end
  if value == "s" then
    return "Cancel Reject Reason: Risk Management Product Level (s)"
  end
  if value == "u" then
    return "Cancel Reject Reason: Limit Up Limit Down Luld (u)"
  end
  if value == "y" then
    return "Cancel Reject Reason: Order Received By Cfe During Replay (y)"
  end
  if value == "z" then
    return "Cancel Reject Reason: Session End (z)"
  end

  return "Cancel Reject Reason: Unknown("..value..")"
end

-- Dissect: Cancel Reject Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cancel Reject Reason: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.cancel_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancelled Order Count: Number of orders cancelled

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancelled_order_count = {}

-- Size: Cancelled Order Count
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancelled_order_count.size = 4

-- Parse: Cancelled Order Count
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancelled_order_count.parse = TvbRange.le_uint

-- Display: Cancelled Order Count
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancelled_order_count.display = function(value)
  return "Cancelled Order Count: "..value
end

-- Dissect: Cancelled Order Count
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancelled_order_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancelled_order_count.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancelled_order_count.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancelled_order_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.cancelled_order_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Capacity

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.capacity = {}

-- Size: Capacity
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.capacity.size = 1

-- Display: Capacity
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.capacity.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Capacity: No Value"
  end

  if value == "C" then
    return "Capacity: Customer (C)"
  end
  if value == "F" then
    return "Capacity: Firm (F)"
  end

  return "Capacity: Unknown("..value..")"
end

-- Dissect: Capacity
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.capacity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.capacity.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.capacity.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Capacity: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.capacity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cl Ord Id: Unique Id chosen by the client

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id = {}

-- Size: Cl Ord Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.size = 20

-- Display: Cl Ord Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cl Ord Id: No Value"
  end

  return "Cl Ord Id: "..value
end

-- Dissect: Cl Ord Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cl Ord Id: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.cl_ord_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Account: Supplemental identifier

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_account = {}

-- Size: Clearing Account
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_account.size = 4

-- Display: Clearing Account
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Clearing Account: No Value"
  end

  return "Clearing Account: "..value
end

-- Dissect: Clearing Account
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_account.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_account.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_account.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Clearing Account: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.clearing_account, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Firm: EFID that will clear the trade

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm = {}

-- Size: Clearing Firm
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.size = 4

-- Display: Clearing Firm
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Clearing Firm: No Value"
  end

  return "Clearing Firm: "..value
end

-- Dissect: Clearing Firm
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Clearing Firm: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.clearing_firm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Firm Filter

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm_filter = {}

-- Size: Clearing Firm Filter
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm_filter.size = 1

-- Display: Clearing Firm Filter
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm_filter.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Clearing Firm Filter: No Value"
  end

  if value == "A" then
    return "Clearing Firm Filter: No Filtering By Clearing Firm (A)"
  end
  if value == "F" then
    return "Clearing Firm Filter: Specified Clearing Firm Optional Field (F)"
  end

  return "Clearing Firm Filter: Unknown("..value..")"
end

-- Dissect: Clearing Firm Filter
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm_filter.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm_filter.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm_filter.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Clearing Firm Filter: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.clearing_firm_filter, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Price: Price as sent to clearing after applying post-close conversions to the original
-- LastPx value

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_price = {}

-- Size: Clearing Price
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_price.size = 8

-- Parse: Clearing Price
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_price.parse = TvbRange.le_int64

-- Display: Clearing Price
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_price.display = function(value)
  return "Clearing Price: "..value
end

-- Translate: Clearing Price
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Clearing Price
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_price.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_price.parse(range)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_price.translate(raw)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.clearing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Size: Size to clear with OCC

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_size = {}

-- Size: Clearing Size
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_size.size = 4

-- Parse: Clearing Size
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_size.parse = TvbRange.le_uint

-- Display: Clearing Size
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_size.display = function(value)
  return "Clearing Size: "..value
end

-- Dissect: Clearing Size
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_size.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_size.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_size.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.clearing_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Symbol: Symbol as sent to clearing; after applying post-close conversions to the
-- original Symbol

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_symbol = {}

-- Size: Clearing Symbol
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_symbol.size = 8

-- Display: Clearing Symbol
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Clearing Symbol: No Value"
  end

  return "Clearing Symbol: "..value
end

-- Dissect: Clearing Symbol
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_symbol.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_symbol.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Clearing Symbol: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.clearing_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Sequence: Last inbound (TPH to CFE) message sequence number processed by CFE on this port.

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.client_sequence = {}

-- Size: Client Sequence
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.client_sequence.size = 4

-- Parse: Client Sequence
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.client_sequence.parse = TvbRange.le_uint

-- Display: Client Sequence
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.client_sequence.display = function(value)
  return "Client Sequence: "..value
end

-- Dissect: Client Sequence
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.client_sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.client_sequence.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.client_sequence.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.client_sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.client_sequence, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cmta Number: CMTA Number of the firm that will clear the trade

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cmta_number = {}

-- Size: Cmta Number
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cmta_number.size = 4

-- Parse: Cmta Number
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cmta_number.parse = TvbRange.le_uint

-- Display: Cmta Number
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cmta_number.display = function(value)
  return "Cmta Number: "..value
end

-- Dissect: Cmta Number
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cmta_number.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cmta_number.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cmta_number.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cmta_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.cmta_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Complex Instrument Reject Reason

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.complex_instrument_reject_reason = {}

-- Size: Complex Instrument Reject Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.complex_instrument_reject_reason.size = 1

-- Display: Complex Instrument Reject Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.complex_instrument_reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Complex Instrument Reject Reason: No Value"
  end

  return "Complex Instrument Reject Reason: "..value
end

-- Dissect: Complex Instrument Reject Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.complex_instrument_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.complex_instrument_reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.complex_instrument_reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Complex Instrument Reject Reason: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.complex_instrument_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Corrected Price: For trade corrections, this is the new trade price

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.corrected_price = {}

-- Size: Corrected Price
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.corrected_price.size = 8

-- Parse: Corrected Price
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.corrected_price.parse = TvbRange.le_int64

-- Display: Corrected Price
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.corrected_price.display = function(value)
  return "Corrected Price: "..value
end

-- Translate: Corrected Price
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.corrected_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Corrected Price
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.corrected_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.corrected_price.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.corrected_price.parse(range)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.corrected_price.translate(raw)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.corrected_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.corrected_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Country Code: Identifies the country code of the person or system submitting the order using the
-- ISO 3166 two-character code

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.country_code = {}

-- Size: Country Code
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.country_code.size = 2

-- Display: Country Code
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.country_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Country Code: No Value"
  end

  return "Country Code: "..value
end

-- Dissect: Country Code
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.country_code.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.country_code.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.country_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Country Code: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.country_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cti Code

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cti_code = {}

-- Size: Cti Code
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cti_code.size = 1

-- Display: Cti Code
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cti_code.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cti Code: No Value"
  end

  if value == "1" then
    return "Cti Code: Cti 1 (1)"
  end
  if value == "2" then
    return "Cti Code: Cti 2 (2)"
  end
  if value == "3" then
    return "Cti Code: Cti 3 (3)"
  end
  if value == "4" then
    return "Cti Code: Cti 4 (4)"
  end

  return "Cti Code: Unknown("..value..")"
end

-- Dissect: Cti Code
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cti_code.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cti_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cti_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cti Code: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.cti_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cum Qty: Total quantity filled

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cum_qty = {}

-- Size: Cum Qty
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cum_qty.size = 4

-- Parse: Cum Qty
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cum_qty.parse = TvbRange.le_uint

-- Display: Cum Qty
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cum_qty.display = function(value)
  return "Cum Qty: "..value
end

-- Dissect: Cum Qty
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cum_qty.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cum_qty.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cum_qty.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cum_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.cum_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cust Order Handling Inst: Execution source code provided during order entry to describe broker
-- service

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cust_order_handling_inst = {}

-- Size: Cust Order Handling Inst
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cust_order_handling_inst.size = 1

-- Display: Cust Order Handling Inst
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cust_order_handling_inst.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cust Order Handling Inst: Apply Default"
  end

  if value == "W" then
    return "Cust Order Handling Inst: Desk (W)"
  end
  if value == "Y" then
    return "Cust Order Handling Inst: Electronic (Y)"
  end
  if value == "C" then
    return "Cust Order Handling Inst: Vendor-provided platform, billed by Executing Broker (C)"
  end
  if value == "G" then
    return "Cust Order Handling Inst: Sponsored Access via Exchange API or FIX, provided by executing broker (G)"
  end
  if value == "H" then
    return "Cust Order Handling Inst: Premium algorithmic trading provider, billed by executing broker (H)"
  end
  if value == "D" then
    return "Cust Order Handling Inst: Other (D)"
  end
  if value == 0 then
    return "Cust Order Handling Inst: Apply Default"
  end

  return "Cust Order Handling Inst: Unknown("..value..")"
end

-- Dissect: Cust Order Handling Inst
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cust_order_handling_inst.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cust_order_handling_inst.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cust_order_handling_inst.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cust Order Handling Inst: Apply Default"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.cust_order_handling_inst, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Custom Group Id: Used to group orders for use in mass cancels where multiple orders can be
-- cancelled by specifying a list of CustomGroupIds

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id = {}

-- Size: Custom Group Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id.size = 2

-- Parse: Custom Group Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id.parse = TvbRange.le_uint

-- Display: Custom Group Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id.display = function(value)
  return "Custom Group Id: "..value
end

-- Dissect: Custom Group Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.custom_group_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Custom Group Id Cnt: Number of repeating CustomGroupId’s included in this message

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id_cnt = {}

-- Size: Custom Group Id Cnt
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id_cnt.size = 1

-- Parse: Custom Group Id Cnt
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id_cnt.parse = TvbRange.uint

-- Display: Custom Group Id Cnt
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id_cnt.display = function(value)
  return "Custom Group Id Cnt: "..value
end

-- Dissect: Custom Group Id Cnt
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id_cnt.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id_cnt.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id_cnt.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id_cnt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.custom_group_id_cnt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exchange Message Type: type of message

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message_type = {}

-- Size: Exchange Message Type
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message_type.size = 2

-- Parse: Exchange Message Type
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message_type.parse = TvbRange.le_uint

-- Display: Exchange Message Type
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message_type.labels = {
  [501] = "Message Type: Login Response Message (501)",
  [502] = "Message Type: Replay Complete Message (502)",
  [503] = "Message Type: Logout Response Message (503)",
  [504] = "Message Type: Server Heartbeat Message (504)",
  [1501] = "Message Type: Order Acknowledgement (1501)",
  [1523] = "Message Type: Order Acknowledgement Option (1523)",
  [1502] = "Message Type: Order Rejected (1502)",
  [1503] = "Message Type: Order Modified (1503)",
  [1504] = "Message Type: Modify Rejected (1504)",
  [1505] = "Message Type: Order Execution (1505)",
  [1524] = "Message Type: Order Execution Option (1524)",
  [1506] = "Message Type: Order Cancelled (1506)",
  [1507] = "Message Type: Cancel Rejected (1507)",
  [1508] = "Message Type: Mass Cancel Acknowledgement (1508)",
  [1509] = "Message Type: Mass Cancel Rejected (1509)",
  [1510] = "Message Type: Purge Acknowledgement (1510)",
  [1511] = "Message Type: Purge Rejected (1511)",
  [1512] = "Message Type: Trade Cancel Correct (1512)",
  [1525] = "Message Type: Trade Cancel Correct Option (1525)",
  [1513] = "Message Type: Tas Restatement (1513)",
  [1515] = "Message Type: Quote Update Acknowledgement (1515)",
  [1516] = "Message Type: Quote Update Rejected (1516)",
  [1517] = "Message Type: Quote Restated (1517)",
  [1518] = "Message Type: Quote Execution (1518)",
  [1519] = "Message Type: Quote Cancelled (1519)",
  [1520] = "Message Type: Tas Quote Restatement (1520)",
  [1522] = "Message Type: Reset Risk Acknowledgement (1522)",
  [1526] = "Message Type: New Complex Instrument Accepted Option (1526)",
  [1527] = "Message Type: New Complex Instrument Rejected Option (1527)",
}

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message_type.display = function(value)
  return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Exchange Message Type
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message_type.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message_type.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.exchange_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Id: Sent to the OCC in the Trade Id field

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_id = {}

-- Size: Exec Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_id.size = 8

-- Parse: Exec Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_id.parse = TvbRange.le_uint64

-- Display: Exec Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_id.display = function(value)
  return "Exec Id: "..value
end

-- Dissect: Exec Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_id.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_id.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.exec_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Ref Id: Refers to the ExecId of the fill being cancelled or corrected

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_ref_id = {}

-- Size: Exec Ref Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_ref_id.size = 8

-- Parse: Exec Ref Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_ref_id.parse = TvbRange.le_uint64

-- Display: Exec Ref Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_ref_id.display = function(value)
  return "Exec Ref Id: "..value
end

-- Dissect: Exec Ref Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_ref_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_ref_id.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_ref_id.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_ref_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.exec_ref_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expire Time: Required for TimeInForce = 6 orders, specifies the date-time (in UTC) that the order
-- expires

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.expire_time = {}

-- Size: Expire Time
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.expire_time.size = 8

-- Parse: Expire Time
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.expire_time.parse = TvbRange.le_uint64

-- Dissect: Expire Time
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.expire_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.expire_time.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.expire_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.expire_time
  if cboe_cfefutures_binaryorderentry_boe3_v1_1_38.timestamp_format == 3 then field = omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.expire_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fee Code: Indicates fee associated with an execution

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fee_code = {}

-- Size: Fee Code
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fee_code.size = 2

-- Display: Fee Code
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fee_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Fee Code: No Value"
  end

  return "Fee Code: "..value
end

-- Dissect: Fee Code
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fee_code.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fee_code.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fee_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Fee Code: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.fee_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Firm Message Type: type of message

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message_type = {}

-- Size: Firm Message Type
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message_type.size = 2

-- Parse: Firm Message Type
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message_type.parse = TvbRange.le_uint

-- Display: Firm Message Type
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message_type.labels = {
  [1] = "Message Type: Login Request Message (1)",
  [2] = "Message Type: Logout Request Message (2)",
  [3] = "Message Type: Client Heartbeat Message (3)",
  [1008] = "Message Type: New Order (1008)",
  [1009] = "Message Type: New Order Option (1009)",
  [1002] = "Message Type: Modify Order (1002)",
  [1003] = "Message Type: Cancel Order (1003)",
  [1004] = "Message Type: Mass Cancel Order (1004)",
  [1005] = "Message Type: Purge Orders (1005)",
  [1006] = "Message Type: Quote Update (1006)",
  [1010] = "Message Type: Quote Update Option (1010)",
  [1007] = "Message Type: Reset Risk (1007)",
  [1011] = "Message Type: New Complex Instrument Option (1011)",
}

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message_type.display = function(value)
  return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Firm Message Type
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message_type.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message_type.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.firm_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Frequent Trader Id: Supplemental customer identifier used for billing related programs

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.frequent_trader_id = {}

-- Size: Frequent Trader Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.frequent_trader_id.size = 6

-- Display: Frequent Trader Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.frequent_trader_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Frequent Trader Id: No Value"
  end

  return "Frequent Trader Id: "..value
end

-- Dissect: Frequent Trader Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.frequent_trader_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.frequent_trader_id.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.frequent_trader_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Frequent Trader Id: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.frequent_trader_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Gtc Order Filter

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.gtc_order_filter = {}

-- Size: Gtc Order Filter
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.gtc_order_filter.size = 1

-- Display: Gtc Order Filter
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.gtc_order_filter.display = function(value)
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
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.gtc_order_filter.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.gtc_order_filter.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.gtc_order_filter.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Gtc Order Filter: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.gtc_order_filter, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instruction Details: Gtc Order Filter

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.instruction_details = {}

-- Size: Instruction Details
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.instruction_details.size = 10

-- Display: Instruction Details
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.instruction_details.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Instruction Details: No Value"
  end

  return "Instruction Details: "..value
end

-- Dissect: Instruction Details
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.instruction_details.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.instruction_details.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.instruction_details.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Instruction Details: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.instruction_details, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Type Filter

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.instrument_type_filter = {}

-- Size: Instrument Type Filter
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.instrument_type_filter.size = 1

-- Display: Instrument Type Filter
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.instrument_type_filter.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Instrument Type Filter: No Value"
  end

  if value == "B" then
    return "Instrument Type Filter: Both Simple And Complex Orders (B)"
  end
  if value == "S" then
    return "Instrument Type Filter: Simple Orders Only (S)"
  end
  if value == "C" then
    return "Instrument Type Filter: Spread Orders Only (C)"
  end

  return "Instrument Type Filter: Unknown("..value..")"
end

-- Dissect: Instrument Type Filter
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.instrument_type_filter.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.instrument_type_filter.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.instrument_type_filter.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Instrument Type Filter: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.instrument_type_filter, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Px: Price of this fill

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_px = {}

-- Size: Last Px
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_px.size = 8

-- Parse: Last Px
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_px.parse = TvbRange.le_int64

-- Display: Last Px
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_px.display = function(value)
  return "Last Px: "..value
end

-- Translate: Last Px
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_px.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Last Px
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_px.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_px.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_px.parse(range)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_px.translate(raw)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.last_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Shares: Executed contracts quantity

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_shares = {}

-- Size: Last Shares
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_shares.size = 4

-- Parse: Last Shares
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_shares.parse = TvbRange.le_uint

-- Display: Last Shares
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_shares.display = function(value)
  return "Last Shares: "..value
end

-- Dissect: Last Shares
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_shares.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_shares.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_shares.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.last_shares, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leaves Qty: Quantity still open for further execution

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leaves_qty = {}

-- Size: Leaves Qty
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leaves_qty.size = 4

-- Parse: Leaves Qty
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leaves_qty.parse = TvbRange.le_uint

-- Display: Leaves Qty
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leaves_qty.display = function(value)
  return "Leaves Qty: "..value
end

-- Dissect: Leaves Qty
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leaves_qty.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leaves_qty.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leaves_qty.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leaves_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.leaves_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Cnt: For complex orders, the number of legs of the complex instrument specified in the Symbol
-- field

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_cnt = {}

-- Size: Leg Cnt
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_cnt.size = 1

-- Parse: Leg Cnt
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_cnt.parse = TvbRange.uint

-- Display: Leg Cnt
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_cnt.display = function(value)
  return "Leg Cnt: "..value
end

-- Dissect: Leg Cnt
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_cnt.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_cnt.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_cnt.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_cnt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.leg_cnt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Position Effect: Indicates status of client position in the option for this leg

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_position_effect = {}

-- Size: Leg Position Effect
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_position_effect.size = 1

-- Display: Leg Position Effect
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_position_effect.display = function(value)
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
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_position_effect.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_position_effect.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_position_effect.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Leg Position Effect: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.leg_position_effect, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Ratio Qty: Ratio of number of contracts in this leg per order quantity

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_ratio_qty = {}

-- Size: Leg Ratio Qty
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_ratio_qty.size = 4

-- Parse: Leg Ratio Qty
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_ratio_qty.parse = TvbRange.le_uint

-- Display: Leg Ratio Qty
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_ratio_qty.display = function(value)
  return "Leg Ratio Qty: "..value
end

-- Dissect: Leg Ratio Qty
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_ratio_qty.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_ratio_qty.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_ratio_qty.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_ratio_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.leg_ratio_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Side: Side

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_side = {}

-- Size: Leg Side
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_side.size = 1

-- Display: Leg Side
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_side.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Leg Side: No Value"
  end

  if value == "1" then
    return "Leg Side: Buy (1)"
  end
  if value == "2" then
    return "Leg Side: Sell (2)"
  end

  return "Leg Side: Unknown("..value..")"
end

-- Dissect: Leg Side
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_side.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_side.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Leg Side: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.leg_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Symbol: The symbol id for the Simple Options on Futures instrument

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_symbol = {}

-- Size: Leg Symbol
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_symbol.size = 8

-- Display: Leg Symbol
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Leg Symbol: No Value"
  end

  return "Leg Symbol: "..value
end

-- Dissect: Leg Symbol
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_symbol.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_symbol.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Leg Symbol: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.leg_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lockout Instruction

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.lockout_instruction = {}

-- Size: Lockout Instruction
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.lockout_instruction.size = 1

-- Display: Lockout Instruction
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.lockout_instruction.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Lockout Instruction: No Value"
  end

  if value == "N" then
    return "Lockout Instruction: No Lockout (N)"
  end
  if value == "L" then
    return "Lockout Instruction: Lockout Until Corresponding Reset Risk Received (L)"
  end

  return "Lockout Instruction: Unknown("..value..")"
end

-- Dissect: Lockout Instruction
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.lockout_instruction.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.lockout_instruction.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.lockout_instruction.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Lockout Instruction: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.lockout_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lockout Reset: One lockout to reset; codes may be combined, in any order

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.lockout_reset = {}

-- Size: Lockout Reset
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.lockout_reset.size = 1

-- Display: Lockout Reset
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.lockout_reset.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Lockout Reset: No Value"
  end

  if value == "S" then
    return "Lockout Reset: Product Level (S)"
  end
  if value == "F" then
    return "Lockout Reset: Firm Level (F)"
  end
  if value == "C" then
    return "Lockout Reset: Custom Group Id (C)"
  end
  if value == "R" then
    return "Lockout Reset: Product Level Options (R)"
  end
  if value == "I" then
    return "Lockout Reset: Firm Level Options (I)"
  end
  if value == "D" then
    return "Lockout Reset: Custom Group Id Options (D)"
  end

  return "Lockout Reset: Unknown("..value..")"
end

-- Dissect: Lockout Reset
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.lockout_reset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.lockout_reset.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.lockout_reset.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Lockout Reset: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.lockout_reset, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Login Response Status: Accepted, or the reason for the rejection.

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_status = {}

-- Size: Login Response Status
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_status.size = 1

-- Parse: Login Response Status
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_status.parse = TvbRange.string

-- Display: Login Response Status
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_status.labels = {
  ["A"] = "Login Response Status: Accepted (A)",
  ["B"] = "Login Response Status: Session In Use (B)",
  ["D"] = "Login Response Status: Disabled (D)",
  ["I"] = "Login Response Status: Invalid Unit (I)",
  ["M"] = "Login Response Status: Invalid Message (M)",
  ["N"] = "Login Response Status: Not Authorized (N)",
  ["Q"] = "Login Response Status: Sequence Ahead (Q)",
  ["S"] = "Login Response Status: Invalid Session (S)",
}

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_status.display = function(value)
  return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_status.labels[value] or "Login Response Status: Unknown("..value..")"
end

-- Dissect: Login Response Status
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_status.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_status.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.login_response_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Login Response Text: Human-readable text with additional information about the reason for
-- rejection. ASCII NUL (0x00) filled on the right, if necessary.

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_text = {}

-- Size: Login Response Text
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_text.size = 60

-- Display: Login Response Text
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Login Response Text: No Value"
  end

  return "Login Response Text: "..value
end

-- Dissect: Login Response Text
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_text.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_text.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_text.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Login Response Text: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.login_response_text, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Logout Reason: reason for the logout

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_reason = {}

-- Size: Logout Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_reason.size = 1

-- Parse: Logout Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_reason.parse = TvbRange.string

-- Display: Logout Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_reason.labels = {
  ["U"] = "Logout Reason: User Requested (U)",
  ["A"] = "Logout Reason: Administrative (A)",
  ["!"] = "Logout Reason: Protocol Violation (!)",
}

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_reason.display = function(value)
  return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_reason.labels[value] or "Logout Reason: Unknown("..value..")"
end

-- Dissect: Logout Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_reason.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_reason.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.logout_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Logout Reason Text: Human-readable text with additional information about the reason for logout

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_reason_text = {}

-- Size: Logout Reason Text
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_reason_text.size = 60

-- Display: Logout Reason Text
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_reason_text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Logout Reason Text: No Value"
  end

  return "Logout Reason Text: "..value
end

-- Dissect: Logout Reason Text
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_reason_text.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_reason_text.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_reason_text.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Logout Reason Text: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.logout_reason_text, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Manual Order Indicator: Y=Manual order entry N =Automated order entry

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.manual_order_indicator = {}

-- Size: Manual Order Indicator
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.manual_order_indicator.size = 1

-- Display: Manual Order Indicator
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.manual_order_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Manual Order Indicator: No Value"
  end

  if value == "Y" then
    return "Manual Order Indicator: Manual (Y)"
  end
  if value == "N" then
    return "Manual Order Indicator: Automated (N)"
  end

  return "Manual Order Indicator: Unknown("..value..")"
end

-- Dissect: Manual Order Indicator
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.manual_order_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.manual_order_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.manual_order_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Manual Order Indicator: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.manual_order_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mapped Symbol: The instrument's mapped symbol, or its product's name

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mapped_symbol = {}

-- Size: Mapped Symbol
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mapped_symbol.size = 6

-- Display: Mapped Symbol
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mapped_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mapped Symbol: No Value"
  end

  return "Mapped Symbol: "..value
end

-- Dissect: Mapped Symbol
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mapped_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mapped_symbol.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mapped_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.mapped_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Id: User-defined identifier of the mass cancel or purge request

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_id = {}

-- Size: Mass Cancel Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_id.size = 20

-- Display: Mass Cancel Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mass Cancel Id: No Value"
  end

  return "Mass Cancel Id: "..value
end

-- Dissect: Mass Cancel Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_id.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mass Cancel Id: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.mass_cancel_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Reject Reason: Reason for the mass cancel rejection

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_reject_reason = {}

-- Size: Mass Cancel Reject Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_reject_reason.size = 1

-- Display: Mass Cancel Reject Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Mass Cancel Reject Reason: No Value"
  end

  if value == "A" then
    return "Mass Cancel Reject Reason: Admin (A)"
  end
  if value == "B" then
    return "Mass Cancel Reject Reason: Unknown Maturity Date (B)"
  end
  if value == "C" then
    return "Mass Cancel Reject Reason: Unknown Product Name (C)"
  end
  if value == "D" then
    return "Mass Cancel Reject Reason: Duplicate Identifier (D)"
  end
  if value == "H" then
    return "Mass Cancel Reject Reason: Halted (H)"
  end
  if value == "I" then
    return "Mass Cancel Reject Reason: Incorrect Data Center (I)"
  end
  if value == "K" then
    return "Mass Cancel Reject Reason: Order Rate Threshold Exceeded (K)"
  end
  if value == "M" then
    return "Mass Cancel Reject Reason: Liquidity Available Exceeds Order Size (M)"
  end
  if value == "N" then
    return "Mass Cancel Reject Reason: Ran Out Of Liquidity To Execute Against (N)"
  end
  if value == "O" then
    return "Mass Cancel Reject Reason: Cl Ord Id Doesnt Match A Known Order (O)"
  end
  if value == "P" then
    return "Mass Cancel Reject Reason: Cant Modify An Order That Is Pending Fill (P)"
  end
  if value == "U" then
    return "Mass Cancel Reject Reason: User Requested (U)"
  end
  if value == "V" then
    return "Mass Cancel Reject Reason: Would Wash (V)"
  end
  if value == "X" then
    return "Mass Cancel Reject Reason: Order Expired (X)"
  end
  if value == "Y" then
    return "Mass Cancel Reject Reason: Symbol Not Supported (Y)"
  end
  if value == "Z" then
    return "Mass Cancel Reject Reason: Unforeseen Reason (Z)"
  end
  if value == "c" then
    return "Mass Cancel Reject Reason: Only Close Transactions Accepted (c)"
  end
  if value == "h" then
    return "Mass Cancel Reject Reason: Order Persisted (h)"
  end
  if value == "f" then
    return "Mass Cancel Reject Reason: Risk management EFID level or custom group Id level (f)"
  end
  if value == "m" then
    return "Mass Cancel Reject Reason: Market Access Risk Limit Exceeded (m)"
  end
  if value == "n" then
    return "Mass Cancel Reject Reason: Risk Management Configuration Is Insufficient (n)"
  end
  if value == "o" then
    return "Mass Cancel Reject Reason: Max Open Orders Count Exceeded (o)"
  end
  if value == "s" then
    return "Mass Cancel Reject Reason: Risk Management Product Level (s)"
  end
  if value == "u" then
    return "Mass Cancel Reject Reason: Limit Up Limit Down Luld (u)"
  end
  if value == "y" then
    return "Mass Cancel Reject Reason: Order Received By Cfe During Replay (y)"
  end
  if value == "z" then
    return "Mass Cancel Reject Reason: Session End (z)"
  end

  return "Mass Cancel Reject Reason: Unknown("..value..")"
end

-- Dissect: Mass Cancel Reject Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mass Cancel Reject Reason: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.mass_cancel_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Matching Unit: The matching unit which created this message. Matching units in BOE correspond to
-- matching units on Multicast PITCH

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.matching_unit = {}

-- Size: Matching Unit
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.matching_unit.size = 1

-- Parse: Matching Unit
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.matching_unit.parse = TvbRange.uint

-- Display: Matching Unit
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.matching_unit.display = function(value)
  return "Matching Unit: "..value
end

-- Dissect: Matching Unit
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.matching_unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.matching_unit.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.matching_unit.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.matching_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.matching_unit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Maturity Date: used to specify the expiration date of the symbol within the specified product
-- class

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.maturity_date = {}

-- Size: Maturity Date
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.maturity_date.size = 4

-- Parse: Maturity Date
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.maturity_date.parse = TvbRange.le_uint

-- Display: Maturity Date
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.maturity_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Maturity Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Maturity Date
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.maturity_date.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.maturity_date.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.maturity_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.maturity_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Length: Number of bytes for the message, including this field but not including the two
-- bytes of the StartOfMessage field

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.message_length = {}

-- Size: Message Length
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.message_length.size = 2

-- Parse: Message Length
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.message_length.parse = TvbRange.le_uint

-- Display: Message Length
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.message_length.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.message_length.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Min Qty: Minimum fill quantity for IOC orders

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.min_qty = {}

-- Size: Min Qty
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.min_qty.size = 4

-- Parse: Min Qty
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.min_qty.parse = TvbRange.le_uint

-- Display: Min Qty
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.min_qty.display = function(value)
  return "Min Qty: "..value
end

-- Dissect: Min Qty
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.min_qty.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.min_qty.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.min_qty.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.min_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.min_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Modify Reject Reason: SeeOrder Reason Codes on page 174

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.modify_reject_reason = {}

-- Size: Modify Reject Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.modify_reject_reason.size = 1

-- Display: Modify Reject Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.modify_reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Modify Reject Reason: No Value"
  end

  if value == "A" then
    return "Modify Reject Reason: Admin (A)"
  end
  if value == "B" then
    return "Modify Reject Reason: Unknown Maturity Date (B)"
  end
  if value == "C" then
    return "Modify Reject Reason: Unknown Product Name (C)"
  end
  if value == "D" then
    return "Modify Reject Reason: Duplicate Identifier (D)"
  end
  if value == "H" then
    return "Modify Reject Reason: Halted (H)"
  end
  if value == "I" then
    return "Modify Reject Reason: Incorrect Data Center (I)"
  end
  if value == "K" then
    return "Modify Reject Reason: Order Rate Threshold Exceeded (K)"
  end
  if value == "M" then
    return "Modify Reject Reason: Liquidity Available Exceeds Order Size (M)"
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
  if value == "U" then
    return "Modify Reject Reason: User Requested (U)"
  end
  if value == "V" then
    return "Modify Reject Reason: Would Wash (V)"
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
  if value == "c" then
    return "Modify Reject Reason: Only Close Transactions Accepted (c)"
  end
  if value == "h" then
    return "Modify Reject Reason: Order Persisted (h)"
  end
  if value == "f" then
    return "Modify Reject Reason: Risk management EFID level or custom group Id level (f)"
  end
  if value == "m" then
    return "Modify Reject Reason: Market Access Risk Limit Exceeded (m)"
  end
  if value == "n" then
    return "Modify Reject Reason: Risk Management Configuration Is Insufficient (n)"
  end
  if value == "o" then
    return "Modify Reject Reason: Max Open Orders Count Exceeded (o)"
  end
  if value == "s" then
    return "Modify Reject Reason: Risk Management Product Level (s)"
  end
  if value == "u" then
    return "Modify Reject Reason: Limit Up Limit Down Luld (u)"
  end
  if value == "y" then
    return "Modify Reject Reason: Order Received By Cfe During Replay (y)"
  end
  if value == "z" then
    return "Modify Reject Reason: Session End (z)"
  end

  return "Modify Reject Reason: Unknown("..value..")"
end

-- Dissect: Modify Reject Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.modify_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.modify_reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.modify_reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Modify Reject Reason: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.modify_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mtp Modifier: Instrument type filter

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mtp_modifier = {}

-- Size: Mtp Modifier
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mtp_modifier.size = 1

-- Display: Mtp Modifier
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mtp_modifier.display = function(value)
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

  return "Mtp Modifier: Unknown("..value..")"
end

-- Dissect: Mtp Modifier
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mtp_modifier.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mtp_modifier.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mtp_modifier.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mtp Modifier: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.mtp_modifier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Multileg Reporting Type: Present on Order Execution and TAS Restatement messages representing
-- either Spread orders or Simple orders that are part Spread execution

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.multileg_reporting_type = {}

-- Size: Multileg Reporting Type
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.multileg_reporting_type.size = 1

-- Display: Multileg Reporting Type
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.multileg_reporting_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Multileg Reporting Type: No Value"
  end

  if value == "1" then
    return "Multileg Reporting Type: Simple Instrument Execution (1)"
  end
  if value == "2" then
    return "Multileg Reporting Type: Simple instrument execution that is part of a Spread execution (2)"
  end
  if value == "3" then
    return "Multileg Reporting Type: Spread Instrument Execution (3)"
  end

  return "Multileg Reporting Type: Unknown("..value..")"
end

-- Dissect: Multileg Reporting Type
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.multileg_reporting_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.multileg_reporting_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.multileg_reporting_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Multileg Reporting Type: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.multileg_reporting_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Of Complex Instruments: Number of complex instruments

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.no_of_complex_instruments = {}

-- Size: No Of Complex Instruments
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.no_of_complex_instruments.size = 4

-- Parse: No Of Complex Instruments
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.no_of_complex_instruments.parse = TvbRange.le_uint

-- Display: No Of Complex Instruments
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.no_of_complex_instruments.display = function(value)
  return "No Of Complex Instruments: "..value
end

-- Dissect: No Of Complex Instruments
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.no_of_complex_instruments.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.no_of_complex_instruments.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.no_of_complex_instruments.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.no_of_complex_instruments.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.no_of_complex_instruments, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Units: The number (possibly 0) of unit/sequence pairs to follow, one per unit from
-- which the TPH has received messages over this port. The value must be 0 or 1 since all BOEv3
-- ports are associated to a single unit.

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.number_of_units = {}

-- Size: Number Of Units
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.number_of_units.size = 1

-- Parse: Number Of Units
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.number_of_units.parse = TvbRange.uint

-- Display: Number Of Units
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.number_of_units.display = function(value)
  return "Number Of Units: "..value
end

-- Dissect: Number Of Units
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.number_of_units.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.number_of_units.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.number_of_units.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.number_of_units.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.number_of_units, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Oeo Id: Identifies the Order Entry Operator responsible for this message

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.oeo_id = {}

-- Size: Oeo Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.oeo_id.size = 18

-- Display: Oeo Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.oeo_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Oeo Id: No Value"
  end

  return "Oeo Id: "..value
end

-- Dissect: Oeo Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.oeo_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.oeo_id.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.oeo_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Oeo Id: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.oeo_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Open Close: Indicates status of client position in a trade resulting from the order

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.open_close = {}

-- Size: Open Close
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.open_close.size = 1

-- Display: Open Close
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.open_close.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Open Close: None Null"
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
  if value == 0 then
    return "Open Close: None Null"
  end

  return "Open Close: Unknown("..value..")"
end

-- Dissect: Open Close
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.open_close.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.open_close.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.open_close.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Open Close: None Null"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.open_close, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ord Type: Order type

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.ord_type = {}

-- Size: Ord Type
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.ord_type.size = 1

-- Display: Ord Type
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.ord_type.display = function(value)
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
  if value == "4" then
    return "Ord Type: Stop Limit (4)"
  end

  return "Ord Type: Unknown("..value..")"
end

-- Dissect: Ord Type
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.ord_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.ord_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.ord_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Ord Type: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.ord_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id: Order identifier supplied by CFE

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_id = {}

-- Size: Order Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_id.size = 8

-- Parse: Order Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_id.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_id.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Qty: Order quantity

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_qty = {}

-- Size: Order Qty
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_qty.size = 4

-- Parse: Order Qty
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_qty.parse = TvbRange.le_uint

-- Display: Order Qty
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_qty.display = function(value)
  return "Order Qty: "..value
end

-- Dissect: Order Qty
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_qty.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_qty.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_qty.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.order_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Reject Reason: Reason for the order rejection

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_reject_reason = {}

-- Size: Order Reject Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_reject_reason.size = 1

-- Display: Order Reject Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Order Reject Reason: No Value"
  end

  if value == "A" then
    return "Order Reject Reason: Admin (A)"
  end
  if value == "B" then
    return "Order Reject Reason: Unknown Maturity Date (B)"
  end
  if value == "C" then
    return "Order Reject Reason: Unknown Product Name (C)"
  end
  if value == "D" then
    return "Order Reject Reason: Duplicate Identifier (D)"
  end
  if value == "H" then
    return "Order Reject Reason: Halted (H)"
  end
  if value == "I" then
    return "Order Reject Reason: Incorrect Data Center (I)"
  end
  if value == "K" then
    return "Order Reject Reason: Order Rate Threshold Exceeded (K)"
  end
  if value == "M" then
    return "Order Reject Reason: Liquidity Available Exceeds Order Size (M)"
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
  if value == "U" then
    return "Order Reject Reason: User Requested (U)"
  end
  if value == "V" then
    return "Order Reject Reason: Would Wash (V)"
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
  if value == "c" then
    return "Order Reject Reason: Only Close Transactions Accepted (c)"
  end
  if value == "h" then
    return "Order Reject Reason: Order Persisted (h)"
  end
  if value == "f" then
    return "Order Reject Reason: Risk management EFID level or custom group Id level (f)"
  end
  if value == "m" then
    return "Order Reject Reason: Market Access Risk Limit Exceeded (m)"
  end
  if value == "n" then
    return "Order Reject Reason: Risk Management Configuration Is Insufficient (n)"
  end
  if value == "o" then
    return "Order Reject Reason: Max Open Orders Count Exceeded (o)"
  end
  if value == "s" then
    return "Order Reject Reason: Risk Management Product Level (s)"
  end
  if value == "u" then
    return "Order Reject Reason: Limit Up Limit Down Luld (u)"
  end
  if value == "y" then
    return "Order Reject Reason: Order Received By Cfe During Replay (y)"
  end
  if value == "z" then
    return "Order Reject Reason: Session End (z)"
  end

  return "Order Reject Reason: Unknown("..value..")"
end

-- Dissect: Order Reject Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Order Reject Reason: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.order_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Orig Cl Ord Id: The ClOrdId of the original order

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.orig_cl_ord_id = {}

-- Size: Orig Cl Ord Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.orig_cl_ord_id.size = 20

-- Display: Orig Cl Ord Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.orig_cl_ord_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Orig Cl Ord Id: No Value"
  end

  return "Orig Cl Ord Id: "..value
end

-- Dissect: Orig Cl Ord Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.orig_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.orig_cl_ord_id.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.orig_cl_ord_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Orig Cl Ord Id: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.orig_cl_ord_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Orig Time: The date and time of the original trade, in GMT

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.orig_time = {}

-- Size: Orig Time
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.orig_time.size = 8

-- Parse: Orig Time
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.orig_time.parse = TvbRange.le_uint64

-- Dissect: Orig Time
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.orig_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.orig_time.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.orig_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.orig_time
  if cboe_cfefutures_binaryorderentry_boe3_v1_1_38.timestamp_format == 3 then field = omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.orig_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Password: The password associated with the SessionId and SessionSubId.

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.password = {}

-- Size: Password
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.password.size = 10

-- Display: Password
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.password.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Password: No Value"
  end

  return "Password: "..value
end

-- Dissect: Password
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.password.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.password.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.password.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Password: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.password, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pending Status: Field is provided as a convenience to determine whether an Order Execution
-- message is a preliminary notification representing a pending trade

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.pending_status = {}

-- Size: Pending Status
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.pending_status.size = 1

-- Display: Pending Status
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.pending_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Pending Status: No Value"
  end

  if value == "N" then
    return "Pending Status: Not Applicable (N)"
  end
  if value == "P" then
    return "Pending Status: Pending (P)"
  end

  return "Pending Status: Unknown("..value..")"
end

-- Dissect: Pending Status
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.pending_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.pending_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.pending_status.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Pending Status: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.pending_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: Limit price

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price = {}

-- Size: Price
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.size = 8

-- Parse: Price
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.parse = TvbRange.le_int64

-- Display: Price
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.parse(range)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.translate(raw)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Product Name: Used to specify product class (e

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.product_name = {}

-- Size: Product Name
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.product_name.size = 6

-- Display: Product Name
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.product_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Product Name: No Value"
  end

  return "Product Name: "..value
end

-- Dissect: Product Name
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.product_name.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.product_name.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.product_name.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Product Name: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.product_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Purge Reject Reason: Reason for the purge rejection

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_reject_reason = {}

-- Size: Purge Reject Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_reject_reason.size = 1

-- Display: Purge Reject Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Purge Reject Reason: No Value"
  end

  if value == "A" then
    return "Purge Reject Reason: Admin (A)"
  end
  if value == "B" then
    return "Purge Reject Reason: Unknown Maturity Date (B)"
  end
  if value == "C" then
    return "Purge Reject Reason: Unknown Product Name (C)"
  end
  if value == "D" then
    return "Purge Reject Reason: Duplicate Identifier (D)"
  end
  if value == "H" then
    return "Purge Reject Reason: Halted (H)"
  end
  if value == "I" then
    return "Purge Reject Reason: Incorrect Data Center (I)"
  end
  if value == "K" then
    return "Purge Reject Reason: Order Rate Threshold Exceeded (K)"
  end
  if value == "M" then
    return "Purge Reject Reason: Liquidity Available Exceeds Order Size (M)"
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
  if value == "U" then
    return "Purge Reject Reason: User Requested (U)"
  end
  if value == "V" then
    return "Purge Reject Reason: Would Wash (V)"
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
  if value == "c" then
    return "Purge Reject Reason: Only Close Transactions Accepted (c)"
  end
  if value == "h" then
    return "Purge Reject Reason: Order Persisted (h)"
  end
  if value == "f" then
    return "Purge Reject Reason: Risk management EFID level or custom group Id level (f)"
  end
  if value == "m" then
    return "Purge Reject Reason: Market Access Risk Limit Exceeded (m)"
  end
  if value == "n" then
    return "Purge Reject Reason: Risk Management Configuration Is Insufficient (n)"
  end
  if value == "o" then
    return "Purge Reject Reason: Max Open Orders Count Exceeded (o)"
  end
  if value == "s" then
    return "Purge Reject Reason: Risk Management Product Level (s)"
  end
  if value == "u" then
    return "Purge Reject Reason: Limit Up Limit Down Luld (u)"
  end
  if value == "y" then
    return "Purge Reject Reason: Order Received By Cfe During Replay (y)"
  end
  if value == "z" then
    return "Purge Reject Reason: Session End (z)"
  end

  return "Purge Reject Reason: Unknown("..value..")"
end

-- Dissect: Purge Reject Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Purge Reject Reason: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.purge_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Cnt: Number of repeating groups included in this message

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_cnt = {}

-- Size: Quote Cnt
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_cnt.size = 1

-- Parse: Quote Cnt
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_cnt.parse = TvbRange.uint

-- Display: Quote Cnt
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_cnt.display = function(value)
  return "Quote Cnt: "..value
end

-- Dissect: Quote Cnt
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_cnt.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_cnt.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_cnt.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_cnt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_cnt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Reject Reason: Reason for the quote rejection

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_reject_reason = {}

-- Size: Quote Reject Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_reject_reason.size = 1

-- Display: Quote Reject Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Quote Reject Reason: No Value"
  end

  if value == "C" then
    return "Quote Reject Reason: Invalid Efid (C)"
  end
  if value == "D" then
    return "Quote Reject Reason: Invalid Wash Id (D)"
  end
  if value == "F" then
    return "Quote Reject Reason: Not Enabled For Quotes (F)"
  end
  if value == "I" then
    return "Quote Reject Reason: Incorrect Data Center (I)"
  end
  if value == "K" then
    return "Quote Reject Reason: Message rate threshold (K)"
  end
  if value == "L" then
    return "Quote Reject Reason: Invalid Quote Cnt (L)"
  end
  if value == "M" then
    return "Quote Reject Reason: Symbols Not On Same Matching Engine (M)"
  end
  if value == "O" then
    return "Quote Reject Reason: Invalid Manual Order Indicator (O)"
  end
  if value == "Q" then
    return "Quote Reject Reason: Invalid Quote Update Id (Q)"
  end
  if value == "R" then
    return "Quote Reject Reason: Futures Root Does Not Match Across Quotes (R)"
  end
  if value == "S" then
    return "Quote Reject Reason: Symbol Not Found (S)"
  end
  if value == "U" then
    return "Quote Reject Reason: Symbol Range Unreachable (U)"
  end
  if value == "W" then
    return "Quote Reject Reason: Invalid Wash Prevent Type (W)"
  end
  if value == "a" then
    return "Quote Reject Reason: Admin (a)"
  end
  if value == "c" then
    return "Quote Reject Reason: Invalid Capacity (c)"
  end
  if value == "d" then
    return "Quote Reject Reason: Close Only (d)"
  end
  if value == "e" then
    return "Quote Reject Reason: Invalid Oeoid (e)"
  end
  if value == "f" then
    return "Quote Reject Reason: Risk management EFID or Custom Group Id level (f)"
  end
  if value == "i" then
    return "Quote Reject Reason: Invalid Cti Code (i)"
  end
  if value == "m" then
    return "Quote Reject Reason: Invalid Wash Method (m)"
  end
  if value == "n" then
    return "Quote Reject Reason: Exceeds Max Notional Value Per Order (n)"
  end
  if value == "o" then
    return "Quote Reject Reason: Invalid Open Close (o)"
  end
  if value == "r" then
    return "Quote Reject Reason: Invalid Remove (r)"
  end
  if value == "s" then
    return "Quote Reject Reason: Invalid Side (s)"
  end
  if value == "u" then
    return "Quote Reject Reason: Limit Up Limit Down Luld (u)"
  end
  if value == "x" then
    return "Quote Reject Reason: Exceeds Max Size Per Order (x)"
  end
  if value == "y" then
    return "Quote Reject Reason: Quote received by CFE during replay (y)"
  end
  if value == "z" then
    return "Quote Reject Reason: Invalid Size Modifier (z)"
  end

  return "Quote Reject Reason: Unknown("..value..")"
end

-- Dissect: Quote Reject Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Quote Reject Reason: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Result: Result of the quote request

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_result = {}

-- Size: Quote Result
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_result.size = 1

-- Display: Quote Result
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_result.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Quote Result: No Value"
  end

  if value == "A" then
    return "Quote Result: New Quote (A)"
  end
  if value == "L" then
    return "Quote Result: Modified Loss Of Priority (L)"
  end
  if value == "R" then
    return "Quote Result: Modified Retains Priority (R)"
  end
  if value == "N" then
    return "Quote Result: No Change (N)"
  end
  if value == "D" then
    return "Quote Result: New Quote, but may remove liquidity (D)"
  end
  if value == "d" then
    return "Quote Result: Modified But May Remove Liquidity (d)"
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
    return "Quote Result: Risk Management Efid Or Custom Group Id Level (f)"
  end
  if value == "S" then
    return "Quote Result: Rejected Symbol Not Found (S)"
  end
  if value == "p" then
    return "Quote Result: Rejected Invalid Price (p)"
  end
  if value == "s" then
    return "Quote Result: Risk Management Product Root Level (s)"
  end
  if value == "n" then
    return "Quote Result: Risk management configuration is insufficient (n)"
  end
  if value == "u" then
    return "Quote Result: Rejected Other Reason (u)"
  end

  return "Quote Result: Unknown("..value..")"
end

-- Dissect: Quote Result
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_result.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_result.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_result.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Quote Result: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_result, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Symbol: CFE native identifier of the instrument being quoted

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_symbol = {}

-- Size: Quote Symbol
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_symbol.size = 6

-- Display: Quote Symbol
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Quote Symbol: No Value"
  end

  return "Quote Symbol: "..value
end

-- Dissect: Quote Symbol
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_symbol.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_symbol.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Quote Symbol: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Update Id: Id chosen by the client

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_id = {}

-- Size: Quote Update Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_id.size = 16

-- Display: Quote Update Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Quote Update Id: No Value"
  end

  return "Quote Update Id: "..value
end

-- Dissect: Quote Update Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_id.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Quote Update Id: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_update_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replay Unspecified Unit: Controls replay behavior for unknown units.

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.replay_unspecified_unit = {}

-- Size: Replay Unspecified Unit
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.replay_unspecified_unit.size = 1

-- Parse: Replay Unspecified Unit
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.replay_unspecified_unit.parse = TvbRange.string

-- Display: Replay Unspecified Unit
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.replay_unspecified_unit.labels = {
  ["F"] = "Replay Unspecified Unit: Fail If Unit Not Specified (F)",
  ["R"] = "Replay Unspecified Unit: Replay Any Unspecified Unit From Zero (R)",
  ["S"] = "Replay Unspecified Unit: Skip Replay Of Unspecified Units (S)",
}

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.replay_unspecified_unit.display = function(value)
  return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.replay_unspecified_unit.labels[value] or "Replay Unspecified Unit: Unknown("..value..")"
end

-- Dissect: Replay Unspecified Unit
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.replay_unspecified_unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.replay_unspecified_unit.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.replay_unspecified_unit.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.replay_unspecified_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.replay_unspecified_unit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Request Received Time: The earliest timestamp, populated with nanosecond precision, recorded by
-- CFE of the corresponding inbound message being acknowledged

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.request_received_time = {}

-- Size: Request Received Time
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.request_received_time.size = 8

-- Parse: Request Received Time
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.request_received_time.parse = TvbRange.le_uint64

-- Dissect: Request Received Time
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.request_received_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.request_received_time.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.request_received_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.request_received_time
  if cboe_cfefutures_binaryorderentry_boe3_v1_1_38.timestamp_format == 3 then field = omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.request_received_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved Field: Reserved header field

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reserved_field = {}

-- Size: Reserved Field
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reserved_field.size = 1

-- Parse: Reserved Field
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reserved_field.parse = TvbRange.bytes

-- Display: Reserved Field
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reserved_field.display = function(value)
  return "Reserved Field: "..value
end

-- Dissect: Reserved Field
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reserved_field.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reserved_field.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reserved_field.parse(range):tohex(false, " ")
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reserved_field.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.reserved_field, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Restatement Reason: The reason for this Quote Restated message

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.restatement_reason = {}

-- Size: Restatement Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.restatement_reason.size = 1

-- Display: Restatement Reason
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.restatement_reason.display = function(value)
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
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.restatement_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.restatement_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.restatement_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Restatement Reason: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.restatement_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Risk Reset Result: Result of risk rest

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_reset_result = {}

-- Size: Risk Reset Result
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_reset_result.size = 1

-- Display: Risk Reset Result
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_reset_result.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Risk Reset Result: No Value"
  end

  if value == " " then
    return "Risk Reset Result: Ignored (<whitespace>)"
  end
  if value == "Y" then
    return "Risk Reset Result: Success (Y)"
  end
  if value == "F" then
    return "Risk Reset Result: Rejected Exceeds Firm Reset Limit (F)"
  end
  if value == "C" then
    return "Risk Reset Result: Rejected exceeds Custom Group Id limit (C)"
  end
  if value == "E" then
    return "Risk Reset Result: Rejected Empty Reset Risk Field (E)"
  end
  if value == "I" then
    return "Risk Reset Result: Rejected Incorrect Data Center (I)"
  end
  if value == "S" then
    return "Risk Reset Result: Rejected exceeds product level reset limit (S)"
  end
  if value == "U" then
    return "Risk Reset Result: Rejected Invalid Risk Root (U)"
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
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_reset_result.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_reset_result.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_reset_result.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 and range:raw() ~= "\32" then
    display = "Risk Reset Result: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.risk_reset_result, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Risk Status Id: Unique identifier for this Reset Risk request

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_status_id = {}

-- Size: Risk Status Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_status_id.size = 16

-- Display: Risk Status Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_status_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Risk Status Id: No Value"
  end

  return "Risk Status Id: "..value
end

-- Dissect: Risk Status Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_status_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_status_id.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_status_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Risk Status Id: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.risk_status_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Secondary Exec Id: Indicates whether an execution is a spread or a simple instrument execution
-- that is part of a spread trade

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.secondary_exec_id = {}

-- Size: Secondary Exec Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.secondary_exec_id.size = 8

-- Parse: Secondary Exec Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.secondary_exec_id.parse = TvbRange.le_uint64

-- Display: Secondary Exec Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.secondary_exec_id.display = function(value)
  return "Secondary Exec Id: "..value
end

-- Dissect: Secondary Exec Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.secondary_exec_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.secondary_exec_id.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.secondary_exec_id.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.secondary_exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.secondary_exec_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Desc: The Options on Futures identifier name

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.security_desc = {}

-- Size: Security Desc
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.security_desc.size = 16

-- Display: Security Desc
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.security_desc.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Desc: No Value"
  end

  return "Security Desc: "..value
end

-- Dissect: Security Desc
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.security_desc.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.security_desc.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.security_desc.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Security Desc: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.security_desc, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Type: 6th character: Security Type

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.security_type = {}

-- Size: Security Type
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.security_type.size = 1

-- Display: Security Type
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.security_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Security Type: No Value"
  end

  if value == "F" then
    return "Security Type: Futures Only (F)"
  end
  if value == "O" then
    return "Security Type: Options Only (O)"
  end
  if value == "A" then
    return "Security Type: All Futures And Options (A)"
  end

  return "Security Type: Unknown("..value..")"
end

-- Dissect: Security Type
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.security_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.security_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.security_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Security Type: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.security_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: Last Received Sequence number for the unit.

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sequence_number = {}

-- Size: Sequence Number
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sequence_number.size = 4

-- Parse: Sequence Number
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sequence_number.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sequence_number.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Id: Session Id as supplied by CFE

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.session_id = {}

-- Size: Session Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.session_id.size = 4

-- Display: Session Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.session_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session Id: No Value"
  end

  return "Session Id: "..value
end

-- Dissect: Session Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.session_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.session_id.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.session_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Session Id: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Sub Id: Session Sub Id as supplied by CFE

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.session_sub_id = {}

-- Size: Session Sub Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.session_sub_id.size = 4

-- Display: Session Sub Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.session_sub_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session Sub Id: No Value"
  end

  return "Session Sub Id: "..value
end

-- Dissect: Session Sub Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.session_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.session_sub_id.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.session_sub_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Session Sub Id: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.session_sub_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side = {}

-- Size: Side
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.size = 1

-- Display: Side
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.display = function(value)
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

  return "Side: Unknown("..value..")"
end

-- Dissect: Side
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Side: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Size Modifier: Controls the behavior of the quote OrderQty field

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.size_modifier = {}

-- Size: Size Modifier
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.size_modifier.size = 1

-- Display: Size Modifier
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.size_modifier.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Size Modifier: New Quote Size"
  end

  if value == "R" then
    return "Size Modifier: Reduced Size (R)"
  end
  if value == 0 then
    return "Size Modifier: New Quote Size"
  end

  return "Size Modifier: Unknown("..value..")"
end

-- Dissect: Size Modifier
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.size_modifier.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.size_modifier.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.size_modifier.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Size Modifier: New Quote Size"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.size_modifier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Start Of Message: B0 E3 (58288)

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.start_of_message = {}

-- Size: Start Of Message
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.start_of_message.size = 2

-- Parse: Start Of Message
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.start_of_message.parse = TvbRange.le_uint

-- Display: Start Of Message
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.start_of_message.display = function(value)
  if value == 58288 then
    return "Start Of Message: Start (58288)"
  end

  return "Start Of Message: Unknown("..value..")"
end

-- Dissect: Start Of Message
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.start_of_message.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.start_of_message.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.start_of_message.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.start_of_message.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.start_of_message, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stop Px: Stop price

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.stop_px = {}

-- Size: Stop Px
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.stop_px.size = 8

-- Parse: Stop Px
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.stop_px.parse = TvbRange.le_int64

-- Display: Stop Px
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.stop_px.display = function(value)
  return "Stop Px: "..value
end

-- Translate: Stop Px
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.stop_px.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Stop Px
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.stop_px.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.stop_px.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.stop_px.parse(range)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.stop_px.translate(raw)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.stop_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.stop_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sub Liquidity Indicator: Additional information about the liquidity of an order

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sub_liquidity_indicator = {}

-- Size: Sub Liquidity Indicator
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sub_liquidity_indicator.size = 1

-- Display: Sub Liquidity Indicator
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sub_liquidity_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Sub Liquidity Indicator: No Additional Information"
  end

  if value == "C" then
    return "Sub Liquidity Indicator: Carried Order Indicator (C)"
  end
  if value == "U" then
    return "Sub Liquidity Indicator: Qualifying Market Turner Order (U)"
  end
  if value == 0 then
    return "Sub Liquidity Indicator: No Additional Information"
  end

  return "Sub Liquidity Indicator: Unknown("..value..")"
end

-- Dissect: Sub Liquidity Indicator
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sub_liquidity_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sub_liquidity_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sub_liquidity_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Sub Liquidity Indicator: No Additional Information"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.sub_liquidity_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol: Simple Instruments can be specified by providing the mapped symbol format in the Symbol
-- field or by providing the product name (e

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol = {}

-- Size: Symbol
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol.size = 8

-- Display: Symbol
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Symbol: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Fill: The two bytes that fill a symbol's eight

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol_fill = {}

-- Size: Symbol Fill
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol_fill.size = 2

-- Display: Symbol Fill
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol_fill.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol Fill: No Value"
  end

  return "Symbol Fill: "..value
end

-- Dissect: Symbol Fill
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol_fill.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol_fill.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol_fill.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.symbol_fill, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Text: Human readable text with more information

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.text = {}

-- Size: Text
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.text.size = 60

-- Display: Text
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Text: No Value"
  end

  return "Text: "..value
end

-- Dissect: Text
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.text.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.text.size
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

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.text.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Text: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.text, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time In Force

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.time_in_force = {}

-- Size: Time In Force
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.time_in_force.size = 1

-- Display: Time In Force
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.time_in_force.display = function(value)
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
  if value == "3" then
    return "Time In Force: Ioc (3)"
  end
  if value == "4" then
    return "Time In Force: Fok (4)"
  end
  if value == "6" then
    return "Time In Force: Gtd (6)"
  end

  return "Time In Force: Unknown("..value..")"
end

-- Dissect: Time In Force
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.time_in_force.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.time_in_force.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Time In Force: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.time_in_force, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Date: Business date of the execution

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_date = {}

-- Size: Trade Date
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_date.size = 4

-- Parse: Trade Date
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_date.parse = TvbRange.le_uint

-- Display: Trade Date
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Trade Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Trade Date
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_date.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_date.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_date.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.trade_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Group Id

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trading_group_id = {}

-- Size: Trading Group Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trading_group_id.size = 1

-- Display: Trading Group Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trading_group_id.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trading Group Id: No Value"
  end

  return "Trading Group Id: "..value
end

-- Dissect: Trading Group Id
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trading_group_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trading_group_id.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trading_group_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trading Group Id: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.trading_group_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transaction Time: The time the event occurred in the CFE Matching Engine (not the time the
-- message was sent)

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time = {}

-- Size: Transaction Time
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.size = 8

-- Parse: Transaction Time
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.parse = TvbRange.le_uint64

-- Dissect: Transaction Time
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.transaction_time
  if cboe_cfefutures_binaryorderentry_boe3_v1_1_38.timestamp_format == 3 then field = omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.transaction_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unique Id Level: Gtc Order Filter

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unique_id_level = {}

-- Size: Unique Id Level
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unique_id_level.size = 1

-- Display: Unique Id Level
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unique_id_level.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Unique Id Level: No Value"
  end

  if value == "N" then
    return "Unique Id Level: None (N)"
  end
  if value == "F" then
    return "Unique Id Level: Tph (F)"
  end
  if value == "M" then
    return "Unique Id Level: Efid (M)"
  end

  return "Unique Id Level: Unknown("..value..")"
end

-- Dissect: Unique Id Level
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unique_id_level.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unique_id_level.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unique_id_level.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Unique Id Level: No Value"
  end

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.unique_id_level, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Unit Number: A unit number.

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unit_number = {}

-- Size: Unit Number
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unit_number.size = 1

-- Parse: Unit Number
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unit_number.parse = TvbRange.uint

-- Display: Unit Number
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unit_number.display = function(value)
  return "Unit Number: "..value
end

-- Dissect: Unit Number
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unit_number.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unit_number.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unit_number.parse(range)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unit_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.unit_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Working Price: The price at which the quote is working on the order book

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.working_price = {}

-- Size: Working Price
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.working_price.size = 8

-- Parse: Working Price
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.working_price.parse = TvbRange.le_int64

-- Display: Working Price
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.working_price.display = function(value)
  return "Working Price: "..value
end

-- Translate: Working Price
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.working_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Working Price
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.working_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.working_price.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.working_price.parse(range)
  local value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.working_price.translate(raw)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.working_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.working_price, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Cboe CfeFutures BinaryOrderEntry Boe3 1.1.38
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- New Complex Instrument Rejected Option: The New Complex Instrument Rejected indicates that a
-- requested complex strategy has been rejected

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_rejected_option = {}

-- Size: New Complex Instrument Rejected Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_rejected_option.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.complex_instrument_reject_reason.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.text.size

-- Display: New Complex Instrument Rejected Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_rejected_option.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Complex Instrument Rejected Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_rejected_option.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.dissect(buffer, index, packet, parent)

  -- Complex Instrument Reject Reason: Text
  index, complex_instrument_reject_reason = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.complex_instrument_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Complex Instrument Rejected Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_rejected_option.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.new_complex_instrument_rejected_option, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_rejected_option.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_rejected_option.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_rejected_option.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Option Leg

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.option_leg = {}

-- Size: Option Leg
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.option_leg.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_symbol.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_ratio_qty.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_side.size

-- Display: Option Leg
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.option_leg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Option Leg
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.option_leg.fields = function(buffer, offset, packet, parent, option_leg_index)
  local index = offset

  -- Implicit Option Leg Index
  if option_leg_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.option_leg_index, option_leg_index)
    tree.set_generated(iteration)
  end

  -- Leg Symbol: Alphanumeric
  index, leg_symbol = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_symbol.dissect(buffer, index, packet, parent)

  -- Leg Ratio Qty: Binary
  index, leg_ratio_qty = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_ratio_qty.dissect(buffer, index, packet, parent)

  -- Leg Side: Text
  index, leg_side = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Option Leg
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.option_leg.dissect = function(buffer, offset, packet, parent, option_leg_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.option_leg, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.option_leg.fields(buffer, offset, packet, parent, option_leg_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.option_leg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.option_leg.fields(buffer, offset, packet, parent, option_leg_index)
  end
end

-----------------------------------------------------------------------
-- New Complex Instrument Accepted Option: The New Complex Instrument Acceptedmessage indicates
-- acceptance of a complex strategy

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_accepted_option = {}

-- Calculate size of: New Complex Instrument Accepted Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_accepted_option.size = function(buffer, offset)
  local index = 0

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.no_of_complex_instruments.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_cnt.size

  -- Calculate field size from count
  local option_leg_count = buffer(offset + index - 1, 1):uint()
  index = index + option_leg_count * 13

  return index
end

-- Display: New Complex Instrument Accepted Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_accepted_option.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Complex Instrument Accepted Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_accepted_option.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol.dissect(buffer, index, packet, parent)

  -- No Of Complex Instruments: Binary
  index, no_of_complex_instruments = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.no_of_complex_instruments.dissect(buffer, index, packet, parent)

  -- Leg Cnt: Binary
  index, leg_cnt = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_cnt.dissect(buffer, index, packet, parent)

  -- Repeating: Option Leg
  for option_leg_index = 1, leg_cnt do
    index, option_leg = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.option_leg.dissect(buffer, index, packet, parent, option_leg_index)
  end

  return index
end

-- Dissect: New Complex Instrument Accepted Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_accepted_option.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.new_complex_instrument_accepted_option, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_accepted_option.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_accepted_option.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_accepted_option.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Reset Risk Acknowledgement: Response to a Reset Risk request

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reset_risk_acknowledgement = {}

-- Size: Reset Risk Acknowledgement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reset_risk_acknowledgement.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_status_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_reset_result.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.request_received_time.size

-- Display: Reset Risk Acknowledgement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reset_risk_acknowledgement.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reset Risk Acknowledgement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reset_risk_acknowledgement.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Risk Status Id: Text
  index, risk_status_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_status_id.dissect(buffer, index, packet, parent)

  -- Risk Reset Result: Text
  index, risk_reset_result = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_reset_result.dissect(buffer, index, packet, parent)

  -- Request Received Time: DateTime
  index, request_received_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.request_received_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reset Risk Acknowledgement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reset_risk_acknowledgement.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.reset_risk_acknowledgement, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reset_risk_acknowledgement.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reset_risk_acknowledgement.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reset_risk_acknowledgement.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Tas Quote Restatement: A TAS Quote Restatement is sent post-settlement time for each TAS quote
-- execution during the associated business day to communicate the updated Price and Symbol
-- associated with the cleared execution

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.tas_quote_restatement = {}

-- Size: Tas Quote Restatement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.tas_quote_restatement.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_symbol.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_symbol.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_price.size

-- Display: Tas Quote Restatement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.tas_quote_restatement.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tas Quote Restatement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.tas_quote_restatement.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.dissect(buffer, index, packet, parent)

  -- Quote Update Id: Text
  index, quote_update_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_id.dissect(buffer, index, packet, parent)

  -- Exec Id: Binary
  index, exec_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_id.dissect(buffer, index, packet, parent)

  -- Quote Symbol: Alphanumeric
  index, quote_symbol = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_symbol.dissect(buffer, index, packet, parent)

  -- Clearing Symbol: Alphanumeric
  index, clearing_symbol = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_symbol.dissect(buffer, index, packet, parent)

  -- Clearing Price: BinaryPrice
  index, clearing_price = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Tas Quote Restatement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.tas_quote_restatement.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.tas_quote_restatement, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.tas_quote_restatement.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.tas_quote_restatement.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.tas_quote_restatement.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Quote Cancelled: A Quote Cancelled message will be sent to indicate an unsolicited cancellation
-- of a quote entered with a Quote Update message

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_cancelled = {}

-- Size: Quote Cancelled
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_cancelled.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_symbol.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_reason.size

-- Display: Quote Cancelled
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_cancelled.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Cancelled
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_cancelled.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.dissect(buffer, index, packet, parent)

  -- Quote Update Id: Text
  index, quote_update_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_id.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_id.dissect(buffer, index, packet, parent)

  -- Quote Symbol: Alphanumeric
  index, quote_symbol = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_symbol.dissect(buffer, index, packet, parent)

  -- Side: Text
  index, side = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.dissect(buffer, index, packet, parent)

  -- Cancel Reason: Text
  index, cancel_reason = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Cancelled
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_cancelled.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_cancelled, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_cancelled.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_cancelled.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_cancelled.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Quote Execution: A Quote Execution message is used to indicate an execution has occurred on a
-- resting quote

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_execution = {}

-- Size: Quote Execution
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_execution.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_symbol.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_shares.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_px.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leaves_qty.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.base_liquidity_indicator.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sub_liquidity_indicator.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fee_code.size

-- Display: Quote Execution
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_execution.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Execution
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_execution.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.dissect(buffer, index, packet, parent)

  -- Quote Update Id: Text
  index, quote_update_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_id.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_id.dissect(buffer, index, packet, parent)

  -- Exec Id: Binary
  index, exec_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_id.dissect(buffer, index, packet, parent)

  -- Quote Symbol: Alphanumeric
  index, quote_symbol = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_symbol.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.dissect(buffer, index, packet, parent)

  -- Last Shares: Binary
  index, last_shares = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_shares.dissect(buffer, index, packet, parent)

  -- Last Px: BinaryPrice
  index, last_px = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_px.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Binary
  index, leaves_qty = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leaves_qty.dissect(buffer, index, packet, parent)

  -- Side: Text
  index, side = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.dissect(buffer, index, packet, parent)

  -- Base Liquidity Indicator: Alphanumeric
  index, base_liquidity_indicator = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.base_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Sub Liquidity Indicator: Text
  index, sub_liquidity_indicator = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sub_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Fee Code: Alphanumeric
  index, fee_code = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fee_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Execution
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_execution.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_execution, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_execution.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_execution.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_execution.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Quote Restated: Quote Restatedmessages are sent to inform the TPH that an order has been
-- asynchronously modified for some reason by CFE

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_restated = {}

-- Size: Quote Restated
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_restated.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leaves_qty.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.working_price.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_symbol.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.restatement_reason.size

-- Display: Quote Restated
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_restated.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Restated
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_restated.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.dissect(buffer, index, packet, parent)

  -- Quote Update Id: Text
  index, quote_update_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_id.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_id.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Binary
  index, leaves_qty = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leaves_qty.dissect(buffer, index, packet, parent)

  -- Working Price: BinaryPrice
  index, working_price = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.working_price.dissect(buffer, index, packet, parent)

  -- Quote Symbol: Alphanumeric
  index, quote_symbol = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_symbol.dissect(buffer, index, packet, parent)

  -- Side: Text
  index, side = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.dissect(buffer, index, packet, parent)

  -- Restatement Reason: Text
  index, restatement_reason = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.restatement_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Restated
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_restated.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_restated, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_restated.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_restated.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_restated.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Quote Update Rejected: Quote Update Rejected messages are sent in response to a Quote Update or
-- Quote Update Option message when the entire quote block is rejected by the order handler

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_rejected = {}

-- Size: Quote Update Rejected
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_rejected.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_reject_reason.size

-- Display: Quote Update Rejected
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_rejected.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Update Rejected
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_rejected.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.dissect(buffer, index, packet, parent)

  -- Quote Update Id: Text
  index, quote_update_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_id.dissect(buffer, index, packet, parent)

  -- Quote Reject Reason: Text
  index, quote_reject_reason = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_reject_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Update Rejected
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_rejected.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_update_rejected, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_rejected.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_rejected.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_rejected.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Quote Update Acknowledgement Group

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_acknowledgement_group = {}

-- Size: Quote Update Acknowledgement Group
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_acknowledgement_group.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_result.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sub_liquidity_indicator.size

-- Display: Quote Update Acknowledgement Group
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_acknowledgement_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Update Acknowledgement Group
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_acknowledgement_group.fields = function(buffer, offset, packet, parent, quote_update_acknowledgement_group_index)
  local index = offset

  -- Implicit Quote Update Acknowledgement Group Index
  if quote_update_acknowledgement_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_update_acknowledgement_group_index, quote_update_acknowledgement_group_index)
    tree.set_generated(iteration)
  end

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_id.dissect(buffer, index, packet, parent)

  -- Quote Result: Text
  index, quote_result = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_result.dissect(buffer, index, packet, parent)

  -- Sub Liquidity Indicator: Text
  index, sub_liquidity_indicator = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sub_liquidity_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Update Acknowledgement Group
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_acknowledgement_group.dissect = function(buffer, offset, packet, parent, quote_update_acknowledgement_group_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_update_acknowledgement_group, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_acknowledgement_group.fields(buffer, offset, packet, parent, quote_update_acknowledgement_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_acknowledgement_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_acknowledgement_group.fields(buffer, offset, packet, parent, quote_update_acknowledgement_group_index)
  end
end

-----------------------------------------------------------------------
-- Quote Update Acknowledgement: Quote Update Acknowledgment messages are sent in response to a
-- Quote Update or Quote Update Option message

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_acknowledgement = {}

-- Calculate size of: Quote Update Acknowledgement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_acknowledgement.size = function(buffer, offset)
  local index = 0

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_id.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.request_received_time.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_cnt.size

  -- Calculate field size from count
  local quote_update_acknowledgement_group_count = buffer(offset + index - 1, 1):uint()
  index = index + quote_update_acknowledgement_group_count * 10

  return index
end

-- Display: Quote Update Acknowledgement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_acknowledgement.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Update Acknowledgement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_acknowledgement.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.dissect(buffer, index, packet, parent)

  -- Quote Update Id: Text
  index, quote_update_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_id.dissect(buffer, index, packet, parent)

  -- Request Received Time: DateTime
  index, request_received_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.request_received_time.dissect(buffer, index, packet, parent)

  -- Quote Cnt: Binary
  index, quote_cnt = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_cnt.dissect(buffer, index, packet, parent)

  -- Repeating: Quote Update Acknowledgement Group
  for quote_update_acknowledgement_group_index = 1, quote_cnt do
    index, quote_update_acknowledgement_group = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_acknowledgement_group.dissect(buffer, index, packet, parent, quote_update_acknowledgement_group_index)
  end

  return index
end

-- Dissect: Quote Update Acknowledgement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_acknowledgement.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_update_acknowledgement, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_acknowledgement.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_acknowledgement.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_acknowledgement.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Tas Restatement: A Tas Restatement is sent post-settlement time for each TAS execution during the
-- associated business day to communicate the updated Price and Symbol associated with the cleared
-- execution

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.tas_restatement = {}

-- Size: Tas Restatement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.tas_restatement.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.maturity_date.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_shares.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_px.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fee_code.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_date.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_price.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_symbol.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.multileg_reporting_type.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.secondary_exec_id.size

-- Display: Tas Restatement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.tas_restatement.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tas Restatement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.tas_restatement.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.dissect(buffer, index, packet, parent)

  -- Exec Id: Binary
  index, exec_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_id.dissect(buffer, index, packet, parent)

  -- Side: Text
  index, side = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol.dissect(buffer, index, packet, parent)

  -- Maturity Date: Date
  index, maturity_date = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.maturity_date.dissect(buffer, index, packet, parent)

  -- Last Shares: Binary
  index, last_shares = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_shares.dissect(buffer, index, packet, parent)

  -- Last Px: BinaryPrice
  index, last_px = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_px.dissect(buffer, index, packet, parent)

  -- Fee Code: Alphanumeric
  index, fee_code = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fee_code.dissect(buffer, index, packet, parent)

  -- Trade Date: Date
  index, trade_date = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_date.dissect(buffer, index, packet, parent)

  -- Clearing Price: BinaryPrice
  index, clearing_price = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_price.dissect(buffer, index, packet, parent)

  -- Clearing Symbol: Alphanumeric
  index, clearing_symbol = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_symbol.dissect(buffer, index, packet, parent)

  -- Multileg Reporting Type: Text
  index, multileg_reporting_type = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.multileg_reporting_type.dissect(buffer, index, packet, parent)

  -- Secondary Exec Id: Binary
  index, secondary_exec_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.secondary_exec_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Tas Restatement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.tas_restatement.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.tas_restatement, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.tas_restatement.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.tas_restatement.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.tas_restatement.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Cancel Correct Option: Used to provide notification that an option trade has been cancelled
-- or corrected

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_cancel_correct_option = {}

-- Size: Trade Cancel Correct Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_cancel_correct_option.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_ref_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.base_liquidity_indicator.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_account.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_shares.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_px.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.corrected_price.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.orig_time.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.capacity.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.security_desc.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.open_close.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cmta_number.size

-- Display: Trade Cancel Correct Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_cancel_correct_option.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Correct Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_cancel_correct_option.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Exec Ref Id: Binary
  index, exec_ref_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_ref_id.dissect(buffer, index, packet, parent)

  -- Side: Text
  index, side = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.dissect(buffer, index, packet, parent)

  -- Base Liquidity Indicator: Alphanumeric
  index, base_liquidity_indicator = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.base_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_account.dissect(buffer, index, packet, parent)

  -- Last Shares: Binary
  index, last_shares = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_shares.dissect(buffer, index, packet, parent)

  -- Last Px: BinaryPrice
  index, last_px = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_px.dissect(buffer, index, packet, parent)

  -- Corrected Price: BinaryPrice
  index, corrected_price = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.corrected_price.dissect(buffer, index, packet, parent)

  -- Orig Time: DateTime
  index, orig_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.orig_time.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol.dissect(buffer, index, packet, parent)

  -- Capacity: Alphanumeric
  index, capacity = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.capacity.dissect(buffer, index, packet, parent)

  -- Security Desc: Text
  index, security_desc = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.security_desc.dissect(buffer, index, packet, parent)

  -- Open Close: Alphanumeric
  index, open_close = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.open_close.dissect(buffer, index, packet, parent)

  -- Cmta Number: Binary
  index, cmta_number = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cmta_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancel Correct Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_cancel_correct_option.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.trade_cancel_correct_option, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_cancel_correct_option.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_cancel_correct_option.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_cancel_correct_option.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Cancel Correct: Used to provide notification that a trade has been cancelled or corrected

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_cancel_correct = {}

-- Size: Trade Cancel Correct
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_cancel_correct.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_ref_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.base_liquidity_indicator.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_account.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_shares.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_px.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.corrected_price.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.orig_time.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.capacity.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.maturity_date.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.open_close.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cmta_number.size

-- Display: Trade Cancel Correct
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_cancel_correct.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Correct
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_cancel_correct.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Exec Ref Id: Binary
  index, exec_ref_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_ref_id.dissect(buffer, index, packet, parent)

  -- Side: Text
  index, side = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.dissect(buffer, index, packet, parent)

  -- Base Liquidity Indicator: Alphanumeric
  index, base_liquidity_indicator = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.base_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_account.dissect(buffer, index, packet, parent)

  -- Last Shares: Binary
  index, last_shares = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_shares.dissect(buffer, index, packet, parent)

  -- Last Px: BinaryPrice
  index, last_px = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_px.dissect(buffer, index, packet, parent)

  -- Corrected Price: BinaryPrice
  index, corrected_price = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.corrected_price.dissect(buffer, index, packet, parent)

  -- Orig Time: DateTime
  index, orig_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.orig_time.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol.dissect(buffer, index, packet, parent)

  -- Capacity: Alphanumeric
  index, capacity = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.capacity.dissect(buffer, index, packet, parent)

  -- Maturity Date: Date
  index, maturity_date = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.maturity_date.dissect(buffer, index, packet, parent)

  -- Open Close: Alphanumeric
  index, open_close = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.open_close.dissect(buffer, index, packet, parent)

  -- Cmta Number: Binary
  index, cmta_number = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cmta_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Cancel Correct
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_cancel_correct.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.trade_cancel_correct, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_cancel_correct.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_cancel_correct.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_cancel_correct.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Purge Rejected: A Purge Rejected message is sent in response to a Purge Orders message to
-- indicate that the mass cancellation cannot occur

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_rejected = {}

-- Size: Purge Rejected
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_rejected.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_reject_reason.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.text.size

-- Display: Purge Rejected
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_rejected.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Purge Rejected
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_rejected.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.dissect(buffer, index, packet, parent)

  -- Mass Cancel Id: Text
  index, mass_cancel_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_id.dissect(buffer, index, packet, parent)

  -- Purge Reject Reason: Text
  index, purge_reject_reason = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Purge Rejected
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_rejected.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.purge_rejected, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_rejected.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_rejected.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_rejected.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Purge Acknowledgement: A Purge Acknowledgment is an unsequenced message sent when a Purge Orders
-- message requesting an order purge has completed cancelling all individual orders

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_acknowledgement = {}

-- Size: Purge Acknowledgement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_acknowledgement.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancelled_order_count.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.request_received_time.size

-- Display: Purge Acknowledgement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_acknowledgement.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Purge Acknowledgement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_acknowledgement.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.dissect(buffer, index, packet, parent)

  -- Mass Cancel Id: Text
  index, mass_cancel_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_id.dissect(buffer, index, packet, parent)

  -- Cancelled Order Count: Binary
  index, cancelled_order_count = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancelled_order_count.dissect(buffer, index, packet, parent)

  -- Request Received Time: DateTime
  index, request_received_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.request_received_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Purge Acknowledgement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_acknowledgement.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.purge_acknowledgement, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_acknowledgement.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_acknowledgement.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_acknowledgement.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Cancel Rejected: A Mass Cancel Rejected message is sent in response to a Mass Cancel Order
-- message to indicate that the mass cancellation cannot occur

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_rejected = {}

-- Size: Mass Cancel Rejected
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_rejected.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_reject_reason.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.text.size

-- Display: Mass Cancel Rejected
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_rejected.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Rejected
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_rejected.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.dissect(buffer, index, packet, parent)

  -- Mass Cancel Id: Text
  index, mass_cancel_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_id.dissect(buffer, index, packet, parent)

  -- Mass Cancel Reject Reason: Text
  index, mass_cancel_reject_reason = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Rejected
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_rejected.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.mass_cancel_rejected, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_rejected.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_rejected.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_rejected.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Cancel Acknowledgement: A Mass Cancel Acknowledgment is an unsequenced message sent when a
-- Cancel Order or Purge Orders message requesting a mass cancellation has completed cancelling all
-- individual orders

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_acknowledgement = {}

-- Size: Mass Cancel Acknowledgement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_acknowledgement.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancelled_order_count.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.request_received_time.size

-- Display: Mass Cancel Acknowledgement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_acknowledgement.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Acknowledgement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_acknowledgement.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.dissect(buffer, index, packet, parent)

  -- Mass Cancel Id: Text
  index, mass_cancel_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_id.dissect(buffer, index, packet, parent)

  -- Cancelled Order Count: Binary
  index, cancelled_order_count = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancelled_order_count.dissect(buffer, index, packet, parent)

  -- Request Received Time: DateTime
  index, request_received_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.request_received_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Acknowledgement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_acknowledgement.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.mass_cancel_acknowledgement, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_acknowledgement.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_acknowledgement.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_acknowledgement.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cancel Rejected: A Cancel Rejected message is sent in response to a Cancel Order message to
-- indicate that the cancellation cannot occur

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_rejected = {}

-- Size: Cancel Rejected
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_rejected.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_reject_reason.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.text.size

-- Display: Cancel Rejected
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_rejected.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Rejected
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_rejected.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.dissect(buffer, index, packet, parent)

  -- Cancel Reject Reason: Text
  index, cancel_reject_reason = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Rejected
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_rejected.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.cancel_rejected, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_rejected.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_rejected.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_rejected.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Cancelled: Order Cancelled message

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_cancelled = {}

-- Size: Order Cancelled
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_cancelled.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_reason.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.request_received_time.size

-- Display: Order Cancelled
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_cancelled.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancelled
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_cancelled.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.dissect(buffer, index, packet, parent)

  -- Cancel Reason: Text
  index, cancel_reason = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_reason.dissect(buffer, index, packet, parent)

  -- Request Received Time: DateTime
  index, request_received_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.request_received_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancelled
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_cancelled.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.order_cancelled, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_cancelled.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_cancelled.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_cancelled.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Execution Option: An Order Execution is sent for each fill on an order

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_execution_option = {}

-- Size: Order Execution Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_execution_option.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_shares.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_px.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leaves_qty.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.base_liquidity_indicator.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sub_liquidity_indicator.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.security_desc.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fee_code.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_date.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_size.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.pending_status.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.multileg_reporting_type.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.secondary_exec_id.size

-- Display: Order Execution Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_execution_option.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Execution Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_execution_option.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Exec Id: Binary
  index, exec_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_id.dissect(buffer, index, packet, parent)

  -- Last Shares: Binary
  index, last_shares = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_shares.dissect(buffer, index, packet, parent)

  -- Last Px: BinaryPrice
  index, last_px = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_px.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Binary
  index, leaves_qty = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leaves_qty.dissect(buffer, index, packet, parent)

  -- Base Liquidity Indicator: Alphanumeric
  index, base_liquidity_indicator = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.base_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Sub Liquidity Indicator: Text
  index, sub_liquidity_indicator = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sub_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Side: Text
  index, side = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.dissect(buffer, index, packet, parent)

  -- Security Desc: Text
  index, security_desc = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.security_desc.dissect(buffer, index, packet, parent)

  -- Fee Code: Alphanumeric
  index, fee_code = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fee_code.dissect(buffer, index, packet, parent)

  -- Trade Date: Date
  index, trade_date = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_date.dissect(buffer, index, packet, parent)

  -- Clearing Size: Binary
  index, clearing_size = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_size.dissect(buffer, index, packet, parent)

  -- Pending Status: Text
  index, pending_status = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.pending_status.dissect(buffer, index, packet, parent)

  -- Multileg Reporting Type: Text
  index, multileg_reporting_type = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.multileg_reporting_type.dissect(buffer, index, packet, parent)

  -- Secondary Exec Id: Binary
  index, secondary_exec_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.secondary_exec_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Execution Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_execution_option.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.order_execution_option, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_execution_option.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_execution_option.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_execution_option.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Execution: AnOrder Executionis sent for each fill on an order

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_execution = {}

-- Size: Order Execution
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_execution.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_shares.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_px.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leaves_qty.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.base_liquidity_indicator.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sub_liquidity_indicator.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.maturity_date.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fee_code.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_date.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_size.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.pending_status.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.multileg_reporting_type.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.secondary_exec_id.size

-- Display: Order Execution
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_execution.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Execution
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_execution.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Exec Id: Binary
  index, exec_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exec_id.dissect(buffer, index, packet, parent)

  -- Last Shares: Binary
  index, last_shares = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_shares.dissect(buffer, index, packet, parent)

  -- Last Px: BinaryPrice
  index, last_px = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.last_px.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Binary
  index, leaves_qty = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leaves_qty.dissect(buffer, index, packet, parent)

  -- Base Liquidity Indicator: Alphanumeric
  index, base_liquidity_indicator = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.base_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Sub Liquidity Indicator: Text
  index, sub_liquidity_indicator = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sub_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Side: Text
  index, side = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.dissect(buffer, index, packet, parent)

  -- Maturity Date: Date
  index, maturity_date = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.maturity_date.dissect(buffer, index, packet, parent)

  -- Fee Code: Alphanumeric
  index, fee_code = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fee_code.dissect(buffer, index, packet, parent)

  -- Trade Date: Date
  index, trade_date = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_date.dissect(buffer, index, packet, parent)

  -- Clearing Size: Binary
  index, clearing_size = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_size.dissect(buffer, index, packet, parent)

  -- Pending Status: Text
  index, pending_status = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.pending_status.dissect(buffer, index, packet, parent)

  -- Multileg Reporting Type: Text
  index, multileg_reporting_type = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.multileg_reporting_type.dissect(buffer, index, packet, parent)

  -- Secondary Exec Id: Binary
  index, secondary_exec_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.secondary_exec_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Execution
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_execution.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.order_execution, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_execution.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_execution.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_execution.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Modify Rejected: Modify Rejected messages are sent in response to a Modify Order for an order
-- which cannot be modified

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.modify_rejected = {}

-- Size: Modify Rejected
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.modify_rejected.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.orig_cl_ord_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.modify_reject_reason.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.text.size

-- Display: Modify Rejected
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.modify_rejected.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Rejected
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.modify_rejected.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Text
  index, orig_cl_ord_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.dissect(buffer, index, packet, parent)

  -- Modify Reject Reason: Text
  index, modify_reject_reason = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.modify_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Rejected
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.modify_rejected.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.modify_rejected, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.modify_rejected.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.modify_rejected.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.modify_rejected.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Modified: Order Modified messages are sent in response to a Modify Order to indicate that
-- the orderhas been successfully modified

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_modified = {}

-- Size: Order Modified
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_modified.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.orig_cl_ord_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.ord_type.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_qty.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leaves_qty.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.base_liquidity_indicator.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.stop_px.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.frequent_trader_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cust_order_handling_inst.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.request_received_time.size

-- Display: Order Modified
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_modified.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modified
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_modified.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Text
  index, orig_cl_ord_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.dissect(buffer, index, packet, parent)

  -- Ord Type: Alphanumeric
  index, ord_type = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.ord_type.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_qty.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Binary
  index, leaves_qty = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leaves_qty.dissect(buffer, index, packet, parent)

  -- Base Liquidity Indicator: Alphanumeric
  index, base_liquidity_indicator = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.base_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Stop Px: BinaryPrice
  index, stop_px = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.stop_px.dissect(buffer, index, packet, parent)

  -- Frequent Trader Id: Alphanumeric
  index, frequent_trader_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.frequent_trader_id.dissect(buffer, index, packet, parent)

  -- Cust Order Handling Inst: Alphanumeric
  index, cust_order_handling_inst = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cust_order_handling_inst.dissect(buffer, index, packet, parent)

  -- Request Received Time: DateTime
  index, request_received_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.request_received_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Modified
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_modified.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.order_modified, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_modified.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_modified.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_modified.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Rejected: Order Rejected messages are sent in response to a New Order which must be
-- rejected

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_rejected = {}

-- Size: Order Rejected
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_rejected.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_reject_reason.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.text.size

-- Display: Order Rejected
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_rejected.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Rejected
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_rejected.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.dissect(buffer, index, packet, parent)

  -- Order Reject Reason: Text
  index, order_reject_reason = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Rejected
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_rejected.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.order_rejected, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_rejected.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_rejected.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_rejected.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Prevent Match

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prevent_match = {}

-- Size: Prevent Match
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prevent_match.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mtp_modifier.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unique_id_level.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trading_group_id.size

-- Display: Prevent Match
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prevent_match.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Prevent Match
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prevent_match.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mtp Modifier: Text
  index, mtp_modifier = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mtp_modifier.dissect(buffer, index, packet, parent)

  -- Unique Id Level: Text
  index, unique_id_level = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unique_id_level.dissect(buffer, index, packet, parent)

  -- Trading Group Id: Alphanumeric
  index, trading_group_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trading_group_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Prevent Match
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prevent_match.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.prevent_match, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prevent_match.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prevent_match.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prevent_match.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Acknowledgement Option: Order Acknowledgement messages are sent in response to a new order
-- message

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_acknowledgement_option = {}

-- Calculate size of: Order Acknowledgement Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_acknowledgement_option.size = function(buffer, offset)
  local index = 0

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_id.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.ord_type.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.time_in_force.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.security_desc.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.capacity.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.account.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_account.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_qty.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prevent_match.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.open_close.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leaves_qty.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.base_liquidity_indicator.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.expire_time.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sub_liquidity_indicator.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cmta_number.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cti_code.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.manual_order_indicator.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.oeo_id.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cum_qty.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.frequent_trader_id.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cust_order_handling_inst.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.country_code.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.request_received_time.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_cnt.size

  -- Calculate field size from count
  local leg_position_effect_count = buffer(offset + index - 1, 1):uint()
  index = index + leg_position_effect_count * 1

  return index
end

-- Display: Order Acknowledgement Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_acknowledgement_option.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Acknowledgement Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_acknowledgement_option.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_id.dissect(buffer, index, packet, parent)

  -- Side: Text
  index, side = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.dissect(buffer, index, packet, parent)

  -- Ord Type: Alphanumeric
  index, ord_type = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.ord_type.dissect(buffer, index, packet, parent)

  -- Time In Force: Text
  index, time_in_force = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.time_in_force.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol.dissect(buffer, index, packet, parent)

  -- Security Desc: Text
  index, security_desc = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.security_desc.dissect(buffer, index, packet, parent)

  -- Capacity: Alphanumeric
  index, capacity = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.capacity.dissect(buffer, index, packet, parent)

  -- Account: Alphanumeric
  index, account = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.account.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_account.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_qty.dissect(buffer, index, packet, parent)

  -- Prevent Match: Struct of 3 fields
  index, prevent_match = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prevent_match.dissect(buffer, index, packet, parent)

  -- Open Close: Alphanumeric
  index, open_close = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.open_close.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Binary
  index, leaves_qty = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leaves_qty.dissect(buffer, index, packet, parent)

  -- Base Liquidity Indicator: Alphanumeric
  index, base_liquidity_indicator = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.base_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Expire Time: DateTime
  index, expire_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.expire_time.dissect(buffer, index, packet, parent)

  -- Sub Liquidity Indicator: Text
  index, sub_liquidity_indicator = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sub_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Cmta Number: Binary
  index, cmta_number = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cmta_number.dissect(buffer, index, packet, parent)

  -- Cti Code: Alphanumeric
  index, cti_code = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cti_code.dissect(buffer, index, packet, parent)

  -- Manual Order Indicator: Alpha
  index, manual_order_indicator = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.manual_order_indicator.dissect(buffer, index, packet, parent)

  -- Oeo Id: Alphanumeric
  index, oeo_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.oeo_id.dissect(buffer, index, packet, parent)

  -- Cum Qty: Binary
  index, cum_qty = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cum_qty.dissect(buffer, index, packet, parent)

  -- Frequent Trader Id: Alphanumeric
  index, frequent_trader_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.frequent_trader_id.dissect(buffer, index, packet, parent)

  -- Cust Order Handling Inst: Alphanumeric
  index, cust_order_handling_inst = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cust_order_handling_inst.dissect(buffer, index, packet, parent)

  -- Country Code: Text
  index, country_code = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.country_code.dissect(buffer, index, packet, parent)

  -- Request Received Time: DateTime
  index, request_received_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.request_received_time.dissect(buffer, index, packet, parent)

  -- Leg Cnt: Binary
  index, leg_cnt = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_cnt.dissect(buffer, index, packet, parent)

  -- Repeating: Leg Position Effect
  for leg_position_effect_index = 1, leg_cnt do
    index, leg_position_effect = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_position_effect.dissect(buffer, index, packet, parent, leg_position_effect_index)
  end

  return index
end

-- Dissect: Order Acknowledgement Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_acknowledgement_option.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.order_acknowledgement_option, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_acknowledgement_option.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_acknowledgement_option.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_acknowledgement_option.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Acknowledgement: Order Acknowledgement messages are sent in response to a new order message

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_acknowledgement = {}

-- Size: Order Acknowledgement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_acknowledgement.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.ord_type.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.time_in_force.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.min_qty.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.capacity.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.account.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_account.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_qty.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prevent_match.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.maturity_date.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.open_close.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leaves_qty.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.base_liquidity_indicator.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.expire_time.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sub_liquidity_indicator.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.stop_px.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cmta_number.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cti_code.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.manual_order_indicator.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.oeo_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cum_qty.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.frequent_trader_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cust_order_handling_inst.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.request_received_time.size

-- Display: Order Acknowledgement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_acknowledgement.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Acknowledgement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_acknowledgement.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_id.dissect(buffer, index, packet, parent)

  -- Side: Text
  index, side = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.dissect(buffer, index, packet, parent)

  -- Ord Type: Alphanumeric
  index, ord_type = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.ord_type.dissect(buffer, index, packet, parent)

  -- Time In Force: Text
  index, time_in_force = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.time_in_force.dissect(buffer, index, packet, parent)

  -- Min Qty: Binary
  index, min_qty = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.min_qty.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol.dissect(buffer, index, packet, parent)

  -- Capacity: Alphanumeric
  index, capacity = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.capacity.dissect(buffer, index, packet, parent)

  -- Account: Alphanumeric
  index, account = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.account.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_account.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_qty.dissect(buffer, index, packet, parent)

  -- Prevent Match: Struct of 3 fields
  index, prevent_match = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prevent_match.dissect(buffer, index, packet, parent)

  -- Maturity Date: Date
  index, maturity_date = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.maturity_date.dissect(buffer, index, packet, parent)

  -- Open Close: Alphanumeric
  index, open_close = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.open_close.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Binary
  index, leaves_qty = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leaves_qty.dissect(buffer, index, packet, parent)

  -- Base Liquidity Indicator: Alphanumeric
  index, base_liquidity_indicator = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.base_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Expire Time: DateTime
  index, expire_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.expire_time.dissect(buffer, index, packet, parent)

  -- Sub Liquidity Indicator: Text
  index, sub_liquidity_indicator = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sub_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Stop Px: BinaryPrice
  index, stop_px = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.stop_px.dissect(buffer, index, packet, parent)

  -- Cmta Number: Binary
  index, cmta_number = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cmta_number.dissect(buffer, index, packet, parent)

  -- Cti Code: Alphanumeric
  index, cti_code = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cti_code.dissect(buffer, index, packet, parent)

  -- Manual Order Indicator: Alpha
  index, manual_order_indicator = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.manual_order_indicator.dissect(buffer, index, packet, parent)

  -- Oeo Id: Alphanumeric
  index, oeo_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.oeo_id.dissect(buffer, index, packet, parent)

  -- Cum Qty: Binary
  index, cum_qty = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cum_qty.dissect(buffer, index, packet, parent)

  -- Frequent Trader Id: Alphanumeric
  index, frequent_trader_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.frequent_trader_id.dissect(buffer, index, packet, parent)

  -- Cust Order Handling Inst: Alphanumeric
  index, cust_order_handling_inst = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cust_order_handling_inst.dissect(buffer, index, packet, parent)

  -- Request Received Time: DateTime
  index, request_received_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.request_received_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Acknowledgement
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_acknowledgement.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.order_acknowledgement, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_acknowledgement.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_acknowledgement.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_acknowledgement.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Heartbeat: Boe3 server sends a heartbeat to indicate the connection is alive; carries no
-- payload

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.server_heartbeat = {}

-- Display: Server Heartbeat
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Logout Response Message: A Logout Response is usually sent in response to a Logout Request

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_response_message = {}

-- Size: Logout Response Message
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_response_message.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_reason.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_reason_text.size

-- Display: Logout Response Message
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Response Message
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Logout Reason: 1 Byte Ascii String Enum with 3 values
  index, logout_reason = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_reason.dissect(buffer, index, packet, parent)

  -- Logout Reason Text: 60 Byte Ascii String Nullable
  index, logout_reason_text = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_reason_text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logout Response Message
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_response_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.logout_response_message, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replay Complete: Boe3 server signals that the replay of missed messages is complete; carries no
-- payload

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.replay_complete = {}

-- Display: Replay Complete
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.replay_complete.display = function(packet, parent, length)
  return "Replay Complete"
end


-- Dissect: Replay Complete
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.replay_complete.dissect = function(buffer, offset, packet, parent)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.replay_complete.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Unit Sequence

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unit_sequence = {}

-- Size: Unit Sequence
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unit_sequence.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unit_number.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sequence_number.size

-- Display: Unit Sequence
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unit_sequence.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Sequence
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unit_sequence.fields = function(buffer, offset, packet, parent, unit_sequence_index)
  local index = offset

  -- Implicit Unit Sequence Index
  if unit_sequence_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.unit_sequence_index, unit_sequence_index)
    tree.set_generated(iteration)
  end

  -- Unit Number: 1 Byte Unsigned Fixed Width Integer
  index, unit_number = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unit_number.dissect(buffer, index, packet, parent)

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unit Sequence
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unit_sequence.dissect = function(buffer, offset, packet, parent, unit_sequence_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.unit_sequence, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unit_sequence.fields(buffer, offset, packet, parent, unit_sequence_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unit_sequence.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unit_sequence.fields(buffer, offset, packet, parent, unit_sequence_index)
  end
end

-----------------------------------------------------------------------
-- Login Response Message: A Login Response message is sent in response to a Login Request message

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_message = {}

-- Calculate size of: Login Response Message
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_status.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_text.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.client_sequence.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.number_of_units.size

  -- Calculate field size from count
  local unit_sequence_count = buffer(offset + index - 1, 1):uint()
  index = index + unit_sequence_count * 5

  return index
end

-- Display: Login Response Message
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response Message
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Login Response Status: 1 Byte Ascii String Enum with 8 values
  index, login_response_status = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_status.dissect(buffer, index, packet, parent)

  -- Login Response Text: 60 Byte Ascii String Nullable
  index, login_response_text = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_text.dissect(buffer, index, packet, parent)

  -- Client Sequence: 4 Byte Unsigned Fixed Width Integer
  index, client_sequence = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.client_sequence.dissect(buffer, index, packet, parent)

  -- Number Of Units: 1 Byte Unsigned Fixed Width Integer
  index, number_of_units = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.number_of_units.dissect(buffer, index, packet, parent)

  -- Repeating: Unit Sequence
  for unit_sequence_index = 1, number_of_units do
    index, unit_sequence = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unit_sequence.dissect(buffer, index, packet, parent, unit_sequence_index)
  end

  return index
end

-- Dissect: Login Response Message
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.login_response_message, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Exchange Message: Branch

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message = {}

-- Dispatch: Exchange Message
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message.dispatch = {
  [501] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_response_message.dissect,
  [502] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.replay_complete.dissect,
  [503] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_response_message.dissect,
  [504] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.server_heartbeat.dissect,
  [1501] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_acknowledgement.dissect,
  [1523] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_acknowledgement_option.dissect,
  [1502] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_rejected.dissect,
  [1503] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_modified.dissect,
  [1504] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.modify_rejected.dissect,
  [1505] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_execution.dissect,
  [1524] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_execution_option.dissect,
  [1506] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_cancelled.dissect,
  [1507] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_rejected.dissect,
  [1508] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_acknowledgement.dissect,
  [1509] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_rejected.dissect,
  [1510] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_acknowledgement.dissect,
  [1511] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_rejected.dissect,
  [1512] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_cancel_correct.dissect,
  [1525] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.trade_cancel_correct_option.dissect,
  [1513] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.tas_restatement.dissect,
  [1515] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_acknowledgement.dissect,
  [1516] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_rejected.dissect,
  [1517] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_restated.dissect,
  [1518] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_execution.dissect,
  [1519] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_cancelled.dissect,
  [1520] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.tas_quote_restatement.dissect,
  [1522] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reset_risk_acknowledgement.dissect,
  [1526] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_accepted_option.dissect,
  [1527] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_rejected_option.dissect,
}

-- Dissect: Exchange Message
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message.dissect = function(buffer, offset, packet, parent, exchange_message_type)
  local dissect = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message.dispatch[exchange_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Exchange Message Header: Message header of a packet sent by the exchange

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message_header = {}

-- Size: Exchange Message Header
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message_header.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.start_of_message.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.message_length.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message_type.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.matching_unit.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reserved_field.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sequence_number.size

-- Display: Exchange Message Header
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Exchange Message Header
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Start Of Message: 2 Byte Unsigned Fixed Width Integer Static
  index, start_of_message = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.start_of_message.dissect(buffer, index, packet, parent)

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.message_length.dissect(buffer, index, packet, parent)

  -- Exchange Message Type: 2 Byte Unsigned Fixed Width Integer Enum with 29 values
  index, exchange_message_type = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message_type.dissect(buffer, index, packet, parent)

  -- Matching Unit: 1 Byte Unsigned Fixed Width Integer
  index, matching_unit = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.matching_unit.dissect(buffer, index, packet, parent)

  -- Reserved Field: 1 Byte
  if show.padding then
    index, reserved_field = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reserved_field.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reserved_field.size
  end

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Exchange Message Header
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.exchange_message_header, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Exchange Packet: Binary Order Entry Tcp Packet sent by the exchange

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_packet = {}

-- Verify required size of Tcp packet
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message_header.size
end

-- Dissect Exchange Packet
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Exchange Message Header: Struct of 6 fields
  index, exchange_message_header = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Exchange Message Type
  local exchange_message_type = buffer(index - 8, 2):le_uint()

  -- Exchange Message: Runtime Type with 29 branches
  index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message.dissect(buffer, index, packet, parent, exchange_message_type)

  return index
end

-----------------------------------------------------------------------
-- New Complex Instrument Option: A New Complex Instrument message is used to request that the
-- system create a complex strategy

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_option = {}

-- Calculate size of: New Complex Instrument Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_option.size = function(buffer, offset)
  local index = 0

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_cnt.size

  -- Calculate field size from count
  local option_leg_count = buffer(offset + index - 1, 1):uint()
  index = index + option_leg_count * 13

  return index
end

-- Display: New Complex Instrument Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_option.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Complex Instrument Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_option.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.dissect(buffer, index, packet, parent)

  -- Leg Cnt: Binary
  index, leg_cnt = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_cnt.dissect(buffer, index, packet, parent)

  -- Repeating: Option Leg
  for option_leg_index = 1, leg_cnt do
    index, option_leg = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.option_leg.dissect(buffer, index, packet, parent, option_leg_index)
  end

  return index
end

-- Dissect: New Complex Instrument Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_option.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.new_complex_instrument_option, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_option.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_option.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_option.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Risk Reset

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_reset = {}

-- Size: Risk Reset
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_reset.size =
  8 * cboe_cfefutures_binaryorderentry_boe3_v1_1_38.lockout_reset.size

-- Display: Risk Reset
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_reset.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Risk Reset
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_reset.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Array Of: Lockout Reset
  for lockout_reset_index = 1, 8 do
    index, lockout_reset = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.lockout_reset.dissect(buffer, index, packet, parent, lockout_reset_index)
  end

  return index
end

-- Dissect: Risk Reset
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_reset.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.risk_reset, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_reset.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_reset.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_reset.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Reset Risk: Reset or release Firm/EFID, Product, or Custom Group Id level lockout conditions
-- resulting from risk profile trips or self-imposed lockouts issued viaMass Cancel Order or Purge
-- Orders messages

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reset_risk = {}

-- Size: Reset Risk
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reset_risk.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_status_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_reset.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.product_name.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id.size

-- Display: Reset Risk
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reset_risk.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reset Risk
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reset_risk.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Risk Status Id: Text
  index, risk_status_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_status_id.dissect(buffer, index, packet, parent)

  -- Risk Reset: Struct of 1 fields
  index, risk_reset = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.risk_reset.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.dissect(buffer, index, packet, parent)

  -- Product Name: Text
  index, product_name = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.product_name.dissect(buffer, index, packet, parent)

  -- Custom Group Id: Binary
  index, custom_group_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reset Risk
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reset_risk.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.reset_risk, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reset_risk.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reset_risk.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reset_risk.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Quote Update Option Group

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_option_group = {}

-- Size: Quote Update Option Group
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_option_group.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_symbol.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.open_close.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_qty.size

-- Display: Quote Update Option Group
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_option_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Update Option Group
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_option_group.fields = function(buffer, offset, packet, parent, quote_update_option_group_index)
  local index = offset

  -- Implicit Quote Update Option Group Index
  if quote_update_option_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_update_option_group_index, quote_update_option_group_index)
    tree.set_generated(iteration)
  end

  -- Quote Symbol: Alphanumeric
  index, quote_symbol = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_symbol.dissect(buffer, index, packet, parent)

  -- Side: Text
  index, side = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.dissect(buffer, index, packet, parent)

  -- Open Close: Alphanumeric
  index, open_close = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.open_close.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Update Option Group
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_option_group.dissect = function(buffer, offset, packet, parent, quote_update_option_group_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_update_option_group, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_option_group.fields(buffer, offset, packet, parent, quote_update_option_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_option_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_option_group.fields(buffer, offset, packet, parent, quote_update_option_group_index)
  end
end

-----------------------------------------------------------------------
-- Quote Update Option: Request to enter or update one or more option quotes

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_option = {}

-- Calculate size of: Quote Update Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_option.size = function(buffer, offset)
  local index = 0

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_id.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_account.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cmta_number.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.account.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.capacity.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cti_code.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.manual_order_indicator.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.oeo_id.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.size_modifier.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_cnt.size

  -- Calculate field size from count
  local quote_update_option_group_count = buffer(offset + index - 1, 1):uint()
  index = index + quote_update_option_group_count * 20

  return index
end

-- Display: Quote Update Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_option.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Update Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_option.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Quote Update Id: Text
  index, quote_update_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_account.dissect(buffer, index, packet, parent)

  -- Cmta Number: Binary
  index, cmta_number = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cmta_number.dissect(buffer, index, packet, parent)

  -- Account: Alphanumeric
  index, account = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.account.dissect(buffer, index, packet, parent)

  -- Custom Group Id: Binary
  index, custom_group_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id.dissect(buffer, index, packet, parent)

  -- Capacity: Alphanumeric
  index, capacity = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.capacity.dissect(buffer, index, packet, parent)

  -- Cti Code: Alphanumeric
  index, cti_code = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cti_code.dissect(buffer, index, packet, parent)

  -- Manual Order Indicator: Alpha
  index, manual_order_indicator = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.manual_order_indicator.dissect(buffer, index, packet, parent)

  -- Oeo Id: Alphanumeric
  index, oeo_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.oeo_id.dissect(buffer, index, packet, parent)

  -- Size Modifier: Text
  index, size_modifier = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.size_modifier.dissect(buffer, index, packet, parent)

  -- Quote Cnt: Binary
  index, quote_cnt = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_cnt.dissect(buffer, index, packet, parent)

  -- Repeating: Quote Update Option Group
  for quote_update_option_group_index = 1, quote_cnt do
    index, quote_update_option_group = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_option_group.dissect(buffer, index, packet, parent, quote_update_option_group_index)
  end

  return index
end

-- Dissect: Quote Update Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_option.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_update_option, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_option.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_option.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_option.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Quote Update Group

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_group = {}

-- Size: Quote Update Group
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_group.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_symbol.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.open_close.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_qty.size

-- Display: Quote Update Group
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Update Group
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_group.fields = function(buffer, offset, packet, parent, quote_update_group_index)
  local index = offset

  -- Implicit Quote Update Group Index
  if quote_update_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_update_group_index, quote_update_group_index)
    tree.set_generated(iteration)
  end

  -- Quote Symbol: Alphanumeric
  index, quote_symbol = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_symbol.dissect(buffer, index, packet, parent)

  -- Side: Text
  index, side = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.dissect(buffer, index, packet, parent)

  -- Open Close: Alphanumeric
  index, open_close = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.open_close.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Update Group
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_group.dissect = function(buffer, offset, packet, parent, quote_update_group_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_update_group, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_group.fields(buffer, offset, packet, parent, quote_update_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_group.fields(buffer, offset, packet, parent, quote_update_group_index)
  end
end

-----------------------------------------------------------------------
-- Quote Update: Request to enter or update one or more quotes

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update = {}

-- Calculate size of: Quote Update
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update.size = function(buffer, offset)
  local index = 0

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_id.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_account.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cmta_number.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.account.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.capacity.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cti_code.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.manual_order_indicator.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.oeo_id.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.size_modifier.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_cnt.size

  -- Calculate field size from count
  local quote_update_group_count = buffer(offset + index - 1, 1):uint()
  index = index + quote_update_group_count * 20

  return index
end

-- Display: Quote Update
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Update
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Quote Update Id: Text
  index, quote_update_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_account.dissect(buffer, index, packet, parent)

  -- Cmta Number: Binary
  index, cmta_number = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cmta_number.dissect(buffer, index, packet, parent)

  -- Account: Alphanumeric
  index, account = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.account.dissect(buffer, index, packet, parent)

  -- Custom Group Id: Binary
  index, custom_group_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id.dissect(buffer, index, packet, parent)

  -- Capacity: Alphanumeric
  index, capacity = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.capacity.dissect(buffer, index, packet, parent)

  -- Cti Code: Alphanumeric
  index, cti_code = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cti_code.dissect(buffer, index, packet, parent)

  -- Manual Order Indicator: Alpha
  index, manual_order_indicator = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.manual_order_indicator.dissect(buffer, index, packet, parent)

  -- Oeo Id: Alphanumeric
  index, oeo_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.oeo_id.dissect(buffer, index, packet, parent)

  -- Size Modifier: Text
  index, size_modifier = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.size_modifier.dissect(buffer, index, packet, parent)

  -- Quote Cnt: Binary
  index, quote_cnt = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_cnt.dissect(buffer, index, packet, parent)

  -- Repeating: Quote Update Group
  for quote_update_group_index = 1, quote_cnt do
    index, quote_update_group = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_group.dissect(buffer, index, packet, parent, quote_update_group_index)
  end

  return index
end

-- Dissect: Quote Update
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.quote_update, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Cancel Inst

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_inst = {}

-- Size: Mass Cancel Inst
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_inst.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm_filter.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.acknowledgement_style.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.lockout_instruction.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.instrument_type_filter.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.gtc_order_filter.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.security_type.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.instruction_details.size

-- Display: Mass Cancel Inst
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_inst.display = function(packet, parent, value, length)
  -- Check if struct has text
  if value == nil or value == '' then
    return "No Value"
  end

  return value
end

-- Dissect Fields: Mass Cancel Inst
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_inst.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Clearing Firm Filter: Alphanumeric
  index, clearing_firm_filter = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm_filter.dissect(buffer, index, packet, parent)

  -- Acknowledgement Style: Alphanumeric
  index, acknowledgement_style = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.acknowledgement_style.dissect(buffer, index, packet, parent)

  -- Lockout Instruction: Alphanumeric
  index, lockout_instruction = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.lockout_instruction.dissect(buffer, index, packet, parent)

  -- Instrument Type Filter: Alphanumeric
  index, instrument_type_filter = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.instrument_type_filter.dissect(buffer, index, packet, parent)

  -- Gtc Order Filter: Alphanumeric
  index, gtc_order_filter = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.gtc_order_filter.dissect(buffer, index, packet, parent)

  -- Security Type: Alphanumeric
  index, security_type = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.security_type.dissect(buffer, index, packet, parent)

  -- Instruction Details: Alphanumeric
  index, instruction_details = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.instruction_details.dissect(buffer, index, packet, parent)

  -- Struct text: the bytes the fields covered, trimmed at the first null
  local mass_cancel_inst = ''
  if index > offset then
    local text = buffer(offset, index - offset)
    local tail = buffer(index - 1, 1):uint()
    if tail == 0 then
      mass_cancel_inst = text:stringz()
    else
      mass_cancel_inst = text:string()
    end
  end

  return index, mass_cancel_inst
end

-- Dissect: Mass Cancel Inst
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_inst.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.mass_cancel_inst, buffer(offset, 0))
    local index, value = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_inst.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_inst.display(packet, parent, value, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_inst.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Purge Orders: Request to cancel a group of orders or quotes across all the TPH's sessions for
-- that port’s matching unit

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_orders = {}

-- Calculate size of: Purge Orders
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_orders.size = function(buffer, offset)
  local index = 0

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_id.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.product_name.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_inst.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.manual_order_indicator.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.oeo_id.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id_cnt.size

  -- Calculate field size from count
  local custom_group_id_count = buffer(offset + index - 1, 1):uint()
  index = index + custom_group_id_count * 2

  return index
end

-- Display: Purge Orders
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_orders.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Purge Orders
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_orders.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mass Cancel Id: Text
  index, mass_cancel_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.dissect(buffer, index, packet, parent)

  -- Product Name: Text
  index, product_name = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.product_name.dissect(buffer, index, packet, parent)

  -- Mass Cancel Inst: Struct of 7 fields
  index, mass_cancel_inst = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_inst.dissect(buffer, index, packet, parent)

  -- Manual Order Indicator: Alpha
  index, manual_order_indicator = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.manual_order_indicator.dissect(buffer, index, packet, parent)

  -- Oeo Id: Alphanumeric
  index, oeo_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.oeo_id.dissect(buffer, index, packet, parent)

  -- Custom Group Id Cnt: Binary
  index, custom_group_id_cnt = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id_cnt.dissect(buffer, index, packet, parent)

  -- Repeating: Custom Group Id
  for custom_group_id_index = 1, custom_group_id_cnt do
    index, custom_group_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id.dissect(buffer, index, packet, parent, custom_group_id_index)
  end

  return index
end

-- Dissect: Purge Orders
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_orders.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.purge_orders, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_orders.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_orders.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_orders.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Cancel Order: A Mass Cancel Order message is a request to cancel a group of orders or quotes

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_order = {}

-- Size: Mass Cancel Order
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_order.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.product_name.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_inst.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.manual_order_indicator.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.oeo_id.size

-- Display: Mass Cancel Order
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_order.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Order
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_order.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mass Cancel Id: Text
  index, mass_cancel_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.dissect(buffer, index, packet, parent)

  -- Product Name: Text
  index, product_name = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.product_name.dissect(buffer, index, packet, parent)

  -- Mass Cancel Inst: Struct of 7 fields
  index, mass_cancel_inst = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_inst.dissect(buffer, index, packet, parent)

  -- Manual Order Indicator: Alpha
  index, manual_order_indicator = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.manual_order_indicator.dissect(buffer, index, packet, parent)

  -- Oeo Id: Alphanumeric
  index, oeo_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.oeo_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Order
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_order.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.mass_cancel_order, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_order.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_order.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_order.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cancel Order: Request to cancel a single order or quote

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_order = {}

-- Size: Cancel Order
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_order.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.orig_cl_ord_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.manual_order_indicator.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.oeo_id.size

-- Display: Cancel Order
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_order.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Order
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_order.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig Cl Ord Id: Text
  index, orig_cl_ord_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.dissect(buffer, index, packet, parent)

  -- Manual Order Indicator: Alpha
  index, manual_order_indicator = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.manual_order_indicator.dissect(buffer, index, packet, parent)

  -- Oeo Id: Alphanumeric
  index, oeo_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.oeo_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Order
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_order.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.cancel_order, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_order.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_order.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_order.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Modify Order: Request to modify an order

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.modify_order = {}

-- Size: Modify Order
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.modify_order.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.orig_cl_ord_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_qty.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.ord_type.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_orig_on_reject.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.stop_px.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.manual_order_indicator.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.oeo_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.frequent_trader_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cust_order_handling_inst.size

-- Display: Modify Order
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.modify_order.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.modify_order.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Text
  index, orig_cl_ord_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_qty.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.dissect(buffer, index, packet, parent)

  -- Ord Type: Alphanumeric
  index, ord_type = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.ord_type.dissect(buffer, index, packet, parent)

  -- Cancel Orig On Reject: Alpha
  index, cancel_orig_on_reject = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_orig_on_reject.dissect(buffer, index, packet, parent)

  -- Stop Px: BinaryPrice
  index, stop_px = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.stop_px.dissect(buffer, index, packet, parent)

  -- Manual Order Indicator: Alpha
  index, manual_order_indicator = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.manual_order_indicator.dissect(buffer, index, packet, parent)

  -- Oeo Id: Alphanumeric
  index, oeo_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.oeo_id.dissect(buffer, index, packet, parent)

  -- Frequent Trader Id: Alphanumeric
  index, frequent_trader_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.frequent_trader_id.dissect(buffer, index, packet, parent)

  -- Cust Order Handling Inst: Alphanumeric
  index, cust_order_handling_inst = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cust_order_handling_inst.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.modify_order.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.modify_order, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.modify_order.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.modify_order.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.modify_order.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Order Option: New order option on futures message

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_order_option = {}

-- Calculate size of: New Order Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_order_option.size = function(buffer, offset)
  local index = 0

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_qty.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_account.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.ord_type.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.time_in_force.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.security_desc.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.capacity.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.account.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prevent_match.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.expire_time.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.open_close.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cmta_number.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cti_code.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.manual_order_indicator.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.oeo_id.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.frequent_trader_id.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cust_order_handling_inst.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.country_code.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_cnt.size

  -- Calculate field size from count
  local leg_position_effect_count = buffer(offset + index - 1, 1):uint()
  index = index + leg_position_effect_count * 1

  return index
end

-- Display: New Order Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_order_option.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_order_option.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Side: Text
  index, side = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_qty.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_account.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.dissect(buffer, index, packet, parent)

  -- Ord Type: Alphanumeric
  index, ord_type = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.ord_type.dissect(buffer, index, packet, parent)

  -- Time In Force: Text
  index, time_in_force = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.time_in_force.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol.dissect(buffer, index, packet, parent)

  -- Security Desc: Text
  index, security_desc = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.security_desc.dissect(buffer, index, packet, parent)

  -- Capacity: Alphanumeric
  index, capacity = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.capacity.dissect(buffer, index, packet, parent)

  -- Account: Alphanumeric
  index, account = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.account.dissect(buffer, index, packet, parent)

  -- Prevent Match: Struct of 3 fields
  index, prevent_match = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prevent_match.dissect(buffer, index, packet, parent)

  -- Expire Time: DateTime
  index, expire_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.expire_time.dissect(buffer, index, packet, parent)

  -- Open Close: Alphanumeric
  index, open_close = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.open_close.dissect(buffer, index, packet, parent)

  -- Cmta Number: Binary
  index, cmta_number = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cmta_number.dissect(buffer, index, packet, parent)

  -- Custom Group Id: Binary
  index, custom_group_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id.dissect(buffer, index, packet, parent)

  -- Cti Code: Alphanumeric
  index, cti_code = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cti_code.dissect(buffer, index, packet, parent)

  -- Manual Order Indicator: Alpha
  index, manual_order_indicator = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.manual_order_indicator.dissect(buffer, index, packet, parent)

  -- Oeo Id: Alphanumeric
  index, oeo_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.oeo_id.dissect(buffer, index, packet, parent)

  -- Frequent Trader Id: Alphanumeric
  index, frequent_trader_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.frequent_trader_id.dissect(buffer, index, packet, parent)

  -- Cust Order Handling Inst: Alphanumeric
  index, cust_order_handling_inst = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cust_order_handling_inst.dissect(buffer, index, packet, parent)

  -- Country Code: Text
  index, country_code = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.country_code.dissect(buffer, index, packet, parent)

  -- Leg Cnt: Binary
  index, leg_cnt = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_cnt.dissect(buffer, index, packet, parent)

  -- Repeating: Leg Position Effect
  for leg_position_effect_index = 1, leg_cnt do
    index, leg_position_effect = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.leg_position_effect.dissect(buffer, index, packet, parent, leg_position_effect_index)
  end

  return index
end

-- Dissect: New Order Option
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_order_option.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.new_order_option, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_order_option.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_order_option.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_order_option.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Order: New order futures message

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_order = {}

-- Size: New Order
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_order.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_qty.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_account.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.ord_type.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.time_in_force.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.min_qty.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mapped_symbol.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol_fill.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.capacity.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.account.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prevent_match.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.expire_time.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.maturity_date.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.open_close.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cmta_number.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.stop_px.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cti_code.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.manual_order_indicator.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.oeo_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.frequent_trader_id.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cust_order_handling_inst.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.country_code.size

-- Display: New Order
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_order.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_order.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Side: Text
  index, side = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.side.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.order_qty.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.clearing_account.dissect(buffer, index, packet, parent)

  -- Price: BinaryPrice
  index, price = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.price.dissect(buffer, index, packet, parent)

  -- Ord Type: Alphanumeric
  index, ord_type = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.ord_type.dissect(buffer, index, packet, parent)

  -- Time In Force: Text
  index, time_in_force = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.time_in_force.dissect(buffer, index, packet, parent)

  -- Min Qty: Binary
  index, min_qty = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.min_qty.dissect(buffer, index, packet, parent)

  -- Mapped Symbol: 6 Byte Ascii String
  index, mapped_symbol = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mapped_symbol.dissect(buffer, index, packet, parent)

  -- Symbol Fill: 2 Byte Ascii String
  index, symbol_fill = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.symbol_fill.dissect(buffer, index, packet, parent)

  -- Capacity: Alphanumeric
  index, capacity = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.capacity.dissect(buffer, index, packet, parent)

  -- Account: Alphanumeric
  index, account = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.account.dissect(buffer, index, packet, parent)

  -- Prevent Match: Struct of 3 fields
  index, prevent_match = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prevent_match.dissect(buffer, index, packet, parent)

  -- Expire Time: DateTime
  index, expire_time = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.expire_time.dissect(buffer, index, packet, parent)

  -- Maturity Date: Date
  index, maturity_date = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.maturity_date.dissect(buffer, index, packet, parent)

  -- Open Close: Alphanumeric
  index, open_close = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.open_close.dissect(buffer, index, packet, parent)

  -- Cmta Number: Binary
  index, cmta_number = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cmta_number.dissect(buffer, index, packet, parent)

  -- Stop Px: BinaryPrice
  index, stop_px = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.stop_px.dissect(buffer, index, packet, parent)

  -- Custom Group Id: Binary
  index, custom_group_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.custom_group_id.dissect(buffer, index, packet, parent)

  -- Cti Code: Alphanumeric
  index, cti_code = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cti_code.dissect(buffer, index, packet, parent)

  -- Manual Order Indicator: Alpha
  index, manual_order_indicator = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.manual_order_indicator.dissect(buffer, index, packet, parent)

  -- Oeo Id: Alphanumeric
  index, oeo_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.oeo_id.dissect(buffer, index, packet, parent)

  -- Frequent Trader Id: Alphanumeric
  index, frequent_trader_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.frequent_trader_id.dissect(buffer, index, packet, parent)

  -- Cust Order Handling Inst: Alphanumeric
  index, cust_order_handling_inst = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cust_order_handling_inst.dissect(buffer, index, packet, parent)

  -- Country Code: Text
  index, country_code = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.country_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_order.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.new_order, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_order.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_order.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_order.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Heartbeat: Boe3 client sends a heartbeat to indicate the connection is alive; carries no
-- payload

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.client_heartbeat = {}

-- Display: Client Heartbeat
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Logout Request: Boe3 client requests session logout; server completes any in-flight messages then
-- closes. Carries no payload

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_request = {}

-- Display: Logout Request
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_request.display = function(packet, parent, length)
  return "Logout Request"
end


-- Dissect: Logout Request
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_request.dissect = function(buffer, offset, packet, parent)
  local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_request.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Login Request Message: A Login Request message must be sent as the first message upon connection

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_request_message = {}

-- Calculate size of: Login Request Message
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_request_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.session_id.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.session_sub_id.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.password.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.replay_unspecified_unit.size

  index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.number_of_units.size

  -- Calculate field size from count
  local unit_sequence_count = buffer(offset + index - 1, 1):uint()
  index = index + unit_sequence_count * 5

  return index
end

-- Display: Login Request Message
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Message
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: 4 Byte Ascii String Nullable
  index, session_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.session_id.dissect(buffer, index, packet, parent)

  -- Session Sub Id: 4 Byte Ascii String Nullable
  index, session_sub_id = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.session_sub_id.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String Nullable
  index, password = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.password.dissect(buffer, index, packet, parent)

  -- Replay Unspecified Unit: 1 Byte Ascii String Enum with 3 values
  index, replay_unspecified_unit = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.replay_unspecified_unit.dissect(buffer, index, packet, parent)

  -- Number Of Units: 1 Byte Unsigned Fixed Width Integer
  index, number_of_units = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.number_of_units.dissect(buffer, index, packet, parent)

  -- Repeating: Unit Sequence
  for unit_sequence_index = 1, number_of_units do
    index, unit_sequence = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.unit_sequence.dissect(buffer, index, packet, parent, unit_sequence_index)
  end

  return index
end

-- Dissect: Login Request Message
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.login_request_message, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Firm Message: Branch

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message = {}

-- Dispatch: Firm Message
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message.dispatch = {
  [1] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.login_request_message.dissect,
  [2] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.logout_request.dissect,
  [3] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.client_heartbeat.dissect,
  [1008] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_order.dissect,
  [1009] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_order_option.dissect,
  [1002] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.modify_order.dissect,
  [1003] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.cancel_order.dissect,
  [1004] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.mass_cancel_order.dissect,
  [1005] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.purge_orders.dissect,
  [1006] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update.dissect,
  [1010] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.quote_update_option.dissect,
  [1007] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reset_risk.dissect,
  [1011] = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.new_complex_instrument_option.dissect,
}

-- Dissect: Firm Message
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message.dissect = function(buffer, offset, packet, parent, firm_message_type)
  local dissect = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message.dispatch[firm_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Firm Message Header: Message header of a packet sent by the firm

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message_header = {}

-- Size: Firm Message Header
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message_header.size =
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.start_of_message.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.message_length.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message_type.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.matching_unit.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reserved_field.size + 
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sequence_number.size

-- Display: Firm Message Header
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Firm Message Header
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Start Of Message: 2 Byte Unsigned Fixed Width Integer Static
  index, start_of_message = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.start_of_message.dissect(buffer, index, packet, parent)

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.message_length.dissect(buffer, index, packet, parent)

  -- Firm Message Type: 2 Byte Unsigned Fixed Width Integer Enum with 13 values
  index, firm_message_type = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message_type.dissect(buffer, index, packet, parent)

  -- Matching Unit: 1 Byte Unsigned Fixed Width Integer
  index, matching_unit = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.matching_unit.dissect(buffer, index, packet, parent)

  -- Reserved Field: 1 Byte
  if show.padding then
    index, reserved_field = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reserved_field.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_cfefutures_binaryorderentry_boe3_v1_1_38.reserved_field.size
  end

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Firm Message Header
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.fields.firm_message_header, buffer(offset, 0))
    local index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Firm Packet: Binary Order Entry Tcp Packet sent by the firm

cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_packet = {}

-- Verify required size of Tcp packet
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message_header.size
end

-- Dissect Firm Packet
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Firm Message Header: Struct of 6 fields
  index, firm_message_header = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Firm Message Type
  local firm_message_type = buffer(index - 8, 2):le_uint()

  -- Firm Message: Runtime Type with 13 branches
  index = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message.dissect(buffer, index, packet, parent, firm_message_type)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.init()
end

-- Connection roles for Cboe CfeFutures BinaryOrderEntry Boe3 1.1.38: Firm is the initiator, Exchange is the acceptor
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
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.role = function(packet, buffer)
  if omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.acceptor_port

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
    if buffer ~= nil and not cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_packet.fingerprint(buffer) and cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.prefs.swap_sides then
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
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Cboe CfeFutures BinaryOrderEntry Boe3 1.1.38
function omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.name

  local role = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.role(packet, buffer)

  if role == "initiator" then
    local length = buffer:len()
    local index = 0

    -- Dissect each message the segment carries
    while index < length do
      local remaining = length - index

      -- The message length lives in the header: wait for the header before reading it
      if remaining < cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_message_header.size then
        packet.desegment_offset = index
        packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
        return length
      end

      local size = buffer(index + 2, 2):le_uint() + 2
      -- Stop where the size cannot hold what it is read from: no message after it can be found
      if size < 12 then
        parent:add_proto_expert_info(omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.experts.message_length_too_small, "Firm Packet of "..size.." bytes ends inside its Firm Message Header")
        return length
      end

      -- A message split across segments: ask TCP for exactly the bytes still missing
      if remaining < size then
        packet.desegment_offset = index
        packet.desegment_len = size - remaining
        return length
      end

      local protocol = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38, buffer(index, size), omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.description, "("..size.." Bytes)")
      cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_packet.dissect(buffer(index, size):tvb(), packet, protocol)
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
    if remaining < cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_message_header.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index + 2, 2):le_uint() + 2
    -- Stop where the size cannot hold what it is read from: no message after it can be found
    if size < 12 then
      parent:add_proto_expert_info(omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.experts.message_length_too_small, "Exchange Packet of "..size.." bytes ends inside its Exchange Message Header")
      return length
    end

    -- A message split across segments: ask TCP for exactly the bytes still missing
    if remaining < size then
      packet.desegment_offset = index
      packet.desegment_len = size - remaining
      return length
    end

    local protocol = tree.add(parent, omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38, buffer(index, size), omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.description, "("..size.." Bytes)")
    cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_packet.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Firm Packet: would its message dispatch accept this frame?
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_packet.fingerprint = function(buffer)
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

  -- New Order
  if firm_message_type == 1008 then
    return true
  end

  -- New Order Option
  if firm_message_type == 1009 then
    return true
  end

  -- Modify Order
  if firm_message_type == 1002 then
    return true
  end

  -- Cancel Order
  if firm_message_type == 1003 then
    return true
  end

  -- Mass Cancel Order
  if firm_message_type == 1004 then
    return true
  end

  -- Purge Orders
  if firm_message_type == 1005 then
    return true
  end

  -- Quote Update
  if firm_message_type == 1006 then
    return true
  end

  -- Quote Update Option
  if firm_message_type == 1010 then
    return true
  end

  -- Reset Risk
  if firm_message_type == 1007 then
    return true
  end

  -- New Complex Instrument Option
  if firm_message_type == 1011 then
    return true
  end

  return false
end

-- Fingerprint of Exchange Packet: would its message dispatch accept this frame?
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_packet.fingerprint = function(buffer)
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

  -- Order Acknowledgement
  if exchange_message_type == 1501 then
    return true
  end

  -- Order Acknowledgement Option
  if exchange_message_type == 1523 then
    return true
  end

  -- Order Rejected
  if exchange_message_type == 1502 then
    return true
  end

  -- Order Modified
  if exchange_message_type == 1503 then
    return true
  end

  -- Modify Rejected
  if exchange_message_type == 1504 then
    return true
  end

  -- Order Execution
  if exchange_message_type == 1505 then
    return true
  end

  -- Order Execution Option
  if exchange_message_type == 1524 then
    return true
  end

  -- Order Cancelled
  if exchange_message_type == 1506 then
    return true
  end

  -- Cancel Rejected
  if exchange_message_type == 1507 then
    return true
  end

  -- Mass Cancel Acknowledgement
  if exchange_message_type == 1508 then
    return true
  end

  -- Mass Cancel Rejected
  if exchange_message_type == 1509 then
    return true
  end

  -- Purge Acknowledgement
  if exchange_message_type == 1510 then
    return true
  end

  -- Purge Rejected
  if exchange_message_type == 1511 then
    return true
  end

  -- Trade Cancel Correct
  if exchange_message_type == 1512 then
    return true
  end

  -- Trade Cancel Correct Option
  if exchange_message_type == 1525 then
    return true
  end

  -- Tas Restatement
  if exchange_message_type == 1513 then
    return true
  end

  -- Quote Update Acknowledgement
  if exchange_message_type == 1515 then
    return true
  end

  -- Quote Update Rejected
  if exchange_message_type == 1516 then
    return true
  end

  -- Quote Restated
  if exchange_message_type == 1517 then
    return true
  end

  -- Quote Execution
  if exchange_message_type == 1518 then
    return true
  end

  -- Quote Cancelled
  if exchange_message_type == 1519 then
    return true
  end

  -- Tas Quote Restatement
  if exchange_message_type == 1520 then
    return true
  end

  -- Reset Risk Acknowledgement
  if exchange_message_type == 1522 then
    return true
  end

  -- New Complex Instrument Accepted Option
  if exchange_message_type == 1526 then
    return true
  end

  -- New Complex Instrument Rejected Option
  if exchange_message_type == 1527 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Start Of Message Field
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.start_of_message.firm_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 0 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(0, 2):le_uint()

  if value == 58288 then
    return true
  end

  return false
end

-- Verify Start Of Message Field
cboe_cfefutures_binaryorderentry_boe3_v1_1_38.start_of_message.exchange_packet_verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 0 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(0, 2):le_uint()

  if value == 58288 then
    return true
  end

  return false
end

-- Dissector Heuristic for Cboe CfeFutures BinaryOrderEntry Boe3 1.1.38 (Tcp)
local function omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_packet.requiredsize(buffer) then return false end

  -- Verify Start Of Message
  if not cboe_cfefutures_binaryorderentry_boe3_v1_1_38.start_of_message.firm_packet_verify(buffer) then return false end

  -- Verify the frame matches this tcp firm packet message dispatch
  if not cboe_cfefutures_binaryorderentry_boe3_v1_1_38.firm_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38
  omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Cboe CfeFutures BinaryOrderEntry Boe3 1.1.38 (Tcp)
local function omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_packet.requiredsize(buffer) then return false end

  -- Verify Start Of Message
  if not cboe_cfefutures_binaryorderentry_boe3_v1_1_38.start_of_message.exchange_packet_verify(buffer) then return false end

  -- Verify the frame matches this tcp exchange packet message dispatch
  if not cboe_cfefutures_binaryorderentry_boe3_v1_1_38.exchange_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38
  omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Cboe CfeFutures BinaryOrderEntry Boe3 1.1.38 (Tcp): apply the heuristic of the sender's connection role
local function omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38_tcp_heuristic(buffer, packet, parent)
  local role = cboe_cfefutures_binaryorderentry_boe3_v1_1_38.role(packet)
  local initiator = omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38_tcp_initiator_heuristic
  local acceptor = omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  cboe_cfefutures_binaryorderentry_boe3_v1_1_38.swap(packet)

  return false
end

-- Register Heuristics for Cboe CfeFutures BinaryOrderEntry Boe3 1.1.38
omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38:register_heuristic("tcp", omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38_tcp_heuristic)

-- Register Cboe CfeFutures BinaryOrderEntry Boe3 1.1.38 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_cboe_cfefutures_binaryorderentry_boe3_v1_1_38)
