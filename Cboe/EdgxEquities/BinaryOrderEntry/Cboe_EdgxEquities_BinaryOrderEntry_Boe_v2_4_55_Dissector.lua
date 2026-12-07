-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe EdgxEquities BinaryOrderEntry Boe 2.4.55 Protocol
local omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55 = Proto("Omi.Cboe.EdgxEquities.BinaryOrderEntry.Boe.v2.4.55", "Cboe EdgxEquities BinaryOrderEntry Boe 2.4.55")

-- Protocol table
local cboe_edgxequities_binaryorderentry_boe_v2_4_55 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe EdgxEquities BinaryOrderEntry Boe 2.4.55 Fields
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.account = ProtoField.new("Account", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.account", ftypes.STRING)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.attributed_quote = ProtoField.new("Attributed Quote", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.attributedquote", ftypes.STRING)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.base_liquidity_indicator = ProtoField.new("Base Liquidity Indicator", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.baseliquidityindicator", ftypes.STRING, nil, nil, nil, "Indicates whether the trade added or removed liquidity.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_1 = ProtoField.new("Cancel Order Bitfield 1", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.cancelorderbitfield1", ftypes.STRING, nil, nil, nil, "BitSet CancelOrder byte 1.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_1_clearing_firm = ProtoField.new("Cancel Order Bitfield 1 Clearing Firm", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.cancelorderbitfield1clearingfirm", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_1_manual_order_indicator = ProtoField.new("Cancel Order Bitfield 1 Manual Order Indicator", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.cancelorderbitfield1manualorderindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_1_mass_cancel = ProtoField.new("Cancel Order Bitfield 1 Mass Cancel", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.cancelorderbitfield1masscancel", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_1_mass_cancel_id = ProtoField.new("Cancel Order Bitfield 1 Mass Cancel Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.cancelorderbitfield1masscancelid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_1_mass_cancel_lockout = ProtoField.new("Cancel Order Bitfield 1 Mass Cancel Lockout", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.cancelorderbitfield1masscancellockout", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_1_operator_id = ProtoField.new("Cancel Order Bitfield 1 Operator Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.cancelorderbitfield1operatorid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_1_risk_root = ProtoField.new("Cancel Order Bitfield 1 Risk Root", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.cancelorderbitfield1riskroot", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_1_routing_firm_id = ProtoField.new("Cancel Order Bitfield 1 Routing Firm Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.cancelorderbitfield1routingfirmid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_2 = ProtoField.new("Cancel Order Bitfield 2", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.cancelorderbitfield2", ftypes.STRING, nil, nil, nil, "BitSet CancelOrder byte 2.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_2_mass_cancel_inst = ProtoField.new("Cancel Order Bitfield 2 Mass Cancel Inst", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.cancelorderbitfield2masscancelinst", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_2_reserved_128 = ProtoField.new("Cancel Order Bitfield 2 Reserved 128", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.cancelorderbitfield2reserved128", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_2_reserved_16 = ProtoField.new("Cancel Order Bitfield 2 Reserved 16", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.cancelorderbitfield2reserved16", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_2_reserved_32 = ProtoField.new("Cancel Order Bitfield 2 Reserved 32", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.cancelorderbitfield2reserved32", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_2_reserved_64 = ProtoField.new("Cancel Order Bitfield 2 Reserved 64", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.cancelorderbitfield2reserved64", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_2_send_time = ProtoField.new("Cancel Order Bitfield 2 Send Time", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.cancelorderbitfield2sendtime", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_2_symbol = ProtoField.new("Cancel Order Bitfield 2 Symbol", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.cancelorderbitfield2symbol", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_2_symbol_sfx = ProtoField.new("Cancel Order Bitfield 2 Symbol Sfx", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.cancelorderbitfield2symbolsfx", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_orig_on_reject = ProtoField.new("Cancel Orig On Reject", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.cancelorigonreject", ftypes.STRING)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_reason = ProtoField.new("Cancel Reason", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.cancelreason", ftypes.STRING, nil, nil, nil, "Reason for the order cancellation. See Reason Codes for a list of possible reasons.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_reject_reason = ProtoField.new("Cancel Reject Reason", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.cancelrejectreason", ftypes.STRING, nil, nil, nil, "Reason for the order cancellation. See Reason Codes for a list of possible reasons.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancelled_order_count = ProtoField.new("Cancelled Order Count", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.cancelledordercount", ftypes.UINT32, nil, nil, nil, "Number of orders cancelled. Corresponds to CancelledOrderCount (7696) in Cboe FIX.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.capacity = ProtoField.new("Capacity", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.capacity", ftypes.STRING)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cl_ord_id = ProtoField.new("Cl Ord Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.clordid", ftypes.STRING, nil, nil, nil, "ID chosen by the client. Characters in the ASCII range 33-126 are allowed, except for comma, semicolon, pipe, the at symbol and double quotes.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.clearing_account = ProtoField.new("Clearing Account", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.clearingaccount", ftypes.STRING)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.clearing_firm = ProtoField.new("Clearing Firm", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.clearingfirm", ftypes.STRING)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cmc_match_qty = ProtoField.new("Cmc Match Qty", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.cmcmatchqty", ftypes.UINT32)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cmc_sessions = ProtoField.new("Cmc Sessions", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.cmcsessions", ftypes.STRING)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.contra_broker = ProtoField.new("Contra Broker", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.contrabroker", ftypes.STRING, nil, nil, nil, "Corresponds to ContraBroker (375) in Cboe FIX. All externally matched (routed) executions will identify the away exchange.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.corrected_price = ProtoField.new("Corrected Price", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.correctedprice", ftypes.DOUBLE, nil, nil, nil, "For trade corrections, this is the new trade price. For trade breaks, this is set to 0.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cross_trade_flag = ProtoField.new("Cross Trade Flag", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.crosstradeflag", ftypes.STRING)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.discretion_amount = ProtoField.new("Discretion Amount", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.discretionamount", ftypes.DOUBLE)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.display_indicator = ProtoField.new("Display Indicator", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.displayindicator", ftypes.STRING)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.display_price = ProtoField.new("Display Price", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.displayprice", ftypes.DOUBLE)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.display_range = ProtoField.new("Display Range", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.displayrange", ftypes.UINT32)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.echo_text = ProtoField.new("Echo Text", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.echotext", ftypes.STRING)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.ex_destination = ProtoField.new("Ex Destination", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.exdestination", ftypes.STRING)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.exec_id = ProtoField.new("Exec Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.execid", ftypes.UINT64, nil, nil, nil, "Corresponds to ExecID (17) in Cboe FIX. Execution ID. Unique across all matching units on a given day.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.exec_inst = ProtoField.new("Exec Inst", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.execinst", ftypes.STRING)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.exec_ref_id = ProtoField.new("Exec Ref Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.execrefid", ftypes.UINT64, nil, nil, nil, "Corresponds to ExecRefID (19) in Cboe FIX. Refers to the ExecID of the fill being cancelled or corrected.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.expire_time_utc = ProtoField.new("Expire Time", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.expiretime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.expire_time = ProtoField.new("Expire Time", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.expiretime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.ext_exec_inst = ProtoField.new("Ext Exec Inst", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.extexecinst", ftypes.STRING)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.fee_code = ProtoField.new("Fee Code", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.feecode", ftypes.STRING)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.last_px = ProtoField.new("Last Px", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.lastpx", ftypes.DOUBLE, nil, nil, nil, "Corresponds to LastPx (31) in Cboe FIX. Price of this fill.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.last_received_sequence_number = ProtoField.new("Last Received Sequence Number", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.lastreceivedsequencenumber", ftypes.UINT32, nil, nil, nil, "Last inbound (Member to Cboe) message sequence number processed by Cboe.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.last_shares = ProtoField.new("Last Shares", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.lastshares", ftypes.UINT32, nil, nil, nil, "Corresponds to LastShares (32) in Cboe FIX. Executed share quantity.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.leaves_qty = ProtoField.new("Leaves Qty", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.leavesqty", ftypes.UINT32, nil, nil, nil, "Corresponds to LeavesQty (151) in Cboe FIX. Quantity still open for further execution.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.locate_broker = ProtoField.new("Locate Broker", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.locatebroker", ftypes.STRING)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.locate_reqd = ProtoField.new("Locate Reqd", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.locatereqd", ftypes.STRING)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.login_response_status = ProtoField.new("Login Response Status", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.loginresponsestatus", ftypes.STRING, nil, nil, nil, "Accepted, or the reason for the rejection.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.login_response_text = ProtoField.new("Login Response Text", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.loginresponsetext", ftypes.STRING, nil, nil, nil, "Human-readable text with additional information about the reason for rejection.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.logout_reason = ProtoField.new("Logout Reason", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.logoutreason", ftypes.STRING, nil, nil, nil, "The reason why the Logout message was sent.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.logout_reason_text = ProtoField.new("Logout Reason Text", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.logoutreasontext", ftypes.STRING, nil, nil, nil, "Human-readable text with additional information about the reason for logout. Particularly useful if LogoutReason = ! (Protocol Violation).")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.mass_cancel_id = ProtoField.new("Mass Cancel Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.masscancelid", ftypes.STRING, nil, nil, nil, "Copied from the MassCancelID passed on the original Purge Orders message. Corresponds to MassCancelID (7695) in Cboe FIX.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.mass_cancel_inst = ProtoField.new("Mass Cancel Inst", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.masscancelinst", ftypes.STRING)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.matching_unit = ProtoField.new("Matching Unit", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.matchingunit", ftypes.UINT8)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.max_floor = ProtoField.new("Max Floor", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.maxfloor", ftypes.UINT32)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.message_length = ProtoField.new("Message Length", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.messagelength", ftypes.UINT16, nil, nil, nil, "Number of bytes for the message, including this field but not including the two bytes of the StartOfMessage field.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.message_type = ProtoField.new("Message Type", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.messagetype", ftypes.UINT8)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.min_qty = ProtoField.new("Min Qty", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.minqty", ftypes.UINT32)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_1 = ProtoField.new("Modify Order Bitfield 1", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.modifyorderbitfield1", ftypes.STRING, nil, nil, nil, "BitSet ModifyOrder byte 1.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_1_cancel_orig_on_reject = ProtoField.new("Modify Order Bitfield 1 Cancel Orig On Reject", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.modifyorderbitfield1cancelorigonreject", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_1_clearing_firm = ProtoField.new("Modify Order Bitfield 1 Clearing Firm", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.modifyorderbitfield1clearingfirm", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_1_exec_inst = ProtoField.new("Modify Order Bitfield 1 Exec Inst", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.modifyorderbitfield1execinst", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_1_ord_type = ProtoField.new("Modify Order Bitfield 1 Ord Type", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.modifyorderbitfield1ordtype", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_1_order_qty = ProtoField.new("Modify Order Bitfield 1 Order Qty", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.modifyorderbitfield1orderqty", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_1_price = ProtoField.new("Modify Order Bitfield 1 Price", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.modifyorderbitfield1price", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_1_reserved_2 = ProtoField.new("Modify Order Bitfield 1 Reserved 2", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.modifyorderbitfield1reserved2", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_1_side = ProtoField.new("Modify Order Bitfield 1 Side", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.modifyorderbitfield1side", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_2 = ProtoField.new("Modify Order Bitfield 2", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.modifyorderbitfield2", ftypes.STRING, nil, nil, nil, "BitSet ModifyOrder byte 2.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_2_frequent_trader_id = ProtoField.new("Modify Order Bitfield 2 Frequent Trader Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.modifyorderbitfield2frequenttraderid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_2_locate_broker = ProtoField.new("Modify Order Bitfield 2 Locate Broker", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.modifyorderbitfield2locatebroker", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_2_manual_order_indicator = ProtoField.new("Modify Order Bitfield 2 Manual Order Indicator", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.modifyorderbitfield2manualorderindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_2_max_floor = ProtoField.new("Modify Order Bitfield 2 Max Floor", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.modifyorderbitfield2maxfloor", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_2_operator_id = ProtoField.new("Modify Order Bitfield 2 Operator Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.modifyorderbitfield2operatorid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_2_reserved_64 = ProtoField.new("Modify Order Bitfield 2 Reserved 64", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.modifyorderbitfield2reserved64", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_2_routing_firm_id = ProtoField.new("Modify Order Bitfield 2 Routing Firm Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.modifyorderbitfield2routingfirmid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_2_stop_px = ProtoField.new("Modify Order Bitfield 2 Stop Px", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.modifyorderbitfield2stoppx", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_reject_reason = ProtoField.new("Modify Reject Reason", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.modifyrejectreason", ftypes.STRING, nil, nil, nil, "Reason for a modify rejection. See Reason Codes for a list of possible reasons.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_1 = ProtoField.new("New Order Bitfield 1", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield1", ftypes.STRING, nil, nil, nil, "BitSet NewOrder byte 1.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_1_clearing_account = ProtoField.new("New Order Bitfield 1 Clearing Account", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield1clearingaccount", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_1_clearing_firm = ProtoField.new("New Order Bitfield 1 Clearing Firm", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield1clearingfirm", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_1_exec_inst = ProtoField.new("New Order Bitfield 1 Exec Inst", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield1execinst", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_1_max_floor = ProtoField.new("New Order Bitfield 1 Max Floor", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield1maxfloor", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_1_min_qty = ProtoField.new("New Order Bitfield 1 Min Qty", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield1minqty", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_1_ord_type = ProtoField.new("New Order Bitfield 1 Ord Type", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield1ordtype", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_1_price = ProtoField.new("New Order Bitfield 1 Price", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield1price", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_1_time_in_force = ProtoField.new("New Order Bitfield 1 Time In Force", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield1timeinforce", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_10 = ProtoField.new("New Order Bitfield 10", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield10", ftypes.STRING, nil, nil, nil, "BitSet NewOrder byte 10.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_10_cmc_sessions = ProtoField.new("New Order Bitfield 10 Cmc Sessions", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield10cmcsessions", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_10_held = ProtoField.new("New Order Bitfield 10 Held", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield10held", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_10_locate_broker = ProtoField.new("New Order Bitfield 10 Locate Broker", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield10locatebroker", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_10_reserved_128 = ProtoField.new("New Order Bitfield 10 Reserved 128", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield10reserved128", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_10_reserved_16 = ProtoField.new("New Order Bitfield 10 Reserved 16", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield10reserved16", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_10_reserved_32 = ProtoField.new("New Order Bitfield 10 Reserved 32", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield10reserved32", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_10_reserved_64 = ProtoField.new("New Order Bitfield 10 Reserved 64", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield10reserved64", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_10_step_up_amount = ProtoField.new("New Order Bitfield 10 Step Up Amount", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield10stepupamount", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_2 = ProtoField.new("New Order Bitfield 2", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield2", ftypes.STRING, nil, nil, nil, "BitSet NewOrder byte 2.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_2_capacity = ProtoField.new("New Order Bitfield 2 Capacity", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield2capacity", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_2_currency = ProtoField.new("New Order Bitfield 2 Currency", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield2currency", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_2_id_source = ProtoField.new("New Order Bitfield 2 Id Source", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield2idsource", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_2_routing_inst = ProtoField.new("New Order Bitfield 2 Routing Inst", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield2routinginst", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_2_security_exchange = ProtoField.new("New Order Bitfield 2 Security Exchange", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield2securityexchange", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_2_security_id = ProtoField.new("New Order Bitfield 2 Security Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield2securityid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_2_symbol = ProtoField.new("New Order Bitfield 2 Symbol", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield2symbol", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_2_symbol_sfx = ProtoField.new("New Order Bitfield 2 Symbol Sfx", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield2symbolsfx", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_3 = ProtoField.new("New Order Bitfield 3", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield3", ftypes.STRING, nil, nil, nil, "BitSet NewOrder byte 3.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_3_account = ProtoField.new("New Order Bitfield 3 Account", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield3account", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_3_discretion_amount = ProtoField.new("New Order Bitfield 3 Discretion Amount", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield3discretionamount", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_3_display_indicator = ProtoField.new("New Order Bitfield 3 Display Indicator", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield3displayindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_3_expire_time = ProtoField.new("New Order Bitfield 3 Expire Time", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield3expiretime", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_3_locate_reqd = ProtoField.new("New Order Bitfield 3 Locate Reqd", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield3locatereqd", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_3_peg_difference = ProtoField.new("New Order Bitfield 3 Peg Difference", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield3pegdifference", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_3_prevent_match = ProtoField.new("New Order Bitfield 3 Prevent Match", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield3preventmatch", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_3_reserved_4 = ProtoField.new("New Order Bitfield 3 Reserved 4", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield3reserved4", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_4 = ProtoField.new("New Order Bitfield 4", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield4", ftypes.STRING, nil, nil, nil, "BitSet NewOrder byte 4.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_4_cmta_number = ProtoField.new("New Order Bitfield 4 Cmta Number", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield4cmtanumber", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_4_maturity_date = ProtoField.new("New Order Bitfield 4 Maturity Date", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield4maturitydate", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_4_open_close = ProtoField.new("New Order Bitfield 4 Open Close", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield4openclose", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_4_put_or_call = ProtoField.new("New Order Bitfield 4 Put Or Call", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield4putorcall", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_4_reserved_128 = ProtoField.new("New Order Bitfield 4 Reserved 128", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield4reserved128", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_4_risk_reset = ProtoField.new("New Order Bitfield 4 Risk Reset", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield4riskreset", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_4_strike_price = ProtoField.new("New Order Bitfield 4 Strike Price", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield4strikeprice", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_4_target_party_id = ProtoField.new("New Order Bitfield 4 Target Party Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield4targetpartyid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_5 = ProtoField.new("New Order Bitfield 5", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield5", ftypes.STRING, nil, nil, nil, "BitSet NewOrder byte 5.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_5_attributed_quote = ProtoField.new("New Order Bitfield 5 Attributed Quote", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield5attributedquote", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_5_booking_type = ProtoField.new("New Order Bitfield 5 Booking Type", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield5bookingtype", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_5_client_id = ProtoField.new("New Order Bitfield 5 Client Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield5clientid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_5_executor_id = ProtoField.new("New Order Bitfield 5 Executor Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield5executorid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_5_ext_exec_inst = ProtoField.new("New Order Bitfield 5 Ext Exec Inst", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield5extexecinst", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_5_investor_id = ProtoField.new("New Order Bitfield 5 Investor Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield5investorid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_5_order_origination = ProtoField.new("New Order Bitfield 5 Order Origination", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield5orderorigination", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_5_session_eligibility = ProtoField.new("New Order Bitfield 5 Session Eligibility", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield5sessioneligibility", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_6 = ProtoField.new("New Order Bitfield 6", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield6", ftypes.STRING, nil, nil, nil, "BitSet NewOrder byte 6.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_6_auction_id = ProtoField.new("New Order Bitfield 6 Auction Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield6auctionid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_6_display_range = ProtoField.new("New Order Bitfield 6 Display Range", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield6displayrange", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_6_echo_text = ProtoField.new("New Order Bitfield 6 Echo Text", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield6echotext", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_6_ex_destination = ProtoField.new("New Order Bitfield 6 Ex Destination", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield6exdestination", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_6_rout_strategy = ProtoField.new("New Order Bitfield 6 Rout Strategy", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield6routstrategy", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_6_route_delivery_method = ProtoField.new("New Order Bitfield 6 Route Delivery Method", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield6routedeliverymethod", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_6_routing_firm_id = ProtoField.new("New Order Bitfield 6 Routing Firm Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield6routingfirmid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_6_stop_px = ProtoField.new("New Order Bitfield 6 Stop Px", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield6stoppx", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_7 = ProtoField.new("New Order Bitfield 7", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield7", ftypes.STRING, nil, nil, nil, "BitSet NewOrder byte 7.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_7_algorithmic_indicator = ProtoField.new("New Order Bitfield 7 Algorithmic Indicator", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield7algorithmicindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_7_client_qualified_role = ProtoField.new("New Order Bitfield 7 Client Qualified Role", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield7clientqualifiedrole", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_7_cti_code = ProtoField.new("New Order Bitfield 7 Cti Code", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield7cticode", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_7_executor_qualified_role = ProtoField.new("New Order Bitfield 7 Executor Qualified Role", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield7executorqualifiedrole", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_7_investor_qualified_role = ProtoField.new("New Order Bitfield 7 Investor Qualified Role", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield7investorqualifiedrole", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_7_manual_order_indicator = ProtoField.new("New Order Bitfield 7 Manual Order Indicator", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield7manualorderindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_7_operator_id = ProtoField.new("New Order Bitfield 7 Operator Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield7operatorid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_7_risk_group_id = ProtoField.new("New Order Bitfield 7 Risk Group Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield7riskgroupid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_8 = ProtoField.new("New Order Bitfield 8", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield8", ftypes.STRING, nil, nil, nil, "BitSet NewOrder byte 8.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_8_clearing_optional_data = ProtoField.new("New Order Bitfield 8 Clearing Optional Data", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield8clearingoptionaldata", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_8_client_id_attr = ProtoField.new("New Order Bitfield 8 Client Id Attr", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield8clientidattr", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_8_compression = ProtoField.new("New Order Bitfield 8 Compression", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield8compression", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_8_floor_destination = ProtoField.new("New Order Bitfield 8 Floor Destination", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield8floordestination", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_8_floor_routing_inst = ProtoField.new("New Order Bitfield 8 Floor Routing Inst", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield8floorroutinginst", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_8_frequent_trader_id = ProtoField.new("New Order Bitfield 8 Frequent Trader Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield8frequenttraderid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_8_reserved_1 = ProtoField.new("New Order Bitfield 8 Reserved 1", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield8reserved1", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_8_reserved_2 = ProtoField.new("New Order Bitfield 8 Reserved 2", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield8reserved2", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_9 = ProtoField.new("New Order Bitfield 9", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield9", ftypes.STRING, nil, nil, nil, "BitSet NewOrder byte 9.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_9_cross_trade_flag = ProtoField.new("New Order Bitfield 9 Cross Trade Flag", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield9crosstradeflag", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_9_order_origin = ProtoField.new("New Order Bitfield 9 Order Origin", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield9orderorigin", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_9_ors = ProtoField.new("New Order Bitfield 9 Ors", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield9ors", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_9_price_type = ProtoField.new("New Order Bitfield 9 Price Type", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield9pricetype", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_9_reserved_128 = ProtoField.new("New Order Bitfield 9 Reserved 128", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield9reserved128", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_9_reserved_16 = ProtoField.new("New Order Bitfield 9 Reserved 16", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield9reserved16", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_9_reserved_32 = ProtoField.new("New Order Bitfield 9 Reserved 32", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield9reserved32", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_9_reserved_8 = ProtoField.new("New Order Bitfield 9 Reserved 8", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.neworderbitfield9reserved8", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.no_unspecified_unit_replay = ProtoField.new("No Unspecified Unit Replay", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.nounspecifiedunitreplay", ftypes.UINT8, nil, nil, nil, "Echoed back from the original Login Request message.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.number_of_cancel_order_bitfields = ProtoField.new("Number Of Cancel Order Bitfields", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.numberofcancelorderbitfields", ftypes.UINT8, nil, nil, nil, "Bitfield identifying bitfields which are set. May be 0. Field values must be appended to the end of the message.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.number_of_modify_order_bitfields = ProtoField.new("Number Of Modify Order Bitfields", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.numberofmodifyorderbitfields", ftypes.UINT8, nil, nil, nil, "Bitfield identifying bitfields which are set. May be 0. Field values must be appended to the end of the message.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.number_of_new_order_bitfields = ProtoField.new("Number Of New Order Bitfields", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.numberofneworderbitfields", ftypes.UINT8, nil, nil, nil, "Bitfield identifying which bitfields are set. Field values must be appended to the end of the message.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.number_of_param_groups = ProtoField.new("Number Of Param Groups", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.numberofparamgroups", ftypes.UINT8, nil, nil, nil, "A number, n (possibly 0), of parameter groups to follow.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.number_of_purge_orders_bitfields = ProtoField.new("Number Of Purge Orders Bitfields", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.numberofpurgeordersbitfields", ftypes.UINT8, nil, nil, nil, "Bitfield identifying bitfields which are set. May be 0. Field values must be appended to the end of the message.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.number_of_return_bitfields = ProtoField.new("Number Of Return Bitfields", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.numberofreturnbitfields", ftypes.UINT8, nil, nil, nil, "Number of bitfields to follow.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.number_of_units = ProtoField.new("Number Of Units", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.numberofunits", ftypes.UINT8, nil, nil, nil, "A number, n, of unit/sequence pairs to follow, one per unit. A pair for every unit will be sent, even if no messages have been sent to this port today. For unsuccessful logins, this will be 0.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.ord_type = ProtoField.new("Ord Type", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.ordtype", ftypes.STRING)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.order_id = ProtoField.new("Order Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.orderid", ftypes.UINT64, nil, nil, nil, "Corresponds to OrderID (37) in Cboe FIX. Order identifier supplied by Cboe.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.order_qty = ProtoField.new("Order Qty", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.orderqty", ftypes.UINT32, nil, nil, nil, "Order quantity. System limit is 999,999 shares.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.order_reject_reason = ProtoField.new("Order Reject Reason", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.orderrejectreason", ftypes.STRING, nil, nil, nil, "Reason for an order rejection. See Reason Codes for a list of possible reasons.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.orig_cl_ord_id = ProtoField.new("Orig Cl Ord Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.origclordid", ftypes.STRING, nil, nil, nil, "Corresponds to OrigClOrdID (41) in Cboe FIX. ClOrdID of the order to cancel.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.orig_time_utc = ProtoField.new("Orig Time", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.origtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Corresponds to OrigTime (42). The date and time of the original trade, in GMT.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.orig_time = ProtoField.new("Orig Time", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.origtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Corresponds to OrigTime (42). The date and time of the original trade, in GMT.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.param_group = ProtoField.new("Param Group", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.paramgroup", ftypes.STRING, nil, nil, nil, "Repeating parameter group appended to the Login Request and Login Response messages. NumberOfParamGroups instances follow (count may be 0 — the group is optional). Each instance starts with the 2-byte ParamGroupLength + 1-byte ParamGroupType header; the remaining (ParamGroupLength - 3) payload bytes are interpreted per ParamGroupType (0x80 = Unit Sequences Parameter Group, 0x81 = Return Bitfields Parameter Group). New parameter group types may be added without notice; unrecognized types should be skipped using ParamGroupLength.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.param_group_length = ProtoField.new("Param Group Length", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.paramgrouplength", ftypes.UINT16)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.param_group_type = ProtoField.new("Param Group Type", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.paramgrouptype", ftypes.UINT8)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.password = ProtoField.new("Password", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.password", ftypes.STRING, nil, nil, nil, "Password supplied by Cboe.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.peg_difference = ProtoField.new("Peg Difference", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.pegdifference", ftypes.DOUBLE)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.prevent_match = ProtoField.new("Prevent Match", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.preventmatch", ftypes.STRING)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.price = ProtoField.new("Price", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.price", ftypes.DOUBLE)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_1 = ProtoField.new("Purge Orders Bitfield 1", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.purgeordersbitfield1", ftypes.STRING, nil, nil, nil, "BitSet PurgeOrders byte 1.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_1_clearing_firm = ProtoField.new("Purge Orders Bitfield 1 Clearing Firm", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.purgeordersbitfield1clearingfirm", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_1_manual_order_indicator = ProtoField.new("Purge Orders Bitfield 1 Manual Order Indicator", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.purgeordersbitfield1manualorderindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_1_mass_cancel_id = ProtoField.new("Purge Orders Bitfield 1 Mass Cancel Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.purgeordersbitfield1masscancelid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_1_mass_cancel_inst = ProtoField.new("Purge Orders Bitfield 1 Mass Cancel Inst", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.purgeordersbitfield1masscancelinst", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_1_mass_cancel_lockout = ProtoField.new("Purge Orders Bitfield 1 Mass Cancel Lockout", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.purgeordersbitfield1masscancellockout", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_1_operator_id = ProtoField.new("Purge Orders Bitfield 1 Operator Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.purgeordersbitfield1operatorid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_1_risk_root = ProtoField.new("Purge Orders Bitfield 1 Risk Root", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.purgeordersbitfield1riskroot", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_1_routing_firm_id = ProtoField.new("Purge Orders Bitfield 1 Routing Firm Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.purgeordersbitfield1routingfirmid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_2 = ProtoField.new("Purge Orders Bitfield 2", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.purgeordersbitfield2", ftypes.STRING, nil, nil, nil, "BitSet PurgeOrders byte 2.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_2_matching_unit = ProtoField.new("Purge Orders Bitfield 2 Matching Unit", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.purgeordersbitfield2matchingunit", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_2_reserved_16 = ProtoField.new("Purge Orders Bitfield 2 Reserved 16", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.purgeordersbitfield2reserved16", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_2_reserved_32 = ProtoField.new("Purge Orders Bitfield 2 Reserved 32", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.purgeordersbitfield2reserved32", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_2_reserved_4 = ProtoField.new("Purge Orders Bitfield 2 Reserved 4", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.purgeordersbitfield2reserved4", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_2_reserved_8 = ProtoField.new("Purge Orders Bitfield 2 Reserved 8", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.purgeordersbitfield2reserved8", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_2_send_time = ProtoField.new("Purge Orders Bitfield 2 Send Time", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.purgeordersbitfield2sendtime", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_2_symbol = ProtoField.new("Purge Orders Bitfield 2 Symbol", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.purgeordersbitfield2symbol", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_2_symbol_sfx = ProtoField.new("Purge Orders Bitfield 2 Symbol Sfx", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.purgeordersbitfield2symbolsfx", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_reject_reason = ProtoField.new("Purge Reject Reason", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.purgerejectreason", ftypes.STRING, nil, nil, nil, "Reason for a purge rejection. See Reason Codes for a list of possible reasons.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.reserved_1 = ProtoField.new("Reserved 1", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved for Cboe internal use.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.restatement_reason = ProtoField.new("Restatement Reason", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.restatementreason", ftypes.STRING, nil, nil, nil, "The reason for this Order Restated message.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_1 = ProtoField.new("Return Bitfield 1", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield1", ftypes.STRING, nil, nil, nil, "BitSet OrderAcknowledgment byte 1.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_1_exec_inst = ProtoField.new("Return Bitfield 1 Exec Inst", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield1execinst", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_1_min_qty = ProtoField.new("Return Bitfield 1 Min Qty", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield1minqty", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_1_ord_type = ProtoField.new("Return Bitfield 1 Ord Type", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield1ordtype", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_1_peg_difference = ProtoField.new("Return Bitfield 1 Peg Difference", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield1pegdifference", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_1_price = ProtoField.new("Return Bitfield 1 Price", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield1price", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_1_reserved_128 = ProtoField.new("Return Bitfield 1 Reserved 128", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield1reserved128", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_1_side = ProtoField.new("Return Bitfield 1 Side", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield1side", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_1_time_in_force = ProtoField.new("Return Bitfield 1 Time In Force", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield1timeinforce", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_10 = ProtoField.new("Return Bitfield 10", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield10", ftypes.STRING, nil, nil, nil, "BitSet OrderAcknowledgment byte 10.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_10_alloc_qty = ProtoField.new("Return Bitfield 10 Alloc Qty", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield10allocqty", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_10_client_qualified_role = ProtoField.new("Return Bitfield 10 Client Qualified Role", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield10clientqualifiedrole", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_10_cross_exclusion_indicator = ProtoField.new("Return Bitfield 10 Cross Exclusion Indicator", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield10crossexclusionindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_10_cross_id = ProtoField.new("Return Bitfield 10 Cross Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield10crossid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_10_give_up_firm_id = ProtoField.new("Return Bitfield 10 Give Up Firm Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield10giveupfirmid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_10_price_formation = ProtoField.new("Return Bitfield 10 Price Formation", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield10priceformation", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_10_routing_firm_id = ProtoField.new("Return Bitfield 10 Routing Firm Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield10routingfirmid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_10_waiver_type = ProtoField.new("Return Bitfield 10 Waiver Type", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield10waivertype", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_11 = ProtoField.new("Return Bitfield 11", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield11", ftypes.STRING, nil, nil, nil, "BitSet OrderAcknowledgment byte 11.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_11_algo = ProtoField.new("Return Bitfield 11 Algo", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield11algo", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_11_client_id = ProtoField.new("Return Bitfield 11 Client Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield11clientid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_11_deferral_reason = ProtoField.new("Return Bitfield 11 Deferral Reason", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield11deferralreason", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_11_executor_id = ProtoField.new("Return Bitfield 11 Executor Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield11executorid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_11_executor_qualified_role = ProtoField.new("Return Bitfield 11 Executor Qualified Role", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield11executorqualifiedrole", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_11_investor_id = ProtoField.new("Return Bitfield 11 Investor Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield11investorid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_11_investor_qualified_role = ProtoField.new("Return Bitfield 11 Investor Qualified Role", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield11investorqualifiedrole", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_11_order_origination = ProtoField.new("Return Bitfield 11 Order Origination", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield11orderorigination", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_12 = ProtoField.new("Return Bitfield 12", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield12", ftypes.STRING, nil, nil, nil, "BitSet OrderAcknowledgment byte 12.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_12_clearing_optional_data = ProtoField.new("Return Bitfield 12 Clearing Optional Data", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield12clearingoptionaldata", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_12_clearing_price = ProtoField.new("Return Bitfield 12 Clearing Price", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield12clearingprice", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_12_clearing_size = ProtoField.new("Return Bitfield 12 Clearing Size", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield12clearingsize", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_12_clearing_symbol = ProtoField.new("Return Bitfield 12 Clearing Symbol", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield12clearingsymbol", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_12_cti_code = ProtoField.new("Return Bitfield 12 Cti Code", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield12cticode", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_12_manual_order_indicator = ProtoField.new("Return Bitfield 12 Manual Order Indicator", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield12manualorderindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_12_operator_id = ProtoField.new("Return Bitfield 12 Operator Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield12operatorid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_12_trade_date = ProtoField.new("Return Bitfield 12 Trade Date", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield12tradedate", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_13 = ProtoField.new("Return Bitfield 13", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield13", ftypes.STRING, nil, nil, nil, "BitSet OrderAcknowledgment byte 13.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_13_avg_px = ProtoField.new("Return Bitfield 13 Avg Px", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield13avgpx", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_13_cum_qty = ProtoField.new("Return Bitfield 13 Cum Qty", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield13cumqty", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_13_day_avg_px = ProtoField.new("Return Bitfield 13 Day Avg Px", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield13dayavgpx", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_13_day_cum_qty = ProtoField.new("Return Bitfield 13 Day Cum Qty", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield13daycumqty", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_13_day_order_qty = ProtoField.new("Return Bitfield 13 Day Order Qty", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield13dayorderqty", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_13_drill_thru_protection = ProtoField.new("Return Bitfield 13 Drill Thru Protection", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield13drillthruprotection", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_13_multileg_reporting_type = ProtoField.new("Return Bitfield 13 Multileg Reporting Type", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield13multilegreportingtype", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_13_pending_status = ProtoField.new("Return Bitfield 13 Pending Status", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield13pendingstatus", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_14 = ProtoField.new("Return Bitfield 14", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield14", ftypes.STRING, nil, nil, nil, "BitSet OrderAcknowledgment byte 14.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_14_leg_cfi_code = ProtoField.new("Return Bitfield 14 Leg Cfi Code", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield14legcficode", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_14_leg_maturity_date = ProtoField.new("Return Bitfield 14 Leg Maturity Date", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield14legmaturitydate", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_14_leg_strike_price = ProtoField.new("Return Bitfield 14 Leg Strike Price", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield14legstrikeprice", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_14_room_id = ProtoField.new("Return Bitfield 14 Room Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield14roomid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_14_secondary_exec_id = ProtoField.new("Return Bitfield 14 Secondary Exec Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield14secondaryexecid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_14_sis_username = ProtoField.new("Return Bitfield 14 Sis Username", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield14sisusername", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_14_user_request_id = ProtoField.new("Return Bitfield 14 User Request Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield14userrequestid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_14_user_status = ProtoField.new("Return Bitfield 14 User Status", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield14userstatus", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_15 = ProtoField.new("Return Bitfield 15", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield15", ftypes.STRING, nil, nil, nil, "BitSet OrderAcknowledgment byte 15.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_15_client_id_attr = ProtoField.new("Return Bitfield 15 Client Id Attr", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield15clientidattr", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_15_equity_nbbo_protect = ProtoField.new("Return Bitfield 15 Equity Nbbo Protect", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield15equitynbboprotect", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_15_equity_party_id = ProtoField.new("Return Bitfield 15 Equity Party Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield15equitypartyid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_15_leg_symbol_sfx = ProtoField.new("Return Bitfield 15 Leg Symbol Sfx", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield15legsymbolsfx", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_15_mass_cancel_id = ProtoField.new("Return Bitfield 15 Mass Cancel Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield15masscancelid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_15_report_time = ProtoField.new("Return Bitfield 15 Report Time", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield15reporttime", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_15_trade_publish_ind = ProtoField.new("Return Bitfield 15 Trade Publish Ind", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield15tradepublishind", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_15_trade_reporting_indicator = ProtoField.new("Return Bitfield 15 Trade Reporting Indicator", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield15tradereportingindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_16 = ProtoField.new("Return Bitfield 16", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield16", ftypes.STRING, nil, nil, nil, "BitSet OrderAcknowledgment byte 16.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_16_combo_order = ProtoField.new("Return Bitfield 16 Combo Order", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield16comboorder", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_16_compression = ProtoField.new("Return Bitfield 16 Compression", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield16compression", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_16_floor_destination = ProtoField.new("Return Bitfield 16 Floor Destination", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield16floordestination", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_16_floor_routing_inst = ProtoField.new("Return Bitfield 16 Floor Routing Inst", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield16floorroutinginst", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_16_frequent_trader_id = ProtoField.new("Return Bitfield 16 Frequent Trader Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield16frequenttraderid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_16_multi_class_sprd = ProtoField.new("Return Bitfield 16 Multi Class Sprd", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield16multiclasssprd", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_16_order_origin = ProtoField.new("Return Bitfield 16 Order Origin", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield16orderorigin", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_16_session_eligibility = ProtoField.new("Return Bitfield 16 Session Eligibility", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield16sessioneligibility", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_17 = ProtoField.new("Return Bitfield 17", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield17", ftypes.STRING, nil, nil, nil, "BitSet OrderAcknowledgment byte 17.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_17_cust_order_handling_inst = ProtoField.new("Return Bitfield 17 Cust Order Handling Inst", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield17custorderhandlinginst", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_17_exec_leg_cfi_code = ProtoField.new("Return Bitfield 17 Exec Leg Cfi Code", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield17execlegcficode", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_17_floor_trader_acronym = ProtoField.new("Return Bitfield 17 Floor Trader Acronym", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield17floortraderacronym", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_17_price_type = ProtoField.new("Return Bitfield 17 Price Type", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield17pricetype", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_17_sender_location_id = ProtoField.new("Return Bitfield 17 Sender Location Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield17senderlocationid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_17_strategy_id = ProtoField.new("Return Bitfield 17 Strategy Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield17strategyid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_17_trade_through_alert_type = ProtoField.new("Return Bitfield 17 Trade Through Alert Type", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield17tradethroughalerttype", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_17_trading_session_id = ProtoField.new("Return Bitfield 17 Trading Session Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield17tradingsessionid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_18 = ProtoField.new("Return Bitfield 18", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield18", ftypes.STRING, nil, nil, nil, "BitSet OrderAcknowledgment byte 18.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_18_cross_initiator = ProtoField.new("Return Bitfield 18 Cross Initiator", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield18crossinitiator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_18_cross_trade_flag = ProtoField.new("Return Bitfield 18 Cross Trade Flag", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield18crosstradeflag", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_18_held = ProtoField.new("Return Bitfield 18 Held", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield18held", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_18_locate_broker = ProtoField.new("Return Bitfield 18 Locate Broker", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield18locatebroker", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_18_reserved_1 = ProtoField.new("Return Bitfield 18 Reserved 1", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield18reserved1", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_18_reserved_128 = ProtoField.new("Return Bitfield 18 Reserved 128", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield18reserved128", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_18_reserved_16 = ProtoField.new("Return Bitfield 18 Reserved 16", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield18reserved16", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_18_subreason = ProtoField.new("Return Bitfield 18 Subreason", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield18subreason", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_19 = ProtoField.new("Return Bitfield 19", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield19", ftypes.STRING, nil, nil, nil, "BitSet OrderAcknowledgment byte 19.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_19_cmc_match_qty = ProtoField.new("Return Bitfield 19 Cmc Match Qty", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield19cmcmatchqty", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_19_cmc_sessions = ProtoField.new("Return Bitfield 19 Cmc Sessions", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield19cmcsessions", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_19_cross_on_behalf_of_id = ProtoField.new("Return Bitfield 19 Cross On Behalf Of Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield19crossonbehalfofid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_19_equity_ex_destination = ProtoField.new("Return Bitfield 19 Equity Ex Destination", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield19equityexdestination", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_19_floor_trade_time = ProtoField.new("Return Bitfield 19 Floor Trade Time", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield19floortradetime", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_19_intra_firm_trade_ind = ProtoField.new("Return Bitfield 19 Intra Firm Trade Ind", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield19intrafirmtradeind", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_19_reserved_128 = ProtoField.new("Return Bitfield 19 Reserved 128", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield19reserved128", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_19_step_up_amount = ProtoField.new("Return Bitfield 19 Step Up Amount", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield19stepupamount", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_2 = ProtoField.new("Return Bitfield 2", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield2", ftypes.STRING, nil, nil, nil, "BitSet OrderAcknowledgment byte 2.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_2_capacity = ProtoField.new("Return Bitfield 2 Capacity", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield2capacity", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_2_contra_trader = ProtoField.new("Return Bitfield 2 Contra Trader", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield2contratrader", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_2_currency = ProtoField.new("Return Bitfield 2 Currency", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield2currency", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_2_id_source = ProtoField.new("Return Bitfield 2 Id Source", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield2idsource", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_2_security_exchange = ProtoField.new("Return Bitfield 2 Security Exchange", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield2securityexchange", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_2_security_id = ProtoField.new("Return Bitfield 2 Security Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield2securityid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_2_symbol = ProtoField.new("Return Bitfield 2 Symbol", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield2symbol", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_2_symbol_sfx = ProtoField.new("Return Bitfield 2 Symbol Sfx", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield2symbolsfx", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_3 = ProtoField.new("Return Bitfield 3", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield3", ftypes.STRING, nil, nil, nil, "BitSet OrderAcknowledgment byte 3.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_3_account = ProtoField.new("Return Bitfield 3 Account", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield3account", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_3_clearing_account = ProtoField.new("Return Bitfield 3 Clearing Account", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield3clearingaccount", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_3_clearing_firm = ProtoField.new("Return Bitfield 3 Clearing Firm", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield3clearingfirm", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_3_discretion_amount = ProtoField.new("Return Bitfield 3 Discretion Amount", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield3discretionamount", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_3_display_indicator = ProtoField.new("Return Bitfield 3 Display Indicator", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield3displayindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_3_max_floor = ProtoField.new("Return Bitfield 3 Max Floor", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield3maxfloor", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_3_order_qty = ProtoField.new("Return Bitfield 3 Order Qty", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield3orderqty", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_3_prevent_match = ProtoField.new("Return Bitfield 3 Prevent Match", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield3preventmatch", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_4 = ProtoField.new("Return Bitfield 4", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield4", ftypes.STRING, nil, nil, nil, "BitSet OrderAcknowledgment byte 4.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_4_access_fee = ProtoField.new("Return Bitfield 4 Access Fee", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield4accessfee", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_4_cl_ord_id_batch = ProtoField.new("Return Bitfield 4 Cl Ord Id Batch", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield4clordidbatch", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_4_corrected_size = ProtoField.new("Return Bitfield 4 Corrected Size", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield4correctedsize", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_4_maturity_date = ProtoField.new("Return Bitfield 4 Maturity Date", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield4maturitydate", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_4_open_close = ProtoField.new("Return Bitfield 4 Open Close", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield4openclose", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_4_party_id = ProtoField.new("Return Bitfield 4 Party Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield4partyid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_4_put_or_call = ProtoField.new("Return Bitfield 4 Put Or Call", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield4putorcall", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_4_strike_price = ProtoField.new("Return Bitfield 4 Strike Price", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield4strikeprice", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_5 = ProtoField.new("Return Bitfield 5", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield5", ftypes.STRING, nil, nil, nil, "BitSet OrderAcknowledgment byte 5.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_5_base_liquidity_indicator = ProtoField.new("Return Bitfield 5 Base Liquidity Indicator", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield5baseliquidityindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_5_display_price = ProtoField.new("Return Bitfield 5 Display Price", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield5displayprice", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_5_expire_time = ProtoField.new("Return Bitfield 5 Expire Time", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield5expiretime", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_5_last_px = ProtoField.new("Return Bitfield 5 Last Px", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield5lastpx", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_5_last_shares = ProtoField.new("Return Bitfield 5 Last Shares", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield5lastshares", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_5_leaves_qty = ProtoField.new("Return Bitfield 5 Leaves Qty", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield5leavesqty", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_5_orig_cl_ord_id = ProtoField.new("Return Bitfield 5 Orig Cl Ord Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield5origclordid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_5_working_price = ProtoField.new("Return Bitfield 5 Working Price", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield5workingprice", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_6 = ProtoField.new("Return Bitfield 6", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield6", ftypes.STRING, nil, nil, nil, "BitSet OrderAcknowledgment byte 6.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_6_attributed_quote = ProtoField.new("Return Bitfield 6 Attributed Quote", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield6attributedquote", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_6_bulk_order_ids = ProtoField.new("Return Bitfield 6 Bulk Order Ids", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield6bulkorderids", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_6_bulk_reject_reasons = ProtoField.new("Return Bitfield 6 Bulk Reject Reasons", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield6bulkrejectreasons", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_6_ccp = ProtoField.new("Return Bitfield 6 Ccp", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield6ccp", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_6_contra_capacity = ProtoField.new("Return Bitfield 6 Contra Capacity", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield6contracapacity", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_6_ext_exec_inst = ProtoField.new("Return Bitfield 6 Ext Exec Inst", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield6extexecinst", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_6_party_role = ProtoField.new("Return Bitfield 6 Party Role", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield6partyrole", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_6_secondary_order_id = ProtoField.new("Return Bitfield 6 Secondary Order Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield6secondaryorderid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_7 = ProtoField.new("Return Bitfield 7", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield7", ftypes.STRING, nil, nil, nil, "BitSet OrderAcknowledgment byte 7.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_7_bid = ProtoField.new("Return Bitfield 7 Bid", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield7bid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_7_large_size = ProtoField.new("Return Bitfield 7 Large Size", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield7largesize", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_7_last_mkt = ProtoField.new("Return Bitfield 7 Last Mkt", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield7lastmkt", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_7_offer = ProtoField.new("Return Bitfield 7 Offer", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield7offer", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_7_sub_liquidity_indicator = ProtoField.new("Return Bitfield 7 Sub Liquidity Indicator", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield7subliquidityindicator", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_7_text = ProtoField.new("Return Bitfield 7 Text", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield7text", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_7_trade_publish_ind_return = ProtoField.new("Return Bitfield 7 Trade Publish Ind Return", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield7tradepublishindreturn", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_7_trade_report_type_return = ProtoField.new("Return Bitfield 7 Trade Report Type Return", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield7tradereporttypereturn", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_8 = ProtoField.new("Return Bitfield 8", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield8", ftypes.STRING, nil, nil, nil, "BitSet OrderAcknowledgment byte 8.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_8_echo_text = ProtoField.new("Return Bitfield 8 Echo Text", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield8echotext", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_8_ex_destination = ProtoField.new("Return Bitfield 8 Ex Destination", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield8exdestination", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_8_fee_code = ProtoField.new("Return Bitfield 8 Fee Code", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield8feecode", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_8_rout_strategy = ProtoField.new("Return Bitfield 8 Rout Strategy", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield8routstrategy", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_8_route_delivery_method = ProtoField.new("Return Bitfield 8 Route Delivery Method", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield8routedeliverymethod", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_8_routing_inst = ProtoField.new("Return Bitfield 8 Routing Inst", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield8routinginst", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_8_stop_px = ProtoField.new("Return Bitfield 8 Stop Px", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield8stoppx", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_8_trade_report_ref_id = ProtoField.new("Return Bitfield 8 Trade Report Ref Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield8tradereportrefid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_9 = ProtoField.new("Return Bitfield 9", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield9", ftypes.STRING, nil, nil, nil, "BitSet OrderAcknowledgment byte 9.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_9_auction_id = ProtoField.new("Return Bitfield 9 Auction Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield9auctionid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_9_cmta_number = ProtoField.new("Return Bitfield 9 Cmta Number", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield9cmtanumber", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_9_cross_prioritization = ProtoField.new("Return Bitfield 9 Cross Prioritization", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield9crossprioritization", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_9_cross_type = ProtoField.new("Return Bitfield 9 Cross Type", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield9crosstype", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_9_liquidity_provision = ProtoField.new("Return Bitfield 9 Liquidity Provision", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield9liquidityprovision", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_9_marketing_fee_code = ProtoField.new("Return Bitfield 9 Marketing Fee Code", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield9marketingfeecode", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_9_order_category = ProtoField.new("Return Bitfield 9 Order Category", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield9ordercategory", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_9_target_party_id = ProtoField.new("Return Bitfield 9 Target Party Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfield9targetpartyid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfields_param_group = ProtoField.new("Return Bitfields Param Group", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.returnbitfieldsparamgroup", ftypes.STRING, nil, nil, nil, "ReturnBitfieldsParamGroup")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.risk_group_i_ds = ProtoField.new("Risk Group I Ds", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.riskgroupids", ftypes.STRING, nil, nil, nil, "Repeating group stated RiskGroupIDCnt times.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.risk_group_id = ProtoField.new("Risk Group Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.riskgroupid", ftypes.UINT16)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.risk_group_id_cnt = ProtoField.new("Risk Group Id Cnt", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.riskgroupidcnt", ftypes.UINT8, nil, nil, nil, "Number of repeating RiskGroupID values included in this message.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.risk_reset = ProtoField.new("Risk Reset", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.riskreset", ftypes.STRING)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.rout_strategy = ProtoField.new("Rout Strategy", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.routstrategy", ftypes.STRING)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.route_delivery_method = ProtoField.new("Route Delivery Method", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.routedeliverymethod", ftypes.STRING)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.routing_inst = ProtoField.new("Routing Inst", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.routinginst", ftypes.STRING)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.secondary_order_id = ProtoField.new("Secondary Order Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.secondaryorderid", ftypes.UINT64)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.sequence_number = ProtoField.new("Sequence Number", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.sequencenumber", ftypes.UINT32, nil, nil, nil, "The sequence number for this message. Cboe-to-Member messages sequenced distinctly per matching unit; Member-to-Cboe sequenced across all matching units with a single stream.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.session_sub_id = ProtoField.new("Session Sub Id", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.sessionsubid", ftypes.STRING, nil, nil, nil, "Session Sub ID supplied by Cboe.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.side = ProtoField.new("Side", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.side", ftypes.STRING, nil, nil, nil, "Corresponds to Side (54) in Cboe FIX.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.start_of_message = ProtoField.new("Start Of Message", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.startofmessage", ftypes.UINT16, nil, nil, nil, "BA BA (47802). Two initial bytes present to aid in message reassembly for network capture purposes.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.step_up_amount = ProtoField.new("Step Up Amount", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.stepupamount", ftypes.DOUBLE)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.stop_px = ProtoField.new("Stop Px", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.stoppx", ftypes.DOUBLE)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.sub_liquidity_indicator = ProtoField.new("Sub Liquidity Indicator", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.subliquidityindicator", ftypes.STRING, nil, nil, nil, "Cboe may add additional values without notice. Members must gracefully ignore unknown values.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.symbol = ProtoField.new("Symbol", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.symbol", ftypes.STRING)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.symbol_sfx = ProtoField.new("Symbol Sfx", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.symbolsfx", ftypes.STRING)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.text = ProtoField.new("Text", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.text", ftypes.STRING, nil, nil, nil, "Human readable text with more information about the reject reason.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.time_in_force = ProtoField.new("Time In Force", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.timeinforce", ftypes.STRING)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.transaction_time_utc = ProtoField.new("Transaction Time", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.transactiontime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time the event occurred in the Cboe Matching Engine (not the time the message was sent).")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.transaction_time = ProtoField.new("Transaction Time", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.transactiontime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time the event occurred in the Cboe Matching Engine (not the time the message was sent).")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.unit_number = ProtoField.new("Unit Number", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.unitnumber", ftypes.UINT8)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.unit_sequence = ProtoField.new("Unit Sequence", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.unitsequence", ftypes.UINT32)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.unit_sequences = ProtoField.new("Unit Sequences", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.unitsequences", ftypes.STRING, nil, nil, nil, "Repeating unit/sequence pair appended after NumberOfUnits in Login Response and Logout messages. NumberOfUnits instances follow (count may be 0). Each instance gives the highest Cboe to Member sequence number available for the named matching unit.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.unit_sequences_param_group = ProtoField.new("Unit Sequences Param Group", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.unitsequencesparamgroup", ftypes.STRING, nil, nil, nil, "UnitSequencesParamGroup")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.username = ProtoField.new("Username", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.username", ftypes.STRING, nil, nil, nil, "Username supplied by Cboe.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.working_price = ProtoField.new("Working Price", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.workingprice", ftypes.DOUBLE)

-- Cboe EdgxEquities BinaryOrderEntry Boe 2.4.55 Framing
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.message_header = ProtoField.new("Message Header", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.messageheader", ftypes.STRING, nil, nil, nil, "10-byte BOE v2 message header. Every message starts with StartOfMessage = 0xBA 0xBA.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.packet = ProtoField.new("Packet", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.packet", ftypes.STRING, nil, nil, nil, "Binary Order Entry Tcp Packet")

-- Cboe EdgxEquities BinaryOrderEntry 2.4.55 Application Messages
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_message = ProtoField.new("Cancel Order Message", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.cancelordermessage", ftypes.STRING, nil, nil, nil, "Request to cancel an order.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_rejected_message = ProtoField.new("Cancel Rejected Message", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.cancelrejectedmessage", ftypes.STRING, nil, nil, nil, "A Cancel Rejected message is sent in response to a Cancel Order message to indicate that the cancellation cannot occur. Cancel Rejected messages are unsequenced.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.client_heartbeat_message = ProtoField.new("Client Heartbeat Message", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.clientheartbeatmessage", ftypes.BYTES, nil, nil, nil, "Client Heartbeat messages are sent from Member to Cboe if no other data has been sent in that direction for one second.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.login_request_message = ProtoField.new("Login Request Message", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.loginrequestmessage", ftypes.STRING, nil, nil, nil, "A Login Request message must be sent as the first message upon connection. A number of repeating parameter groups are sent at the end of the message.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.login_response_message = ProtoField.new("Login Response Message", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.loginresponsemessage", ftypes.STRING, nil, nil, nil, "A Login Response message is sent in response to a Login Request message. On a successful login, the LoginResponseStatus will be set to A. On a failed login, LoginResponseStatus will be set to a value other than A, and LoginResponseText will be set to an appropriate failure description.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.logout_message = ProtoField.new("Logout Message", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.logoutmessage", ftypes.STRING, nil, nil, nil, "A Logout message is usually sent in response to a Logout Request message. Any queued data is transmitted, a Logout message is sent, and Cboe will close the connection. A Logout may also be sent if the Member violates the protocol specification (e.g., by moving backwards in sequence number).")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.logout_request_message = ProtoField.new("Logout Request Message", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.logoutrequestmessage", ftypes.BYTES, nil, nil, nil, "To end the session, the Member should send a Logout Request message. Cboe will finish sending any queued data and finally respond with a Logout message and close the connection.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.mass_cancel_acknowledgment_message = ProtoField.new("Mass Cancel Acknowledgment Message", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.masscancelacknowledgmentmessage", ftypes.STRING, nil, nil, nil, "A Mass Cancel Acknowledgment message is an unsequenced message sent when a Purge Orders message requesting a mass cancellation has completed canceling all individual orders. This message type only appears on dedicated BOE Purge Ports.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_message = ProtoField.new("Modify Order Message", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.modifyordermessage", ftypes.STRING, nil, nil, nil, "Request to modify an order. The order attributes to be modified are selected using NumberOfModifyBitfields and some number of bitfields to follow.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_message = ProtoField.new("New Order Message", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.newordermessage", ftypes.STRING, nil, nil, nil, "A New Order message consists of a number of required fields followed by a number of optional fields. The optional fields used are specified by setting bits in the NewOrderBitfields. Fields must be appended at the end of the message, starting with the lowest order enabled bit in the first bit field first.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.order_acknowledgment_message = ProtoField.new("Order Acknowledgment Message", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.orderacknowledgmentmessage", ftypes.STRING, nil, nil, nil, "Order Acknowledgment messages are sent in response to a New Order message. The message corresponds to a FIX Execution Report with ExecType (150) = 0 (New).")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.order_cancelled_message = ProtoField.new("Order Cancelled Message", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.ordercancelledmessage", ftypes.STRING, nil, nil, nil, "An order has been cancelled.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.order_execution_message = ProtoField.new("Order Execution Message", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.orderexecutionmessage", ftypes.STRING, nil, nil, nil, "An Order Execution message is sent for each fill on an order. Rather than returning a monetary value indicating the rebate or charge for an execution, the FeeCode is an indication of a fee classification corresponding to an item on the venue's fee schedule.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.order_modified_message = ProtoField.new("Order Modified Message", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.ordermodifiedmessage", ftypes.STRING, nil, nil, nil, "Order Modified messages are sent in response to a Modify Request to indicate that the order has been successfully modified.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.order_rejected_message = ProtoField.new("Order Rejected Message", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.orderrejectedmessage", ftypes.STRING, nil, nil, nil, "Order Rejected messages are sent in response to a New Order message which must be rejected. This message corresponds to a FIX Execution Report with ExecType (150) = 8 (Rejected). Order Rejected messages are unsequenced.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.order_restated_message = ProtoField.new("Order Restated Message", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.orderrestatedmessage", ftypes.STRING, nil, nil, nil, "Order Restated messages are sent to inform the Member that an order has been asynchronously modified for some reason without an explicit Modify Order message request having been sent.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_message = ProtoField.new("Purge Orders Message", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.purgeordersmessage", ftypes.STRING, nil, nil, nil, "Request to cancel a group of orders across all of the firm's sessions. Purge Orders messages are only accepted on dedicated BOE Purge Ports.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_rejected_message = ProtoField.new("Purge Rejected Message", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.purgerejectedmessage", ftypes.STRING, nil, nil, nil, "A Purge Rejected message is sent in response to a Purge Orders message to indicate that the mass cancellation cannot occur. Purge Rejected messages are unsequenced. This message type only appears on dedicated BOE Purge Ports.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.replay_complete_message = ProtoField.new("Replay Complete Message", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.replaycompletemessage", ftypes.BYTES, nil, nil, nil, "Cboe will send a Replay Complete message when replay is finished. If there are no messages to replay, a Replay Complete message will be sent immediately after a Login Response message.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.server_heartbeat_message = ProtoField.new("Server Heartbeat Message", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.serverheartbeatmessage", ftypes.BYTES, nil, nil, nil, "Server Heartbeat messages are sent from Cboe to Member if no other data has been sent in that direction for one second.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.trade_cancel_or_correct_message = ProtoField.new("Trade Cancel Or Correct Message", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.tradecancelorcorrectmessage", ftypes.STRING, nil, nil, nil, "Used to relay a trade which has been cancelled (busted) or corrected (price change only). The CorrectedPrice field will be set to 0 for cancelled trades and to the new trade price for corrected trades. Trade Cancel or Correct messages can be sent for same day as well as previous day trades.")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.user_modify_rejected_message = ProtoField.new("User Modify Rejected Message", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.usermodifyrejectedmessage", ftypes.STRING, nil, nil, nil, "User Modify Rejected messages are sent in response to a Modify Order message for an order which cannot be modified. User Modify Rejected messages are unsequenced.")

-- Cboe EdgxEquities BinaryOrderEntry Boe 2.4.55 Generated Fields
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.param_group_index = ProtoField.new("Param Group Index", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.paramgroupindex", ftypes.UINT16)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.risk_group_i_ds_index = ProtoField.new("Risk Group I Ds Index", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.riskgroupidsindex", ftypes.UINT16)
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.unit_sequences_index = ProtoField.new("Unit Sequences Index", "cboe.edgxequities.binaryorderentry.boe.v2.4.55.unitsequencesindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.experts.message_length_too_small = ProtoExpert.new("cboe.edgxequities.binaryorderentry.boe.v2.4.55.messagelengthtoosmall", "Message Length too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Cboe EdgxEquities BinaryOrderEntry Boe 2.4.55 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_edgxequities_binaryorderentry_boe_v2_4_55.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe EdgxEquities BinaryOrderEntry Boe 2.4.55 Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.repeating_groups = true
show.padding = false
show.indexes = true

-- Register Cboe EdgxEquities BinaryOrderEntry Boe 2.4.55 Show Options
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.prefs.show_application_messages then
    show.application_messages = omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.prefs.show_headers then
    show.headers = omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.prefs.show_headers
  end
  if show.padding ~= omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.prefs.show_padding then
    show.padding = omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.prefs.show_padding
  end
  if show.repeating_groups ~= omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.prefs.show_repeating_groups then
    show.repeating_groups = omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.prefs.show_repeating_groups
  end
  if show.structs ~= omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.prefs.show_structs then
    show.structs = omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.prefs.show_indexes then
    show.indexes = omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.prefs.show_indexes
  end
  if cboe_edgxequities_binaryorderentry_boe_v2_4_55.timestamp_format ~= omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.prefs.timestamp_format then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.timestamp_format = omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.prefs.timestamp_format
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
-- Cboe EdgxEquities BinaryOrderEntry Boe 2.4.55 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Account

cboe_edgxequities_binaryorderentry_boe_v2_4_55.account = {}

-- Size: Account
cboe_edgxequities_binaryorderentry_boe_v2_4_55.account.size = 16

-- Display: Account
cboe_edgxequities_binaryorderentry_boe_v2_4_55.account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Account: No Value"
  end

  return "Account: "..value
end

-- Dissect: Account
cboe_edgxequities_binaryorderentry_boe_v2_4_55.account.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.account.size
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

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.account.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Account: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.account, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Attributed Quote

cboe_edgxequities_binaryorderentry_boe_v2_4_55.attributed_quote = {}

-- Size: Attributed Quote
cboe_edgxequities_binaryorderentry_boe_v2_4_55.attributed_quote.size = 1

-- Display: Attributed Quote
cboe_edgxequities_binaryorderentry_boe_v2_4_55.attributed_quote.display = function(value)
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
cboe_edgxequities_binaryorderentry_boe_v2_4_55.attributed_quote.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.attributed_quote.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.attributed_quote.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Attributed Quote: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.attributed_quote, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Base Liquidity Indicator: Indicates whether the trade added or removed liquidity.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.base_liquidity_indicator = {}

-- Size: Base Liquidity Indicator
cboe_edgxequities_binaryorderentry_boe_v2_4_55.base_liquidity_indicator.size = 1

-- Display: Base Liquidity Indicator
cboe_edgxequities_binaryorderentry_boe_v2_4_55.base_liquidity_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Base Liquidity Indicator: No Value"
  end

  if value == "A" then
    return "Base Liquidity Indicator: Added Liquidity (A)"
  end
  if value == "C" then
    return "Base Liquidity Indicator: Auction Uncrossing (C)"
  end
  if value == "R" then
    return "Base Liquidity Indicator: Removed Liquidity (R)"
  end
  if value == "W" then
    return "Base Liquidity Indicator: Waiting For Execution At Pre Market Time (W)"
  end
  if value == "X" then
    return "Base Liquidity Indicator: Routed To Another Market (X)"
  end

  return "Base Liquidity Indicator: Unknown("..value..")"
end

-- Dissect: Base Liquidity Indicator
cboe_edgxequities_binaryorderentry_boe_v2_4_55.base_liquidity_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.base_liquidity_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.base_liquidity_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Base Liquidity Indicator: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.base_liquidity_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancel Orig On Reject

cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_orig_on_reject = {}

-- Size: Cancel Orig On Reject
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_orig_on_reject.size = 1

-- Display: Cancel Orig On Reject
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_orig_on_reject.display = function(value)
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
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_orig_on_reject.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_orig_on_reject.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_orig_on_reject.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cancel Orig On Reject: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_orig_on_reject, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancel Reason: Reason for the order cancellation. See Reason Codes for a list of possible
-- reasons.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_reason = {}

-- Size: Cancel Reason
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_reason.size = 1

-- Display: Cancel Reason
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cancel Reason: No Value"
  end

  return "Cancel Reason: "..value
end

-- Dissect: Cancel Reason
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cancel Reason: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancel Reject Reason: Reason for the order cancellation. See Reason Codes for a list of possible
-- reasons.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_reject_reason = {}

-- Size: Cancel Reject Reason
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_reject_reason.size = 1

-- Display: Cancel Reject Reason
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cancel Reject Reason: No Value"
  end

  return "Cancel Reject Reason: "..value
end

-- Dissect: Cancel Reject Reason
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cancel Reject Reason: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_reject_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancelled Order Count: Number of orders cancelled. Corresponds to CancelledOrderCount (7696) in
-- Cboe FIX.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancelled_order_count = {}

-- Size: Cancelled Order Count
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancelled_order_count.size = 4

-- Parse: Cancelled Order Count
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancelled_order_count.parse = TvbRange.le_uint

-- Display: Cancelled Order Count
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancelled_order_count.display = function(value)
  return "Cancelled Order Count: "..value
end

-- Dissect: Cancelled Order Count
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancelled_order_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancelled_order_count.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancelled_order_count.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancelled_order_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancelled_order_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Capacity

cboe_edgxequities_binaryorderentry_boe_v2_4_55.capacity = {}

-- Size: Capacity
cboe_edgxequities_binaryorderentry_boe_v2_4_55.capacity.size = 1

-- Display: Capacity
cboe_edgxequities_binaryorderentry_boe_v2_4_55.capacity.display = function(value)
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
cboe_edgxequities_binaryorderentry_boe_v2_4_55.capacity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.capacity.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.capacity.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Capacity: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cl Ord Id: ID chosen by the client. Characters in the ASCII range 33-126 are allowed, except for
-- comma, semicolon, pipe, the at symbol and double quotes.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.cl_ord_id = {}

-- Size: Cl Ord Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cl_ord_id.size = 20

-- Display: Cl Ord Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cl_ord_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cl Ord Id: No Value"
  end

  return "Cl Ord Id: "..value
end

-- Dissect: Cl Ord Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cl_ord_id.size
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

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cl_ord_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cl Ord Id: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cl_ord_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Clearing Account

cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_account = {}

-- Size: Clearing Account
cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_account.size = 4

-- Display: Clearing Account
cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Clearing Account: No Value"
  end

  return "Clearing Account: "..value
end

-- Dissect: Clearing Account
cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_account.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_account.size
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

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_account.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Clearing Account: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.clearing_account, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Clearing Firm

cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_firm = {}

-- Size: Clearing Firm
cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_firm.size = 4

-- Display: Clearing Firm
cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_firm.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Clearing Firm: No Value"
  end

  return "Clearing Firm: "..value
end

-- Dissect: Clearing Firm
cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_firm.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_firm.size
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

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_firm.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Clearing Firm: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.clearing_firm, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cmc Match Qty

cboe_edgxequities_binaryorderentry_boe_v2_4_55.cmc_match_qty = {}

-- Size: Cmc Match Qty
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cmc_match_qty.size = 4

-- Parse: Cmc Match Qty
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cmc_match_qty.parse = TvbRange.le_uint

-- Display: Cmc Match Qty
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cmc_match_qty.display = function(value)
  return "Cmc Match Qty: "..value
end

-- Dissect: Cmc Match Qty
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cmc_match_qty.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cmc_match_qty.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cmc_match_qty.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cmc_match_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cmc_match_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cmc Sessions

cboe_edgxequities_binaryorderentry_boe_v2_4_55.cmc_sessions = {}

-- Size: Cmc Sessions
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cmc_sessions.size = 2

-- Display: Cmc Sessions
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cmc_sessions.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Cmc Sessions: No Value"
  end

  return "Cmc Sessions: "..value
end

-- Dissect: Cmc Sessions
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cmc_sessions.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cmc_sessions.size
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

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cmc_sessions.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cmc Sessions: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cmc_sessions, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contra Broker: Corresponds to ContraBroker (375) in Cboe FIX. All externally matched (routed)
-- executions will identify the away exchange.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.contra_broker = {}

-- Size: Contra Broker
cboe_edgxequities_binaryorderentry_boe_v2_4_55.contra_broker.size = 4

-- Display: Contra Broker
cboe_edgxequities_binaryorderentry_boe_v2_4_55.contra_broker.labels = {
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
  ["TFXE"] = "Contra Broker: Routed To 24 X National Exchange (TFXE)",
  ["TXSE"] = "Contra Broker: Routed To Texas Stock Exchange (TXSE)",
  ["BATS"] = "Contra Broker: Routed To Cboe Bzx Exchange (BATS)",
  ["BYXX"] = "Contra Broker: Routed To Cboe Byx Exchange (BYXX)",
  ["EDGA"] = "Contra Broker: Routed To Cboe Edga Exchange (EDGA)",
  ["EDGX"] = "Contra Broker: Routed To Cboe Edgx Exchange (EDGX)",
}

cboe_edgxequities_binaryorderentry_boe_v2_4_55.contra_broker.display = function(value)
  return cboe_edgxequities_binaryorderentry_boe_v2_4_55.contra_broker.labels[value] or "Contra Broker: Unknown("..value..")"
end

-- Dissect: Contra Broker
cboe_edgxequities_binaryorderentry_boe_v2_4_55.contra_broker.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.contra_broker.size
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

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.contra_broker.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Contra Broker: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.contra_broker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Corrected Price: For trade corrections, this is the new trade price. For trade breaks, this is
-- set to 0.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.corrected_price = {}

-- Size: Corrected Price
cboe_edgxequities_binaryorderentry_boe_v2_4_55.corrected_price.size = 8

-- Parse: Corrected Price
cboe_edgxequities_binaryorderentry_boe_v2_4_55.corrected_price.parse = TvbRange.le_int64

-- Display: Corrected Price
cboe_edgxequities_binaryorderentry_boe_v2_4_55.corrected_price.display = function(value)
  return "Corrected Price: "..value
end

-- Translate: Corrected Price
cboe_edgxequities_binaryorderentry_boe_v2_4_55.corrected_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Corrected Price
cboe_edgxequities_binaryorderentry_boe_v2_4_55.corrected_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.corrected_price.size
  local range = buffer(offset, length)
  local raw = cboe_edgxequities_binaryorderentry_boe_v2_4_55.corrected_price.parse(range)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.corrected_price.translate(raw)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.corrected_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.corrected_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Trade Flag

cboe_edgxequities_binaryorderentry_boe_v2_4_55.cross_trade_flag = {}

-- Size: Cross Trade Flag
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cross_trade_flag.size = 1

-- Display: Cross Trade Flag
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cross_trade_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cross Trade Flag: No Value"
  end

  return "Cross Trade Flag: "..value
end

-- Dissect: Cross Trade Flag
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cross_trade_flag.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cross_trade_flag.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cross_trade_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Cross Trade Flag: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cross_trade_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Discretion Amount

cboe_edgxequities_binaryorderentry_boe_v2_4_55.discretion_amount = {}

-- Size: Discretion Amount
cboe_edgxequities_binaryorderentry_boe_v2_4_55.discretion_amount.size = 2

-- Parse: Discretion Amount
cboe_edgxequities_binaryorderentry_boe_v2_4_55.discretion_amount.parse = TvbRange.le_int

-- Display: Discretion Amount
cboe_edgxequities_binaryorderentry_boe_v2_4_55.discretion_amount.display = function(value)
  return "Discretion Amount: "..value
end

-- Translate: Discretion Amount
cboe_edgxequities_binaryorderentry_boe_v2_4_55.discretion_amount.translate = function(raw)
  return raw/100
end

-- Dissect: Discretion Amount
cboe_edgxequities_binaryorderentry_boe_v2_4_55.discretion_amount.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.discretion_amount.size
  local range = buffer(offset, length)
  local raw = cboe_edgxequities_binaryorderentry_boe_v2_4_55.discretion_amount.parse(range)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.discretion_amount.translate(raw)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.discretion_amount.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.discretion_amount, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Display Indicator

cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_indicator = {}

-- Size: Display Indicator
cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_indicator.size = 1

-- Display: Display Indicator
cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Display Indicator: No Value"
  end

  return "Display Indicator: "..value
end

-- Dissect: Display Indicator
cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Display Indicator: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.display_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Display Price

cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_price = {}

-- Size: Display Price
cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_price.size = 8

-- Parse: Display Price
cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_price.parse = TvbRange.le_int64

-- Display: Display Price
cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_price.display = function(value)
  return "Display Price: "..value
end

-- Translate: Display Price
cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Display Price
cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_price.size
  local range = buffer(offset, length)
  local raw = cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_price.parse(range)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_price.translate(raw)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.display_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Display Range

cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_range = {}

-- Size: Display Range
cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_range.size = 4

-- Parse: Display Range
cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_range.parse = TvbRange.le_uint

-- Display: Display Range
cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_range.display = function(value)
  return "Display Range: "..value
end

-- Dissect: Display Range
cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_range.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_range.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_range.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_range.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.display_range, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Echo Text

cboe_edgxequities_binaryorderentry_boe_v2_4_55.echo_text = {}

-- Size: Echo Text
cboe_edgxequities_binaryorderentry_boe_v2_4_55.echo_text.size = 64

-- Display: Echo Text
cboe_edgxequities_binaryorderentry_boe_v2_4_55.echo_text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Echo Text: No Value"
  end

  return "Echo Text: "..value
end

-- Dissect: Echo Text
cboe_edgxequities_binaryorderentry_boe_v2_4_55.echo_text.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.echo_text.size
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

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.echo_text.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Echo Text: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.echo_text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ex Destination

cboe_edgxequities_binaryorderentry_boe_v2_4_55.ex_destination = {}

-- Size: Ex Destination
cboe_edgxequities_binaryorderentry_boe_v2_4_55.ex_destination.size = 1

-- Display: Ex Destination
cboe_edgxequities_binaryorderentry_boe_v2_4_55.ex_destination.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Ex Destination: No Value"
  end

  return "Ex Destination: "..value
end

-- Dissect: Ex Destination
cboe_edgxequities_binaryorderentry_boe_v2_4_55.ex_destination.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ex_destination.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ex_destination.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Ex Destination: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.ex_destination, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Id: Corresponds to ExecID (17) in Cboe FIX. Execution ID. Unique across all matching units
-- on a given day.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_id = {}

-- Size: Exec Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_id.size = 8

-- Parse: Exec Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_id.parse = TvbRange.le_uint64

-- Display: Exec Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_id.display = function(value)
  return "Exec Id: "..value
end

-- Dissect: Exec Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_id.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_id.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.exec_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Inst

cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_inst = {}

-- Size: Exec Inst
cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_inst.size = 1

-- Display: Exec Inst
cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_inst.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Exec Inst: No Value"
  end

  return "Exec Inst: "..value
end

-- Dissect: Exec Inst
cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_inst.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_inst.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_inst.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Exec Inst: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.exec_inst, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Ref Id: Corresponds to ExecRefID (19) in Cboe FIX. Refers to the ExecID of the fill being
-- cancelled or corrected.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_ref_id = {}

-- Size: Exec Ref Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_ref_id.size = 8

-- Parse: Exec Ref Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_ref_id.parse = TvbRange.le_uint64

-- Display: Exec Ref Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_ref_id.display = function(value)
  return "Exec Ref Id: "..value
end

-- Dissect: Exec Ref Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_ref_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_ref_id.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_ref_id.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_ref_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.exec_ref_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expire Time

cboe_edgxequities_binaryorderentry_boe_v2_4_55.expire_time = {}

-- Size: Expire Time
cboe_edgxequities_binaryorderentry_boe_v2_4_55.expire_time.size = 8

-- Parse: Expire Time
cboe_edgxequities_binaryorderentry_boe_v2_4_55.expire_time.parse = TvbRange.le_uint64

-- Dissect: Expire Time
cboe_edgxequities_binaryorderentry_boe_v2_4_55.expire_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.expire_time.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.expire_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.expire_time
  if cboe_edgxequities_binaryorderentry_boe_v2_4_55.timestamp_format == 3 then field = omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.expire_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Ext Exec Inst

cboe_edgxequities_binaryorderentry_boe_v2_4_55.ext_exec_inst = {}

-- Size: Ext Exec Inst
cboe_edgxequities_binaryorderentry_boe_v2_4_55.ext_exec_inst.size = 1

-- Display: Ext Exec Inst
cboe_edgxequities_binaryorderentry_boe_v2_4_55.ext_exec_inst.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Ext Exec Inst: No Value"
  end

  return "Ext Exec Inst: "..value
end

-- Dissect: Ext Exec Inst
cboe_edgxequities_binaryorderentry_boe_v2_4_55.ext_exec_inst.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ext_exec_inst.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ext_exec_inst.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Ext Exec Inst: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.ext_exec_inst, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fee Code

cboe_edgxequities_binaryorderentry_boe_v2_4_55.fee_code = {}

-- Size: Fee Code
cboe_edgxequities_binaryorderentry_boe_v2_4_55.fee_code.size = 2

-- Display: Fee Code
cboe_edgxequities_binaryorderentry_boe_v2_4_55.fee_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Fee Code: No Value"
  end

  return "Fee Code: "..value
end

-- Dissect: Fee Code
cboe_edgxequities_binaryorderentry_boe_v2_4_55.fee_code.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.fee_code.size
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

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.fee_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Fee Code: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.fee_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Px: Corresponds to LastPx (31) in Cboe FIX. Price of this fill.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_px = {}

-- Size: Last Px
cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_px.size = 8

-- Parse: Last Px
cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_px.parse = TvbRange.le_int64

-- Display: Last Px
cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_px.display = function(value)
  return "Last Px: "..value
end

-- Translate: Last Px
cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_px.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Last Px
cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_px.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_px.size
  local range = buffer(offset, length)
  local raw = cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_px.parse(range)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_px.translate(raw)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.last_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Received Sequence Number: Last inbound (Member to Cboe) message sequence number processed by
-- Cboe.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_received_sequence_number = {}

-- Size: Last Received Sequence Number
cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_received_sequence_number.size = 4

-- Parse: Last Received Sequence Number
cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_received_sequence_number.parse = TvbRange.le_uint

-- Display: Last Received Sequence Number
cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_received_sequence_number.display = function(value)
  return "Last Received Sequence Number: "..value
end

-- Dissect: Last Received Sequence Number
cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_received_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_received_sequence_number.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_received_sequence_number.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_received_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.last_received_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Shares: Corresponds to LastShares (32) in Cboe FIX. Executed share quantity.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_shares = {}

-- Size: Last Shares
cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_shares.size = 4

-- Parse: Last Shares
cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_shares.parse = TvbRange.le_uint

-- Display: Last Shares
cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_shares.display = function(value)
  return "Last Shares: "..value
end

-- Dissect: Last Shares
cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_shares.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_shares.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_shares.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.last_shares, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leaves Qty: Corresponds to LeavesQty (151) in Cboe FIX. Quantity still open for further
-- execution.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.leaves_qty = {}

-- Size: Leaves Qty
cboe_edgxequities_binaryorderentry_boe_v2_4_55.leaves_qty.size = 4

-- Parse: Leaves Qty
cboe_edgxequities_binaryorderentry_boe_v2_4_55.leaves_qty.parse = TvbRange.le_uint

-- Display: Leaves Qty
cboe_edgxequities_binaryorderentry_boe_v2_4_55.leaves_qty.display = function(value)
  return "Leaves Qty: "..value
end

-- Dissect: Leaves Qty
cboe_edgxequities_binaryorderentry_boe_v2_4_55.leaves_qty.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.leaves_qty.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.leaves_qty.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.leaves_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.leaves_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Locate Broker

cboe_edgxequities_binaryorderentry_boe_v2_4_55.locate_broker = {}

-- Size: Locate Broker
cboe_edgxequities_binaryorderentry_boe_v2_4_55.locate_broker.size = 4

-- Display: Locate Broker
cboe_edgxequities_binaryorderentry_boe_v2_4_55.locate_broker.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Locate Broker: No Value"
  end

  return "Locate Broker: "..value
end

-- Dissect: Locate Broker
cboe_edgxequities_binaryorderentry_boe_v2_4_55.locate_broker.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.locate_broker.size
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

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.locate_broker.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Locate Broker: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.locate_broker, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Locate Reqd

cboe_edgxequities_binaryorderentry_boe_v2_4_55.locate_reqd = {}

-- Size: Locate Reqd
cboe_edgxequities_binaryorderentry_boe_v2_4_55.locate_reqd.size = 1

-- Display: Locate Reqd
cboe_edgxequities_binaryorderentry_boe_v2_4_55.locate_reqd.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Locate Reqd: No Value"
  end

  return "Locate Reqd: "..value
end

-- Dissect: Locate Reqd
cboe_edgxequities_binaryorderentry_boe_v2_4_55.locate_reqd.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.locate_reqd.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.locate_reqd.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Locate Reqd: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.locate_reqd, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Login Response Status: Accepted, or the reason for the rejection.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_response_status = {}

-- Size: Login Response Status
cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_response_status.size = 1

-- Display: Login Response Status
cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_response_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Login Response Status: No Value"
  end

  if value == "A" then
    return "Login Response Status: Login Accepted (A)"
  end
  if value == "N" then
    return "Login Response Status: Not Authorized Invalid Usernamepassword (N)"
  end
  if value == "D" then
    return "Login Response Status: Session Is Disabled (D)"
  end
  if value == "B" then
    return "Login Response Status: Session In Use (B)"
  end
  if value == "S" then
    return "Login Response Status: Invalid Session (S)"
  end
  if value == "Q" then
    return "Login Response Status: Sequence Ahead In Login Message (Q)"
  end
  if value == "I" then
    return "Login Response Status: Invalid Unit Given In Login Message (I)"
  end
  if value == "F" then
    return "Login Response Status: Invalid Return Bit Field In Login Message (F)"
  end
  if value == "M" then
    return "Login Response Status: Invalid Login Request Message Structure (M)"
  end

  return "Login Response Status: Unknown("..value..")"
end

-- Dissect: Login Response Status
cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_response_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_response_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_response_status.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Login Response Status: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.login_response_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Login Response Text: Human-readable text with additional information about the reason for
-- rejection.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_response_text = {}

-- Size: Login Response Text
cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_response_text.size = 60

-- Display: Login Response Text
cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_response_text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Login Response Text: No Value"
  end

  return "Login Response Text: "..value
end

-- Dissect: Login Response Text
cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_response_text.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_response_text.size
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

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_response_text.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Login Response Text: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.login_response_text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Logout Reason: The reason why the Logout message was sent.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_reason = {}

-- Size: Logout Reason
cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_reason.size = 1

-- Display: Logout Reason
cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Logout Reason: No Value"
  end

  if value == "U" then
    return "Logout Reason: User Requested (U)"
  end
  if value == "E" then
    return "Logout Reason: End Of Day (E)"
  end
  if value == "A" then
    return "Logout Reason: Administrative (A)"
  end
  if value == "!" then
    return "Logout Reason: Protocol Violation (!)"
  end

  return "Logout Reason: Unknown("..value..")"
end

-- Dissect: Logout Reason
cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Logout Reason: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.logout_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Logout Reason Text: Human-readable text with additional information about the reason for logout.
-- Particularly useful if LogoutReason = ! (Protocol Violation).

cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_reason_text = {}

-- Size: Logout Reason Text
cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_reason_text.size = 60

-- Display: Logout Reason Text
cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_reason_text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Logout Reason Text: No Value"
  end

  return "Logout Reason Text: "..value
end

-- Dissect: Logout Reason Text
cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_reason_text.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_reason_text.size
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

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_reason_text.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Logout Reason Text: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.logout_reason_text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mass Cancel Id: Copied from the MassCancelID passed on the original Purge Orders message.
-- Corresponds to MassCancelID (7695) in Cboe FIX.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.mass_cancel_id = {}

-- Size: Mass Cancel Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.mass_cancel_id.size = 20

-- Display: Mass Cancel Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.mass_cancel_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mass Cancel Id: No Value"
  end

  return "Mass Cancel Id: "..value
end

-- Dissect: Mass Cancel Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.mass_cancel_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.mass_cancel_id.size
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

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.mass_cancel_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mass Cancel Id: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.mass_cancel_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mass Cancel Inst

cboe_edgxequities_binaryorderentry_boe_v2_4_55.mass_cancel_inst = {}

-- Size: Mass Cancel Inst
cboe_edgxequities_binaryorderentry_boe_v2_4_55.mass_cancel_inst.size = 16

-- Display: Mass Cancel Inst
cboe_edgxequities_binaryorderentry_boe_v2_4_55.mass_cancel_inst.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mass Cancel Inst: No Value"
  end

  return "Mass Cancel Inst: "..value
end

-- Dissect: Mass Cancel Inst
cboe_edgxequities_binaryorderentry_boe_v2_4_55.mass_cancel_inst.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.mass_cancel_inst.size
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

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.mass_cancel_inst.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Mass Cancel Inst: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.mass_cancel_inst, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Matching Unit

cboe_edgxequities_binaryorderentry_boe_v2_4_55.matching_unit = {}

-- Size: Matching Unit
cboe_edgxequities_binaryorderentry_boe_v2_4_55.matching_unit.size = 1

-- Parse: Matching Unit
cboe_edgxequities_binaryorderentry_boe_v2_4_55.matching_unit.parse = TvbRange.uint

-- Display: Matching Unit
cboe_edgxequities_binaryorderentry_boe_v2_4_55.matching_unit.display = function(value)
  return "Matching Unit: "..value
end

-- Dissect: Matching Unit
cboe_edgxequities_binaryorderentry_boe_v2_4_55.matching_unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.matching_unit.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.matching_unit.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.matching_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.matching_unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Floor

cboe_edgxequities_binaryorderentry_boe_v2_4_55.max_floor = {}

-- Size: Max Floor
cboe_edgxequities_binaryorderentry_boe_v2_4_55.max_floor.size = 4

-- Parse: Max Floor
cboe_edgxequities_binaryorderentry_boe_v2_4_55.max_floor.parse = TvbRange.le_uint

-- Display: Max Floor
cboe_edgxequities_binaryorderentry_boe_v2_4_55.max_floor.display = function(value)
  return "Max Floor: "..value
end

-- Dissect: Max Floor
cboe_edgxequities_binaryorderentry_boe_v2_4_55.max_floor.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.max_floor.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.max_floor.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.max_floor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.max_floor, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Number of bytes for the message, including this field but not including the two
-- bytes of the StartOfMessage field.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_length = {}

-- Size: Message Length
cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_length.size = 2

-- Parse: Message Length
cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_length.parse = TvbRange.le_uint

-- Display: Message Length
cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_length.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_length.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type

cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_type = {}

-- Size: Message Type
cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_type.size = 1

-- Parse: Message Type
cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_type.parse = TvbRange.uint

-- Display: Message Type
cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_type.display = function(value)
  if value == 0x37 then
    return "Message Type: Login Request Message (0x37)"
  end
  if value == 0x02 then
    return "Message Type: Logout Request Message (0x02)"
  end
  if value == 0x03 then
    return "Message Type: Client Heartbeat Message (0x03)"
  end
  if value == 0x24 then
    return "Message Type: Login Response Message (0x24)"
  end
  if value == 0x08 then
    return "Message Type: Logout Message (0x08)"
  end
  if value == 0x09 then
    return "Message Type: Server Heartbeat Message (0x09)"
  end
  if value == 0x13 then
    return "Message Type: Replay Complete Message (0x13)"
  end
  if value == 0x38 then
    return "Message Type: New Order Message (0x38)"
  end
  if value == 0x39 then
    return "Message Type: Cancel Order Message (0x39)"
  end
  if value == 0x3A then
    return "Message Type: Modify Order Message (0x3A)"
  end
  if value == 0x47 then
    return "Message Type: Purge Orders Message (0x47)"
  end
  if value == 0x25 then
    return "Message Type: Order Acknowledgment Message (0x25)"
  end
  if value == 0x26 then
    return "Message Type: Order Rejected Message (0x26)"
  end
  if value == 0x27 then
    return "Message Type: Order Modified Message (0x27)"
  end
  if value == 0x28 then
    return "Message Type: Order Restated Message (0x28)"
  end
  if value == 0x29 then
    return "Message Type: User Modify Rejected Message (0x29)"
  end
  if value == 0x2A then
    return "Message Type: Order Cancelled Message (0x2A)"
  end
  if value == 0x2B then
    return "Message Type: Cancel Rejected Message (0x2B)"
  end
  if value == 0x2C then
    return "Message Type: Order Execution Message (0x2C)"
  end
  if value == 0x2D then
    return "Message Type: Trade Cancel Or Correct Message (0x2D)"
  end
  if value == 0x36 then
    return "Message Type: Mass Cancel Acknowledgment Message (0x36)"
  end
  if value == 0x48 then
    return "Message Type: Purge Rejected Message (0x48)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_type.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_type.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Qty

cboe_edgxequities_binaryorderentry_boe_v2_4_55.min_qty = {}

-- Size: Min Qty
cboe_edgxequities_binaryorderentry_boe_v2_4_55.min_qty.size = 4

-- Parse: Min Qty
cboe_edgxequities_binaryorderentry_boe_v2_4_55.min_qty.parse = TvbRange.le_uint

-- Display: Min Qty
cboe_edgxequities_binaryorderentry_boe_v2_4_55.min_qty.display = function(value)
  return "Min Qty: "..value
end

-- Dissect: Min Qty
cboe_edgxequities_binaryorderentry_boe_v2_4_55.min_qty.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.min_qty.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.min_qty.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.min_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.min_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Modify Reject Reason: Reason for a modify rejection. See Reason Codes for a list of possible
-- reasons.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_reject_reason = {}

-- Size: Modify Reject Reason
cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_reject_reason.size = 1

-- Display: Modify Reject Reason
cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Modify Reject Reason: No Value"
  end

  return "Modify Reject Reason: "..value
end

-- Dissect: Modify Reject Reason
cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Modify Reject Reason: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_reject_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- No Unspecified Unit Replay: Echoed back from the original Login Request message.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.no_unspecified_unit_replay = {}

-- Size: No Unspecified Unit Replay
cboe_edgxequities_binaryorderentry_boe_v2_4_55.no_unspecified_unit_replay.size = 1

-- Parse: No Unspecified Unit Replay
cboe_edgxequities_binaryorderentry_boe_v2_4_55.no_unspecified_unit_replay.parse = TvbRange.uint

-- Display: No Unspecified Unit Replay
cboe_edgxequities_binaryorderentry_boe_v2_4_55.no_unspecified_unit_replay.display = function(value)
  return "No Unspecified Unit Replay: "..value
end

-- Dissect: No Unspecified Unit Replay
cboe_edgxequities_binaryorderentry_boe_v2_4_55.no_unspecified_unit_replay.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.no_unspecified_unit_replay.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.no_unspecified_unit_replay.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.no_unspecified_unit_replay.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.no_unspecified_unit_replay, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Cancel Order Bitfields: Bitfield identifying bitfields which are set. May be 0. Field
-- values must be appended to the end of the message.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_cancel_order_bitfields = {}

-- Size: Number Of Cancel Order Bitfields
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_cancel_order_bitfields.size = 1

-- Parse: Number Of Cancel Order Bitfields
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_cancel_order_bitfields.parse = TvbRange.uint

-- Display: Number Of Cancel Order Bitfields
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_cancel_order_bitfields.display = function(value)
  return "Number Of Cancel Order Bitfields: "..value
end

-- Dissect: Number Of Cancel Order Bitfields
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_cancel_order_bitfields.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_cancel_order_bitfields.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_cancel_order_bitfields.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_cancel_order_bitfields.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.number_of_cancel_order_bitfields, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Modify Order Bitfields: Bitfield identifying bitfields which are set. May be 0. Field
-- values must be appended to the end of the message.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_modify_order_bitfields = {}

-- Size: Number Of Modify Order Bitfields
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_modify_order_bitfields.size = 1

-- Parse: Number Of Modify Order Bitfields
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_modify_order_bitfields.parse = TvbRange.uint

-- Display: Number Of Modify Order Bitfields
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_modify_order_bitfields.display = function(value)
  return "Number Of Modify Order Bitfields: "..value
end

-- Dissect: Number Of Modify Order Bitfields
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_modify_order_bitfields.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_modify_order_bitfields.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_modify_order_bitfields.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_modify_order_bitfields.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.number_of_modify_order_bitfields, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of New Order Bitfields: Bitfield identifying which bitfields are set. Field values must be
-- appended to the end of the message.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_new_order_bitfields = {}

-- Size: Number Of New Order Bitfields
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_new_order_bitfields.size = 1

-- Parse: Number Of New Order Bitfields
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_new_order_bitfields.parse = TvbRange.uint

-- Display: Number Of New Order Bitfields
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_new_order_bitfields.display = function(value)
  return "Number Of New Order Bitfields: "..value
end

-- Dissect: Number Of New Order Bitfields
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_new_order_bitfields.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_new_order_bitfields.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_new_order_bitfields.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_new_order_bitfields.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.number_of_new_order_bitfields, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Param Groups: A number, n (possibly 0), of parameter groups to follow.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_param_groups = {}

-- Size: Number Of Param Groups
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_param_groups.size = 1

-- Parse: Number Of Param Groups
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_param_groups.parse = TvbRange.uint

-- Display: Number Of Param Groups
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_param_groups.display = function(value)
  return "Number Of Param Groups: "..value
end

-- Dissect: Number Of Param Groups
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_param_groups.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_param_groups.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_param_groups.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_param_groups.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.number_of_param_groups, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Purge Orders Bitfields: Bitfield identifying bitfields which are set. May be 0. Field
-- values must be appended to the end of the message.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_purge_orders_bitfields = {}

-- Size: Number Of Purge Orders Bitfields
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_purge_orders_bitfields.size = 1

-- Parse: Number Of Purge Orders Bitfields
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_purge_orders_bitfields.parse = TvbRange.uint

-- Display: Number Of Purge Orders Bitfields
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_purge_orders_bitfields.display = function(value)
  return "Number Of Purge Orders Bitfields: "..value
end

-- Dissect: Number Of Purge Orders Bitfields
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_purge_orders_bitfields.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_purge_orders_bitfields.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_purge_orders_bitfields.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_purge_orders_bitfields.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.number_of_purge_orders_bitfields, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Return Bitfields: Number of bitfields to follow.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_return_bitfields = {}

-- Size: Number Of Return Bitfields
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_return_bitfields.size = 1

-- Parse: Number Of Return Bitfields
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_return_bitfields.parse = TvbRange.uint

-- Display: Number Of Return Bitfields
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_return_bitfields.display = function(value)
  return "Number Of Return Bitfields: "..value
end

-- Dissect: Number Of Return Bitfields
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_return_bitfields.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_return_bitfields.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_return_bitfields.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_return_bitfields.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.number_of_return_bitfields, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Units: A number, n, of unit/sequence pairs to follow, one per unit. A pair for every
-- unit will be sent, even if no messages have been sent to this port today. For unsuccessful
-- logins, this will be 0.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_units = {}

-- Size: Number Of Units
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_units.size = 1

-- Parse: Number Of Units
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_units.parse = TvbRange.uint

-- Display: Number Of Units
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_units.display = function(value)
  return "Number Of Units: "..value
end

-- Dissect: Number Of Units
cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_units.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_units.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_units.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_units.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.number_of_units, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ord Type

cboe_edgxequities_binaryorderentry_boe_v2_4_55.ord_type = {}

-- Size: Ord Type
cboe_edgxequities_binaryorderentry_boe_v2_4_55.ord_type.size = 1

-- Display: Ord Type
cboe_edgxequities_binaryorderentry_boe_v2_4_55.ord_type.display = function(value)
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
cboe_edgxequities_binaryorderentry_boe_v2_4_55.ord_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ord_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ord_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Ord Type: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.ord_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Corresponds to OrderID (37) in Cboe FIX. Order identifier supplied by Cboe.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_id = {}

-- Size: Order Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_id.size = 8

-- Parse: Order Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_id.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_id.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Qty: Order quantity. System limit is 999,999 shares.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_qty = {}

-- Size: Order Qty
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_qty.size = 4

-- Parse: Order Qty
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_qty.parse = TvbRange.le_uint

-- Display: Order Qty
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_qty.display = function(value)
  return "Order Qty: "..value
end

-- Dissect: Order Qty
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_qty.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_qty.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_qty.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.order_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Reject Reason: Reason for an order rejection. See Reason Codes for a list of possible
-- reasons.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_reject_reason = {}

-- Size: Order Reject Reason
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_reject_reason.size = 1

-- Display: Order Reject Reason
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_reject_reason.display = function(value)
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

  return "Order Reject Reason: Unknown("..value..")"
end

-- Dissect: Order Reject Reason
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Order Reject Reason: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.order_reject_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orig Cl Ord Id: Corresponds to OrigClOrdID (41) in Cboe FIX. ClOrdID of the order to cancel.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.orig_cl_ord_id = {}

-- Size: Orig Cl Ord Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.orig_cl_ord_id.size = 20

-- Display: Orig Cl Ord Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.orig_cl_ord_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Orig Cl Ord Id: No Value"
  end

  return "Orig Cl Ord Id: "..value
end

-- Dissect: Orig Cl Ord Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.orig_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.orig_cl_ord_id.size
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

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.orig_cl_ord_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Orig Cl Ord Id: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.orig_cl_ord_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orig Time: Corresponds to OrigTime (42). The date and time of the original trade, in GMT.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.orig_time = {}

-- Size: Orig Time
cboe_edgxequities_binaryorderentry_boe_v2_4_55.orig_time.size = 8

-- Parse: Orig Time
cboe_edgxequities_binaryorderentry_boe_v2_4_55.orig_time.parse = TvbRange.le_uint64

-- Dissect: Orig Time
cboe_edgxequities_binaryorderentry_boe_v2_4_55.orig_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.orig_time.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.orig_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.orig_time
  if cboe_edgxequities_binaryorderentry_boe_v2_4_55.timestamp_format == 3 then field = omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.orig_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Param Group Length

cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group_length = {}

-- Size: Param Group Length
cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group_length.size = 2

-- Parse: Param Group Length
cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group_length.parse = TvbRange.le_uint

-- Display: Param Group Length
cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group_length.display = function(value)
  return "Param Group Length: "..value
end

-- Dissect: Param Group Length
cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group_length.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group_length.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.param_group_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Param Group Type

cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group_type = {}

-- Size: Param Group Type
cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group_type.size = 1

-- Parse: Param Group Type
cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group_type.parse = TvbRange.uint

-- Display: Param Group Type
cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group_type.display = function(value)
  return "Param Group Type: "..value
end

-- Dissect: Param Group Type
cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group_type.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group_type.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.param_group_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Password supplied by Cboe.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.password = {}

-- Size: Password
cboe_edgxequities_binaryorderentry_boe_v2_4_55.password.size = 10

-- Display: Password
cboe_edgxequities_binaryorderentry_boe_v2_4_55.password.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Password: No Value"
  end

  return "Password: "..value
end

-- Dissect: Password
cboe_edgxequities_binaryorderentry_boe_v2_4_55.password.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.password.size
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

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.password.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Password: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Peg Difference

cboe_edgxequities_binaryorderentry_boe_v2_4_55.peg_difference = {}

-- Size: Peg Difference
cboe_edgxequities_binaryorderentry_boe_v2_4_55.peg_difference.size = 8

-- Parse: Peg Difference
cboe_edgxequities_binaryorderentry_boe_v2_4_55.peg_difference.parse = TvbRange.le_int64

-- Display: Peg Difference
cboe_edgxequities_binaryorderentry_boe_v2_4_55.peg_difference.display = function(value)
  return "Peg Difference: "..value
end

-- Translate: Peg Difference
cboe_edgxequities_binaryorderentry_boe_v2_4_55.peg_difference.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Peg Difference
cboe_edgxequities_binaryorderentry_boe_v2_4_55.peg_difference.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.peg_difference.size
  local range = buffer(offset, length)
  local raw = cboe_edgxequities_binaryorderentry_boe_v2_4_55.peg_difference.parse(range)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.peg_difference.translate(raw)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.peg_difference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.peg_difference, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Prevent Match

cboe_edgxequities_binaryorderentry_boe_v2_4_55.prevent_match = {}

-- Size: Prevent Match
cboe_edgxequities_binaryorderentry_boe_v2_4_55.prevent_match.size = 3

-- Display: Prevent Match
cboe_edgxequities_binaryorderentry_boe_v2_4_55.prevent_match.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Prevent Match: No Value"
  end

  return "Prevent Match: "..value
end

-- Dissect: Prevent Match
cboe_edgxequities_binaryorderentry_boe_v2_4_55.prevent_match.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.prevent_match.size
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

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.prevent_match.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Prevent Match: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.prevent_match, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price

cboe_edgxequities_binaryorderentry_boe_v2_4_55.price = {}

-- Size: Price
cboe_edgxequities_binaryorderentry_boe_v2_4_55.price.size = 8

-- Parse: Price
cboe_edgxequities_binaryorderentry_boe_v2_4_55.price.parse = TvbRange.le_int64

-- Display: Price
cboe_edgxequities_binaryorderentry_boe_v2_4_55.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
cboe_edgxequities_binaryorderentry_boe_v2_4_55.price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price
cboe_edgxequities_binaryorderentry_boe_v2_4_55.price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.price.size
  local range = buffer(offset, length)
  local raw = cboe_edgxequities_binaryorderentry_boe_v2_4_55.price.parse(range)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.price.translate(raw)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Purge Reject Reason: Reason for a purge rejection. See Reason Codes for a list of possible
-- reasons.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_reject_reason = {}

-- Size: Purge Reject Reason
cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_reject_reason.size = 1

-- Display: Purge Reject Reason
cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Purge Reject Reason: No Value"
  end

  return "Purge Reject Reason: "..value
end

-- Dissect: Purge Reject Reason
cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_reject_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Purge Reject Reason: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_reject_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved for Cboe internal use.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1 = {}

-- Size: Reserved 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.size = 1

-- Parse: Reserved 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.parse(range):tohex(false, " ")
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Restatement Reason: The reason for this Order Restated message.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.restatement_reason = {}

-- Size: Restatement Reason
cboe_edgxequities_binaryorderentry_boe_v2_4_55.restatement_reason.size = 1

-- Display: Restatement Reason
cboe_edgxequities_binaryorderentry_boe_v2_4_55.restatement_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Restatement Reason: No Value"
  end

  if value == "C" then
    return "Restatement Reason: Cboe Market Close Cmc (C)"
  end
  if value == "L" then
    return "Restatement Reason: Reload (L)"
  end
  if value == "P" then
    return "Restatement Reason: Peg Or Price Sliding Reprice (P)"
  end
  if value == "Q" then
    return "Restatement Reason: Liquidity Updated (Q)"
  end
  if value == "R" then
    return "Restatement Reason: Reroute (R)"
  end
  if value == "S" then
    return "Restatement Reason: Reduction Of Order Qty Due To Swp (S)"
  end
  if value == "W" then
    return "Restatement Reason: Wash Or Mtp Decrement (W)"
  end

  return "Restatement Reason: Unknown("..value..")"
end

-- Dissect: Restatement Reason
cboe_edgxequities_binaryorderentry_boe_v2_4_55.restatement_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.restatement_reason.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.restatement_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Restatement Reason: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.restatement_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Risk Group Id

cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_id = {}

-- Size: Risk Group Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_id.size = 2

-- Parse: Risk Group Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_id.parse = TvbRange.le_uint

-- Display: Risk Group Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_id.display = function(value)
  return "Risk Group Id: "..value
end

-- Dissect: Risk Group Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_id.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_id.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.risk_group_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Risk Group Id Cnt: Number of repeating RiskGroupID values included in this message.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_id_cnt = {}

-- Size: Risk Group Id Cnt
cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_id_cnt.size = 1

-- Parse: Risk Group Id Cnt
cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_id_cnt.parse = TvbRange.uint

-- Display: Risk Group Id Cnt
cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_id_cnt.display = function(value)
  return "Risk Group Id Cnt: "..value
end

-- Dissect: Risk Group Id Cnt
cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_id_cnt.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_id_cnt.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_id_cnt.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_id_cnt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.risk_group_id_cnt, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Risk Reset

cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_reset = {}

-- Size: Risk Reset
cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_reset.size = 8

-- Display: Risk Reset
cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_reset.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Risk Reset: No Value"
  end

  return "Risk Reset: "..value
end

-- Dissect: Risk Reset
cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_reset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_reset.size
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

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_reset.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Risk Reset: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.risk_reset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rout Strategy

cboe_edgxequities_binaryorderentry_boe_v2_4_55.rout_strategy = {}

-- Size: Rout Strategy
cboe_edgxequities_binaryorderentry_boe_v2_4_55.rout_strategy.size = 6

-- Display: Rout Strategy
cboe_edgxequities_binaryorderentry_boe_v2_4_55.rout_strategy.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Rout Strategy: No Value"
  end

  return "Rout Strategy: "..value
end

-- Dissect: Rout Strategy
cboe_edgxequities_binaryorderentry_boe_v2_4_55.rout_strategy.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.rout_strategy.size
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

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.rout_strategy.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Rout Strategy: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.rout_strategy, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Route Delivery Method

cboe_edgxequities_binaryorderentry_boe_v2_4_55.route_delivery_method = {}

-- Size: Route Delivery Method
cboe_edgxequities_binaryorderentry_boe_v2_4_55.route_delivery_method.size = 3

-- Display: Route Delivery Method
cboe_edgxequities_binaryorderentry_boe_v2_4_55.route_delivery_method.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Route Delivery Method: No Value"
  end

  return "Route Delivery Method: "..value
end

-- Dissect: Route Delivery Method
cboe_edgxequities_binaryorderentry_boe_v2_4_55.route_delivery_method.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.route_delivery_method.size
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

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.route_delivery_method.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Route Delivery Method: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.route_delivery_method, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Routing Inst

cboe_edgxequities_binaryorderentry_boe_v2_4_55.routing_inst = {}

-- Size: Routing Inst
cboe_edgxequities_binaryorderentry_boe_v2_4_55.routing_inst.size = 4

-- Display: Routing Inst
cboe_edgxequities_binaryorderentry_boe_v2_4_55.routing_inst.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Routing Inst: No Value"
  end

  return "Routing Inst: "..value
end

-- Dissect: Routing Inst
cboe_edgxequities_binaryorderentry_boe_v2_4_55.routing_inst.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.routing_inst.size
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

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.routing_inst.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Routing Inst: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.routing_inst, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Secondary Order Id

cboe_edgxequities_binaryorderentry_boe_v2_4_55.secondary_order_id = {}

-- Size: Secondary Order Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.secondary_order_id.size = 8

-- Parse: Secondary Order Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.secondary_order_id.parse = TvbRange.le_uint64

-- Display: Secondary Order Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.secondary_order_id.display = function(value)
  return "Secondary Order Id: "..value
end

-- Dissect: Secondary Order Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.secondary_order_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.secondary_order_id.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.secondary_order_id.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.secondary_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.secondary_order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: The sequence number for this message. Cboe-to-Member messages sequenced
-- distinctly per matching unit; Member-to-Cboe sequenced across all matching units with a single
-- stream.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.sequence_number = {}

-- Size: Sequence Number
cboe_edgxequities_binaryorderentry_boe_v2_4_55.sequence_number.size = 4

-- Parse: Sequence Number
cboe_edgxequities_binaryorderentry_boe_v2_4_55.sequence_number.parse = TvbRange.le_uint

-- Display: Sequence Number
cboe_edgxequities_binaryorderentry_boe_v2_4_55.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
cboe_edgxequities_binaryorderentry_boe_v2_4_55.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.sequence_number.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.sequence_number.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Sub Id: Session Sub ID supplied by Cboe.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.session_sub_id = {}

-- Size: Session Sub Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.session_sub_id.size = 4

-- Display: Session Sub Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.session_sub_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session Sub Id: No Value"
  end

  return "Session Sub Id: "..value
end

-- Dissect: Session Sub Id
cboe_edgxequities_binaryorderentry_boe_v2_4_55.session_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.session_sub_id.size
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

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.session_sub_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Session Sub Id: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.session_sub_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: Corresponds to Side (54) in Cboe FIX.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.side = {}

-- Size: Side
cboe_edgxequities_binaryorderentry_boe_v2_4_55.side.size = 1

-- Display: Side
cboe_edgxequities_binaryorderentry_boe_v2_4_55.side.display = function(value)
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
cboe_edgxequities_binaryorderentry_boe_v2_4_55.side.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.side.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Side: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Start Of Message: BA BA (47802). Two initial bytes present to aid in message reassembly for
-- network capture purposes.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.start_of_message = {}

-- Size: Start Of Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.start_of_message.size = 2

-- Parse: Start Of Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.start_of_message.parse = TvbRange.le_uint

-- Display: Start Of Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.start_of_message.display = function(value)
  return "Start Of Message: "..value
end

-- Dissect: Start Of Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.start_of_message.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.start_of_message.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.start_of_message.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.start_of_message.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.start_of_message, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Step Up Amount

cboe_edgxequities_binaryorderentry_boe_v2_4_55.step_up_amount = {}

-- Size: Step Up Amount
cboe_edgxequities_binaryorderentry_boe_v2_4_55.step_up_amount.size = 8

-- Parse: Step Up Amount
cboe_edgxequities_binaryorderentry_boe_v2_4_55.step_up_amount.parse = TvbRange.le_int64

-- Display: Step Up Amount
cboe_edgxequities_binaryorderentry_boe_v2_4_55.step_up_amount.display = function(value)
  return "Step Up Amount: "..value
end

-- Translate: Step Up Amount
cboe_edgxequities_binaryorderentry_boe_v2_4_55.step_up_amount.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Step Up Amount
cboe_edgxequities_binaryorderentry_boe_v2_4_55.step_up_amount.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.step_up_amount.size
  local range = buffer(offset, length)
  local raw = cboe_edgxequities_binaryorderentry_boe_v2_4_55.step_up_amount.parse(range)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.step_up_amount.translate(raw)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.step_up_amount.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.step_up_amount, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Stop Px

cboe_edgxequities_binaryorderentry_boe_v2_4_55.stop_px = {}

-- Size: Stop Px
cboe_edgxequities_binaryorderentry_boe_v2_4_55.stop_px.size = 8

-- Parse: Stop Px
cboe_edgxequities_binaryorderentry_boe_v2_4_55.stop_px.parse = TvbRange.le_int64

-- Display: Stop Px
cboe_edgxequities_binaryorderentry_boe_v2_4_55.stop_px.display = function(value)
  return "Stop Px: "..value
end

-- Translate: Stop Px
cboe_edgxequities_binaryorderentry_boe_v2_4_55.stop_px.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Stop Px
cboe_edgxequities_binaryorderentry_boe_v2_4_55.stop_px.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.stop_px.size
  local range = buffer(offset, length)
  local raw = cboe_edgxequities_binaryorderentry_boe_v2_4_55.stop_px.parse(range)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.stop_px.translate(raw)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.stop_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.stop_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sub Liquidity Indicator: Cboe may add additional values without notice. Members must gracefully
-- ignore unknown values.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.sub_liquidity_indicator = {}

-- Size: Sub Liquidity Indicator
cboe_edgxequities_binaryorderentry_boe_v2_4_55.sub_liquidity_indicator.size = 1

-- Display: Sub Liquidity Indicator
cboe_edgxequities_binaryorderentry_boe_v2_4_55.sub_liquidity_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Sub Liquidity Indicator: No Value"
  end

  if value == " " then
    return "Sub Liquidity Indicator: No Additional Information (<whitespace>)"
  end
  if value == "E" then
    return "Sub Liquidity Indicator: Trade Added Rpi Liquidity Byx And Edgx (E)"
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

  return "Sub Liquidity Indicator: Unknown("..value..")"
end

-- Dissect: Sub Liquidity Indicator
cboe_edgxequities_binaryorderentry_boe_v2_4_55.sub_liquidity_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.sub_liquidity_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.sub_liquidity_indicator.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 and range:raw() ~= "\32" then
    display = "Sub Liquidity Indicator: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.sub_liquidity_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol

cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol = {}

-- Size: Symbol
cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol.size = 8

-- Display: Symbol
cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol.size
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

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Symbol: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Sfx

cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol_sfx = {}

-- Size: Symbol Sfx
cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol_sfx.size = 8

-- Display: Symbol Sfx
cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol_sfx.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol Sfx: No Value"
  end

  return "Symbol Sfx: "..value
end

-- Dissect: Symbol Sfx
cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol_sfx.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol_sfx.size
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

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol_sfx.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Symbol Sfx: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.symbol_sfx, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Text: Human readable text with more information about the reject reason.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.text = {}

-- Size: Text
cboe_edgxequities_binaryorderentry_boe_v2_4_55.text.size = 60

-- Display: Text
cboe_edgxequities_binaryorderentry_boe_v2_4_55.text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Text: No Value"
  end

  return "Text: "..value
end

-- Dissect: Text
cboe_edgxequities_binaryorderentry_boe_v2_4_55.text.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.text.size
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

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.text.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Text: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.text, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time In Force

cboe_edgxequities_binaryorderentry_boe_v2_4_55.time_in_force = {}

-- Size: Time In Force
cboe_edgxequities_binaryorderentry_boe_v2_4_55.time_in_force.size = 1

-- Display: Time In Force
cboe_edgxequities_binaryorderentry_boe_v2_4_55.time_in_force.display = function(value)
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
    return "Time In Force: At The Open Bzx Only (2)"
  end
  if value == "3" then
    return "Time In Force: Ioc (3)"
  end
  if value == "4" then
    return "Time In Force: Fok (4)"
  end
  if value == "5" then
    return "Time In Force: Gtx Early Trading Session Until End Of Post Market Session (5)"
  end
  if value == "6" then
    return "Time In Force: Gtd (6)"
  end
  if value == "7" then
    return "Time In Force: At The Close Bzx Only (7)"
  end
  if value == "E" then
    return "Time In Force: Pre Pre Market Trading Session Until End Of Regular Session (E)"
  end
  if value == "R" then
    return "Time In Force: Rho Regular Hours Session Only (R)"
  end
  if value == "T" then
    return "Time In Force: Ptd Pre Market Trading Session Expires At Earlier Of Expire Time Or End Of Post Market Session (T)"
  end
  if value == "X" then
    return "Time In Force: Ptx Pre Market Trading Session Until End Of Post Market Session (X)"
  end

  return "Time In Force: Unknown("..value..")"
end

-- Dissect: Time In Force
cboe_edgxequities_binaryorderentry_boe_v2_4_55.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.time_in_force.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.time_in_force.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Time In Force: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.time_in_force, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transaction Time: The time the event occurred in the Cboe Matching Engine (not the time the
-- message was sent).

cboe_edgxequities_binaryorderentry_boe_v2_4_55.transaction_time = {}

-- Size: Transaction Time
cboe_edgxequities_binaryorderentry_boe_v2_4_55.transaction_time.size = 8

-- Parse: Transaction Time
cboe_edgxequities_binaryorderentry_boe_v2_4_55.transaction_time.parse = TvbRange.le_uint64

-- Dissect: Transaction Time
cboe_edgxequities_binaryorderentry_boe_v2_4_55.transaction_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.transaction_time.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.transaction_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.transaction_time
  if cboe_edgxequities_binaryorderentry_boe_v2_4_55.timestamp_format == 3 then field = omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.transaction_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Unit Number

cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_number = {}

-- Size: Unit Number
cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_number.size = 1

-- Parse: Unit Number
cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_number.parse = TvbRange.uint

-- Display: Unit Number
cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_number.display = function(value)
  return "Unit Number: "..value
end

-- Dissect: Unit Number
cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_number.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_number.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_number.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.unit_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit Sequence

cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequence = {}

-- Size: Unit Sequence
cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequence.size = 4

-- Parse: Unit Sequence
cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequence.parse = TvbRange.le_uint

-- Display: Unit Sequence
cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequence.display = function(value)
  return "Unit Sequence: "..value
end

-- Dissect: Unit Sequence
cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequence.size
  local range = buffer(offset, length)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequence.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.unit_sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Username supplied by Cboe.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.username = {}

-- Size: Username
cboe_edgxequities_binaryorderentry_boe_v2_4_55.username.size = 4

-- Display: Username
cboe_edgxequities_binaryorderentry_boe_v2_4_55.username.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Username: No Value"
  end

  return "Username: "..value
end

-- Dissect: Username
cboe_edgxequities_binaryorderentry_boe_v2_4_55.username.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.username.size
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

  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.username.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Username: No Value"
  end

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Working Price

cboe_edgxequities_binaryorderentry_boe_v2_4_55.working_price = {}

-- Size: Working Price
cboe_edgxequities_binaryorderentry_boe_v2_4_55.working_price.size = 8

-- Parse: Working Price
cboe_edgxequities_binaryorderentry_boe_v2_4_55.working_price.parse = TvbRange.le_int64

-- Display: Working Price
cboe_edgxequities_binaryorderentry_boe_v2_4_55.working_price.display = function(value)
  return "Working Price: "..value
end

-- Translate: Working Price
cboe_edgxequities_binaryorderentry_boe_v2_4_55.working_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Working Price
cboe_edgxequities_binaryorderentry_boe_v2_4_55.working_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.working_price.size
  local range = buffer(offset, length)
  local raw = cboe_edgxequities_binaryorderentry_boe_v2_4_55.working_price.parse(range)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.working_price.translate(raw)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.working_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.working_price, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Cboe EdgxEquities BinaryOrderEntry Boe 2.4.55
-----------------------------------------------------------------------

-- ***********************************************************************
-- Return Bitfield 19: BitSet OrderAcknowledgment byte 19.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_19 = {}

-- Size: Return Bitfield 19
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_19.size = 1

-- Parse: Return Bitfield 19
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_19.parse = TvbRange.le_uint

-- Display: Return Bitfield 19
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_19.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Return Bitfield 19 Floor Trade Time flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 19 Floor Trade Time"
  end
  -- Is Return Bitfield 19 Equity Ex Destination flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 19 Equity Ex Destination"
  end
  -- Is Return Bitfield 19 Cross On Behalf Of Id flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 19 Cross On Behalf Of Id"
  end
  -- Is Return Bitfield 19 Cmc Sessions flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 19 Cmc Sessions"
  end
  -- Is Return Bitfield 19 Intra Firm Trade Ind flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 19 Intra Firm Trade Ind"
  end
  -- Is Return Bitfield 19 Cmc Match Qty flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 19 Cmc Match Qty"
  end
  -- Is Return Bitfield 19 Step Up Amount flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 19 Step Up Amount"
  end
  -- Is Return Bitfield 19 Reserved 128 flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 19 Reserved 128"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Return Bitfield 19
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_19.bits = function(range, value, packet, parent)

  -- Return Bitfield 19 Floor Trade Time: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_19_floor_trade_time, range, value)

  -- Return Bitfield 19 Equity Ex Destination: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_19_equity_ex_destination, range, value)

  -- Return Bitfield 19 Cross On Behalf Of Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_19_cross_on_behalf_of_id, range, value)

  -- Return Bitfield 19 Cmc Sessions: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_19_cmc_sessions, range, value)

  -- Return Bitfield 19 Intra Firm Trade Ind: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_19_intra_firm_trade_ind, range, value)

  -- Return Bitfield 19 Cmc Match Qty: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_19_cmc_match_qty, range, value)

  -- Return Bitfield 19 Step Up Amount: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_19_step_up_amount, range, value)

  -- Return Bitfield 19 Reserved 128: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_19_reserved_128, range, value)
end

-- Dissect: Return Bitfield 19
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_19.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_19.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_19.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_19.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_19, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_19.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Return Bitfield 18: BitSet OrderAcknowledgment byte 18.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_18 = {}

-- Size: Return Bitfield 18
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_18.size = 1

-- Parse: Return Bitfield 18
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_18.parse = TvbRange.le_uint

-- Display: Return Bitfield 18
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_18.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Return Bitfield 18 Reserved 1 flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 18 Reserved 1"
  end
  -- Is Return Bitfield 18 Cross Initiator flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 18 Cross Initiator"
  end
  -- Is Return Bitfield 18 Subreason flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 18 Subreason"
  end
  -- Is Return Bitfield 18 Cross Trade Flag flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 18 Cross Trade Flag"
  end
  -- Is Return Bitfield 18 Reserved 16 flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 18 Reserved 16"
  end
  -- Is Return Bitfield 18 Held flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 18 Held"
  end
  -- Is Return Bitfield 18 Locate Broker flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 18 Locate Broker"
  end
  -- Is Return Bitfield 18 Reserved 128 flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 18 Reserved 128"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Return Bitfield 18
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_18.bits = function(range, value, packet, parent)

  -- Return Bitfield 18 Reserved 1: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_18_reserved_1, range, value)

  -- Return Bitfield 18 Cross Initiator: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_18_cross_initiator, range, value)

  -- Return Bitfield 18 Subreason: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_18_subreason, range, value)

  -- Return Bitfield 18 Cross Trade Flag: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_18_cross_trade_flag, range, value)

  -- Return Bitfield 18 Reserved 16: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_18_reserved_16, range, value)

  -- Return Bitfield 18 Held: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_18_held, range, value)

  -- Return Bitfield 18 Locate Broker: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_18_locate_broker, range, value)

  -- Return Bitfield 18 Reserved 128: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_18_reserved_128, range, value)
end

-- Dissect: Return Bitfield 18
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_18.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_18.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_18.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_18.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_18, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_18.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Return Bitfield 17: BitSet OrderAcknowledgment byte 17.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_17 = {}

-- Size: Return Bitfield 17
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_17.size = 1

-- Parse: Return Bitfield 17
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_17.parse = TvbRange.le_uint

-- Display: Return Bitfield 17
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_17.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Return Bitfield 17 Price Type flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 17 Price Type"
  end
  -- Is Return Bitfield 17 Strategy Id flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 17 Strategy Id"
  end
  -- Is Return Bitfield 17 Trading Session Id flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 17 Trading Session Id"
  end
  -- Is Return Bitfield 17 Trade Through Alert Type flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 17 Trade Through Alert Type"
  end
  -- Is Return Bitfield 17 Sender Location Id flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 17 Sender Location Id"
  end
  -- Is Return Bitfield 17 Floor Trader Acronym flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 17 Floor Trader Acronym"
  end
  -- Is Return Bitfield 17 Exec Leg Cfi Code flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 17 Exec Leg Cfi Code"
  end
  -- Is Return Bitfield 17 Cust Order Handling Inst flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 17 Cust Order Handling Inst"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Return Bitfield 17
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_17.bits = function(range, value, packet, parent)

  -- Return Bitfield 17 Price Type: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_17_price_type, range, value)

  -- Return Bitfield 17 Strategy Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_17_strategy_id, range, value)

  -- Return Bitfield 17 Trading Session Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_17_trading_session_id, range, value)

  -- Return Bitfield 17 Trade Through Alert Type: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_17_trade_through_alert_type, range, value)

  -- Return Bitfield 17 Sender Location Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_17_sender_location_id, range, value)

  -- Return Bitfield 17 Floor Trader Acronym: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_17_floor_trader_acronym, range, value)

  -- Return Bitfield 17 Exec Leg Cfi Code: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_17_exec_leg_cfi_code, range, value)

  -- Return Bitfield 17 Cust Order Handling Inst: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_17_cust_order_handling_inst, range, value)
end

-- Dissect: Return Bitfield 17
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_17.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_17.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_17.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_17.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_17, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_17.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Return Bitfield 16: BitSet OrderAcknowledgment byte 16.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_16 = {}

-- Size: Return Bitfield 16
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_16.size = 1

-- Parse: Return Bitfield 16
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_16.parse = TvbRange.le_uint

-- Display: Return Bitfield 16
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_16.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Return Bitfield 16 Frequent Trader Id flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 16 Frequent Trader Id"
  end
  -- Is Return Bitfield 16 Session Eligibility flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 16 Session Eligibility"
  end
  -- Is Return Bitfield 16 Combo Order flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 16 Combo Order"
  end
  -- Is Return Bitfield 16 Compression flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 16 Compression"
  end
  -- Is Return Bitfield 16 Floor Destination flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 16 Floor Destination"
  end
  -- Is Return Bitfield 16 Floor Routing Inst flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 16 Floor Routing Inst"
  end
  -- Is Return Bitfield 16 Multi Class Sprd flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 16 Multi Class Sprd"
  end
  -- Is Return Bitfield 16 Order Origin flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 16 Order Origin"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Return Bitfield 16
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_16.bits = function(range, value, packet, parent)

  -- Return Bitfield 16 Frequent Trader Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_16_frequent_trader_id, range, value)

  -- Return Bitfield 16 Session Eligibility: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_16_session_eligibility, range, value)

  -- Return Bitfield 16 Combo Order: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_16_combo_order, range, value)

  -- Return Bitfield 16 Compression: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_16_compression, range, value)

  -- Return Bitfield 16 Floor Destination: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_16_floor_destination, range, value)

  -- Return Bitfield 16 Floor Routing Inst: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_16_floor_routing_inst, range, value)

  -- Return Bitfield 16 Multi Class Sprd: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_16_multi_class_sprd, range, value)

  -- Return Bitfield 16 Order Origin: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_16_order_origin, range, value)
end

-- Dissect: Return Bitfield 16
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_16.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_16.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_16.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_16.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_16, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_16.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Return Bitfield 15: BitSet OrderAcknowledgment byte 15.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_15 = {}

-- Size: Return Bitfield 15
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_15.size = 1

-- Parse: Return Bitfield 15
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_15.parse = TvbRange.le_uint

-- Display: Return Bitfield 15
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_15.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Return Bitfield 15 Trade Reporting Indicator flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 15 Trade Reporting Indicator"
  end
  -- Is Return Bitfield 15 Equity Party Id flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 15 Equity Party Id"
  end
  -- Is Return Bitfield 15 Equity Nbbo Protect flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 15 Equity Nbbo Protect"
  end
  -- Is Return Bitfield 15 Mass Cancel Id flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 15 Mass Cancel Id"
  end
  -- Is Return Bitfield 15 Trade Publish Ind flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 15 Trade Publish Ind"
  end
  -- Is Return Bitfield 15 Report Time flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 15 Report Time"
  end
  -- Is Return Bitfield 15 Leg Symbol Sfx flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 15 Leg Symbol Sfx"
  end
  -- Is Return Bitfield 15 Client Id Attr flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 15 Client Id Attr"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Return Bitfield 15
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_15.bits = function(range, value, packet, parent)

  -- Return Bitfield 15 Trade Reporting Indicator: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_15_trade_reporting_indicator, range, value)

  -- Return Bitfield 15 Equity Party Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_15_equity_party_id, range, value)

  -- Return Bitfield 15 Equity Nbbo Protect: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_15_equity_nbbo_protect, range, value)

  -- Return Bitfield 15 Mass Cancel Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_15_mass_cancel_id, range, value)

  -- Return Bitfield 15 Trade Publish Ind: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_15_trade_publish_ind, range, value)

  -- Return Bitfield 15 Report Time: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_15_report_time, range, value)

  -- Return Bitfield 15 Leg Symbol Sfx: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_15_leg_symbol_sfx, range, value)

  -- Return Bitfield 15 Client Id Attr: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_15_client_id_attr, range, value)
end

-- Dissect: Return Bitfield 15
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_15.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_15.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_15.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_15.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_15, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_15.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Return Bitfield 14: BitSet OrderAcknowledgment byte 14.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_14 = {}

-- Size: Return Bitfield 14
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_14.size = 1

-- Parse: Return Bitfield 14
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_14.parse = TvbRange.le_uint

-- Display: Return Bitfield 14
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_14.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Return Bitfield 14 Leg Cfi Code flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 14 Leg Cfi Code"
  end
  -- Is Return Bitfield 14 Leg Maturity Date flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 14 Leg Maturity Date"
  end
  -- Is Return Bitfield 14 Leg Strike Price flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 14 Leg Strike Price"
  end
  -- Is Return Bitfield 14 Room Id flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 14 Room Id"
  end
  -- Is Return Bitfield 14 Secondary Exec Id flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 14 Secondary Exec Id"
  end
  -- Is Return Bitfield 14 User Request Id flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 14 User Request Id"
  end
  -- Is Return Bitfield 14 Sis Username flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 14 Sis Username"
  end
  -- Is Return Bitfield 14 User Status flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 14 User Status"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Return Bitfield 14
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_14.bits = function(range, value, packet, parent)

  -- Return Bitfield 14 Leg Cfi Code: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_14_leg_cfi_code, range, value)

  -- Return Bitfield 14 Leg Maturity Date: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_14_leg_maturity_date, range, value)

  -- Return Bitfield 14 Leg Strike Price: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_14_leg_strike_price, range, value)

  -- Return Bitfield 14 Room Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_14_room_id, range, value)

  -- Return Bitfield 14 Secondary Exec Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_14_secondary_exec_id, range, value)

  -- Return Bitfield 14 User Request Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_14_user_request_id, range, value)

  -- Return Bitfield 14 Sis Username: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_14_sis_username, range, value)

  -- Return Bitfield 14 User Status: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_14_user_status, range, value)
end

-- Dissect: Return Bitfield 14
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_14.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_14.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_14.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_14.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_14, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_14.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Return Bitfield 13: BitSet OrderAcknowledgment byte 13.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_13 = {}

-- Size: Return Bitfield 13
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_13.size = 1

-- Parse: Return Bitfield 13
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_13.parse = TvbRange.le_uint

-- Display: Return Bitfield 13
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_13.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Return Bitfield 13 Cum Qty flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 13 Cum Qty"
  end
  -- Is Return Bitfield 13 Day Order Qty flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 13 Day Order Qty"
  end
  -- Is Return Bitfield 13 Day Cum Qty flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 13 Day Cum Qty"
  end
  -- Is Return Bitfield 13 Avg Px flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 13 Avg Px"
  end
  -- Is Return Bitfield 13 Day Avg Px flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 13 Day Avg Px"
  end
  -- Is Return Bitfield 13 Pending Status flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 13 Pending Status"
  end
  -- Is Return Bitfield 13 Drill Thru Protection flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 13 Drill Thru Protection"
  end
  -- Is Return Bitfield 13 Multileg Reporting Type flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 13 Multileg Reporting Type"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Return Bitfield 13
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_13.bits = function(range, value, packet, parent)

  -- Return Bitfield 13 Cum Qty: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_13_cum_qty, range, value)

  -- Return Bitfield 13 Day Order Qty: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_13_day_order_qty, range, value)

  -- Return Bitfield 13 Day Cum Qty: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_13_day_cum_qty, range, value)

  -- Return Bitfield 13 Avg Px: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_13_avg_px, range, value)

  -- Return Bitfield 13 Day Avg Px: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_13_day_avg_px, range, value)

  -- Return Bitfield 13 Pending Status: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_13_pending_status, range, value)

  -- Return Bitfield 13 Drill Thru Protection: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_13_drill_thru_protection, range, value)

  -- Return Bitfield 13 Multileg Reporting Type: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_13_multileg_reporting_type, range, value)
end

-- Dissect: Return Bitfield 13
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_13.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_13.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_13.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_13.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_13, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_13.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Return Bitfield 12: BitSet OrderAcknowledgment byte 12.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_12 = {}

-- Size: Return Bitfield 12
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_12.size = 1

-- Parse: Return Bitfield 12
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_12.parse = TvbRange.le_uint

-- Display: Return Bitfield 12
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_12.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Return Bitfield 12 Cti Code flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 12 Cti Code"
  end
  -- Is Return Bitfield 12 Manual Order Indicator flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 12 Manual Order Indicator"
  end
  -- Is Return Bitfield 12 Operator Id flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 12 Operator Id"
  end
  -- Is Return Bitfield 12 Trade Date flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 12 Trade Date"
  end
  -- Is Return Bitfield 12 Clearing Price flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 12 Clearing Price"
  end
  -- Is Return Bitfield 12 Clearing Size flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 12 Clearing Size"
  end
  -- Is Return Bitfield 12 Clearing Symbol flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 12 Clearing Symbol"
  end
  -- Is Return Bitfield 12 Clearing Optional Data flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 12 Clearing Optional Data"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Return Bitfield 12
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_12.bits = function(range, value, packet, parent)

  -- Return Bitfield 12 Cti Code: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_12_cti_code, range, value)

  -- Return Bitfield 12 Manual Order Indicator: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_12_manual_order_indicator, range, value)

  -- Return Bitfield 12 Operator Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_12_operator_id, range, value)

  -- Return Bitfield 12 Trade Date: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_12_trade_date, range, value)

  -- Return Bitfield 12 Clearing Price: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_12_clearing_price, range, value)

  -- Return Bitfield 12 Clearing Size: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_12_clearing_size, range, value)

  -- Return Bitfield 12 Clearing Symbol: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_12_clearing_symbol, range, value)

  -- Return Bitfield 12 Clearing Optional Data: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_12_clearing_optional_data, range, value)
end

-- Dissect: Return Bitfield 12
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_12.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_12.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_12.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_12.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_12, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_12.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Return Bitfield 11: BitSet OrderAcknowledgment byte 11.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_11 = {}

-- Size: Return Bitfield 11
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_11.size = 1

-- Parse: Return Bitfield 11
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_11.parse = TvbRange.le_uint

-- Display: Return Bitfield 11
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_11.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Return Bitfield 11 Client Id flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 11 Client Id"
  end
  -- Is Return Bitfield 11 Investor Id flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 11 Investor Id"
  end
  -- Is Return Bitfield 11 Executor Id flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 11 Executor Id"
  end
  -- Is Return Bitfield 11 Order Origination flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 11 Order Origination"
  end
  -- Is Return Bitfield 11 Algo flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 11 Algo"
  end
  -- Is Return Bitfield 11 Deferral Reason flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 11 Deferral Reason"
  end
  -- Is Return Bitfield 11 Investor Qualified Role flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 11 Investor Qualified Role"
  end
  -- Is Return Bitfield 11 Executor Qualified Role flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 11 Executor Qualified Role"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Return Bitfield 11
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_11.bits = function(range, value, packet, parent)

  -- Return Bitfield 11 Client Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_11_client_id, range, value)

  -- Return Bitfield 11 Investor Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_11_investor_id, range, value)

  -- Return Bitfield 11 Executor Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_11_executor_id, range, value)

  -- Return Bitfield 11 Order Origination: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_11_order_origination, range, value)

  -- Return Bitfield 11 Algo: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_11_algo, range, value)

  -- Return Bitfield 11 Deferral Reason: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_11_deferral_reason, range, value)

  -- Return Bitfield 11 Investor Qualified Role: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_11_investor_qualified_role, range, value)

  -- Return Bitfield 11 Executor Qualified Role: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_11_executor_qualified_role, range, value)
end

-- Dissect: Return Bitfield 11
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_11.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_11.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_11.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_11.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_11, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_11.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Return Bitfield 10: BitSet OrderAcknowledgment byte 10.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_10 = {}

-- Size: Return Bitfield 10
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_10.size = 1

-- Parse: Return Bitfield 10
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_10.parse = TvbRange.le_uint

-- Display: Return Bitfield 10
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_10.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Return Bitfield 10 Cross Id flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 10 Cross Id"
  end
  -- Is Return Bitfield 10 Alloc Qty flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 10 Alloc Qty"
  end
  -- Is Return Bitfield 10 Give Up Firm Id flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 10 Give Up Firm Id"
  end
  -- Is Return Bitfield 10 Routing Firm Id flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 10 Routing Firm Id"
  end
  -- Is Return Bitfield 10 Waiver Type flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 10 Waiver Type"
  end
  -- Is Return Bitfield 10 Cross Exclusion Indicator flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 10 Cross Exclusion Indicator"
  end
  -- Is Return Bitfield 10 Price Formation flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 10 Price Formation"
  end
  -- Is Return Bitfield 10 Client Qualified Role flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 10 Client Qualified Role"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Return Bitfield 10
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_10.bits = function(range, value, packet, parent)

  -- Return Bitfield 10 Cross Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_10_cross_id, range, value)

  -- Return Bitfield 10 Alloc Qty: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_10_alloc_qty, range, value)

  -- Return Bitfield 10 Give Up Firm Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_10_give_up_firm_id, range, value)

  -- Return Bitfield 10 Routing Firm Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_10_routing_firm_id, range, value)

  -- Return Bitfield 10 Waiver Type: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_10_waiver_type, range, value)

  -- Return Bitfield 10 Cross Exclusion Indicator: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_10_cross_exclusion_indicator, range, value)

  -- Return Bitfield 10 Price Formation: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_10_price_formation, range, value)

  -- Return Bitfield 10 Client Qualified Role: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_10_client_qualified_role, range, value)
end

-- Dissect: Return Bitfield 10
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_10.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_10.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_10.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_10.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_10, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_10.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Return Bitfield 9: BitSet OrderAcknowledgment byte 9.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_9 = {}

-- Size: Return Bitfield 9
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_9.size = 1

-- Parse: Return Bitfield 9
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_9.parse = TvbRange.le_uint

-- Display: Return Bitfield 9
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_9.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Return Bitfield 9 Marketing Fee Code flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 9 Marketing Fee Code"
  end
  -- Is Return Bitfield 9 Target Party Id flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 9 Target Party Id"
  end
  -- Is Return Bitfield 9 Auction Id flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 9 Auction Id"
  end
  -- Is Return Bitfield 9 Order Category flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 9 Order Category"
  end
  -- Is Return Bitfield 9 Liquidity Provision flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 9 Liquidity Provision"
  end
  -- Is Return Bitfield 9 Cmta Number flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 9 Cmta Number"
  end
  -- Is Return Bitfield 9 Cross Type flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 9 Cross Type"
  end
  -- Is Return Bitfield 9 Cross Prioritization flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 9 Cross Prioritization"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Return Bitfield 9
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_9.bits = function(range, value, packet, parent)

  -- Return Bitfield 9 Marketing Fee Code: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_9_marketing_fee_code, range, value)

  -- Return Bitfield 9 Target Party Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_9_target_party_id, range, value)

  -- Return Bitfield 9 Auction Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_9_auction_id, range, value)

  -- Return Bitfield 9 Order Category: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_9_order_category, range, value)

  -- Return Bitfield 9 Liquidity Provision: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_9_liquidity_provision, range, value)

  -- Return Bitfield 9 Cmta Number: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_9_cmta_number, range, value)

  -- Return Bitfield 9 Cross Type: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_9_cross_type, range, value)

  -- Return Bitfield 9 Cross Prioritization: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_9_cross_prioritization, range, value)
end

-- Dissect: Return Bitfield 9
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_9.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_9.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_9.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_9.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_9, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_9.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Return Bitfield 8: BitSet OrderAcknowledgment byte 8.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_8 = {}

-- Size: Return Bitfield 8
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_8.size = 1

-- Parse: Return Bitfield 8
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_8.parse = TvbRange.le_uint

-- Display: Return Bitfield 8
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_8.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Return Bitfield 8 Fee Code flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 8 Fee Code"
  end
  -- Is Return Bitfield 8 Echo Text flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 8 Echo Text"
  end
  -- Is Return Bitfield 8 Stop Px flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 8 Stop Px"
  end
  -- Is Return Bitfield 8 Routing Inst flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 8 Routing Inst"
  end
  -- Is Return Bitfield 8 Rout Strategy flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 8 Rout Strategy"
  end
  -- Is Return Bitfield 8 Route Delivery Method flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 8 Route Delivery Method"
  end
  -- Is Return Bitfield 8 Ex Destination flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 8 Ex Destination"
  end
  -- Is Return Bitfield 8 Trade Report Ref Id flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 8 Trade Report Ref Id"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Return Bitfield 8
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_8.bits = function(range, value, packet, parent)

  -- Return Bitfield 8 Fee Code: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_8_fee_code, range, value)

  -- Return Bitfield 8 Echo Text: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_8_echo_text, range, value)

  -- Return Bitfield 8 Stop Px: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_8_stop_px, range, value)

  -- Return Bitfield 8 Routing Inst: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_8_routing_inst, range, value)

  -- Return Bitfield 8 Rout Strategy: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_8_rout_strategy, range, value)

  -- Return Bitfield 8 Route Delivery Method: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_8_route_delivery_method, range, value)

  -- Return Bitfield 8 Ex Destination: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_8_ex_destination, range, value)

  -- Return Bitfield 8 Trade Report Ref Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_8_trade_report_ref_id, range, value)
end

-- Dissect: Return Bitfield 8
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_8.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_8.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_8.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_8.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_8, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_8.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Return Bitfield 7: BitSet OrderAcknowledgment byte 7.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_7 = {}

-- Size: Return Bitfield 7
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_7.size = 1

-- Parse: Return Bitfield 7
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_7.parse = TvbRange.le_uint

-- Display: Return Bitfield 7
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_7.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Return Bitfield 7 Sub Liquidity Indicator flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 7 Sub Liquidity Indicator"
  end
  -- Is Return Bitfield 7 Trade Report Type Return flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 7 Trade Report Type Return"
  end
  -- Is Return Bitfield 7 Trade Publish Ind Return flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 7 Trade Publish Ind Return"
  end
  -- Is Return Bitfield 7 Text flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 7 Text"
  end
  -- Is Return Bitfield 7 Bid flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 7 Bid"
  end
  -- Is Return Bitfield 7 Offer flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 7 Offer"
  end
  -- Is Return Bitfield 7 Large Size flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 7 Large Size"
  end
  -- Is Return Bitfield 7 Last Mkt flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 7 Last Mkt"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Return Bitfield 7
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_7.bits = function(range, value, packet, parent)

  -- Return Bitfield 7 Sub Liquidity Indicator: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_7_sub_liquidity_indicator, range, value)

  -- Return Bitfield 7 Trade Report Type Return: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_7_trade_report_type_return, range, value)

  -- Return Bitfield 7 Trade Publish Ind Return: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_7_trade_publish_ind_return, range, value)

  -- Return Bitfield 7 Text: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_7_text, range, value)

  -- Return Bitfield 7 Bid: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_7_bid, range, value)

  -- Return Bitfield 7 Offer: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_7_offer, range, value)

  -- Return Bitfield 7 Large Size: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_7_large_size, range, value)

  -- Return Bitfield 7 Last Mkt: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_7_last_mkt, range, value)
end

-- Dissect: Return Bitfield 7
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_7.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_7.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_7.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_7.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_7, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_7.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Return Bitfield 6: BitSet OrderAcknowledgment byte 6.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_6 = {}

-- Size: Return Bitfield 6
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_6.size = 1

-- Parse: Return Bitfield 6
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_6.parse = TvbRange.le_uint

-- Display: Return Bitfield 6
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_6.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Return Bitfield 6 Secondary Order Id flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 6 Secondary Order Id"
  end
  -- Is Return Bitfield 6 Ccp flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 6 Ccp"
  end
  -- Is Return Bitfield 6 Contra Capacity flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 6 Contra Capacity"
  end
  -- Is Return Bitfield 6 Attributed Quote flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 6 Attributed Quote"
  end
  -- Is Return Bitfield 6 Ext Exec Inst flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 6 Ext Exec Inst"
  end
  -- Is Return Bitfield 6 Bulk Order Ids flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 6 Bulk Order Ids"
  end
  -- Is Return Bitfield 6 Bulk Reject Reasons flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 6 Bulk Reject Reasons"
  end
  -- Is Return Bitfield 6 Party Role flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 6 Party Role"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Return Bitfield 6
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_6.bits = function(range, value, packet, parent)

  -- Return Bitfield 6 Secondary Order Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_6_secondary_order_id, range, value)

  -- Return Bitfield 6 Ccp: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_6_ccp, range, value)

  -- Return Bitfield 6 Contra Capacity: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_6_contra_capacity, range, value)

  -- Return Bitfield 6 Attributed Quote: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_6_attributed_quote, range, value)

  -- Return Bitfield 6 Ext Exec Inst: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_6_ext_exec_inst, range, value)

  -- Return Bitfield 6 Bulk Order Ids: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_6_bulk_order_ids, range, value)

  -- Return Bitfield 6 Bulk Reject Reasons: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_6_bulk_reject_reasons, range, value)

  -- Return Bitfield 6 Party Role: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_6_party_role, range, value)
end

-- Dissect: Return Bitfield 6
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_6.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_6.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_6.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_6.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_6, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_6.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Return Bitfield 5: BitSet OrderAcknowledgment byte 5.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_5 = {}

-- Size: Return Bitfield 5
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_5.size = 1

-- Parse: Return Bitfield 5
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_5.parse = TvbRange.le_uint

-- Display: Return Bitfield 5
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_5.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Return Bitfield 5 Orig Cl Ord Id flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 5 Orig Cl Ord Id"
  end
  -- Is Return Bitfield 5 Leaves Qty flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 5 Leaves Qty"
  end
  -- Is Return Bitfield 5 Last Shares flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 5 Last Shares"
  end
  -- Is Return Bitfield 5 Last Px flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 5 Last Px"
  end
  -- Is Return Bitfield 5 Display Price flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 5 Display Price"
  end
  -- Is Return Bitfield 5 Working Price flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 5 Working Price"
  end
  -- Is Return Bitfield 5 Base Liquidity Indicator flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 5 Base Liquidity Indicator"
  end
  -- Is Return Bitfield 5 Expire Time flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 5 Expire Time"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Return Bitfield 5
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_5.bits = function(range, value, packet, parent)

  -- Return Bitfield 5 Orig Cl Ord Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_5_orig_cl_ord_id, range, value)

  -- Return Bitfield 5 Leaves Qty: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_5_leaves_qty, range, value)

  -- Return Bitfield 5 Last Shares: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_5_last_shares, range, value)

  -- Return Bitfield 5 Last Px: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_5_last_px, range, value)

  -- Return Bitfield 5 Display Price: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_5_display_price, range, value)

  -- Return Bitfield 5 Working Price: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_5_working_price, range, value)

  -- Return Bitfield 5 Base Liquidity Indicator: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_5_base_liquidity_indicator, range, value)

  -- Return Bitfield 5 Expire Time: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_5_expire_time, range, value)
end

-- Dissect: Return Bitfield 5
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_5.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_5.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_5.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_5.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_5, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_5.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Return Bitfield 4: BitSet OrderAcknowledgment byte 4.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_4 = {}

-- Size: Return Bitfield 4
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_4.size = 1

-- Parse: Return Bitfield 4
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_4.parse = TvbRange.le_uint

-- Display: Return Bitfield 4
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_4.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Return Bitfield 4 Maturity Date flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 4 Maturity Date"
  end
  -- Is Return Bitfield 4 Strike Price flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 4 Strike Price"
  end
  -- Is Return Bitfield 4 Put Or Call flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 4 Put Or Call"
  end
  -- Is Return Bitfield 4 Open Close flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 4 Open Close"
  end
  -- Is Return Bitfield 4 Cl Ord Id Batch flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 4 Cl Ord Id Batch"
  end
  -- Is Return Bitfield 4 Corrected Size flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 4 Corrected Size"
  end
  -- Is Return Bitfield 4 Party Id flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 4 Party Id"
  end
  -- Is Return Bitfield 4 Access Fee flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 4 Access Fee"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Return Bitfield 4
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_4.bits = function(range, value, packet, parent)

  -- Return Bitfield 4 Maturity Date: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_4_maturity_date, range, value)

  -- Return Bitfield 4 Strike Price: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_4_strike_price, range, value)

  -- Return Bitfield 4 Put Or Call: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_4_put_or_call, range, value)

  -- Return Bitfield 4 Open Close: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_4_open_close, range, value)

  -- Return Bitfield 4 Cl Ord Id Batch: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_4_cl_ord_id_batch, range, value)

  -- Return Bitfield 4 Corrected Size: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_4_corrected_size, range, value)

  -- Return Bitfield 4 Party Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_4_party_id, range, value)

  -- Return Bitfield 4 Access Fee: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_4_access_fee, range, value)
end

-- Dissect: Return Bitfield 4
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_4.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_4.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_4.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_4.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_4, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_4.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Return Bitfield 3: BitSet OrderAcknowledgment byte 3.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_3 = {}

-- Size: Return Bitfield 3
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_3.size = 1

-- Parse: Return Bitfield 3
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_3.parse = TvbRange.le_uint

-- Display: Return Bitfield 3
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_3.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Return Bitfield 3 Account flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 3 Account"
  end
  -- Is Return Bitfield 3 Clearing Firm flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 3 Clearing Firm"
  end
  -- Is Return Bitfield 3 Clearing Account flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 3 Clearing Account"
  end
  -- Is Return Bitfield 3 Display Indicator flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 3 Display Indicator"
  end
  -- Is Return Bitfield 3 Max Floor flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 3 Max Floor"
  end
  -- Is Return Bitfield 3 Discretion Amount flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 3 Discretion Amount"
  end
  -- Is Return Bitfield 3 Order Qty flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 3 Order Qty"
  end
  -- Is Return Bitfield 3 Prevent Match flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 3 Prevent Match"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Return Bitfield 3
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_3.bits = function(range, value, packet, parent)

  -- Return Bitfield 3 Account: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_3_account, range, value)

  -- Return Bitfield 3 Clearing Firm: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_3_clearing_firm, range, value)

  -- Return Bitfield 3 Clearing Account: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_3_clearing_account, range, value)

  -- Return Bitfield 3 Display Indicator: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_3_display_indicator, range, value)

  -- Return Bitfield 3 Max Floor: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_3_max_floor, range, value)

  -- Return Bitfield 3 Discretion Amount: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_3_discretion_amount, range, value)

  -- Return Bitfield 3 Order Qty: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_3_order_qty, range, value)

  -- Return Bitfield 3 Prevent Match: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_3_prevent_match, range, value)
end

-- Dissect: Return Bitfield 3
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_3.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_3.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_3.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_3.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_3, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_3.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Return Bitfield 2: BitSet OrderAcknowledgment byte 2.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_2 = {}

-- Size: Return Bitfield 2
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_2.size = 1

-- Parse: Return Bitfield 2
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_2.parse = TvbRange.le_uint

-- Display: Return Bitfield 2
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_2.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Return Bitfield 2 Symbol flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 2 Symbol"
  end
  -- Is Return Bitfield 2 Symbol Sfx flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 2 Symbol Sfx"
  end
  -- Is Return Bitfield 2 Currency flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 2 Currency"
  end
  -- Is Return Bitfield 2 Id Source flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 2 Id Source"
  end
  -- Is Return Bitfield 2 Security Id flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 2 Security Id"
  end
  -- Is Return Bitfield 2 Security Exchange flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 2 Security Exchange"
  end
  -- Is Return Bitfield 2 Capacity flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 2 Capacity"
  end
  -- Is Return Bitfield 2 Contra Trader flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 2 Contra Trader"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Return Bitfield 2
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_2.bits = function(range, value, packet, parent)

  -- Return Bitfield 2 Symbol: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_2_symbol, range, value)

  -- Return Bitfield 2 Symbol Sfx: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_2_symbol_sfx, range, value)

  -- Return Bitfield 2 Currency: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_2_currency, range, value)

  -- Return Bitfield 2 Id Source: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_2_id_source, range, value)

  -- Return Bitfield 2 Security Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_2_security_id, range, value)

  -- Return Bitfield 2 Security Exchange: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_2_security_exchange, range, value)

  -- Return Bitfield 2 Capacity: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_2_capacity, range, value)

  -- Return Bitfield 2 Contra Trader: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_2_contra_trader, range, value)
end

-- Dissect: Return Bitfield 2
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_2.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_2.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_2.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_2.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_2, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_2.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Return Bitfield 1: BitSet OrderAcknowledgment byte 1.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_1 = {}

-- Size: Return Bitfield 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_1.size = 1

-- Parse: Return Bitfield 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_1.parse = TvbRange.le_uint

-- Display: Return Bitfield 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_1.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Return Bitfield 1 Side flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 1 Side"
  end
  -- Is Return Bitfield 1 Peg Difference flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 1 Peg Difference"
  end
  -- Is Return Bitfield 1 Price flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 1 Price"
  end
  -- Is Return Bitfield 1 Exec Inst flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 1 Exec Inst"
  end
  -- Is Return Bitfield 1 Ord Type flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 1 Ord Type"
  end
  -- Is Return Bitfield 1 Time In Force flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 1 Time In Force"
  end
  -- Is Return Bitfield 1 Min Qty flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 1 Min Qty"
  end
  -- Is Return Bitfield 1 Reserved 128 flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Return Bitfield 1 Reserved 128"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Return Bitfield 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_1.bits = function(range, value, packet, parent)

  -- Return Bitfield 1 Side: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_1_side, range, value)

  -- Return Bitfield 1 Peg Difference: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_1_peg_difference, range, value)

  -- Return Bitfield 1 Price: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_1_price, range, value)

  -- Return Bitfield 1 Exec Inst: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_1_exec_inst, range, value)

  -- Return Bitfield 1 Ord Type: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_1_ord_type, range, value)

  -- Return Bitfield 1 Time In Force: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_1_time_in_force, range, value)

  -- Return Bitfield 1 Min Qty: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_1_min_qty, range, value)

  -- Return Bitfield 1 Reserved 128: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_1_reserved_128, range, value)
end

-- Dissect: Return Bitfield 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_1.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_1.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_1.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_1.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfield_1, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_1.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Purge Rejected Message: A Purge Rejected message is sent in response to a Purge Orders message to
-- indicate that the mass cancellation cannot occur. Purge Rejected messages are unsequenced. This
-- message type only appears on dedicated BOE Purge Ports.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_rejected_message = {}

-- Read runtime size of: Purge Rejected Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_rejected_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 8, 2):le_uint()

  return message_length - 8
end

-- Display: Purge Rejected Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Purge Rejected Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_rejected_message.fields = function(buffer, offset, packet, parent, size_of_purge_rejected_message)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_edgxequities_binaryorderentry_boe_v2_4_55.transaction_time.dissect(buffer, index, packet, parent)

  -- Purge Reject Reason: Text
  index, purge_reject_reason = cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_edgxequities_binaryorderentry_boe_v2_4_55.text.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary
  if show.padding then
    index, reserved_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.size
  end

  -- Number Of Return Bitfields: Binary
  index, number_of_return_bitfields = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_return_bitfields.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Return Bitfield 1
  local return_bitfield_1 = nil

  local return_bitfield_1_exists = number_of_return_bitfields >= 1

  if return_bitfield_1_exists then

    -- Return Bitfield 1: Struct of 8 fields
    index, return_bitfield_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_1.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 2
  local return_bitfield_2 = nil

  local return_bitfield_2_exists = number_of_return_bitfields >= 2

  if return_bitfield_2_exists then

    -- Return Bitfield 2: Struct of 8 fields
    index, return_bitfield_2 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_2.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 3
  local return_bitfield_3 = nil

  local return_bitfield_3_exists = number_of_return_bitfields >= 3

  if return_bitfield_3_exists then

    -- Return Bitfield 3: Struct of 8 fields
    index, return_bitfield_3 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_3.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 4
  local return_bitfield_4 = nil

  local return_bitfield_4_exists = number_of_return_bitfields >= 4

  if return_bitfield_4_exists then

    -- Return Bitfield 4: Struct of 8 fields
    index, return_bitfield_4 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_4.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 5
  local return_bitfield_5 = nil

  local return_bitfield_5_exists = number_of_return_bitfields >= 5

  if return_bitfield_5_exists then

    -- Return Bitfield 5: Struct of 8 fields
    index, return_bitfield_5 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_5.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 6
  local return_bitfield_6 = nil

  local return_bitfield_6_exists = number_of_return_bitfields >= 6

  if return_bitfield_6_exists then

    -- Return Bitfield 6: Struct of 8 fields
    index, return_bitfield_6 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_6.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 7
  local return_bitfield_7 = nil

  local return_bitfield_7_exists = number_of_return_bitfields >= 7

  if return_bitfield_7_exists then

    -- Return Bitfield 7: Struct of 8 fields
    index, return_bitfield_7 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_7.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 8
  local return_bitfield_8 = nil

  local return_bitfield_8_exists = number_of_return_bitfields >= 8

  if return_bitfield_8_exists then

    -- Return Bitfield 8: Struct of 8 fields
    index, return_bitfield_8 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_8.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 9
  local return_bitfield_9 = nil

  local return_bitfield_9_exists = number_of_return_bitfields >= 9

  if return_bitfield_9_exists then

    -- Return Bitfield 9: Struct of 8 fields
    index, return_bitfield_9 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_9.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 10
  local return_bitfield_10 = nil

  local return_bitfield_10_exists = number_of_return_bitfields >= 10

  if return_bitfield_10_exists then

    -- Return Bitfield 10: Struct of 8 fields
    index, return_bitfield_10 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_10.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 11
  local return_bitfield_11 = nil

  local return_bitfield_11_exists = number_of_return_bitfields >= 11

  if return_bitfield_11_exists then

    -- Return Bitfield 11: Struct of 8 fields
    index, return_bitfield_11 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_11.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 12
  local return_bitfield_12 = nil

  local return_bitfield_12_exists = number_of_return_bitfields >= 12

  if return_bitfield_12_exists then

    -- Return Bitfield 12: Struct of 8 fields
    index, return_bitfield_12 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_12.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 13
  local return_bitfield_13 = nil

  local return_bitfield_13_exists = number_of_return_bitfields >= 13

  if return_bitfield_13_exists then

    -- Return Bitfield 13: Struct of 8 fields
    index, return_bitfield_13 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_13.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 14
  local return_bitfield_14 = nil

  local return_bitfield_14_exists = number_of_return_bitfields >= 14

  if return_bitfield_14_exists then

    -- Return Bitfield 14: Struct of 8 fields
    index, return_bitfield_14 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_14.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 15
  local return_bitfield_15 = nil

  local return_bitfield_15_exists = number_of_return_bitfields >= 15

  if return_bitfield_15_exists then

    -- Return Bitfield 15: Struct of 8 fields
    index, return_bitfield_15 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_15.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 16
  local return_bitfield_16 = nil

  local return_bitfield_16_exists = number_of_return_bitfields >= 16

  if return_bitfield_16_exists then

    -- Return Bitfield 16: Struct of 8 fields
    index, return_bitfield_16 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_16.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 17
  local return_bitfield_17 = nil

  local return_bitfield_17_exists = number_of_return_bitfields >= 17

  if return_bitfield_17_exists then

    -- Return Bitfield 17: Struct of 8 fields
    index, return_bitfield_17 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_17.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 18
  local return_bitfield_18 = nil

  local return_bitfield_18_exists = number_of_return_bitfields >= 18

  if return_bitfield_18_exists then

    -- Return Bitfield 18: Struct of 8 fields
    index, return_bitfield_18 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_18.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 19
  local return_bitfield_19 = nil

  local return_bitfield_19_exists = number_of_return_bitfields >= 19

  if return_bitfield_19_exists then

    -- Return Bitfield 19: Struct of 8 fields
    index, return_bitfield_19 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_19.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Mass Cancel Id
  local mass_cancel_id = nil

  local mass_cancel_id_exists = number_of_return_bitfields >= 15 and bit.rshift(bit.band(return_bitfield_15, 0x08), 3) > 0

  if mass_cancel_id_exists then
    index, mass_cancel_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.mass_cancel_id.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Purge Rejected Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_rejected_message.dissect = function(buffer, offset, packet, parent, size_of_purge_rejected_message)
  local size_of_purge_rejected_message = cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_rejected_message.size(buffer, offset)
  local index = offset + size_of_purge_rejected_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_rejected_message, buffer(offset, 0))
    local current = cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_rejected_message.fields(buffer, offset, packet, parent, size_of_purge_rejected_message)
    tree.set_len(parent, size_of_purge_rejected_message)
    local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_rejected_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_rejected_message.fields(buffer, offset, packet, parent, size_of_purge_rejected_message)

    return index
  end
end

-- ***********************************************************************
-- Mass Cancel Acknowledgment Message: A Mass Cancel Acknowledgment message is an unsequenced
-- message sent when a Purge Orders message requesting a mass cancellation has completed canceling
-- all individual orders. This message type only appears on dedicated BOE Purge Ports.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.mass_cancel_acknowledgment_message = {}

-- Read runtime size of: Mass Cancel Acknowledgment Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.mass_cancel_acknowledgment_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 8, 2):le_uint()

  return message_length - 8
end

-- Display: Mass Cancel Acknowledgment Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.mass_cancel_acknowledgment_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Acknowledgment Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.mass_cancel_acknowledgment_message.fields = function(buffer, offset, packet, parent, size_of_mass_cancel_acknowledgment_message)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_edgxequities_binaryorderentry_boe_v2_4_55.transaction_time.dissect(buffer, index, packet, parent)

  -- Mass Cancel Id: Text
  index, mass_cancel_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.mass_cancel_id.dissect(buffer, index, packet, parent)

  -- Cancelled Order Count: Binary
  index, cancelled_order_count = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancelled_order_count.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary
  if show.padding then
    index, reserved_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.size
  end

  return index
end

-- Dissect: Mass Cancel Acknowledgment Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.mass_cancel_acknowledgment_message.dissect = function(buffer, offset, packet, parent, size_of_mass_cancel_acknowledgment_message)
  local size_of_mass_cancel_acknowledgment_message = cboe_edgxequities_binaryorderentry_boe_v2_4_55.mass_cancel_acknowledgment_message.size(buffer, offset)
  local index = offset + size_of_mass_cancel_acknowledgment_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.mass_cancel_acknowledgment_message, buffer(offset, 0))
    local current = cboe_edgxequities_binaryorderentry_boe_v2_4_55.mass_cancel_acknowledgment_message.fields(buffer, offset, packet, parent, size_of_mass_cancel_acknowledgment_message)
    tree.set_len(parent, size_of_mass_cancel_acknowledgment_message)
    local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.mass_cancel_acknowledgment_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.mass_cancel_acknowledgment_message.fields(buffer, offset, packet, parent, size_of_mass_cancel_acknowledgment_message)

    return index
  end
end

-- ***********************************************************************
-- Trade Cancel Or Correct Message: Used to relay a trade which has been cancelled (busted) or
-- corrected (price change only). The CorrectedPrice field will be set to 0 for cancelled trades and
-- to the new trade price for corrected trades. Trade Cancel or Correct messages can be sent for
-- same day as well as previous day trades.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.trade_cancel_or_correct_message = {}

-- Read runtime size of: Trade Cancel Or Correct Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.trade_cancel_or_correct_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 8, 2):le_uint()

  return message_length - 8
end

-- Display: Trade Cancel Or Correct Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.trade_cancel_or_correct_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Cancel Or Correct Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.trade_cancel_or_correct_message.fields = function(buffer, offset, packet, parent, size_of_trade_cancel_or_correct_message)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_edgxequities_binaryorderentry_boe_v2_4_55.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_id.dissect(buffer, index, packet, parent)

  -- Exec Ref Id: Binary
  index, exec_ref_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_ref_id.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_edgxequities_binaryorderentry_boe_v2_4_55.side.dissect(buffer, index, packet, parent)

  -- Base Liquidity Indicator: Alphanumeric
  index, base_liquidity_indicator = cboe_edgxequities_binaryorderentry_boe_v2_4_55.base_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Clearing Firm: Alpha
  index, clearing_firm = cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_firm.dissect(buffer, index, packet, parent)

  -- Clearing Account: Text
  index, clearing_account = cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_account.dissect(buffer, index, packet, parent)

  -- Last Shares: Binary
  index, last_shares = cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_shares.dissect(buffer, index, packet, parent)

  -- Last Px: BinaryPrice
  index, last_px = cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_px.dissect(buffer, index, packet, parent)

  -- Corrected Price: BinaryPrice
  index, corrected_price = cboe_edgxequities_binaryorderentry_boe_v2_4_55.corrected_price.dissect(buffer, index, packet, parent)

  -- Orig Time: DateTime
  index, orig_time = cboe_edgxequities_binaryorderentry_boe_v2_4_55.orig_time.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary
  if show.padding then
    index, reserved_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.size
  end

  -- Number Of Return Bitfields: Binary
  index, number_of_return_bitfields = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_return_bitfields.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Return Bitfield 1
  local return_bitfield_1 = nil

  local return_bitfield_1_exists = number_of_return_bitfields >= 1

  if return_bitfield_1_exists then

    -- Return Bitfield 1: Struct of 8 fields
    index, return_bitfield_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_1.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 2
  local return_bitfield_2 = nil

  local return_bitfield_2_exists = number_of_return_bitfields >= 2

  if return_bitfield_2_exists then

    -- Return Bitfield 2: Struct of 8 fields
    index, return_bitfield_2 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_2.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 3
  local return_bitfield_3 = nil

  local return_bitfield_3_exists = number_of_return_bitfields >= 3

  if return_bitfield_3_exists then

    -- Return Bitfield 3: Struct of 8 fields
    index, return_bitfield_3 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_3.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 4
  local return_bitfield_4 = nil

  local return_bitfield_4_exists = number_of_return_bitfields >= 4

  if return_bitfield_4_exists then

    -- Return Bitfield 4: Struct of 8 fields
    index, return_bitfield_4 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_4.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 5
  local return_bitfield_5 = nil

  local return_bitfield_5_exists = number_of_return_bitfields >= 5

  if return_bitfield_5_exists then

    -- Return Bitfield 5: Struct of 8 fields
    index, return_bitfield_5 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_5.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 6
  local return_bitfield_6 = nil

  local return_bitfield_6_exists = number_of_return_bitfields >= 6

  if return_bitfield_6_exists then

    -- Return Bitfield 6: Struct of 8 fields
    index, return_bitfield_6 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_6.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 7
  local return_bitfield_7 = nil

  local return_bitfield_7_exists = number_of_return_bitfields >= 7

  if return_bitfield_7_exists then

    -- Return Bitfield 7: Struct of 8 fields
    index, return_bitfield_7 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_7.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 8
  local return_bitfield_8 = nil

  local return_bitfield_8_exists = number_of_return_bitfields >= 8

  if return_bitfield_8_exists then

    -- Return Bitfield 8: Struct of 8 fields
    index, return_bitfield_8 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_8.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 9
  local return_bitfield_9 = nil

  local return_bitfield_9_exists = number_of_return_bitfields >= 9

  if return_bitfield_9_exists then

    -- Return Bitfield 9: Struct of 8 fields
    index, return_bitfield_9 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_9.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 10
  local return_bitfield_10 = nil

  local return_bitfield_10_exists = number_of_return_bitfields >= 10

  if return_bitfield_10_exists then

    -- Return Bitfield 10: Struct of 8 fields
    index, return_bitfield_10 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_10.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 11
  local return_bitfield_11 = nil

  local return_bitfield_11_exists = number_of_return_bitfields >= 11

  if return_bitfield_11_exists then

    -- Return Bitfield 11: Struct of 8 fields
    index, return_bitfield_11 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_11.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 12
  local return_bitfield_12 = nil

  local return_bitfield_12_exists = number_of_return_bitfields >= 12

  if return_bitfield_12_exists then

    -- Return Bitfield 12: Struct of 8 fields
    index, return_bitfield_12 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_12.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 13
  local return_bitfield_13 = nil

  local return_bitfield_13_exists = number_of_return_bitfields >= 13

  if return_bitfield_13_exists then

    -- Return Bitfield 13: Struct of 8 fields
    index, return_bitfield_13 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_13.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 14
  local return_bitfield_14 = nil

  local return_bitfield_14_exists = number_of_return_bitfields >= 14

  if return_bitfield_14_exists then

    -- Return Bitfield 14: Struct of 8 fields
    index, return_bitfield_14 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_14.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 15
  local return_bitfield_15 = nil

  local return_bitfield_15_exists = number_of_return_bitfields >= 15

  if return_bitfield_15_exists then

    -- Return Bitfield 15: Struct of 8 fields
    index, return_bitfield_15 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_15.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 16
  local return_bitfield_16 = nil

  local return_bitfield_16_exists = number_of_return_bitfields >= 16

  if return_bitfield_16_exists then

    -- Return Bitfield 16: Struct of 8 fields
    index, return_bitfield_16 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_16.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 17
  local return_bitfield_17 = nil

  local return_bitfield_17_exists = number_of_return_bitfields >= 17

  if return_bitfield_17_exists then

    -- Return Bitfield 17: Struct of 8 fields
    index, return_bitfield_17 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_17.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 18
  local return_bitfield_18 = nil

  local return_bitfield_18_exists = number_of_return_bitfields >= 18

  if return_bitfield_18_exists then

    -- Return Bitfield 18: Struct of 8 fields
    index, return_bitfield_18 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_18.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 19
  local return_bitfield_19 = nil

  local return_bitfield_19_exists = number_of_return_bitfields >= 19

  if return_bitfield_19_exists then

    -- Return Bitfield 19: Struct of 8 fields
    index, return_bitfield_19 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_19.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Symbol
  local symbol = nil

  local symbol_exists = number_of_return_bitfields >= 2 and bit.band(return_bitfield_2, 0x01) > 0

  if symbol_exists then
    index, symbol = cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Symbol Sfx
  local symbol_sfx = nil

  local symbol_sfx_exists = number_of_return_bitfields >= 2 and bit.rshift(bit.band(return_bitfield_2, 0x02), 1) > 0

  if symbol_sfx_exists then
    index, symbol_sfx = cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol_sfx.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Capacity
  local capacity = nil

  local capacity_exists = number_of_return_bitfields >= 2 and bit.rshift(bit.band(return_bitfield_2, 0x40), 6) > 0

  if capacity_exists then
    index, capacity = cboe_edgxequities_binaryorderentry_boe_v2_4_55.capacity.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Sub Liquidity Indicator
  local sub_liquidity_indicator = nil

  local sub_liquidity_indicator_exists = number_of_return_bitfields >= 7 and bit.band(return_bitfield_7, 0x01) > 0

  if sub_liquidity_indicator_exists then
    index, sub_liquidity_indicator = cboe_edgxequities_binaryorderentry_boe_v2_4_55.sub_liquidity_indicator.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Trade Cancel Or Correct Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.trade_cancel_or_correct_message.dissect = function(buffer, offset, packet, parent, size_of_trade_cancel_or_correct_message)
  local size_of_trade_cancel_or_correct_message = cboe_edgxequities_binaryorderentry_boe_v2_4_55.trade_cancel_or_correct_message.size(buffer, offset)
  local index = offset + size_of_trade_cancel_or_correct_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.trade_cancel_or_correct_message, buffer(offset, 0))
    local current = cboe_edgxequities_binaryorderentry_boe_v2_4_55.trade_cancel_or_correct_message.fields(buffer, offset, packet, parent, size_of_trade_cancel_or_correct_message)
    tree.set_len(parent, size_of_trade_cancel_or_correct_message)
    local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.trade_cancel_or_correct_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.trade_cancel_or_correct_message.fields(buffer, offset, packet, parent, size_of_trade_cancel_or_correct_message)

    return index
  end
end

-- ***********************************************************************
-- Order Execution Message: An Order Execution message is sent for each fill on an order. Rather
-- than returning a monetary value indicating the rebate or charge for an execution, the FeeCode is
-- an indication of a fee classification corresponding to an item on the venue's fee schedule.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_execution_message = {}

-- Read runtime size of: Order Execution Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_execution_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 8, 2):le_uint()

  return message_length - 8
end

-- Display: Order Execution Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_execution_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Execution Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_execution_message.fields = function(buffer, offset, packet, parent, size_of_order_execution_message)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_edgxequities_binaryorderentry_boe_v2_4_55.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Exec Id: Binary
  index, exec_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_id.dissect(buffer, index, packet, parent)

  -- Last Shares: Binary
  index, last_shares = cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_shares.dissect(buffer, index, packet, parent)

  -- Last Px: BinaryPrice
  index, last_px = cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_px.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Binary
  index, leaves_qty = cboe_edgxequities_binaryorderentry_boe_v2_4_55.leaves_qty.dissect(buffer, index, packet, parent)

  -- Base Liquidity Indicator: Alphanumeric
  index, base_liquidity_indicator = cboe_edgxequities_binaryorderentry_boe_v2_4_55.base_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Sub Liquidity Indicator: Alphanumeric
  index, sub_liquidity_indicator = cboe_edgxequities_binaryorderentry_boe_v2_4_55.sub_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Contra Broker: Alphanumeric
  index, contra_broker = cboe_edgxequities_binaryorderentry_boe_v2_4_55.contra_broker.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary
  if show.padding then
    index, reserved_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.size
  end

  -- Number Of Return Bitfields: Binary
  index, number_of_return_bitfields = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_return_bitfields.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Return Bitfield 1
  local return_bitfield_1 = nil

  local return_bitfield_1_exists = number_of_return_bitfields >= 1

  if return_bitfield_1_exists then

    -- Return Bitfield 1: Struct of 8 fields
    index, return_bitfield_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_1.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 2
  local return_bitfield_2 = nil

  local return_bitfield_2_exists = number_of_return_bitfields >= 2

  if return_bitfield_2_exists then

    -- Return Bitfield 2: Struct of 8 fields
    index, return_bitfield_2 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_2.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 3
  local return_bitfield_3 = nil

  local return_bitfield_3_exists = number_of_return_bitfields >= 3

  if return_bitfield_3_exists then

    -- Return Bitfield 3: Struct of 8 fields
    index, return_bitfield_3 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_3.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 4
  local return_bitfield_4 = nil

  local return_bitfield_4_exists = number_of_return_bitfields >= 4

  if return_bitfield_4_exists then

    -- Return Bitfield 4: Struct of 8 fields
    index, return_bitfield_4 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_4.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 5
  local return_bitfield_5 = nil

  local return_bitfield_5_exists = number_of_return_bitfields >= 5

  if return_bitfield_5_exists then

    -- Return Bitfield 5: Struct of 8 fields
    index, return_bitfield_5 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_5.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 6
  local return_bitfield_6 = nil

  local return_bitfield_6_exists = number_of_return_bitfields >= 6

  if return_bitfield_6_exists then

    -- Return Bitfield 6: Struct of 8 fields
    index, return_bitfield_6 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_6.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 7
  local return_bitfield_7 = nil

  local return_bitfield_7_exists = number_of_return_bitfields >= 7

  if return_bitfield_7_exists then

    -- Return Bitfield 7: Struct of 8 fields
    index, return_bitfield_7 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_7.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 8
  local return_bitfield_8 = nil

  local return_bitfield_8_exists = number_of_return_bitfields >= 8

  if return_bitfield_8_exists then

    -- Return Bitfield 8: Struct of 8 fields
    index, return_bitfield_8 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_8.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 9
  local return_bitfield_9 = nil

  local return_bitfield_9_exists = number_of_return_bitfields >= 9

  if return_bitfield_9_exists then

    -- Return Bitfield 9: Struct of 8 fields
    index, return_bitfield_9 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_9.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 10
  local return_bitfield_10 = nil

  local return_bitfield_10_exists = number_of_return_bitfields >= 10

  if return_bitfield_10_exists then

    -- Return Bitfield 10: Struct of 8 fields
    index, return_bitfield_10 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_10.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 11
  local return_bitfield_11 = nil

  local return_bitfield_11_exists = number_of_return_bitfields >= 11

  if return_bitfield_11_exists then

    -- Return Bitfield 11: Struct of 8 fields
    index, return_bitfield_11 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_11.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 12
  local return_bitfield_12 = nil

  local return_bitfield_12_exists = number_of_return_bitfields >= 12

  if return_bitfield_12_exists then

    -- Return Bitfield 12: Struct of 8 fields
    index, return_bitfield_12 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_12.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 13
  local return_bitfield_13 = nil

  local return_bitfield_13_exists = number_of_return_bitfields >= 13

  if return_bitfield_13_exists then

    -- Return Bitfield 13: Struct of 8 fields
    index, return_bitfield_13 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_13.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 14
  local return_bitfield_14 = nil

  local return_bitfield_14_exists = number_of_return_bitfields >= 14

  if return_bitfield_14_exists then

    -- Return Bitfield 14: Struct of 8 fields
    index, return_bitfield_14 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_14.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 15
  local return_bitfield_15 = nil

  local return_bitfield_15_exists = number_of_return_bitfields >= 15

  if return_bitfield_15_exists then

    -- Return Bitfield 15: Struct of 8 fields
    index, return_bitfield_15 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_15.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 16
  local return_bitfield_16 = nil

  local return_bitfield_16_exists = number_of_return_bitfields >= 16

  if return_bitfield_16_exists then

    -- Return Bitfield 16: Struct of 8 fields
    index, return_bitfield_16 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_16.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 17
  local return_bitfield_17 = nil

  local return_bitfield_17_exists = number_of_return_bitfields >= 17

  if return_bitfield_17_exists then

    -- Return Bitfield 17: Struct of 8 fields
    index, return_bitfield_17 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_17.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 18
  local return_bitfield_18 = nil

  local return_bitfield_18_exists = number_of_return_bitfields >= 18

  if return_bitfield_18_exists then

    -- Return Bitfield 18: Struct of 8 fields
    index, return_bitfield_18 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_18.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 19
  local return_bitfield_19 = nil

  local return_bitfield_19_exists = number_of_return_bitfields >= 19

  if return_bitfield_19_exists then

    -- Return Bitfield 19: Struct of 8 fields
    index, return_bitfield_19 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_19.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Side
  local side = nil

  local side_exists = number_of_return_bitfields >= 1 and bit.band(return_bitfield_1, 0x01) > 0

  if side_exists then
    index, side = cboe_edgxequities_binaryorderentry_boe_v2_4_55.side.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Peg Difference
  local peg_difference = nil

  local peg_difference_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x02), 1) > 0

  if peg_difference_exists then
    index, peg_difference = cboe_edgxequities_binaryorderentry_boe_v2_4_55.peg_difference.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Price
  local price = nil

  local price_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x04), 2) > 0

  if price_exists then
    index, price = cboe_edgxequities_binaryorderentry_boe_v2_4_55.price.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Exec Inst
  local exec_inst = nil

  local exec_inst_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x08), 3) > 0

  if exec_inst_exists then
    index, exec_inst = cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_inst.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Ord Type
  local ord_type = nil

  local ord_type_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x10), 4) > 0

  if ord_type_exists then
    index, ord_type = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ord_type.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Time In Force
  local time_in_force = nil

  local time_in_force_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x20), 5) > 0

  if time_in_force_exists then
    index, time_in_force = cboe_edgxequities_binaryorderentry_boe_v2_4_55.time_in_force.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Min Qty
  local min_qty = nil

  local min_qty_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x40), 6) > 0

  if min_qty_exists then
    index, min_qty = cboe_edgxequities_binaryorderentry_boe_v2_4_55.min_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Symbol
  local symbol = nil

  local symbol_exists = number_of_return_bitfields >= 2 and bit.band(return_bitfield_2, 0x01) > 0

  if symbol_exists then
    index, symbol = cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Symbol Sfx
  local symbol_sfx = nil

  local symbol_sfx_exists = number_of_return_bitfields >= 2 and bit.rshift(bit.band(return_bitfield_2, 0x02), 1) > 0

  if symbol_sfx_exists then
    index, symbol_sfx = cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol_sfx.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Capacity
  local capacity = nil

  local capacity_exists = number_of_return_bitfields >= 2 and bit.rshift(bit.band(return_bitfield_2, 0x40), 6) > 0

  if capacity_exists then
    index, capacity = cboe_edgxequities_binaryorderentry_boe_v2_4_55.capacity.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Account
  local account = nil

  local account_exists = number_of_return_bitfields >= 3 and bit.band(return_bitfield_3, 0x01) > 0

  if account_exists then
    index, account = cboe_edgxequities_binaryorderentry_boe_v2_4_55.account.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Clearing Firm
  local clearing_firm = nil

  local clearing_firm_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x02), 1) > 0

  if clearing_firm_exists then
    index, clearing_firm = cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_firm.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Clearing Account
  local clearing_account = nil

  local clearing_account_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x04), 2) > 0

  if clearing_account_exists then
    index, clearing_account = cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_account.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Display Indicator
  local display_indicator = nil

  local display_indicator_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x08), 3) > 0

  if display_indicator_exists then
    index, display_indicator = cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_indicator.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Max Floor
  local max_floor = nil

  local max_floor_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x10), 4) > 0

  if max_floor_exists then
    index, max_floor = cboe_edgxequities_binaryorderentry_boe_v2_4_55.max_floor.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Discretion Amount
  local discretion_amount = nil

  local discretion_amount_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x20), 5) > 0

  if discretion_amount_exists then
    index, discretion_amount = cboe_edgxequities_binaryorderentry_boe_v2_4_55.discretion_amount.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Order Qty
  local order_qty = nil

  local order_qty_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x40), 6) > 0

  if order_qty_exists then
    index, order_qty = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Prevent Match
  local prevent_match = nil

  local prevent_match_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x80), 7) > 0

  if prevent_match_exists then
    index, prevent_match = cboe_edgxequities_binaryorderentry_boe_v2_4_55.prevent_match.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Attributed Quote
  local attributed_quote = nil

  local attributed_quote_exists = number_of_return_bitfields >= 6 and bit.rshift(bit.band(return_bitfield_6, 0x08), 3) > 0

  if attributed_quote_exists then
    index, attributed_quote = cboe_edgxequities_binaryorderentry_boe_v2_4_55.attributed_quote.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Ext Exec Inst
  local ext_exec_inst = nil

  local ext_exec_inst_exists = number_of_return_bitfields >= 6 and bit.rshift(bit.band(return_bitfield_6, 0x10), 4) > 0

  if ext_exec_inst_exists then
    index, ext_exec_inst = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ext_exec_inst.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Fee Code
  local fee_code = nil

  local fee_code_exists = number_of_return_bitfields >= 8 and bit.band(return_bitfield_8, 0x01) > 0

  if fee_code_exists then
    index, fee_code = cboe_edgxequities_binaryorderentry_boe_v2_4_55.fee_code.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Echo Text
  local echo_text = nil

  local echo_text_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x02), 1) > 0

  if echo_text_exists then
    index, echo_text = cboe_edgxequities_binaryorderentry_boe_v2_4_55.echo_text.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Stop Px
  local stop_px = nil

  local stop_px_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x04), 2) > 0

  if stop_px_exists then
    index, stop_px = cboe_edgxequities_binaryorderentry_boe_v2_4_55.stop_px.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Routing Inst
  local routing_inst = nil

  local routing_inst_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x08), 3) > 0

  if routing_inst_exists then
    index, routing_inst = cboe_edgxequities_binaryorderentry_boe_v2_4_55.routing_inst.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Rout Strategy
  local rout_strategy = nil

  local rout_strategy_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x10), 4) > 0

  if rout_strategy_exists then
    index, rout_strategy = cboe_edgxequities_binaryorderentry_boe_v2_4_55.rout_strategy.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Route Delivery Method
  local route_delivery_method = nil

  local route_delivery_method_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x20), 5) > 0

  if route_delivery_method_exists then
    index, route_delivery_method = cboe_edgxequities_binaryorderentry_boe_v2_4_55.route_delivery_method.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Ex Destination
  local ex_destination = nil

  local ex_destination_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x40), 6) > 0

  if ex_destination_exists then
    index, ex_destination = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ex_destination.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Cross Trade Flag
  local cross_trade_flag = nil

  local cross_trade_flag_exists = number_of_return_bitfields >= 18 and bit.rshift(bit.band(return_bitfield_18, 0x08), 3) > 0

  if cross_trade_flag_exists then
    index, cross_trade_flag = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cross_trade_flag.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Locate Broker
  local locate_broker = nil

  local locate_broker_exists = number_of_return_bitfields >= 18 and bit.rshift(bit.band(return_bitfield_18, 0x40), 6) > 0

  if locate_broker_exists then
    index, locate_broker = cboe_edgxequities_binaryorderentry_boe_v2_4_55.locate_broker.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Order Execution Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_execution_message.dissect = function(buffer, offset, packet, parent, size_of_order_execution_message)
  local size_of_order_execution_message = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_execution_message.size(buffer, offset)
  local index = offset + size_of_order_execution_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.order_execution_message, buffer(offset, 0))
    local current = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_execution_message.fields(buffer, offset, packet, parent, size_of_order_execution_message)
    tree.set_len(parent, size_of_order_execution_message)
    local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_execution_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_execution_message.fields(buffer, offset, packet, parent, size_of_order_execution_message)

    return index
  end
end

-- ***********************************************************************
-- Cancel Rejected Message: A Cancel Rejected message is sent in response to a Cancel Order message
-- to indicate that the cancellation cannot occur. Cancel Rejected messages are unsequenced.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_rejected_message = {}

-- Read runtime size of: Cancel Rejected Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_rejected_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 8, 2):le_uint()

  return message_length - 8
end

-- Display: Cancel Rejected Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Rejected Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_rejected_message.fields = function(buffer, offset, packet, parent, size_of_cancel_rejected_message)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_edgxequities_binaryorderentry_boe_v2_4_55.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Cancel Reject Reason: Text
  index, cancel_reject_reason = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_edgxequities_binaryorderentry_boe_v2_4_55.text.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary
  if show.padding then
    index, reserved_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.size
  end

  -- Number Of Return Bitfields: Binary
  index, number_of_return_bitfields = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_return_bitfields.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Return Bitfield 1
  local return_bitfield_1 = nil

  local return_bitfield_1_exists = number_of_return_bitfields >= 1

  if return_bitfield_1_exists then

    -- Return Bitfield 1: Struct of 8 fields
    index, return_bitfield_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_1.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 2
  local return_bitfield_2 = nil

  local return_bitfield_2_exists = number_of_return_bitfields >= 2

  if return_bitfield_2_exists then

    -- Return Bitfield 2: Struct of 8 fields
    index, return_bitfield_2 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_2.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 3
  local return_bitfield_3 = nil

  local return_bitfield_3_exists = number_of_return_bitfields >= 3

  if return_bitfield_3_exists then

    -- Return Bitfield 3: Struct of 8 fields
    index, return_bitfield_3 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_3.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 4
  local return_bitfield_4 = nil

  local return_bitfield_4_exists = number_of_return_bitfields >= 4

  if return_bitfield_4_exists then

    -- Return Bitfield 4: Struct of 8 fields
    index, return_bitfield_4 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_4.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 5
  local return_bitfield_5 = nil

  local return_bitfield_5_exists = number_of_return_bitfields >= 5

  if return_bitfield_5_exists then

    -- Return Bitfield 5: Struct of 8 fields
    index, return_bitfield_5 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_5.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 6
  local return_bitfield_6 = nil

  local return_bitfield_6_exists = number_of_return_bitfields >= 6

  if return_bitfield_6_exists then

    -- Return Bitfield 6: Struct of 8 fields
    index, return_bitfield_6 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_6.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 7
  local return_bitfield_7 = nil

  local return_bitfield_7_exists = number_of_return_bitfields >= 7

  if return_bitfield_7_exists then

    -- Return Bitfield 7: Struct of 8 fields
    index, return_bitfield_7 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_7.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 8
  local return_bitfield_8 = nil

  local return_bitfield_8_exists = number_of_return_bitfields >= 8

  if return_bitfield_8_exists then

    -- Return Bitfield 8: Struct of 8 fields
    index, return_bitfield_8 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_8.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 9
  local return_bitfield_9 = nil

  local return_bitfield_9_exists = number_of_return_bitfields >= 9

  if return_bitfield_9_exists then

    -- Return Bitfield 9: Struct of 8 fields
    index, return_bitfield_9 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_9.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 10
  local return_bitfield_10 = nil

  local return_bitfield_10_exists = number_of_return_bitfields >= 10

  if return_bitfield_10_exists then

    -- Return Bitfield 10: Struct of 8 fields
    index, return_bitfield_10 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_10.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 11
  local return_bitfield_11 = nil

  local return_bitfield_11_exists = number_of_return_bitfields >= 11

  if return_bitfield_11_exists then

    -- Return Bitfield 11: Struct of 8 fields
    index, return_bitfield_11 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_11.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 12
  local return_bitfield_12 = nil

  local return_bitfield_12_exists = number_of_return_bitfields >= 12

  if return_bitfield_12_exists then

    -- Return Bitfield 12: Struct of 8 fields
    index, return_bitfield_12 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_12.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 13
  local return_bitfield_13 = nil

  local return_bitfield_13_exists = number_of_return_bitfields >= 13

  if return_bitfield_13_exists then

    -- Return Bitfield 13: Struct of 8 fields
    index, return_bitfield_13 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_13.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 14
  local return_bitfield_14 = nil

  local return_bitfield_14_exists = number_of_return_bitfields >= 14

  if return_bitfield_14_exists then

    -- Return Bitfield 14: Struct of 8 fields
    index, return_bitfield_14 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_14.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 15
  local return_bitfield_15 = nil

  local return_bitfield_15_exists = number_of_return_bitfields >= 15

  if return_bitfield_15_exists then

    -- Return Bitfield 15: Struct of 8 fields
    index, return_bitfield_15 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_15.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 16
  local return_bitfield_16 = nil

  local return_bitfield_16_exists = number_of_return_bitfields >= 16

  if return_bitfield_16_exists then

    -- Return Bitfield 16: Struct of 8 fields
    index, return_bitfield_16 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_16.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 17
  local return_bitfield_17 = nil

  local return_bitfield_17_exists = number_of_return_bitfields >= 17

  if return_bitfield_17_exists then

    -- Return Bitfield 17: Struct of 8 fields
    index, return_bitfield_17 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_17.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 18
  local return_bitfield_18 = nil

  local return_bitfield_18_exists = number_of_return_bitfields >= 18

  if return_bitfield_18_exists then

    -- Return Bitfield 18: Struct of 8 fields
    index, return_bitfield_18 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_18.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 19
  local return_bitfield_19 = nil

  local return_bitfield_19_exists = number_of_return_bitfields >= 19

  if return_bitfield_19_exists then

    -- Return Bitfield 19: Struct of 8 fields
    index, return_bitfield_19 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_19.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Side
  local side = nil

  local side_exists = number_of_return_bitfields >= 1 and bit.band(return_bitfield_1, 0x01) > 0

  if side_exists then
    index, side = cboe_edgxequities_binaryorderentry_boe_v2_4_55.side.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Peg Difference
  local peg_difference = nil

  local peg_difference_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x02), 1) > 0

  if peg_difference_exists then
    index, peg_difference = cboe_edgxequities_binaryorderentry_boe_v2_4_55.peg_difference.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Price
  local price = nil

  local price_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x04), 2) > 0

  if price_exists then
    index, price = cboe_edgxequities_binaryorderentry_boe_v2_4_55.price.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Exec Inst
  local exec_inst = nil

  local exec_inst_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x08), 3) > 0

  if exec_inst_exists then
    index, exec_inst = cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_inst.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Ord Type
  local ord_type = nil

  local ord_type_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x10), 4) > 0

  if ord_type_exists then
    index, ord_type = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ord_type.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Time In Force
  local time_in_force = nil

  local time_in_force_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x20), 5) > 0

  if time_in_force_exists then
    index, time_in_force = cboe_edgxequities_binaryorderentry_boe_v2_4_55.time_in_force.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Min Qty
  local min_qty = nil

  local min_qty_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x40), 6) > 0

  if min_qty_exists then
    index, min_qty = cboe_edgxequities_binaryorderentry_boe_v2_4_55.min_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Symbol
  local symbol = nil

  local symbol_exists = number_of_return_bitfields >= 2 and bit.band(return_bitfield_2, 0x01) > 0

  if symbol_exists then
    index, symbol = cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Symbol Sfx
  local symbol_sfx = nil

  local symbol_sfx_exists = number_of_return_bitfields >= 2 and bit.rshift(bit.band(return_bitfield_2, 0x02), 1) > 0

  if symbol_sfx_exists then
    index, symbol_sfx = cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol_sfx.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Capacity
  local capacity = nil

  local capacity_exists = number_of_return_bitfields >= 2 and bit.rshift(bit.band(return_bitfield_2, 0x40), 6) > 0

  if capacity_exists then
    index, capacity = cboe_edgxequities_binaryorderentry_boe_v2_4_55.capacity.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Echo Text
  local echo_text = nil

  local echo_text_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x02), 1) > 0

  if echo_text_exists then
    index, echo_text = cboe_edgxequities_binaryorderentry_boe_v2_4_55.echo_text.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Stop Px
  local stop_px = nil

  local stop_px_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x04), 2) > 0

  if stop_px_exists then
    index, stop_px = cboe_edgxequities_binaryorderentry_boe_v2_4_55.stop_px.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Cancel Rejected Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_rejected_message.dissect = function(buffer, offset, packet, parent, size_of_cancel_rejected_message)
  local size_of_cancel_rejected_message = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_rejected_message.size(buffer, offset)
  local index = offset + size_of_cancel_rejected_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_rejected_message, buffer(offset, 0))
    local current = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_rejected_message.fields(buffer, offset, packet, parent, size_of_cancel_rejected_message)
    tree.set_len(parent, size_of_cancel_rejected_message)
    local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_rejected_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_rejected_message.fields(buffer, offset, packet, parent, size_of_cancel_rejected_message)

    return index
  end
end

-- ***********************************************************************
-- Order Cancelled Message: An order has been cancelled.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_cancelled_message = {}

-- Read runtime size of: Order Cancelled Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_cancelled_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 8, 2):le_uint()

  return message_length - 8
end

-- Display: Order Cancelled Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_cancelled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancelled Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_cancelled_message.fields = function(buffer, offset, packet, parent, size_of_order_cancelled_message)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_edgxequities_binaryorderentry_boe_v2_4_55.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Cancel Reason: Text
  index, cancel_reason = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_reason.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary
  if show.padding then
    index, reserved_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.size
  end

  -- Number Of Return Bitfields: Binary
  index, number_of_return_bitfields = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_return_bitfields.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Return Bitfield 1
  local return_bitfield_1 = nil

  local return_bitfield_1_exists = number_of_return_bitfields >= 1

  if return_bitfield_1_exists then

    -- Return Bitfield 1: Struct of 8 fields
    index, return_bitfield_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_1.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 2
  local return_bitfield_2 = nil

  local return_bitfield_2_exists = number_of_return_bitfields >= 2

  if return_bitfield_2_exists then

    -- Return Bitfield 2: Struct of 8 fields
    index, return_bitfield_2 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_2.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 3
  local return_bitfield_3 = nil

  local return_bitfield_3_exists = number_of_return_bitfields >= 3

  if return_bitfield_3_exists then

    -- Return Bitfield 3: Struct of 8 fields
    index, return_bitfield_3 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_3.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 4
  local return_bitfield_4 = nil

  local return_bitfield_4_exists = number_of_return_bitfields >= 4

  if return_bitfield_4_exists then

    -- Return Bitfield 4: Struct of 8 fields
    index, return_bitfield_4 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_4.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 5
  local return_bitfield_5 = nil

  local return_bitfield_5_exists = number_of_return_bitfields >= 5

  if return_bitfield_5_exists then

    -- Return Bitfield 5: Struct of 8 fields
    index, return_bitfield_5 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_5.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 6
  local return_bitfield_6 = nil

  local return_bitfield_6_exists = number_of_return_bitfields >= 6

  if return_bitfield_6_exists then

    -- Return Bitfield 6: Struct of 8 fields
    index, return_bitfield_6 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_6.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 7
  local return_bitfield_7 = nil

  local return_bitfield_7_exists = number_of_return_bitfields >= 7

  if return_bitfield_7_exists then

    -- Return Bitfield 7: Struct of 8 fields
    index, return_bitfield_7 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_7.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 8
  local return_bitfield_8 = nil

  local return_bitfield_8_exists = number_of_return_bitfields >= 8

  if return_bitfield_8_exists then

    -- Return Bitfield 8: Struct of 8 fields
    index, return_bitfield_8 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_8.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 9
  local return_bitfield_9 = nil

  local return_bitfield_9_exists = number_of_return_bitfields >= 9

  if return_bitfield_9_exists then

    -- Return Bitfield 9: Struct of 8 fields
    index, return_bitfield_9 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_9.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 10
  local return_bitfield_10 = nil

  local return_bitfield_10_exists = number_of_return_bitfields >= 10

  if return_bitfield_10_exists then

    -- Return Bitfield 10: Struct of 8 fields
    index, return_bitfield_10 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_10.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 11
  local return_bitfield_11 = nil

  local return_bitfield_11_exists = number_of_return_bitfields >= 11

  if return_bitfield_11_exists then

    -- Return Bitfield 11: Struct of 8 fields
    index, return_bitfield_11 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_11.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 12
  local return_bitfield_12 = nil

  local return_bitfield_12_exists = number_of_return_bitfields >= 12

  if return_bitfield_12_exists then

    -- Return Bitfield 12: Struct of 8 fields
    index, return_bitfield_12 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_12.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 13
  local return_bitfield_13 = nil

  local return_bitfield_13_exists = number_of_return_bitfields >= 13

  if return_bitfield_13_exists then

    -- Return Bitfield 13: Struct of 8 fields
    index, return_bitfield_13 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_13.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 14
  local return_bitfield_14 = nil

  local return_bitfield_14_exists = number_of_return_bitfields >= 14

  if return_bitfield_14_exists then

    -- Return Bitfield 14: Struct of 8 fields
    index, return_bitfield_14 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_14.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 15
  local return_bitfield_15 = nil

  local return_bitfield_15_exists = number_of_return_bitfields >= 15

  if return_bitfield_15_exists then

    -- Return Bitfield 15: Struct of 8 fields
    index, return_bitfield_15 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_15.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 16
  local return_bitfield_16 = nil

  local return_bitfield_16_exists = number_of_return_bitfields >= 16

  if return_bitfield_16_exists then

    -- Return Bitfield 16: Struct of 8 fields
    index, return_bitfield_16 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_16.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 17
  local return_bitfield_17 = nil

  local return_bitfield_17_exists = number_of_return_bitfields >= 17

  if return_bitfield_17_exists then

    -- Return Bitfield 17: Struct of 8 fields
    index, return_bitfield_17 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_17.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 18
  local return_bitfield_18 = nil

  local return_bitfield_18_exists = number_of_return_bitfields >= 18

  if return_bitfield_18_exists then

    -- Return Bitfield 18: Struct of 8 fields
    index, return_bitfield_18 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_18.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 19
  local return_bitfield_19 = nil

  local return_bitfield_19_exists = number_of_return_bitfields >= 19

  if return_bitfield_19_exists then

    -- Return Bitfield 19: Struct of 8 fields
    index, return_bitfield_19 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_19.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Side
  local side = nil

  local side_exists = number_of_return_bitfields >= 1 and bit.band(return_bitfield_1, 0x01) > 0

  if side_exists then
    index, side = cboe_edgxequities_binaryorderentry_boe_v2_4_55.side.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Peg Difference
  local peg_difference = nil

  local peg_difference_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x02), 1) > 0

  if peg_difference_exists then
    index, peg_difference = cboe_edgxequities_binaryorderentry_boe_v2_4_55.peg_difference.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Price
  local price = nil

  local price_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x04), 2) > 0

  if price_exists then
    index, price = cboe_edgxequities_binaryorderentry_boe_v2_4_55.price.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Exec Inst
  local exec_inst = nil

  local exec_inst_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x08), 3) > 0

  if exec_inst_exists then
    index, exec_inst = cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_inst.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Ord Type
  local ord_type = nil

  local ord_type_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x10), 4) > 0

  if ord_type_exists then
    index, ord_type = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ord_type.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Time In Force
  local time_in_force = nil

  local time_in_force_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x20), 5) > 0

  if time_in_force_exists then
    index, time_in_force = cboe_edgxequities_binaryorderentry_boe_v2_4_55.time_in_force.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Min Qty
  local min_qty = nil

  local min_qty_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x40), 6) > 0

  if min_qty_exists then
    index, min_qty = cboe_edgxequities_binaryorderentry_boe_v2_4_55.min_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Symbol
  local symbol = nil

  local symbol_exists = number_of_return_bitfields >= 2 and bit.band(return_bitfield_2, 0x01) > 0

  if symbol_exists then
    index, symbol = cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Symbol Sfx
  local symbol_sfx = nil

  local symbol_sfx_exists = number_of_return_bitfields >= 2 and bit.rshift(bit.band(return_bitfield_2, 0x02), 1) > 0

  if symbol_sfx_exists then
    index, symbol_sfx = cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol_sfx.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Capacity
  local capacity = nil

  local capacity_exists = number_of_return_bitfields >= 2 and bit.rshift(bit.band(return_bitfield_2, 0x40), 6) > 0

  if capacity_exists then
    index, capacity = cboe_edgxequities_binaryorderentry_boe_v2_4_55.capacity.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Account
  local account = nil

  local account_exists = number_of_return_bitfields >= 3 and bit.band(return_bitfield_3, 0x01) > 0

  if account_exists then
    index, account = cboe_edgxequities_binaryorderentry_boe_v2_4_55.account.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Clearing Firm
  local clearing_firm = nil

  local clearing_firm_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x02), 1) > 0

  if clearing_firm_exists then
    index, clearing_firm = cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_firm.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Clearing Account
  local clearing_account = nil

  local clearing_account_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x04), 2) > 0

  if clearing_account_exists then
    index, clearing_account = cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_account.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Display Indicator
  local display_indicator = nil

  local display_indicator_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x08), 3) > 0

  if display_indicator_exists then
    index, display_indicator = cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_indicator.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Max Floor
  local max_floor = nil

  local max_floor_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x10), 4) > 0

  if max_floor_exists then
    index, max_floor = cboe_edgxequities_binaryorderentry_boe_v2_4_55.max_floor.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Discretion Amount
  local discretion_amount = nil

  local discretion_amount_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x20), 5) > 0

  if discretion_amount_exists then
    index, discretion_amount = cboe_edgxequities_binaryorderentry_boe_v2_4_55.discretion_amount.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Order Qty
  local order_qty = nil

  local order_qty_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x40), 6) > 0

  if order_qty_exists then
    index, order_qty = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Prevent Match
  local prevent_match = nil

  local prevent_match_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x80), 7) > 0

  if prevent_match_exists then
    index, prevent_match = cboe_edgxequities_binaryorderentry_boe_v2_4_55.prevent_match.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Orig Cl Ord Id
  local orig_cl_ord_id = nil

  local orig_cl_ord_id_exists = number_of_return_bitfields >= 5 and bit.band(return_bitfield_5, 0x01) > 0

  if orig_cl_ord_id_exists then
    index, orig_cl_ord_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.orig_cl_ord_id.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Leaves Qty
  local leaves_qty = nil

  local leaves_qty_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x02), 1) > 0

  if leaves_qty_exists then
    index, leaves_qty = cboe_edgxequities_binaryorderentry_boe_v2_4_55.leaves_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Last Shares
  local last_shares = nil

  local last_shares_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x04), 2) > 0

  if last_shares_exists then
    index, last_shares = cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_shares.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Last Px
  local last_px = nil

  local last_px_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x08), 3) > 0

  if last_px_exists then
    index, last_px = cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_px.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Display Price
  local display_price = nil

  local display_price_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x10), 4) > 0

  if display_price_exists then
    index, display_price = cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_price.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Working Price
  local working_price = nil

  local working_price_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x20), 5) > 0

  if working_price_exists then
    index, working_price = cboe_edgxequities_binaryorderentry_boe_v2_4_55.working_price.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Base Liquidity Indicator
  local base_liquidity_indicator = nil

  local base_liquidity_indicator_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x40), 6) > 0

  if base_liquidity_indicator_exists then
    index, base_liquidity_indicator = cboe_edgxequities_binaryorderentry_boe_v2_4_55.base_liquidity_indicator.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Expire Time
  local expire_time = nil

  local expire_time_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x80), 7) > 0

  if expire_time_exists then
    index, expire_time = cboe_edgxequities_binaryorderentry_boe_v2_4_55.expire_time.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Secondary Order Id
  local secondary_order_id = nil

  local secondary_order_id_exists = number_of_return_bitfields >= 6 and bit.band(return_bitfield_6, 0x01) > 0

  if secondary_order_id_exists then
    index, secondary_order_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.secondary_order_id.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Attributed Quote
  local attributed_quote = nil

  local attributed_quote_exists = number_of_return_bitfields >= 6 and bit.rshift(bit.band(return_bitfield_6, 0x08), 3) > 0

  if attributed_quote_exists then
    index, attributed_quote = cboe_edgxequities_binaryorderentry_boe_v2_4_55.attributed_quote.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Ext Exec Inst
  local ext_exec_inst = nil

  local ext_exec_inst_exists = number_of_return_bitfields >= 6 and bit.rshift(bit.band(return_bitfield_6, 0x10), 4) > 0

  if ext_exec_inst_exists then
    index, ext_exec_inst = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ext_exec_inst.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Echo Text
  local echo_text = nil

  local echo_text_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x02), 1) > 0

  if echo_text_exists then
    index, echo_text = cboe_edgxequities_binaryorderentry_boe_v2_4_55.echo_text.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Stop Px
  local stop_px = nil

  local stop_px_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x04), 2) > 0

  if stop_px_exists then
    index, stop_px = cboe_edgxequities_binaryorderentry_boe_v2_4_55.stop_px.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Routing Inst
  local routing_inst = nil

  local routing_inst_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x08), 3) > 0

  if routing_inst_exists then
    index, routing_inst = cboe_edgxequities_binaryorderentry_boe_v2_4_55.routing_inst.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Rout Strategy
  local rout_strategy = nil

  local rout_strategy_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x10), 4) > 0

  if rout_strategy_exists then
    index, rout_strategy = cboe_edgxequities_binaryorderentry_boe_v2_4_55.rout_strategy.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Route Delivery Method
  local route_delivery_method = nil

  local route_delivery_method_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x20), 5) > 0

  if route_delivery_method_exists then
    index, route_delivery_method = cboe_edgxequities_binaryorderentry_boe_v2_4_55.route_delivery_method.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Ex Destination
  local ex_destination = nil

  local ex_destination_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x40), 6) > 0

  if ex_destination_exists then
    index, ex_destination = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ex_destination.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Cross Trade Flag
  local cross_trade_flag = nil

  local cross_trade_flag_exists = number_of_return_bitfields >= 18 and bit.rshift(bit.band(return_bitfield_18, 0x08), 3) > 0

  if cross_trade_flag_exists then
    index, cross_trade_flag = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cross_trade_flag.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Order Cancelled Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_cancelled_message.dissect = function(buffer, offset, packet, parent, size_of_order_cancelled_message)
  local size_of_order_cancelled_message = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_cancelled_message.size(buffer, offset)
  local index = offset + size_of_order_cancelled_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.order_cancelled_message, buffer(offset, 0))
    local current = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_cancelled_message.fields(buffer, offset, packet, parent, size_of_order_cancelled_message)
    tree.set_len(parent, size_of_order_cancelled_message)
    local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_cancelled_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_cancelled_message.fields(buffer, offset, packet, parent, size_of_order_cancelled_message)

    return index
  end
end

-- ***********************************************************************
-- User Modify Rejected Message: User Modify Rejected messages are sent in response to a Modify
-- Order message for an order which cannot be modified. User Modify Rejected messages are
-- unsequenced.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.user_modify_rejected_message = {}

-- Read runtime size of: User Modify Rejected Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.user_modify_rejected_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 8, 2):le_uint()

  return message_length - 8
end

-- Display: User Modify Rejected Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.user_modify_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Modify Rejected Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.user_modify_rejected_message.fields = function(buffer, offset, packet, parent, size_of_user_modify_rejected_message)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_edgxequities_binaryorderentry_boe_v2_4_55.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Modify Reject Reason: Text
  index, modify_reject_reason = cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_edgxequities_binaryorderentry_boe_v2_4_55.text.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary
  if show.padding then
    index, reserved_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.size
  end

  -- Number Of Return Bitfields: Binary
  index, number_of_return_bitfields = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_return_bitfields.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Return Bitfield 1
  local return_bitfield_1 = nil

  local return_bitfield_1_exists = number_of_return_bitfields >= 1

  if return_bitfield_1_exists then

    -- Return Bitfield 1: Struct of 8 fields
    index, return_bitfield_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_1.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 2
  local return_bitfield_2 = nil

  local return_bitfield_2_exists = number_of_return_bitfields >= 2

  if return_bitfield_2_exists then

    -- Return Bitfield 2: Struct of 8 fields
    index, return_bitfield_2 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_2.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 3
  local return_bitfield_3 = nil

  local return_bitfield_3_exists = number_of_return_bitfields >= 3

  if return_bitfield_3_exists then

    -- Return Bitfield 3: Struct of 8 fields
    index, return_bitfield_3 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_3.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 4
  local return_bitfield_4 = nil

  local return_bitfield_4_exists = number_of_return_bitfields >= 4

  if return_bitfield_4_exists then

    -- Return Bitfield 4: Struct of 8 fields
    index, return_bitfield_4 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_4.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 5
  local return_bitfield_5 = nil

  local return_bitfield_5_exists = number_of_return_bitfields >= 5

  if return_bitfield_5_exists then

    -- Return Bitfield 5: Struct of 8 fields
    index, return_bitfield_5 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_5.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 6
  local return_bitfield_6 = nil

  local return_bitfield_6_exists = number_of_return_bitfields >= 6

  if return_bitfield_6_exists then

    -- Return Bitfield 6: Struct of 8 fields
    index, return_bitfield_6 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_6.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 7
  local return_bitfield_7 = nil

  local return_bitfield_7_exists = number_of_return_bitfields >= 7

  if return_bitfield_7_exists then

    -- Return Bitfield 7: Struct of 8 fields
    index, return_bitfield_7 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_7.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 8
  local return_bitfield_8 = nil

  local return_bitfield_8_exists = number_of_return_bitfields >= 8

  if return_bitfield_8_exists then

    -- Return Bitfield 8: Struct of 8 fields
    index, return_bitfield_8 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_8.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 9
  local return_bitfield_9 = nil

  local return_bitfield_9_exists = number_of_return_bitfields >= 9

  if return_bitfield_9_exists then

    -- Return Bitfield 9: Struct of 8 fields
    index, return_bitfield_9 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_9.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 10
  local return_bitfield_10 = nil

  local return_bitfield_10_exists = number_of_return_bitfields >= 10

  if return_bitfield_10_exists then

    -- Return Bitfield 10: Struct of 8 fields
    index, return_bitfield_10 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_10.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 11
  local return_bitfield_11 = nil

  local return_bitfield_11_exists = number_of_return_bitfields >= 11

  if return_bitfield_11_exists then

    -- Return Bitfield 11: Struct of 8 fields
    index, return_bitfield_11 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_11.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 12
  local return_bitfield_12 = nil

  local return_bitfield_12_exists = number_of_return_bitfields >= 12

  if return_bitfield_12_exists then

    -- Return Bitfield 12: Struct of 8 fields
    index, return_bitfield_12 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_12.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 13
  local return_bitfield_13 = nil

  local return_bitfield_13_exists = number_of_return_bitfields >= 13

  if return_bitfield_13_exists then

    -- Return Bitfield 13: Struct of 8 fields
    index, return_bitfield_13 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_13.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 14
  local return_bitfield_14 = nil

  local return_bitfield_14_exists = number_of_return_bitfields >= 14

  if return_bitfield_14_exists then

    -- Return Bitfield 14: Struct of 8 fields
    index, return_bitfield_14 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_14.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 15
  local return_bitfield_15 = nil

  local return_bitfield_15_exists = number_of_return_bitfields >= 15

  if return_bitfield_15_exists then

    -- Return Bitfield 15: Struct of 8 fields
    index, return_bitfield_15 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_15.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 16
  local return_bitfield_16 = nil

  local return_bitfield_16_exists = number_of_return_bitfields >= 16

  if return_bitfield_16_exists then

    -- Return Bitfield 16: Struct of 8 fields
    index, return_bitfield_16 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_16.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 17
  local return_bitfield_17 = nil

  local return_bitfield_17_exists = number_of_return_bitfields >= 17

  if return_bitfield_17_exists then

    -- Return Bitfield 17: Struct of 8 fields
    index, return_bitfield_17 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_17.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 18
  local return_bitfield_18 = nil

  local return_bitfield_18_exists = number_of_return_bitfields >= 18

  if return_bitfield_18_exists then

    -- Return Bitfield 18: Struct of 8 fields
    index, return_bitfield_18 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_18.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 19
  local return_bitfield_19 = nil

  local return_bitfield_19_exists = number_of_return_bitfields >= 19

  if return_bitfield_19_exists then

    -- Return Bitfield 19: Struct of 8 fields
    index, return_bitfield_19 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_19.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: User Modify Rejected Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.user_modify_rejected_message.dissect = function(buffer, offset, packet, parent, size_of_user_modify_rejected_message)
  local size_of_user_modify_rejected_message = cboe_edgxequities_binaryorderentry_boe_v2_4_55.user_modify_rejected_message.size(buffer, offset)
  local index = offset + size_of_user_modify_rejected_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.user_modify_rejected_message, buffer(offset, 0))
    local current = cboe_edgxequities_binaryorderentry_boe_v2_4_55.user_modify_rejected_message.fields(buffer, offset, packet, parent, size_of_user_modify_rejected_message)
    tree.set_len(parent, size_of_user_modify_rejected_message)
    local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.user_modify_rejected_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.user_modify_rejected_message.fields(buffer, offset, packet, parent, size_of_user_modify_rejected_message)

    return index
  end
end

-- ***********************************************************************
-- Order Restated Message: Order Restated messages are sent to inform the Member that an order has
-- been asynchronously modified for some reason without an explicit Modify Order message request
-- having been sent.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_restated_message = {}

-- Read runtime size of: Order Restated Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_restated_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 8, 2):le_uint()

  return message_length - 8
end

-- Display: Order Restated Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_restated_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Restated Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_restated_message.fields = function(buffer, offset, packet, parent, size_of_order_restated_message)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_edgxequities_binaryorderentry_boe_v2_4_55.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_id.dissect(buffer, index, packet, parent)

  -- Restatement Reason: Alphanumeric
  index, restatement_reason = cboe_edgxequities_binaryorderentry_boe_v2_4_55.restatement_reason.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary
  if show.padding then
    index, reserved_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.size
  end

  -- Number Of Return Bitfields: Binary
  index, number_of_return_bitfields = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_return_bitfields.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Return Bitfield 1
  local return_bitfield_1 = nil

  local return_bitfield_1_exists = number_of_return_bitfields >= 1

  if return_bitfield_1_exists then

    -- Return Bitfield 1: Struct of 8 fields
    index, return_bitfield_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_1.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 2
  local return_bitfield_2 = nil

  local return_bitfield_2_exists = number_of_return_bitfields >= 2

  if return_bitfield_2_exists then

    -- Return Bitfield 2: Struct of 8 fields
    index, return_bitfield_2 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_2.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 3
  local return_bitfield_3 = nil

  local return_bitfield_3_exists = number_of_return_bitfields >= 3

  if return_bitfield_3_exists then

    -- Return Bitfield 3: Struct of 8 fields
    index, return_bitfield_3 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_3.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 4
  local return_bitfield_4 = nil

  local return_bitfield_4_exists = number_of_return_bitfields >= 4

  if return_bitfield_4_exists then

    -- Return Bitfield 4: Struct of 8 fields
    index, return_bitfield_4 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_4.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 5
  local return_bitfield_5 = nil

  local return_bitfield_5_exists = number_of_return_bitfields >= 5

  if return_bitfield_5_exists then

    -- Return Bitfield 5: Struct of 8 fields
    index, return_bitfield_5 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_5.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 6
  local return_bitfield_6 = nil

  local return_bitfield_6_exists = number_of_return_bitfields >= 6

  if return_bitfield_6_exists then

    -- Return Bitfield 6: Struct of 8 fields
    index, return_bitfield_6 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_6.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 7
  local return_bitfield_7 = nil

  local return_bitfield_7_exists = number_of_return_bitfields >= 7

  if return_bitfield_7_exists then

    -- Return Bitfield 7: Struct of 8 fields
    index, return_bitfield_7 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_7.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 8
  local return_bitfield_8 = nil

  local return_bitfield_8_exists = number_of_return_bitfields >= 8

  if return_bitfield_8_exists then

    -- Return Bitfield 8: Struct of 8 fields
    index, return_bitfield_8 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_8.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 9
  local return_bitfield_9 = nil

  local return_bitfield_9_exists = number_of_return_bitfields >= 9

  if return_bitfield_9_exists then

    -- Return Bitfield 9: Struct of 8 fields
    index, return_bitfield_9 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_9.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 10
  local return_bitfield_10 = nil

  local return_bitfield_10_exists = number_of_return_bitfields >= 10

  if return_bitfield_10_exists then

    -- Return Bitfield 10: Struct of 8 fields
    index, return_bitfield_10 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_10.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 11
  local return_bitfield_11 = nil

  local return_bitfield_11_exists = number_of_return_bitfields >= 11

  if return_bitfield_11_exists then

    -- Return Bitfield 11: Struct of 8 fields
    index, return_bitfield_11 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_11.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 12
  local return_bitfield_12 = nil

  local return_bitfield_12_exists = number_of_return_bitfields >= 12

  if return_bitfield_12_exists then

    -- Return Bitfield 12: Struct of 8 fields
    index, return_bitfield_12 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_12.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 13
  local return_bitfield_13 = nil

  local return_bitfield_13_exists = number_of_return_bitfields >= 13

  if return_bitfield_13_exists then

    -- Return Bitfield 13: Struct of 8 fields
    index, return_bitfield_13 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_13.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 14
  local return_bitfield_14 = nil

  local return_bitfield_14_exists = number_of_return_bitfields >= 14

  if return_bitfield_14_exists then

    -- Return Bitfield 14: Struct of 8 fields
    index, return_bitfield_14 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_14.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 15
  local return_bitfield_15 = nil

  local return_bitfield_15_exists = number_of_return_bitfields >= 15

  if return_bitfield_15_exists then

    -- Return Bitfield 15: Struct of 8 fields
    index, return_bitfield_15 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_15.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 16
  local return_bitfield_16 = nil

  local return_bitfield_16_exists = number_of_return_bitfields >= 16

  if return_bitfield_16_exists then

    -- Return Bitfield 16: Struct of 8 fields
    index, return_bitfield_16 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_16.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 17
  local return_bitfield_17 = nil

  local return_bitfield_17_exists = number_of_return_bitfields >= 17

  if return_bitfield_17_exists then

    -- Return Bitfield 17: Struct of 8 fields
    index, return_bitfield_17 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_17.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 18
  local return_bitfield_18 = nil

  local return_bitfield_18_exists = number_of_return_bitfields >= 18

  if return_bitfield_18_exists then

    -- Return Bitfield 18: Struct of 8 fields
    index, return_bitfield_18 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_18.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 19
  local return_bitfield_19 = nil

  local return_bitfield_19_exists = number_of_return_bitfields >= 19

  if return_bitfield_19_exists then

    -- Return Bitfield 19: Struct of 8 fields
    index, return_bitfield_19 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_19.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Side
  local side = nil

  local side_exists = number_of_return_bitfields >= 1 and bit.band(return_bitfield_1, 0x01) > 0

  if side_exists then
    index, side = cboe_edgxequities_binaryorderentry_boe_v2_4_55.side.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Peg Difference
  local peg_difference = nil

  local peg_difference_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x02), 1) > 0

  if peg_difference_exists then
    index, peg_difference = cboe_edgxequities_binaryorderentry_boe_v2_4_55.peg_difference.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Price
  local price = nil

  local price_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x04), 2) > 0

  if price_exists then
    index, price = cboe_edgxequities_binaryorderentry_boe_v2_4_55.price.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Exec Inst
  local exec_inst = nil

  local exec_inst_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x08), 3) > 0

  if exec_inst_exists then
    index, exec_inst = cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_inst.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Ord Type
  local ord_type = nil

  local ord_type_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x10), 4) > 0

  if ord_type_exists then
    index, ord_type = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ord_type.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Time In Force
  local time_in_force = nil

  local time_in_force_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x20), 5) > 0

  if time_in_force_exists then
    index, time_in_force = cboe_edgxequities_binaryorderentry_boe_v2_4_55.time_in_force.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Min Qty
  local min_qty = nil

  local min_qty_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x40), 6) > 0

  if min_qty_exists then
    index, min_qty = cboe_edgxequities_binaryorderentry_boe_v2_4_55.min_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Symbol
  local symbol = nil

  local symbol_exists = number_of_return_bitfields >= 2 and bit.band(return_bitfield_2, 0x01) > 0

  if symbol_exists then
    index, symbol = cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Symbol Sfx
  local symbol_sfx = nil

  local symbol_sfx_exists = number_of_return_bitfields >= 2 and bit.rshift(bit.band(return_bitfield_2, 0x02), 1) > 0

  if symbol_sfx_exists then
    index, symbol_sfx = cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol_sfx.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Capacity
  local capacity = nil

  local capacity_exists = number_of_return_bitfields >= 2 and bit.rshift(bit.band(return_bitfield_2, 0x40), 6) > 0

  if capacity_exists then
    index, capacity = cboe_edgxequities_binaryorderentry_boe_v2_4_55.capacity.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Account
  local account = nil

  local account_exists = number_of_return_bitfields >= 3 and bit.band(return_bitfield_3, 0x01) > 0

  if account_exists then
    index, account = cboe_edgxequities_binaryorderentry_boe_v2_4_55.account.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Clearing Firm
  local clearing_firm = nil

  local clearing_firm_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x02), 1) > 0

  if clearing_firm_exists then
    index, clearing_firm = cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_firm.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Clearing Account
  local clearing_account = nil

  local clearing_account_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x04), 2) > 0

  if clearing_account_exists then
    index, clearing_account = cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_account.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Display Indicator
  local display_indicator = nil

  local display_indicator_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x08), 3) > 0

  if display_indicator_exists then
    index, display_indicator = cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_indicator.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Max Floor
  local max_floor = nil

  local max_floor_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x10), 4) > 0

  if max_floor_exists then
    index, max_floor = cboe_edgxequities_binaryorderentry_boe_v2_4_55.max_floor.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Discretion Amount
  local discretion_amount = nil

  local discretion_amount_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x20), 5) > 0

  if discretion_amount_exists then
    index, discretion_amount = cboe_edgxequities_binaryorderentry_boe_v2_4_55.discretion_amount.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Order Qty
  local order_qty = nil

  local order_qty_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x40), 6) > 0

  if order_qty_exists then
    index, order_qty = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Prevent Match
  local prevent_match = nil

  local prevent_match_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x80), 7) > 0

  if prevent_match_exists then
    index, prevent_match = cboe_edgxequities_binaryorderentry_boe_v2_4_55.prevent_match.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Orig Cl Ord Id
  local orig_cl_ord_id = nil

  local orig_cl_ord_id_exists = number_of_return_bitfields >= 5 and bit.band(return_bitfield_5, 0x01) > 0

  if orig_cl_ord_id_exists then
    index, orig_cl_ord_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.orig_cl_ord_id.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Leaves Qty
  local leaves_qty = nil

  local leaves_qty_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x02), 1) > 0

  if leaves_qty_exists then
    index, leaves_qty = cboe_edgxequities_binaryorderentry_boe_v2_4_55.leaves_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Last Shares
  local last_shares = nil

  local last_shares_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x04), 2) > 0

  if last_shares_exists then
    index, last_shares = cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_shares.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Last Px
  local last_px = nil

  local last_px_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x08), 3) > 0

  if last_px_exists then
    index, last_px = cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_px.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Display Price
  local display_price = nil

  local display_price_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x10), 4) > 0

  if display_price_exists then
    index, display_price = cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_price.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Working Price
  local working_price = nil

  local working_price_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x20), 5) > 0

  if working_price_exists then
    index, working_price = cboe_edgxequities_binaryorderentry_boe_v2_4_55.working_price.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Base Liquidity Indicator
  local base_liquidity_indicator = nil

  local base_liquidity_indicator_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x40), 6) > 0

  if base_liquidity_indicator_exists then
    index, base_liquidity_indicator = cboe_edgxequities_binaryorderentry_boe_v2_4_55.base_liquidity_indicator.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Expire Time
  local expire_time = nil

  local expire_time_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x80), 7) > 0

  if expire_time_exists then
    index, expire_time = cboe_edgxequities_binaryorderentry_boe_v2_4_55.expire_time.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Secondary Order Id
  local secondary_order_id = nil

  local secondary_order_id_exists = number_of_return_bitfields >= 6 and bit.band(return_bitfield_6, 0x01) > 0

  if secondary_order_id_exists then
    index, secondary_order_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.secondary_order_id.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Attributed Quote
  local attributed_quote = nil

  local attributed_quote_exists = number_of_return_bitfields >= 6 and bit.rshift(bit.band(return_bitfield_6, 0x08), 3) > 0

  if attributed_quote_exists then
    index, attributed_quote = cboe_edgxequities_binaryorderentry_boe_v2_4_55.attributed_quote.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Ext Exec Inst
  local ext_exec_inst = nil

  local ext_exec_inst_exists = number_of_return_bitfields >= 6 and bit.rshift(bit.band(return_bitfield_6, 0x10), 4) > 0

  if ext_exec_inst_exists then
    index, ext_exec_inst = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ext_exec_inst.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Echo Text
  local echo_text = nil

  local echo_text_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x02), 1) > 0

  if echo_text_exists then
    index, echo_text = cboe_edgxequities_binaryorderentry_boe_v2_4_55.echo_text.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Stop Px
  local stop_px = nil

  local stop_px_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x04), 2) > 0

  if stop_px_exists then
    index, stop_px = cboe_edgxequities_binaryorderentry_boe_v2_4_55.stop_px.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Routing Inst
  local routing_inst = nil

  local routing_inst_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x08), 3) > 0

  if routing_inst_exists then
    index, routing_inst = cboe_edgxequities_binaryorderentry_boe_v2_4_55.routing_inst.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Rout Strategy
  local rout_strategy = nil

  local rout_strategy_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x10), 4) > 0

  if rout_strategy_exists then
    index, rout_strategy = cboe_edgxequities_binaryorderentry_boe_v2_4_55.rout_strategy.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Route Delivery Method
  local route_delivery_method = nil

  local route_delivery_method_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x20), 5) > 0

  if route_delivery_method_exists then
    index, route_delivery_method = cboe_edgxequities_binaryorderentry_boe_v2_4_55.route_delivery_method.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Ex Destination
  local ex_destination = nil

  local ex_destination_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x40), 6) > 0

  if ex_destination_exists then
    index, ex_destination = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ex_destination.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Cmc Match Qty
  local cmc_match_qty = nil

  local cmc_match_qty_exists = number_of_return_bitfields >= 19 and bit.rshift(bit.band(return_bitfield_19, 0x20), 5) > 0

  if cmc_match_qty_exists then
    index, cmc_match_qty = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cmc_match_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Step Up Amount
  local step_up_amount = nil

  local step_up_amount_exists = number_of_return_bitfields >= 19 and bit.rshift(bit.band(return_bitfield_19, 0x40), 6) > 0

  if step_up_amount_exists then
    index, step_up_amount = cboe_edgxequities_binaryorderentry_boe_v2_4_55.step_up_amount.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Order Restated Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_restated_message.dissect = function(buffer, offset, packet, parent, size_of_order_restated_message)
  local size_of_order_restated_message = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_restated_message.size(buffer, offset)
  local index = offset + size_of_order_restated_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.order_restated_message, buffer(offset, 0))
    local current = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_restated_message.fields(buffer, offset, packet, parent, size_of_order_restated_message)
    tree.set_len(parent, size_of_order_restated_message)
    local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_restated_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_restated_message.fields(buffer, offset, packet, parent, size_of_order_restated_message)

    return index
  end
end

-- ***********************************************************************
-- Order Modified Message: Order Modified messages are sent in response to a Modify Request to
-- indicate that the order has been successfully modified.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_modified_message = {}

-- Read runtime size of: Order Modified Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_modified_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 8, 2):le_uint()

  return message_length - 8
end

-- Display: Order Modified Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_modified_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modified Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_modified_message.fields = function(buffer, offset, packet, parent, size_of_order_modified_message)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_edgxequities_binaryorderentry_boe_v2_4_55.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary
  if show.padding then
    index, reserved_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.size
  end

  -- Number Of Return Bitfields: Binary
  index, number_of_return_bitfields = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_return_bitfields.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Return Bitfield 1
  local return_bitfield_1 = nil

  local return_bitfield_1_exists = number_of_return_bitfields >= 1

  if return_bitfield_1_exists then

    -- Return Bitfield 1: Struct of 8 fields
    index, return_bitfield_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_1.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 2
  local return_bitfield_2 = nil

  local return_bitfield_2_exists = number_of_return_bitfields >= 2

  if return_bitfield_2_exists then

    -- Return Bitfield 2: Struct of 8 fields
    index, return_bitfield_2 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_2.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 3
  local return_bitfield_3 = nil

  local return_bitfield_3_exists = number_of_return_bitfields >= 3

  if return_bitfield_3_exists then

    -- Return Bitfield 3: Struct of 8 fields
    index, return_bitfield_3 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_3.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 4
  local return_bitfield_4 = nil

  local return_bitfield_4_exists = number_of_return_bitfields >= 4

  if return_bitfield_4_exists then

    -- Return Bitfield 4: Struct of 8 fields
    index, return_bitfield_4 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_4.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 5
  local return_bitfield_5 = nil

  local return_bitfield_5_exists = number_of_return_bitfields >= 5

  if return_bitfield_5_exists then

    -- Return Bitfield 5: Struct of 8 fields
    index, return_bitfield_5 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_5.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 6
  local return_bitfield_6 = nil

  local return_bitfield_6_exists = number_of_return_bitfields >= 6

  if return_bitfield_6_exists then

    -- Return Bitfield 6: Struct of 8 fields
    index, return_bitfield_6 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_6.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 7
  local return_bitfield_7 = nil

  local return_bitfield_7_exists = number_of_return_bitfields >= 7

  if return_bitfield_7_exists then

    -- Return Bitfield 7: Struct of 8 fields
    index, return_bitfield_7 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_7.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 8
  local return_bitfield_8 = nil

  local return_bitfield_8_exists = number_of_return_bitfields >= 8

  if return_bitfield_8_exists then

    -- Return Bitfield 8: Struct of 8 fields
    index, return_bitfield_8 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_8.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 9
  local return_bitfield_9 = nil

  local return_bitfield_9_exists = number_of_return_bitfields >= 9

  if return_bitfield_9_exists then

    -- Return Bitfield 9: Struct of 8 fields
    index, return_bitfield_9 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_9.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 10
  local return_bitfield_10 = nil

  local return_bitfield_10_exists = number_of_return_bitfields >= 10

  if return_bitfield_10_exists then

    -- Return Bitfield 10: Struct of 8 fields
    index, return_bitfield_10 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_10.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 11
  local return_bitfield_11 = nil

  local return_bitfield_11_exists = number_of_return_bitfields >= 11

  if return_bitfield_11_exists then

    -- Return Bitfield 11: Struct of 8 fields
    index, return_bitfield_11 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_11.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 12
  local return_bitfield_12 = nil

  local return_bitfield_12_exists = number_of_return_bitfields >= 12

  if return_bitfield_12_exists then

    -- Return Bitfield 12: Struct of 8 fields
    index, return_bitfield_12 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_12.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 13
  local return_bitfield_13 = nil

  local return_bitfield_13_exists = number_of_return_bitfields >= 13

  if return_bitfield_13_exists then

    -- Return Bitfield 13: Struct of 8 fields
    index, return_bitfield_13 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_13.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 14
  local return_bitfield_14 = nil

  local return_bitfield_14_exists = number_of_return_bitfields >= 14

  if return_bitfield_14_exists then

    -- Return Bitfield 14: Struct of 8 fields
    index, return_bitfield_14 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_14.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 15
  local return_bitfield_15 = nil

  local return_bitfield_15_exists = number_of_return_bitfields >= 15

  if return_bitfield_15_exists then

    -- Return Bitfield 15: Struct of 8 fields
    index, return_bitfield_15 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_15.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 16
  local return_bitfield_16 = nil

  local return_bitfield_16_exists = number_of_return_bitfields >= 16

  if return_bitfield_16_exists then

    -- Return Bitfield 16: Struct of 8 fields
    index, return_bitfield_16 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_16.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 17
  local return_bitfield_17 = nil

  local return_bitfield_17_exists = number_of_return_bitfields >= 17

  if return_bitfield_17_exists then

    -- Return Bitfield 17: Struct of 8 fields
    index, return_bitfield_17 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_17.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 18
  local return_bitfield_18 = nil

  local return_bitfield_18_exists = number_of_return_bitfields >= 18

  if return_bitfield_18_exists then

    -- Return Bitfield 18: Struct of 8 fields
    index, return_bitfield_18 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_18.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 19
  local return_bitfield_19 = nil

  local return_bitfield_19_exists = number_of_return_bitfields >= 19

  if return_bitfield_19_exists then

    -- Return Bitfield 19: Struct of 8 fields
    index, return_bitfield_19 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_19.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Side
  local side = nil

  local side_exists = number_of_return_bitfields >= 1 and bit.band(return_bitfield_1, 0x01) > 0

  if side_exists then
    index, side = cboe_edgxequities_binaryorderentry_boe_v2_4_55.side.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Peg Difference
  local peg_difference = nil

  local peg_difference_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x02), 1) > 0

  if peg_difference_exists then
    index, peg_difference = cboe_edgxequities_binaryorderentry_boe_v2_4_55.peg_difference.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Price
  local price = nil

  local price_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x04), 2) > 0

  if price_exists then
    index, price = cboe_edgxequities_binaryorderentry_boe_v2_4_55.price.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Exec Inst
  local exec_inst = nil

  local exec_inst_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x08), 3) > 0

  if exec_inst_exists then
    index, exec_inst = cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_inst.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Ord Type
  local ord_type = nil

  local ord_type_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x10), 4) > 0

  if ord_type_exists then
    index, ord_type = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ord_type.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Time In Force
  local time_in_force = nil

  local time_in_force_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x20), 5) > 0

  if time_in_force_exists then
    index, time_in_force = cboe_edgxequities_binaryorderentry_boe_v2_4_55.time_in_force.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Min Qty
  local min_qty = nil

  local min_qty_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x40), 6) > 0

  if min_qty_exists then
    index, min_qty = cboe_edgxequities_binaryorderentry_boe_v2_4_55.min_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Symbol
  local symbol = nil

  local symbol_exists = number_of_return_bitfields >= 2 and bit.band(return_bitfield_2, 0x01) > 0

  if symbol_exists then
    index, symbol = cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Symbol Sfx
  local symbol_sfx = nil

  local symbol_sfx_exists = number_of_return_bitfields >= 2 and bit.rshift(bit.band(return_bitfield_2, 0x02), 1) > 0

  if symbol_sfx_exists then
    index, symbol_sfx = cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol_sfx.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Account
  local account = nil

  local account_exists = number_of_return_bitfields >= 3 and bit.band(return_bitfield_3, 0x01) > 0

  if account_exists then
    index, account = cboe_edgxequities_binaryorderentry_boe_v2_4_55.account.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Clearing Firm
  local clearing_firm = nil

  local clearing_firm_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x02), 1) > 0

  if clearing_firm_exists then
    index, clearing_firm = cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_firm.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Clearing Account
  local clearing_account = nil

  local clearing_account_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x04), 2) > 0

  if clearing_account_exists then
    index, clearing_account = cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_account.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Display Indicator
  local display_indicator = nil

  local display_indicator_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x08), 3) > 0

  if display_indicator_exists then
    index, display_indicator = cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_indicator.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Max Floor
  local max_floor = nil

  local max_floor_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x10), 4) > 0

  if max_floor_exists then
    index, max_floor = cboe_edgxequities_binaryorderentry_boe_v2_4_55.max_floor.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Discretion Amount
  local discretion_amount = nil

  local discretion_amount_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x20), 5) > 0

  if discretion_amount_exists then
    index, discretion_amount = cboe_edgxequities_binaryorderentry_boe_v2_4_55.discretion_amount.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Order Qty
  local order_qty = nil

  local order_qty_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x40), 6) > 0

  if order_qty_exists then
    index, order_qty = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Prevent Match
  local prevent_match = nil

  local prevent_match_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x80), 7) > 0

  if prevent_match_exists then
    index, prevent_match = cboe_edgxequities_binaryorderentry_boe_v2_4_55.prevent_match.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Orig Cl Ord Id
  local orig_cl_ord_id = nil

  local orig_cl_ord_id_exists = number_of_return_bitfields >= 5 and bit.band(return_bitfield_5, 0x01) > 0

  if orig_cl_ord_id_exists then
    index, orig_cl_ord_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.orig_cl_ord_id.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Leaves Qty
  local leaves_qty = nil

  local leaves_qty_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x02), 1) > 0

  if leaves_qty_exists then
    index, leaves_qty = cboe_edgxequities_binaryorderentry_boe_v2_4_55.leaves_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Last Shares
  local last_shares = nil

  local last_shares_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x04), 2) > 0

  if last_shares_exists then
    index, last_shares = cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_shares.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Last Px
  local last_px = nil

  local last_px_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x08), 3) > 0

  if last_px_exists then
    index, last_px = cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_px.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Display Price
  local display_price = nil

  local display_price_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x10), 4) > 0

  if display_price_exists then
    index, display_price = cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_price.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Working Price
  local working_price = nil

  local working_price_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x20), 5) > 0

  if working_price_exists then
    index, working_price = cboe_edgxequities_binaryorderentry_boe_v2_4_55.working_price.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Base Liquidity Indicator
  local base_liquidity_indicator = nil

  local base_liquidity_indicator_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x40), 6) > 0

  if base_liquidity_indicator_exists then
    index, base_liquidity_indicator = cboe_edgxequities_binaryorderentry_boe_v2_4_55.base_liquidity_indicator.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Expire Time
  local expire_time = nil

  local expire_time_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x80), 7) > 0

  if expire_time_exists then
    index, expire_time = cboe_edgxequities_binaryorderentry_boe_v2_4_55.expire_time.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Secondary Order Id
  local secondary_order_id = nil

  local secondary_order_id_exists = number_of_return_bitfields >= 6 and bit.band(return_bitfield_6, 0x01) > 0

  if secondary_order_id_exists then
    index, secondary_order_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.secondary_order_id.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Attributed Quote
  local attributed_quote = nil

  local attributed_quote_exists = number_of_return_bitfields >= 6 and bit.rshift(bit.band(return_bitfield_6, 0x08), 3) > 0

  if attributed_quote_exists then
    index, attributed_quote = cboe_edgxequities_binaryorderentry_boe_v2_4_55.attributed_quote.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Ext Exec Inst
  local ext_exec_inst = nil

  local ext_exec_inst_exists = number_of_return_bitfields >= 6 and bit.rshift(bit.band(return_bitfield_6, 0x10), 4) > 0

  if ext_exec_inst_exists then
    index, ext_exec_inst = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ext_exec_inst.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Echo Text
  local echo_text = nil

  local echo_text_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x02), 1) > 0

  if echo_text_exists then
    index, echo_text = cboe_edgxequities_binaryorderentry_boe_v2_4_55.echo_text.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Stop Px
  local stop_px = nil

  local stop_px_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x04), 2) > 0

  if stop_px_exists then
    index, stop_px = cboe_edgxequities_binaryorderentry_boe_v2_4_55.stop_px.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Routing Inst
  local routing_inst = nil

  local routing_inst_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x08), 3) > 0

  if routing_inst_exists then
    index, routing_inst = cboe_edgxequities_binaryorderentry_boe_v2_4_55.routing_inst.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Rout Strategy
  local rout_strategy = nil

  local rout_strategy_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x10), 4) > 0

  if rout_strategy_exists then
    index, rout_strategy = cboe_edgxequities_binaryorderentry_boe_v2_4_55.rout_strategy.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Route Delivery Method
  local route_delivery_method = nil

  local route_delivery_method_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x20), 5) > 0

  if route_delivery_method_exists then
    index, route_delivery_method = cboe_edgxequities_binaryorderentry_boe_v2_4_55.route_delivery_method.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Ex Destination
  local ex_destination = nil

  local ex_destination_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x40), 6) > 0

  if ex_destination_exists then
    index, ex_destination = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ex_destination.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Cross Trade Flag
  local cross_trade_flag = nil

  local cross_trade_flag_exists = number_of_return_bitfields >= 18 and bit.rshift(bit.band(return_bitfield_18, 0x08), 3) > 0

  if cross_trade_flag_exists then
    index, cross_trade_flag = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cross_trade_flag.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Locate Broker
  local locate_broker = nil

  local locate_broker_exists = number_of_return_bitfields >= 18 and bit.rshift(bit.band(return_bitfield_18, 0x40), 6) > 0

  if locate_broker_exists then
    index, locate_broker = cboe_edgxequities_binaryorderentry_boe_v2_4_55.locate_broker.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Order Modified Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_modified_message.dissect = function(buffer, offset, packet, parent, size_of_order_modified_message)
  local size_of_order_modified_message = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_modified_message.size(buffer, offset)
  local index = offset + size_of_order_modified_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.order_modified_message, buffer(offset, 0))
    local current = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_modified_message.fields(buffer, offset, packet, parent, size_of_order_modified_message)
    tree.set_len(parent, size_of_order_modified_message)
    local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_modified_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_modified_message.fields(buffer, offset, packet, parent, size_of_order_modified_message)

    return index
  end
end

-- ***********************************************************************
-- Order Rejected Message: Order Rejected messages are sent in response to a New Order message which
-- must be rejected. This message corresponds to a FIX Execution Report with ExecType (150) = 8
-- (Rejected). Order Rejected messages are unsequenced.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_rejected_message = {}

-- Read runtime size of: Order Rejected Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_rejected_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 8, 2):le_uint()

  return message_length - 8
end

-- Display: Order Rejected Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Rejected Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_rejected_message.fields = function(buffer, offset, packet, parent, size_of_order_rejected_message)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_edgxequities_binaryorderentry_boe_v2_4_55.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Reject Reason: Text
  index, order_reject_reason = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_reject_reason.dissect(buffer, index, packet, parent)

  -- Text: Text
  index, text = cboe_edgxequities_binaryorderentry_boe_v2_4_55.text.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary
  if show.padding then
    index, reserved_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.size
  end

  -- Number Of Return Bitfields: Binary
  index, number_of_return_bitfields = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_return_bitfields.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Return Bitfield 1
  local return_bitfield_1 = nil

  local return_bitfield_1_exists = number_of_return_bitfields >= 1

  if return_bitfield_1_exists then

    -- Return Bitfield 1: Struct of 8 fields
    index, return_bitfield_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_1.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 2
  local return_bitfield_2 = nil

  local return_bitfield_2_exists = number_of_return_bitfields >= 2

  if return_bitfield_2_exists then

    -- Return Bitfield 2: Struct of 8 fields
    index, return_bitfield_2 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_2.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 3
  local return_bitfield_3 = nil

  local return_bitfield_3_exists = number_of_return_bitfields >= 3

  if return_bitfield_3_exists then

    -- Return Bitfield 3: Struct of 8 fields
    index, return_bitfield_3 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_3.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 4
  local return_bitfield_4 = nil

  local return_bitfield_4_exists = number_of_return_bitfields >= 4

  if return_bitfield_4_exists then

    -- Return Bitfield 4: Struct of 8 fields
    index, return_bitfield_4 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_4.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 5
  local return_bitfield_5 = nil

  local return_bitfield_5_exists = number_of_return_bitfields >= 5

  if return_bitfield_5_exists then

    -- Return Bitfield 5: Struct of 8 fields
    index, return_bitfield_5 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_5.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 6
  local return_bitfield_6 = nil

  local return_bitfield_6_exists = number_of_return_bitfields >= 6

  if return_bitfield_6_exists then

    -- Return Bitfield 6: Struct of 8 fields
    index, return_bitfield_6 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_6.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 7
  local return_bitfield_7 = nil

  local return_bitfield_7_exists = number_of_return_bitfields >= 7

  if return_bitfield_7_exists then

    -- Return Bitfield 7: Struct of 8 fields
    index, return_bitfield_7 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_7.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 8
  local return_bitfield_8 = nil

  local return_bitfield_8_exists = number_of_return_bitfields >= 8

  if return_bitfield_8_exists then

    -- Return Bitfield 8: Struct of 8 fields
    index, return_bitfield_8 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_8.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 9
  local return_bitfield_9 = nil

  local return_bitfield_9_exists = number_of_return_bitfields >= 9

  if return_bitfield_9_exists then

    -- Return Bitfield 9: Struct of 8 fields
    index, return_bitfield_9 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_9.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 10
  local return_bitfield_10 = nil

  local return_bitfield_10_exists = number_of_return_bitfields >= 10

  if return_bitfield_10_exists then

    -- Return Bitfield 10: Struct of 8 fields
    index, return_bitfield_10 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_10.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 11
  local return_bitfield_11 = nil

  local return_bitfield_11_exists = number_of_return_bitfields >= 11

  if return_bitfield_11_exists then

    -- Return Bitfield 11: Struct of 8 fields
    index, return_bitfield_11 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_11.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 12
  local return_bitfield_12 = nil

  local return_bitfield_12_exists = number_of_return_bitfields >= 12

  if return_bitfield_12_exists then

    -- Return Bitfield 12: Struct of 8 fields
    index, return_bitfield_12 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_12.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 13
  local return_bitfield_13 = nil

  local return_bitfield_13_exists = number_of_return_bitfields >= 13

  if return_bitfield_13_exists then

    -- Return Bitfield 13: Struct of 8 fields
    index, return_bitfield_13 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_13.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 14
  local return_bitfield_14 = nil

  local return_bitfield_14_exists = number_of_return_bitfields >= 14

  if return_bitfield_14_exists then

    -- Return Bitfield 14: Struct of 8 fields
    index, return_bitfield_14 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_14.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 15
  local return_bitfield_15 = nil

  local return_bitfield_15_exists = number_of_return_bitfields >= 15

  if return_bitfield_15_exists then

    -- Return Bitfield 15: Struct of 8 fields
    index, return_bitfield_15 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_15.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 16
  local return_bitfield_16 = nil

  local return_bitfield_16_exists = number_of_return_bitfields >= 16

  if return_bitfield_16_exists then

    -- Return Bitfield 16: Struct of 8 fields
    index, return_bitfield_16 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_16.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 17
  local return_bitfield_17 = nil

  local return_bitfield_17_exists = number_of_return_bitfields >= 17

  if return_bitfield_17_exists then

    -- Return Bitfield 17: Struct of 8 fields
    index, return_bitfield_17 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_17.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 18
  local return_bitfield_18 = nil

  local return_bitfield_18_exists = number_of_return_bitfields >= 18

  if return_bitfield_18_exists then

    -- Return Bitfield 18: Struct of 8 fields
    index, return_bitfield_18 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_18.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 19
  local return_bitfield_19 = nil

  local return_bitfield_19_exists = number_of_return_bitfields >= 19

  if return_bitfield_19_exists then

    -- Return Bitfield 19: Struct of 8 fields
    index, return_bitfield_19 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_19.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Side
  local side = nil

  local side_exists = number_of_return_bitfields >= 1 and bit.band(return_bitfield_1, 0x01) > 0

  if side_exists then
    index, side = cboe_edgxequities_binaryorderentry_boe_v2_4_55.side.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Peg Difference
  local peg_difference = nil

  local peg_difference_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x02), 1) > 0

  if peg_difference_exists then
    index, peg_difference = cboe_edgxequities_binaryorderentry_boe_v2_4_55.peg_difference.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Price
  local price = nil

  local price_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x04), 2) > 0

  if price_exists then
    index, price = cboe_edgxequities_binaryorderentry_boe_v2_4_55.price.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Exec Inst
  local exec_inst = nil

  local exec_inst_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x08), 3) > 0

  if exec_inst_exists then
    index, exec_inst = cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_inst.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Ord Type
  local ord_type = nil

  local ord_type_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x10), 4) > 0

  if ord_type_exists then
    index, ord_type = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ord_type.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Time In Force
  local time_in_force = nil

  local time_in_force_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x20), 5) > 0

  if time_in_force_exists then
    index, time_in_force = cboe_edgxequities_binaryorderentry_boe_v2_4_55.time_in_force.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Min Qty
  local min_qty = nil

  local min_qty_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x40), 6) > 0

  if min_qty_exists then
    index, min_qty = cboe_edgxequities_binaryorderentry_boe_v2_4_55.min_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Symbol
  local symbol = nil

  local symbol_exists = number_of_return_bitfields >= 2 and bit.band(return_bitfield_2, 0x01) > 0

  if symbol_exists then
    index, symbol = cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Symbol Sfx
  local symbol_sfx = nil

  local symbol_sfx_exists = number_of_return_bitfields >= 2 and bit.rshift(bit.band(return_bitfield_2, 0x02), 1) > 0

  if symbol_sfx_exists then
    index, symbol_sfx = cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol_sfx.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Capacity
  local capacity = nil

  local capacity_exists = number_of_return_bitfields >= 2 and bit.rshift(bit.band(return_bitfield_2, 0x40), 6) > 0

  if capacity_exists then
    index, capacity = cboe_edgxequities_binaryorderentry_boe_v2_4_55.capacity.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Account
  local account = nil

  local account_exists = number_of_return_bitfields >= 3 and bit.band(return_bitfield_3, 0x01) > 0

  if account_exists then
    index, account = cboe_edgxequities_binaryorderentry_boe_v2_4_55.account.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Clearing Firm
  local clearing_firm = nil

  local clearing_firm_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x02), 1) > 0

  if clearing_firm_exists then
    index, clearing_firm = cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_firm.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Clearing Account
  local clearing_account = nil

  local clearing_account_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x04), 2) > 0

  if clearing_account_exists then
    index, clearing_account = cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_account.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Display Indicator
  local display_indicator = nil

  local display_indicator_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x08), 3) > 0

  if display_indicator_exists then
    index, display_indicator = cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_indicator.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Max Floor
  local max_floor = nil

  local max_floor_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x10), 4) > 0

  if max_floor_exists then
    index, max_floor = cboe_edgxequities_binaryorderentry_boe_v2_4_55.max_floor.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Discretion Amount
  local discretion_amount = nil

  local discretion_amount_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x20), 5) > 0

  if discretion_amount_exists then
    index, discretion_amount = cboe_edgxequities_binaryorderentry_boe_v2_4_55.discretion_amount.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Order Qty
  local order_qty = nil

  local order_qty_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x40), 6) > 0

  if order_qty_exists then
    index, order_qty = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Prevent Match
  local prevent_match = nil

  local prevent_match_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x80), 7) > 0

  if prevent_match_exists then
    index, prevent_match = cboe_edgxequities_binaryorderentry_boe_v2_4_55.prevent_match.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Secondary Order Id
  local secondary_order_id = nil

  local secondary_order_id_exists = number_of_return_bitfields >= 6 and bit.band(return_bitfield_6, 0x01) > 0

  if secondary_order_id_exists then
    index, secondary_order_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.secondary_order_id.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Attributed Quote
  local attributed_quote = nil

  local attributed_quote_exists = number_of_return_bitfields >= 6 and bit.rshift(bit.band(return_bitfield_6, 0x08), 3) > 0

  if attributed_quote_exists then
    index, attributed_quote = cboe_edgxequities_binaryorderentry_boe_v2_4_55.attributed_quote.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Ext Exec Inst
  local ext_exec_inst = nil

  local ext_exec_inst_exists = number_of_return_bitfields >= 6 and bit.rshift(bit.band(return_bitfield_6, 0x10), 4) > 0

  if ext_exec_inst_exists then
    index, ext_exec_inst = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ext_exec_inst.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Echo Text
  local echo_text = nil

  local echo_text_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x02), 1) > 0

  if echo_text_exists then
    index, echo_text = cboe_edgxequities_binaryorderentry_boe_v2_4_55.echo_text.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Stop Px
  local stop_px = nil

  local stop_px_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x04), 2) > 0

  if stop_px_exists then
    index, stop_px = cboe_edgxequities_binaryorderentry_boe_v2_4_55.stop_px.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Routing Inst
  local routing_inst = nil

  local routing_inst_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x08), 3) > 0

  if routing_inst_exists then
    index, routing_inst = cboe_edgxequities_binaryorderentry_boe_v2_4_55.routing_inst.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Rout Strategy
  local rout_strategy = nil

  local rout_strategy_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x10), 4) > 0

  if rout_strategy_exists then
    index, rout_strategy = cboe_edgxequities_binaryorderentry_boe_v2_4_55.rout_strategy.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Route Delivery Method
  local route_delivery_method = nil

  local route_delivery_method_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x20), 5) > 0

  if route_delivery_method_exists then
    index, route_delivery_method = cboe_edgxequities_binaryorderentry_boe_v2_4_55.route_delivery_method.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Ex Destination
  local ex_destination = nil

  local ex_destination_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x40), 6) > 0

  if ex_destination_exists then
    index, ex_destination = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ex_destination.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Order Rejected Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_rejected_message.dissect = function(buffer, offset, packet, parent, size_of_order_rejected_message)
  local size_of_order_rejected_message = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_rejected_message.size(buffer, offset)
  local index = offset + size_of_order_rejected_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.order_rejected_message, buffer(offset, 0))
    local current = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_rejected_message.fields(buffer, offset, packet, parent, size_of_order_rejected_message)
    tree.set_len(parent, size_of_order_rejected_message)
    local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_rejected_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_rejected_message.fields(buffer, offset, packet, parent, size_of_order_rejected_message)

    return index
  end
end

-- ***********************************************************************
-- Order Acknowledgment Message: Order Acknowledgment messages are sent in response to a New Order
-- message. The message corresponds to a FIX Execution Report with ExecType (150) = 0 (New).

cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_acknowledgment_message = {}

-- Read runtime size of: Order Acknowledgment Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_acknowledgment_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 8, 2):le_uint()

  return message_length - 8
end

-- Display: Order Acknowledgment Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_acknowledgment_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Acknowledgment Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_acknowledgment_message.fields = function(buffer, offset, packet, parent, size_of_order_acknowledgment_message)
  local index = offset

  -- Transaction Time: DateTime
  index, transaction_time = cboe_edgxequities_binaryorderentry_boe_v2_4_55.transaction_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: Binary
  if show.padding then
    index, reserved_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.size
  end

  -- Number Of Return Bitfields: Binary
  index, number_of_return_bitfields = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_return_bitfields.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Return Bitfield 1
  local return_bitfield_1 = nil

  local return_bitfield_1_exists = number_of_return_bitfields >= 1

  if return_bitfield_1_exists then

    -- Return Bitfield 1: Struct of 8 fields
    index, return_bitfield_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_1.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 2
  local return_bitfield_2 = nil

  local return_bitfield_2_exists = number_of_return_bitfields >= 2

  if return_bitfield_2_exists then

    -- Return Bitfield 2: Struct of 8 fields
    index, return_bitfield_2 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_2.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 3
  local return_bitfield_3 = nil

  local return_bitfield_3_exists = number_of_return_bitfields >= 3

  if return_bitfield_3_exists then

    -- Return Bitfield 3: Struct of 8 fields
    index, return_bitfield_3 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_3.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 4
  local return_bitfield_4 = nil

  local return_bitfield_4_exists = number_of_return_bitfields >= 4

  if return_bitfield_4_exists then

    -- Return Bitfield 4: Struct of 8 fields
    index, return_bitfield_4 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_4.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 5
  local return_bitfield_5 = nil

  local return_bitfield_5_exists = number_of_return_bitfields >= 5

  if return_bitfield_5_exists then

    -- Return Bitfield 5: Struct of 8 fields
    index, return_bitfield_5 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_5.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 6
  local return_bitfield_6 = nil

  local return_bitfield_6_exists = number_of_return_bitfields >= 6

  if return_bitfield_6_exists then

    -- Return Bitfield 6: Struct of 8 fields
    index, return_bitfield_6 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_6.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 7
  local return_bitfield_7 = nil

  local return_bitfield_7_exists = number_of_return_bitfields >= 7

  if return_bitfield_7_exists then

    -- Return Bitfield 7: Struct of 8 fields
    index, return_bitfield_7 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_7.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 8
  local return_bitfield_8 = nil

  local return_bitfield_8_exists = number_of_return_bitfields >= 8

  if return_bitfield_8_exists then

    -- Return Bitfield 8: Struct of 8 fields
    index, return_bitfield_8 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_8.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 9
  local return_bitfield_9 = nil

  local return_bitfield_9_exists = number_of_return_bitfields >= 9

  if return_bitfield_9_exists then

    -- Return Bitfield 9: Struct of 8 fields
    index, return_bitfield_9 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_9.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 10
  local return_bitfield_10 = nil

  local return_bitfield_10_exists = number_of_return_bitfields >= 10

  if return_bitfield_10_exists then

    -- Return Bitfield 10: Struct of 8 fields
    index, return_bitfield_10 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_10.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 11
  local return_bitfield_11 = nil

  local return_bitfield_11_exists = number_of_return_bitfields >= 11

  if return_bitfield_11_exists then

    -- Return Bitfield 11: Struct of 8 fields
    index, return_bitfield_11 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_11.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 12
  local return_bitfield_12 = nil

  local return_bitfield_12_exists = number_of_return_bitfields >= 12

  if return_bitfield_12_exists then

    -- Return Bitfield 12: Struct of 8 fields
    index, return_bitfield_12 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_12.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 13
  local return_bitfield_13 = nil

  local return_bitfield_13_exists = number_of_return_bitfields >= 13

  if return_bitfield_13_exists then

    -- Return Bitfield 13: Struct of 8 fields
    index, return_bitfield_13 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_13.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 14
  local return_bitfield_14 = nil

  local return_bitfield_14_exists = number_of_return_bitfields >= 14

  if return_bitfield_14_exists then

    -- Return Bitfield 14: Struct of 8 fields
    index, return_bitfield_14 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_14.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 15
  local return_bitfield_15 = nil

  local return_bitfield_15_exists = number_of_return_bitfields >= 15

  if return_bitfield_15_exists then

    -- Return Bitfield 15: Struct of 8 fields
    index, return_bitfield_15 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_15.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 16
  local return_bitfield_16 = nil

  local return_bitfield_16_exists = number_of_return_bitfields >= 16

  if return_bitfield_16_exists then

    -- Return Bitfield 16: Struct of 8 fields
    index, return_bitfield_16 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_16.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 17
  local return_bitfield_17 = nil

  local return_bitfield_17_exists = number_of_return_bitfields >= 17

  if return_bitfield_17_exists then

    -- Return Bitfield 17: Struct of 8 fields
    index, return_bitfield_17 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_17.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 18
  local return_bitfield_18 = nil

  local return_bitfield_18_exists = number_of_return_bitfields >= 18

  if return_bitfield_18_exists then

    -- Return Bitfield 18: Struct of 8 fields
    index, return_bitfield_18 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_18.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 19
  local return_bitfield_19 = nil

  local return_bitfield_19_exists = number_of_return_bitfields >= 19

  if return_bitfield_19_exists then

    -- Return Bitfield 19: Struct of 8 fields
    index, return_bitfield_19 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_19.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Side
  local side = nil

  local side_exists = number_of_return_bitfields >= 1 and bit.band(return_bitfield_1, 0x01) > 0

  if side_exists then
    index, side = cboe_edgxequities_binaryorderentry_boe_v2_4_55.side.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Peg Difference
  local peg_difference = nil

  local peg_difference_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x02), 1) > 0

  if peg_difference_exists then
    index, peg_difference = cboe_edgxequities_binaryorderentry_boe_v2_4_55.peg_difference.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Price
  local price = nil

  local price_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x04), 2) > 0

  if price_exists then
    index, price = cboe_edgxequities_binaryorderentry_boe_v2_4_55.price.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Exec Inst
  local exec_inst = nil

  local exec_inst_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x08), 3) > 0

  if exec_inst_exists then
    index, exec_inst = cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_inst.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Ord Type
  local ord_type = nil

  local ord_type_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x10), 4) > 0

  if ord_type_exists then
    index, ord_type = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ord_type.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Time In Force
  local time_in_force = nil

  local time_in_force_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x20), 5) > 0

  if time_in_force_exists then
    index, time_in_force = cboe_edgxequities_binaryorderentry_boe_v2_4_55.time_in_force.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Min Qty
  local min_qty = nil

  local min_qty_exists = number_of_return_bitfields >= 1 and bit.rshift(bit.band(return_bitfield_1, 0x40), 6) > 0

  if min_qty_exists then
    index, min_qty = cboe_edgxequities_binaryorderentry_boe_v2_4_55.min_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Symbol
  local symbol = nil

  local symbol_exists = number_of_return_bitfields >= 2 and bit.band(return_bitfield_2, 0x01) > 0

  if symbol_exists then
    index, symbol = cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Symbol Sfx
  local symbol_sfx = nil

  local symbol_sfx_exists = number_of_return_bitfields >= 2 and bit.rshift(bit.band(return_bitfield_2, 0x02), 1) > 0

  if symbol_sfx_exists then
    index, symbol_sfx = cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol_sfx.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Capacity
  local capacity = nil

  local capacity_exists = number_of_return_bitfields >= 2 and bit.rshift(bit.band(return_bitfield_2, 0x40), 6) > 0

  if capacity_exists then
    index, capacity = cboe_edgxequities_binaryorderentry_boe_v2_4_55.capacity.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Account
  local account = nil

  local account_exists = number_of_return_bitfields >= 3 and bit.band(return_bitfield_3, 0x01) > 0

  if account_exists then
    index, account = cboe_edgxequities_binaryorderentry_boe_v2_4_55.account.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Clearing Firm
  local clearing_firm = nil

  local clearing_firm_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x02), 1) > 0

  if clearing_firm_exists then
    index, clearing_firm = cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_firm.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Clearing Account
  local clearing_account = nil

  local clearing_account_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x04), 2) > 0

  if clearing_account_exists then
    index, clearing_account = cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_account.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Display Indicator
  local display_indicator = nil

  local display_indicator_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x08), 3) > 0

  if display_indicator_exists then
    index, display_indicator = cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_indicator.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Max Floor
  local max_floor = nil

  local max_floor_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x10), 4) > 0

  if max_floor_exists then
    index, max_floor = cboe_edgxequities_binaryorderentry_boe_v2_4_55.max_floor.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Discretion Amount
  local discretion_amount = nil

  local discretion_amount_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x20), 5) > 0

  if discretion_amount_exists then
    index, discretion_amount = cboe_edgxequities_binaryorderentry_boe_v2_4_55.discretion_amount.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Order Qty
  local order_qty = nil

  local order_qty_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x40), 6) > 0

  if order_qty_exists then
    index, order_qty = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Prevent Match
  local prevent_match = nil

  local prevent_match_exists = number_of_return_bitfields >= 3 and bit.rshift(bit.band(return_bitfield_3, 0x80), 7) > 0

  if prevent_match_exists then
    index, prevent_match = cboe_edgxequities_binaryorderentry_boe_v2_4_55.prevent_match.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Orig Cl Ord Id
  local orig_cl_ord_id = nil

  local orig_cl_ord_id_exists = number_of_return_bitfields >= 5 and bit.band(return_bitfield_5, 0x01) > 0

  if orig_cl_ord_id_exists then
    index, orig_cl_ord_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.orig_cl_ord_id.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Leaves Qty
  local leaves_qty = nil

  local leaves_qty_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x02), 1) > 0

  if leaves_qty_exists then
    index, leaves_qty = cboe_edgxequities_binaryorderentry_boe_v2_4_55.leaves_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Last Shares
  local last_shares = nil

  local last_shares_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x04), 2) > 0

  if last_shares_exists then
    index, last_shares = cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_shares.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Last Px
  local last_px = nil

  local last_px_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x08), 3) > 0

  if last_px_exists then
    index, last_px = cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_px.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Display Price
  local display_price = nil

  local display_price_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x10), 4) > 0

  if display_price_exists then
    index, display_price = cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_price.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Working Price
  local working_price = nil

  local working_price_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x20), 5) > 0

  if working_price_exists then
    index, working_price = cboe_edgxequities_binaryorderentry_boe_v2_4_55.working_price.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Base Liquidity Indicator
  local base_liquidity_indicator = nil

  local base_liquidity_indicator_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x40), 6) > 0

  if base_liquidity_indicator_exists then
    index, base_liquidity_indicator = cboe_edgxequities_binaryorderentry_boe_v2_4_55.base_liquidity_indicator.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Expire Time
  local expire_time = nil

  local expire_time_exists = number_of_return_bitfields >= 5 and bit.rshift(bit.band(return_bitfield_5, 0x80), 7) > 0

  if expire_time_exists then
    index, expire_time = cboe_edgxequities_binaryorderentry_boe_v2_4_55.expire_time.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Secondary Order Id
  local secondary_order_id = nil

  local secondary_order_id_exists = number_of_return_bitfields >= 6 and bit.band(return_bitfield_6, 0x01) > 0

  if secondary_order_id_exists then
    index, secondary_order_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.secondary_order_id.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Attributed Quote
  local attributed_quote = nil

  local attributed_quote_exists = number_of_return_bitfields >= 6 and bit.rshift(bit.band(return_bitfield_6, 0x08), 3) > 0

  if attributed_quote_exists then
    index, attributed_quote = cboe_edgxequities_binaryorderentry_boe_v2_4_55.attributed_quote.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Ext Exec Inst
  local ext_exec_inst = nil

  local ext_exec_inst_exists = number_of_return_bitfields >= 6 and bit.rshift(bit.band(return_bitfield_6, 0x10), 4) > 0

  if ext_exec_inst_exists then
    index, ext_exec_inst = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ext_exec_inst.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Sub Liquidity Indicator
  local sub_liquidity_indicator = nil

  local sub_liquidity_indicator_exists = number_of_return_bitfields >= 7 and bit.band(return_bitfield_7, 0x01) > 0

  if sub_liquidity_indicator_exists then
    index, sub_liquidity_indicator = cboe_edgxequities_binaryorderentry_boe_v2_4_55.sub_liquidity_indicator.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Echo Text
  local echo_text = nil

  local echo_text_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x02), 1) > 0

  if echo_text_exists then
    index, echo_text = cboe_edgxequities_binaryorderentry_boe_v2_4_55.echo_text.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Stop Px
  local stop_px = nil

  local stop_px_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x04), 2) > 0

  if stop_px_exists then
    index, stop_px = cboe_edgxequities_binaryorderentry_boe_v2_4_55.stop_px.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Routing Inst
  local routing_inst = nil

  local routing_inst_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x08), 3) > 0

  if routing_inst_exists then
    index, routing_inst = cboe_edgxequities_binaryorderentry_boe_v2_4_55.routing_inst.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Rout Strategy
  local rout_strategy = nil

  local rout_strategy_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x10), 4) > 0

  if rout_strategy_exists then
    index, rout_strategy = cboe_edgxequities_binaryorderentry_boe_v2_4_55.rout_strategy.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Route Delivery Method
  local route_delivery_method = nil

  local route_delivery_method_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x20), 5) > 0

  if route_delivery_method_exists then
    index, route_delivery_method = cboe_edgxequities_binaryorderentry_boe_v2_4_55.route_delivery_method.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Ex Destination
  local ex_destination = nil

  local ex_destination_exists = number_of_return_bitfields >= 8 and bit.rshift(bit.band(return_bitfield_8, 0x40), 6) > 0

  if ex_destination_exists then
    index, ex_destination = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ex_destination.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Cross Trade Flag
  local cross_trade_flag = nil

  local cross_trade_flag_exists = number_of_return_bitfields >= 18 and bit.rshift(bit.band(return_bitfield_18, 0x08), 3) > 0

  if cross_trade_flag_exists then
    index, cross_trade_flag = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cross_trade_flag.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Locate Broker
  local locate_broker = nil

  local locate_broker_exists = number_of_return_bitfields >= 18 and bit.rshift(bit.band(return_bitfield_18, 0x40), 6) > 0

  if locate_broker_exists then
    index, locate_broker = cboe_edgxequities_binaryorderentry_boe_v2_4_55.locate_broker.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Cmc Sessions
  local cmc_sessions = nil

  local cmc_sessions_exists = number_of_return_bitfields >= 19 and bit.rshift(bit.band(return_bitfield_19, 0x08), 3) > 0

  if cmc_sessions_exists then
    index, cmc_sessions = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cmc_sessions.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Step Up Amount
  local step_up_amount = nil

  local step_up_amount_exists = number_of_return_bitfields >= 19 and bit.rshift(bit.band(return_bitfield_19, 0x40), 6) > 0

  if step_up_amount_exists then
    index, step_up_amount = cboe_edgxequities_binaryorderentry_boe_v2_4_55.step_up_amount.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Order Acknowledgment Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_acknowledgment_message.dissect = function(buffer, offset, packet, parent, size_of_order_acknowledgment_message)
  local size_of_order_acknowledgment_message = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_acknowledgment_message.size(buffer, offset)
  local index = offset + size_of_order_acknowledgment_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.order_acknowledgment_message, buffer(offset, 0))
    local current = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_acknowledgment_message.fields(buffer, offset, packet, parent, size_of_order_acknowledgment_message)
    tree.set_len(parent, size_of_order_acknowledgment_message)
    local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_acknowledgment_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_acknowledgment_message.fields(buffer, offset, packet, parent, size_of_order_acknowledgment_message)

    return index
  end
end

-- ***********************************************************************
-- Risk Group I Ds: Repeating group stated RiskGroupIDCnt times.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_i_ds = {}

-- Size: Risk Group I Ds
cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_i_ds.size =
  cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_id.size

-- Display: Risk Group I Ds
cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_i_ds.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Risk Group I Ds
cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_i_ds.fields = function(buffer, offset, packet, parent, risk_group_i_ds_index)
  local index = offset

  -- Implicit Risk Group I Ds Index
  if risk_group_i_ds_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.risk_group_i_ds_index, risk_group_i_ds_index)
    tree.set_generated(iteration)
  end

  -- Risk Group Id: Binary
  index, risk_group_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Risk Group I Ds
cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_i_ds.dissect = function(buffer, offset, packet, parent, risk_group_i_ds_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.risk_group_i_ds, buffer(offset, 0))
    local index = cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_i_ds.fields(buffer, offset, packet, parent, risk_group_i_ds_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_i_ds.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_i_ds.fields(buffer, offset, packet, parent, risk_group_i_ds_index)
  end
end

-- ***********************************************************************
-- Purge Orders Bitfield 2: BitSet PurgeOrders byte 2.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_bitfield_2 = {}

-- Size: Purge Orders Bitfield 2
cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_bitfield_2.size = 1

-- Parse: Purge Orders Bitfield 2
cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_bitfield_2.parse = TvbRange.le_uint

-- Display: Purge Orders Bitfield 2
cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_bitfield_2.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Purge Orders Bitfield 2 Symbol flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Purge Orders Bitfield 2 Symbol"
  end
  -- Is Purge Orders Bitfield 2 Symbol Sfx flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Purge Orders Bitfield 2 Symbol Sfx"
  end
  -- Is Purge Orders Bitfield 2 Reserved 4 flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Purge Orders Bitfield 2 Reserved 4"
  end
  -- Is Purge Orders Bitfield 2 Reserved 8 flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Purge Orders Bitfield 2 Reserved 8"
  end
  -- Is Purge Orders Bitfield 2 Reserved 16 flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Purge Orders Bitfield 2 Reserved 16"
  end
  -- Is Purge Orders Bitfield 2 Reserved 32 flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Purge Orders Bitfield 2 Reserved 32"
  end
  -- Is Purge Orders Bitfield 2 Send Time flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Purge Orders Bitfield 2 Send Time"
  end
  -- Is Purge Orders Bitfield 2 Matching Unit flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Purge Orders Bitfield 2 Matching Unit"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Purge Orders Bitfield 2
cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_bitfield_2.bits = function(range, value, packet, parent)

  -- Purge Orders Bitfield 2 Symbol: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_2_symbol, range, value)

  -- Purge Orders Bitfield 2 Symbol Sfx: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_2_symbol_sfx, range, value)

  -- Purge Orders Bitfield 2 Reserved 4: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_2_reserved_4, range, value)

  -- Purge Orders Bitfield 2 Reserved 8: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_2_reserved_8, range, value)

  -- Purge Orders Bitfield 2 Reserved 16: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_2_reserved_16, range, value)

  -- Purge Orders Bitfield 2 Reserved 32: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_2_reserved_32, range, value)

  -- Purge Orders Bitfield 2 Send Time: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_2_send_time, range, value)

  -- Purge Orders Bitfield 2 Matching Unit: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_2_matching_unit, range, value)
end

-- Dissect: Purge Orders Bitfield 2
cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_bitfield_2.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_bitfield_2.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_bitfield_2.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_bitfield_2.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_2, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_bitfield_2.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Purge Orders Bitfield 1: BitSet PurgeOrders byte 1.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_bitfield_1 = {}

-- Size: Purge Orders Bitfield 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_bitfield_1.size = 1

-- Parse: Purge Orders Bitfield 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_bitfield_1.parse = TvbRange.le_uint

-- Display: Purge Orders Bitfield 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_bitfield_1.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Purge Orders Bitfield 1 Clearing Firm flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Purge Orders Bitfield 1 Clearing Firm"
  end
  -- Is Purge Orders Bitfield 1 Mass Cancel Lockout flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Purge Orders Bitfield 1 Mass Cancel Lockout"
  end
  -- Is Purge Orders Bitfield 1 Mass Cancel Inst flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Purge Orders Bitfield 1 Mass Cancel Inst"
  end
  -- Is Purge Orders Bitfield 1 Risk Root flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Purge Orders Bitfield 1 Risk Root"
  end
  -- Is Purge Orders Bitfield 1 Mass Cancel Id flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Purge Orders Bitfield 1 Mass Cancel Id"
  end
  -- Is Purge Orders Bitfield 1 Routing Firm Id flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Purge Orders Bitfield 1 Routing Firm Id"
  end
  -- Is Purge Orders Bitfield 1 Manual Order Indicator flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Purge Orders Bitfield 1 Manual Order Indicator"
  end
  -- Is Purge Orders Bitfield 1 Operator Id flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Purge Orders Bitfield 1 Operator Id"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Purge Orders Bitfield 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_bitfield_1.bits = function(range, value, packet, parent)

  -- Purge Orders Bitfield 1 Clearing Firm: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_1_clearing_firm, range, value)

  -- Purge Orders Bitfield 1 Mass Cancel Lockout: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_1_mass_cancel_lockout, range, value)

  -- Purge Orders Bitfield 1 Mass Cancel Inst: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_1_mass_cancel_inst, range, value)

  -- Purge Orders Bitfield 1 Risk Root: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_1_risk_root, range, value)

  -- Purge Orders Bitfield 1 Mass Cancel Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_1_mass_cancel_id, range, value)

  -- Purge Orders Bitfield 1 Routing Firm Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_1_routing_firm_id, range, value)

  -- Purge Orders Bitfield 1 Manual Order Indicator: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_1_manual_order_indicator, range, value)

  -- Purge Orders Bitfield 1 Operator Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_1_operator_id, range, value)
end

-- Dissect: Purge Orders Bitfield 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_bitfield_1.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_bitfield_1.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_bitfield_1.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_bitfield_1.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_bitfield_1, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_bitfield_1.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Purge Orders Message: Request to cancel a group of orders across all of the firm's sessions.
-- Purge Orders messages are only accepted on dedicated BOE Purge Ports.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_message = {}

-- Read runtime size of: Purge Orders Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 8, 2):le_uint()

  return message_length - 8
end

-- Display: Purge Orders Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Purge Orders Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_message.fields = function(buffer, offset, packet, parent, size_of_purge_orders_message)
  local index = offset

  -- Reserved 1: Binary
  if show.padding then
    index, reserved_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.reserved_1.size
  end

  -- Number Of Purge Orders Bitfields: Binary
  index, number_of_purge_orders_bitfields = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_purge_orders_bitfields.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Purge Orders Bitfield 1
  local purge_orders_bitfield_1 = nil

  local purge_orders_bitfield_1_exists = number_of_purge_orders_bitfields >= 1

  if purge_orders_bitfield_1_exists then

    -- Purge Orders Bitfield 1: Struct of 8 fields
    index, purge_orders_bitfield_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_bitfield_1.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Purge Orders Bitfield 2
  local purge_orders_bitfield_2 = nil

  local purge_orders_bitfield_2_exists = number_of_purge_orders_bitfields >= 2

  if purge_orders_bitfield_2_exists then

    -- Purge Orders Bitfield 2: Struct of 8 fields
    index, purge_orders_bitfield_2 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_bitfield_2.dissect(buffer, index, packet, parent)
  end

  -- Risk Group Id Cnt: Binary
  index, risk_group_id_cnt = cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_id_cnt.dissect(buffer, index, packet, parent)

  -- Repeating: Risk Group I Ds
  for risk_group_i_ds_index = 1, risk_group_id_cnt do
    index, risk_group_i_ds = cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_i_ds.dissect(buffer, index, packet, parent, risk_group_i_ds_index)
  end

  -- Runtime optional field: Clearing Firm
  local clearing_firm = nil

  local clearing_firm_exists = number_of_purge_orders_bitfields >= 1 and bit.band(purge_orders_bitfield_1, 0x01) > 0

  if clearing_firm_exists then
    index, clearing_firm = cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_firm.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Mass Cancel Inst
  local mass_cancel_inst = nil

  local mass_cancel_inst_exists = number_of_purge_orders_bitfields >= 1 and bit.rshift(bit.band(purge_orders_bitfield_1, 0x04), 2) > 0

  if mass_cancel_inst_exists then
    index, mass_cancel_inst = cboe_edgxequities_binaryorderentry_boe_v2_4_55.mass_cancel_inst.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Mass Cancel Id
  local mass_cancel_id = nil

  local mass_cancel_id_exists = number_of_purge_orders_bitfields >= 1 and bit.rshift(bit.band(purge_orders_bitfield_1, 0x10), 4) > 0

  if mass_cancel_id_exists then
    index, mass_cancel_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.mass_cancel_id.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Symbol
  local symbol = nil

  local symbol_exists = number_of_purge_orders_bitfields >= 2 and bit.band(purge_orders_bitfield_2, 0x01) > 0

  if symbol_exists then
    index, symbol = cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Symbol Sfx
  local symbol_sfx = nil

  local symbol_sfx_exists = number_of_purge_orders_bitfields >= 2 and bit.rshift(bit.band(purge_orders_bitfield_2, 0x02), 1) > 0

  if symbol_sfx_exists then
    index, symbol_sfx = cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol_sfx.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Matching Unit
  local matching_unit = nil

  local matching_unit_exists = number_of_purge_orders_bitfields >= 2 and bit.rshift(bit.band(purge_orders_bitfield_2, 0x80), 7) > 0

  if matching_unit_exists then
    index, matching_unit = cboe_edgxequities_binaryorderentry_boe_v2_4_55.matching_unit.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Purge Orders Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_message.dissect = function(buffer, offset, packet, parent, size_of_purge_orders_message)
  local size_of_purge_orders_message = cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_message.size(buffer, offset)
  local index = offset + size_of_purge_orders_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.purge_orders_message, buffer(offset, 0))
    local current = cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_message.fields(buffer, offset, packet, parent, size_of_purge_orders_message)
    tree.set_len(parent, size_of_purge_orders_message)
    local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_message.fields(buffer, offset, packet, parent, size_of_purge_orders_message)

    return index
  end
end

-- ***********************************************************************
-- Modify Order Bitfield 2: BitSet ModifyOrder byte 2.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_bitfield_2 = {}

-- Size: Modify Order Bitfield 2
cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_bitfield_2.size = 1

-- Parse: Modify Order Bitfield 2
cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_bitfield_2.parse = TvbRange.le_uint

-- Display: Modify Order Bitfield 2
cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_bitfield_2.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Modify Order Bitfield 2 Max Floor flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Modify Order Bitfield 2 Max Floor"
  end
  -- Is Modify Order Bitfield 2 Stop Px flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Modify Order Bitfield 2 Stop Px"
  end
  -- Is Modify Order Bitfield 2 Routing Firm Id flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Modify Order Bitfield 2 Routing Firm Id"
  end
  -- Is Modify Order Bitfield 2 Manual Order Indicator flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Modify Order Bitfield 2 Manual Order Indicator"
  end
  -- Is Modify Order Bitfield 2 Operator Id flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Modify Order Bitfield 2 Operator Id"
  end
  -- Is Modify Order Bitfield 2 Frequent Trader Id flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Modify Order Bitfield 2 Frequent Trader Id"
  end
  -- Is Modify Order Bitfield 2 Reserved 64 flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Modify Order Bitfield 2 Reserved 64"
  end
  -- Is Modify Order Bitfield 2 Locate Broker flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Modify Order Bitfield 2 Locate Broker"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Modify Order Bitfield 2
cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_bitfield_2.bits = function(range, value, packet, parent)

  -- Modify Order Bitfield 2 Max Floor: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_2_max_floor, range, value)

  -- Modify Order Bitfield 2 Stop Px: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_2_stop_px, range, value)

  -- Modify Order Bitfield 2 Routing Firm Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_2_routing_firm_id, range, value)

  -- Modify Order Bitfield 2 Manual Order Indicator: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_2_manual_order_indicator, range, value)

  -- Modify Order Bitfield 2 Operator Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_2_operator_id, range, value)

  -- Modify Order Bitfield 2 Frequent Trader Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_2_frequent_trader_id, range, value)

  -- Modify Order Bitfield 2 Reserved 64: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_2_reserved_64, range, value)

  -- Modify Order Bitfield 2 Locate Broker: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_2_locate_broker, range, value)
end

-- Dissect: Modify Order Bitfield 2
cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_bitfield_2.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_bitfield_2.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_bitfield_2.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_bitfield_2.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_2, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_bitfield_2.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Modify Order Bitfield 1: BitSet ModifyOrder byte 1.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_bitfield_1 = {}

-- Size: Modify Order Bitfield 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_bitfield_1.size = 1

-- Parse: Modify Order Bitfield 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_bitfield_1.parse = TvbRange.le_uint

-- Display: Modify Order Bitfield 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_bitfield_1.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Modify Order Bitfield 1 Clearing Firm flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Modify Order Bitfield 1 Clearing Firm"
  end
  -- Is Modify Order Bitfield 1 Reserved 2 flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Modify Order Bitfield 1 Reserved 2"
  end
  -- Is Modify Order Bitfield 1 Order Qty flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Modify Order Bitfield 1 Order Qty"
  end
  -- Is Modify Order Bitfield 1 Price flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Modify Order Bitfield 1 Price"
  end
  -- Is Modify Order Bitfield 1 Ord Type flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Modify Order Bitfield 1 Ord Type"
  end
  -- Is Modify Order Bitfield 1 Cancel Orig On Reject flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Modify Order Bitfield 1 Cancel Orig On Reject"
  end
  -- Is Modify Order Bitfield 1 Exec Inst flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Modify Order Bitfield 1 Exec Inst"
  end
  -- Is Modify Order Bitfield 1 Side flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Modify Order Bitfield 1 Side"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Modify Order Bitfield 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_bitfield_1.bits = function(range, value, packet, parent)

  -- Modify Order Bitfield 1 Clearing Firm: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_1_clearing_firm, range, value)

  -- Modify Order Bitfield 1 Reserved 2: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_1_reserved_2, range, value)

  -- Modify Order Bitfield 1 Order Qty: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_1_order_qty, range, value)

  -- Modify Order Bitfield 1 Price: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_1_price, range, value)

  -- Modify Order Bitfield 1 Ord Type: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_1_ord_type, range, value)

  -- Modify Order Bitfield 1 Cancel Orig On Reject: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_1_cancel_orig_on_reject, range, value)

  -- Modify Order Bitfield 1 Exec Inst: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_1_exec_inst, range, value)

  -- Modify Order Bitfield 1 Side: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_1_side, range, value)
end

-- Dissect: Modify Order Bitfield 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_bitfield_1.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_bitfield_1.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_bitfield_1.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_bitfield_1.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_bitfield_1, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_bitfield_1.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Modify Order Message: Request to modify an order. The order attributes to be modified are
-- selected using NumberOfModifyBitfields and some number of bitfields to follow.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_message = {}

-- Read runtime size of: Modify Order Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 8, 2):le_uint()

  return message_length - 8
end

-- Display: Modify Order Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_message.fields = function(buffer, offset, packet, parent, size_of_modify_order_message)
  local index = offset

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Text
  index, orig_cl_ord_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Number Of Modify Order Bitfields: Binary
  index, number_of_modify_order_bitfields = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_modify_order_bitfields.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Modify Order Bitfield 1
  local modify_order_bitfield_1 = nil

  local modify_order_bitfield_1_exists = number_of_modify_order_bitfields >= 1

  if modify_order_bitfield_1_exists then

    -- Modify Order Bitfield 1: Struct of 8 fields
    index, modify_order_bitfield_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_bitfield_1.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Modify Order Bitfield 2
  local modify_order_bitfield_2 = nil

  local modify_order_bitfield_2_exists = number_of_modify_order_bitfields >= 2

  if modify_order_bitfield_2_exists then

    -- Modify Order Bitfield 2: Struct of 8 fields
    index, modify_order_bitfield_2 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_bitfield_2.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Clearing Firm
  local clearing_firm = nil

  local clearing_firm_exists = number_of_modify_order_bitfields >= 1 and bit.band(modify_order_bitfield_1, 0x01) > 0

  if clearing_firm_exists then
    index, clearing_firm = cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_firm.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Order Qty
  local order_qty = nil

  local order_qty_exists = number_of_modify_order_bitfields >= 1 and bit.rshift(bit.band(modify_order_bitfield_1, 0x04), 2) > 0

  if order_qty_exists then
    index, order_qty = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Price
  local price = nil

  local price_exists = number_of_modify_order_bitfields >= 1 and bit.rshift(bit.band(modify_order_bitfield_1, 0x08), 3) > 0

  if price_exists then
    index, price = cboe_edgxequities_binaryorderentry_boe_v2_4_55.price.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Ord Type
  local ord_type = nil

  local ord_type_exists = number_of_modify_order_bitfields >= 1 and bit.rshift(bit.band(modify_order_bitfield_1, 0x10), 4) > 0

  if ord_type_exists then
    index, ord_type = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ord_type.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Cancel Orig On Reject
  local cancel_orig_on_reject = nil

  local cancel_orig_on_reject_exists = number_of_modify_order_bitfields >= 1 and bit.rshift(bit.band(modify_order_bitfield_1, 0x20), 5) > 0

  if cancel_orig_on_reject_exists then
    index, cancel_orig_on_reject = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_orig_on_reject.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Exec Inst
  local exec_inst = nil

  local exec_inst_exists = number_of_modify_order_bitfields >= 1 and bit.rshift(bit.band(modify_order_bitfield_1, 0x40), 6) > 0

  if exec_inst_exists then
    index, exec_inst = cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_inst.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Side
  local side = nil

  local side_exists = number_of_modify_order_bitfields >= 1 and bit.rshift(bit.band(modify_order_bitfield_1, 0x80), 7) > 0

  if side_exists then
    index, side = cboe_edgxequities_binaryorderentry_boe_v2_4_55.side.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Max Floor
  local max_floor = nil

  local max_floor_exists = number_of_modify_order_bitfields >= 2 and bit.band(modify_order_bitfield_2, 0x01) > 0

  if max_floor_exists then
    index, max_floor = cboe_edgxequities_binaryorderentry_boe_v2_4_55.max_floor.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Stop Px
  local stop_px = nil

  local stop_px_exists = number_of_modify_order_bitfields >= 2 and bit.rshift(bit.band(modify_order_bitfield_2, 0x02), 1) > 0

  if stop_px_exists then
    index, stop_px = cboe_edgxequities_binaryorderentry_boe_v2_4_55.stop_px.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Locate Broker
  local locate_broker = nil

  local locate_broker_exists = number_of_modify_order_bitfields >= 2 and bit.rshift(bit.band(modify_order_bitfield_2, 0x80), 7) > 0

  if locate_broker_exists then
    index, locate_broker = cboe_edgxequities_binaryorderentry_boe_v2_4_55.locate_broker.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Modify Order Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_message.dissect = function(buffer, offset, packet, parent, size_of_modify_order_message)
  local size_of_modify_order_message = cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_message.size(buffer, offset)
  local index = offset + size_of_modify_order_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.modify_order_message, buffer(offset, 0))
    local current = cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_message.fields(buffer, offset, packet, parent, size_of_modify_order_message)
    tree.set_len(parent, size_of_modify_order_message)
    local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_message.fields(buffer, offset, packet, parent, size_of_modify_order_message)

    return index
  end
end

-- ***********************************************************************
-- Cancel Order Bitfield 2: BitSet CancelOrder byte 2.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_bitfield_2 = {}

-- Size: Cancel Order Bitfield 2
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_bitfield_2.size = 1

-- Parse: Cancel Order Bitfield 2
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_bitfield_2.parse = TvbRange.le_uint

-- Display: Cancel Order Bitfield 2
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_bitfield_2.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Cancel Order Bitfield 2 Mass Cancel Inst flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Cancel Order Bitfield 2 Mass Cancel Inst"
  end
  -- Is Cancel Order Bitfield 2 Symbol flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Cancel Order Bitfield 2 Symbol"
  end
  -- Is Cancel Order Bitfield 2 Symbol Sfx flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Cancel Order Bitfield 2 Symbol Sfx"
  end
  -- Is Cancel Order Bitfield 2 Send Time flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Cancel Order Bitfield 2 Send Time"
  end
  -- Is Cancel Order Bitfield 2 Reserved 16 flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Cancel Order Bitfield 2 Reserved 16"
  end
  -- Is Cancel Order Bitfield 2 Reserved 32 flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Cancel Order Bitfield 2 Reserved 32"
  end
  -- Is Cancel Order Bitfield 2 Reserved 64 flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Cancel Order Bitfield 2 Reserved 64"
  end
  -- Is Cancel Order Bitfield 2 Reserved 128 flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Cancel Order Bitfield 2 Reserved 128"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Cancel Order Bitfield 2
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_bitfield_2.bits = function(range, value, packet, parent)

  -- Cancel Order Bitfield 2 Mass Cancel Inst: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_2_mass_cancel_inst, range, value)

  -- Cancel Order Bitfield 2 Symbol: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_2_symbol, range, value)

  -- Cancel Order Bitfield 2 Symbol Sfx: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_2_symbol_sfx, range, value)

  -- Cancel Order Bitfield 2 Send Time: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_2_send_time, range, value)

  -- Cancel Order Bitfield 2 Reserved 16: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_2_reserved_16, range, value)

  -- Cancel Order Bitfield 2 Reserved 32: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_2_reserved_32, range, value)

  -- Cancel Order Bitfield 2 Reserved 64: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_2_reserved_64, range, value)

  -- Cancel Order Bitfield 2 Reserved 128: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_2_reserved_128, range, value)
end

-- Dissect: Cancel Order Bitfield 2
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_bitfield_2.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_bitfield_2.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_bitfield_2.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_bitfield_2.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_2, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_bitfield_2.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Cancel Order Bitfield 1: BitSet CancelOrder byte 1.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_bitfield_1 = {}

-- Size: Cancel Order Bitfield 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_bitfield_1.size = 1

-- Parse: Cancel Order Bitfield 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_bitfield_1.parse = TvbRange.le_uint

-- Display: Cancel Order Bitfield 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_bitfield_1.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Cancel Order Bitfield 1 Clearing Firm flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Cancel Order Bitfield 1 Clearing Firm"
  end
  -- Is Cancel Order Bitfield 1 Mass Cancel Lockout flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Cancel Order Bitfield 1 Mass Cancel Lockout"
  end
  -- Is Cancel Order Bitfield 1 Mass Cancel flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Cancel Order Bitfield 1 Mass Cancel"
  end
  -- Is Cancel Order Bitfield 1 Risk Root flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Cancel Order Bitfield 1 Risk Root"
  end
  -- Is Cancel Order Bitfield 1 Mass Cancel Id flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Cancel Order Bitfield 1 Mass Cancel Id"
  end
  -- Is Cancel Order Bitfield 1 Routing Firm Id flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Cancel Order Bitfield 1 Routing Firm Id"
  end
  -- Is Cancel Order Bitfield 1 Manual Order Indicator flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Cancel Order Bitfield 1 Manual Order Indicator"
  end
  -- Is Cancel Order Bitfield 1 Operator Id flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Cancel Order Bitfield 1 Operator Id"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Cancel Order Bitfield 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_bitfield_1.bits = function(range, value, packet, parent)

  -- Cancel Order Bitfield 1 Clearing Firm: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_1_clearing_firm, range, value)

  -- Cancel Order Bitfield 1 Mass Cancel Lockout: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_1_mass_cancel_lockout, range, value)

  -- Cancel Order Bitfield 1 Mass Cancel: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_1_mass_cancel, range, value)

  -- Cancel Order Bitfield 1 Risk Root: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_1_risk_root, range, value)

  -- Cancel Order Bitfield 1 Mass Cancel Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_1_mass_cancel_id, range, value)

  -- Cancel Order Bitfield 1 Routing Firm Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_1_routing_firm_id, range, value)

  -- Cancel Order Bitfield 1 Manual Order Indicator: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_1_manual_order_indicator, range, value)

  -- Cancel Order Bitfield 1 Operator Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_1_operator_id, range, value)
end

-- Dissect: Cancel Order Bitfield 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_bitfield_1.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_bitfield_1.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_bitfield_1.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_bitfield_1.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_bitfield_1, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_bitfield_1.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Cancel Order Message: Request to cancel an order.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_message = {}

-- Read runtime size of: Cancel Order Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 8, 2):le_uint()

  return message_length - 8
end

-- Display: Cancel Order Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Order Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_message.fields = function(buffer, offset, packet, parent, size_of_cancel_order_message)
  local index = offset

  -- Orig Cl Ord Id: Text
  index, orig_cl_ord_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Number Of Cancel Order Bitfields: Binary
  index, number_of_cancel_order_bitfields = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_cancel_order_bitfields.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Cancel Order Bitfield 1
  local cancel_order_bitfield_1 = nil

  local cancel_order_bitfield_1_exists = number_of_cancel_order_bitfields >= 1

  if cancel_order_bitfield_1_exists then

    -- Cancel Order Bitfield 1: Struct of 8 fields
    index, cancel_order_bitfield_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_bitfield_1.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Cancel Order Bitfield 2
  local cancel_order_bitfield_2 = nil

  local cancel_order_bitfield_2_exists = number_of_cancel_order_bitfields >= 2

  if cancel_order_bitfield_2_exists then

    -- Cancel Order Bitfield 2: Struct of 8 fields
    index, cancel_order_bitfield_2 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_bitfield_2.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Clearing Firm
  local clearing_firm = nil

  local clearing_firm_exists = number_of_cancel_order_bitfields >= 1 and bit.band(cancel_order_bitfield_1, 0x01) > 0

  if clearing_firm_exists then
    index, clearing_firm = cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_firm.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Cancel Order Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_message.dissect = function(buffer, offset, packet, parent, size_of_cancel_order_message)
  local size_of_cancel_order_message = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_message.size(buffer, offset)
  local index = offset + size_of_cancel_order_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.cancel_order_message, buffer(offset, 0))
    local current = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_message.fields(buffer, offset, packet, parent, size_of_cancel_order_message)
    tree.set_len(parent, size_of_cancel_order_message)
    local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_message.fields(buffer, offset, packet, parent, size_of_cancel_order_message)

    return index
  end
end

-- ***********************************************************************
-- New Order Bitfield 10: BitSet NewOrder byte 10.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_10 = {}

-- Size: New Order Bitfield 10
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_10.size = 1

-- Parse: New Order Bitfield 10
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_10.parse = TvbRange.le_uint

-- Display: New Order Bitfield 10
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_10.display = function(range, value, packet, parent)
  local flags = {}

  -- Is New Order Bitfield 10 Held flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 10 Held"
  end
  -- Is New Order Bitfield 10 Locate Broker flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 10 Locate Broker"
  end
  -- Is New Order Bitfield 10 Cmc Sessions flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 10 Cmc Sessions"
  end
  -- Is New Order Bitfield 10 Step Up Amount flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 10 Step Up Amount"
  end
  -- Is New Order Bitfield 10 Reserved 16 flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 10 Reserved 16"
  end
  -- Is New Order Bitfield 10 Reserved 32 flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 10 Reserved 32"
  end
  -- Is New Order Bitfield 10 Reserved 64 flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 10 Reserved 64"
  end
  -- Is New Order Bitfield 10 Reserved 128 flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 10 Reserved 128"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: New Order Bitfield 10
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_10.bits = function(range, value, packet, parent)

  -- New Order Bitfield 10 Held: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_10_held, range, value)

  -- New Order Bitfield 10 Locate Broker: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_10_locate_broker, range, value)

  -- New Order Bitfield 10 Cmc Sessions: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_10_cmc_sessions, range, value)

  -- New Order Bitfield 10 Step Up Amount: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_10_step_up_amount, range, value)

  -- New Order Bitfield 10 Reserved 16: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_10_reserved_16, range, value)

  -- New Order Bitfield 10 Reserved 32: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_10_reserved_32, range, value)

  -- New Order Bitfield 10 Reserved 64: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_10_reserved_64, range, value)

  -- New Order Bitfield 10 Reserved 128: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_10_reserved_128, range, value)
end

-- Dissect: New Order Bitfield 10
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_10.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_10.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_10.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_10.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_10, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_10.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- New Order Bitfield 9: BitSet NewOrder byte 9.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_9 = {}

-- Size: New Order Bitfield 9
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_9.size = 1

-- Parse: New Order Bitfield 9
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_9.parse = TvbRange.le_uint

-- Display: New Order Bitfield 9
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_9.display = function(range, value, packet, parent)
  local flags = {}

  -- Is New Order Bitfield 9 Order Origin flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 9 Order Origin"
  end
  -- Is New Order Bitfield 9 Ors flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 9 Ors"
  end
  -- Is New Order Bitfield 9 Price Type flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 9 Price Type"
  end
  -- Is New Order Bitfield 9 Reserved 8 flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 9 Reserved 8"
  end
  -- Is New Order Bitfield 9 Reserved 16 flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 9 Reserved 16"
  end
  -- Is New Order Bitfield 9 Reserved 32 flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 9 Reserved 32"
  end
  -- Is New Order Bitfield 9 Cross Trade Flag flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 9 Cross Trade Flag"
  end
  -- Is New Order Bitfield 9 Reserved 128 flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 9 Reserved 128"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: New Order Bitfield 9
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_9.bits = function(range, value, packet, parent)

  -- New Order Bitfield 9 Order Origin: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_9_order_origin, range, value)

  -- New Order Bitfield 9 Ors: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_9_ors, range, value)

  -- New Order Bitfield 9 Price Type: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_9_price_type, range, value)

  -- New Order Bitfield 9 Reserved 8: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_9_reserved_8, range, value)

  -- New Order Bitfield 9 Reserved 16: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_9_reserved_16, range, value)

  -- New Order Bitfield 9 Reserved 32: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_9_reserved_32, range, value)

  -- New Order Bitfield 9 Cross Trade Flag: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_9_cross_trade_flag, range, value)

  -- New Order Bitfield 9 Reserved 128: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_9_reserved_128, range, value)
end

-- Dissect: New Order Bitfield 9
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_9.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_9.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_9.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_9.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_9, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_9.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- New Order Bitfield 8: BitSet NewOrder byte 8.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_8 = {}

-- Size: New Order Bitfield 8
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_8.size = 1

-- Parse: New Order Bitfield 8
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_8.parse = TvbRange.le_uint

-- Display: New Order Bitfield 8
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_8.display = function(range, value, packet, parent)
  local flags = {}

  -- Is New Order Bitfield 8 Reserved 1 flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 8 Reserved 1"
  end
  -- Is New Order Bitfield 8 Reserved 2 flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 8 Reserved 2"
  end
  -- Is New Order Bitfield 8 Clearing Optional Data flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 8 Clearing Optional Data"
  end
  -- Is New Order Bitfield 8 Client Id Attr flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 8 Client Id Attr"
  end
  -- Is New Order Bitfield 8 Frequent Trader Id flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 8 Frequent Trader Id"
  end
  -- Is New Order Bitfield 8 Compression flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 8 Compression"
  end
  -- Is New Order Bitfield 8 Floor Destination flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 8 Floor Destination"
  end
  -- Is New Order Bitfield 8 Floor Routing Inst flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 8 Floor Routing Inst"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: New Order Bitfield 8
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_8.bits = function(range, value, packet, parent)

  -- New Order Bitfield 8 Reserved 1: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_8_reserved_1, range, value)

  -- New Order Bitfield 8 Reserved 2: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_8_reserved_2, range, value)

  -- New Order Bitfield 8 Clearing Optional Data: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_8_clearing_optional_data, range, value)

  -- New Order Bitfield 8 Client Id Attr: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_8_client_id_attr, range, value)

  -- New Order Bitfield 8 Frequent Trader Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_8_frequent_trader_id, range, value)

  -- New Order Bitfield 8 Compression: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_8_compression, range, value)

  -- New Order Bitfield 8 Floor Destination: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_8_floor_destination, range, value)

  -- New Order Bitfield 8 Floor Routing Inst: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_8_floor_routing_inst, range, value)
end

-- Dissect: New Order Bitfield 8
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_8.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_8.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_8.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_8.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_8, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_8.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- New Order Bitfield 7: BitSet NewOrder byte 7.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_7 = {}

-- Size: New Order Bitfield 7
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_7.size = 1

-- Parse: New Order Bitfield 7
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_7.parse = TvbRange.le_uint

-- Display: New Order Bitfield 7
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_7.display = function(range, value, packet, parent)
  local flags = {}

  -- Is New Order Bitfield 7 Algorithmic Indicator flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 7 Algorithmic Indicator"
  end
  -- Is New Order Bitfield 7 Risk Group Id flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 7 Risk Group Id"
  end
  -- Is New Order Bitfield 7 Client Qualified Role flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 7 Client Qualified Role"
  end
  -- Is New Order Bitfield 7 Investor Qualified Role flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 7 Investor Qualified Role"
  end
  -- Is New Order Bitfield 7 Executor Qualified Role flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 7 Executor Qualified Role"
  end
  -- Is New Order Bitfield 7 Cti Code flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 7 Cti Code"
  end
  -- Is New Order Bitfield 7 Manual Order Indicator flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 7 Manual Order Indicator"
  end
  -- Is New Order Bitfield 7 Operator Id flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 7 Operator Id"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: New Order Bitfield 7
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_7.bits = function(range, value, packet, parent)

  -- New Order Bitfield 7 Algorithmic Indicator: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_7_algorithmic_indicator, range, value)

  -- New Order Bitfield 7 Risk Group Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_7_risk_group_id, range, value)

  -- New Order Bitfield 7 Client Qualified Role: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_7_client_qualified_role, range, value)

  -- New Order Bitfield 7 Investor Qualified Role: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_7_investor_qualified_role, range, value)

  -- New Order Bitfield 7 Executor Qualified Role: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_7_executor_qualified_role, range, value)

  -- New Order Bitfield 7 Cti Code: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_7_cti_code, range, value)

  -- New Order Bitfield 7 Manual Order Indicator: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_7_manual_order_indicator, range, value)

  -- New Order Bitfield 7 Operator Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_7_operator_id, range, value)
end

-- Dissect: New Order Bitfield 7
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_7.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_7.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_7.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_7.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_7, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_7.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- New Order Bitfield 6: BitSet NewOrder byte 6.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_6 = {}

-- Size: New Order Bitfield 6
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_6.size = 1

-- Parse: New Order Bitfield 6
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_6.parse = TvbRange.le_uint

-- Display: New Order Bitfield 6
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_6.display = function(range, value, packet, parent)
  local flags = {}

  -- Is New Order Bitfield 6 Display Range flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 6 Display Range"
  end
  -- Is New Order Bitfield 6 Stop Px flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 6 Stop Px"
  end
  -- Is New Order Bitfield 6 Rout Strategy flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 6 Rout Strategy"
  end
  -- Is New Order Bitfield 6 Route Delivery Method flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 6 Route Delivery Method"
  end
  -- Is New Order Bitfield 6 Ex Destination flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 6 Ex Destination"
  end
  -- Is New Order Bitfield 6 Echo Text flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 6 Echo Text"
  end
  -- Is New Order Bitfield 6 Auction Id flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 6 Auction Id"
  end
  -- Is New Order Bitfield 6 Routing Firm Id flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 6 Routing Firm Id"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: New Order Bitfield 6
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_6.bits = function(range, value, packet, parent)

  -- New Order Bitfield 6 Display Range: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_6_display_range, range, value)

  -- New Order Bitfield 6 Stop Px: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_6_stop_px, range, value)

  -- New Order Bitfield 6 Rout Strategy: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_6_rout_strategy, range, value)

  -- New Order Bitfield 6 Route Delivery Method: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_6_route_delivery_method, range, value)

  -- New Order Bitfield 6 Ex Destination: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_6_ex_destination, range, value)

  -- New Order Bitfield 6 Echo Text: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_6_echo_text, range, value)

  -- New Order Bitfield 6 Auction Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_6_auction_id, range, value)

  -- New Order Bitfield 6 Routing Firm Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_6_routing_firm_id, range, value)
end

-- Dissect: New Order Bitfield 6
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_6.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_6.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_6.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_6.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_6, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_6.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- New Order Bitfield 5: BitSet NewOrder byte 5.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_5 = {}

-- Size: New Order Bitfield 5
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_5.size = 1

-- Parse: New Order Bitfield 5
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_5.parse = TvbRange.le_uint

-- Display: New Order Bitfield 5
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_5.display = function(range, value, packet, parent)
  local flags = {}

  -- Is New Order Bitfield 5 Session Eligibility flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 5 Session Eligibility"
  end
  -- Is New Order Bitfield 5 Attributed Quote flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 5 Attributed Quote"
  end
  -- Is New Order Bitfield 5 Booking Type flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 5 Booking Type"
  end
  -- Is New Order Bitfield 5 Ext Exec Inst flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 5 Ext Exec Inst"
  end
  -- Is New Order Bitfield 5 Client Id flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 5 Client Id"
  end
  -- Is New Order Bitfield 5 Investor Id flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 5 Investor Id"
  end
  -- Is New Order Bitfield 5 Executor Id flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 5 Executor Id"
  end
  -- Is New Order Bitfield 5 Order Origination flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 5 Order Origination"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: New Order Bitfield 5
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_5.bits = function(range, value, packet, parent)

  -- New Order Bitfield 5 Session Eligibility: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_5_session_eligibility, range, value)

  -- New Order Bitfield 5 Attributed Quote: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_5_attributed_quote, range, value)

  -- New Order Bitfield 5 Booking Type: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_5_booking_type, range, value)

  -- New Order Bitfield 5 Ext Exec Inst: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_5_ext_exec_inst, range, value)

  -- New Order Bitfield 5 Client Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_5_client_id, range, value)

  -- New Order Bitfield 5 Investor Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_5_investor_id, range, value)

  -- New Order Bitfield 5 Executor Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_5_executor_id, range, value)

  -- New Order Bitfield 5 Order Origination: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_5_order_origination, range, value)
end

-- Dissect: New Order Bitfield 5
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_5.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_5.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_5.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_5.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_5, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_5.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- New Order Bitfield 4: BitSet NewOrder byte 4.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_4 = {}

-- Size: New Order Bitfield 4
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_4.size = 1

-- Parse: New Order Bitfield 4
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_4.parse = TvbRange.le_uint

-- Display: New Order Bitfield 4
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_4.display = function(range, value, packet, parent)
  local flags = {}

  -- Is New Order Bitfield 4 Maturity Date flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 4 Maturity Date"
  end
  -- Is New Order Bitfield 4 Strike Price flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 4 Strike Price"
  end
  -- Is New Order Bitfield 4 Put Or Call flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 4 Put Or Call"
  end
  -- Is New Order Bitfield 4 Risk Reset flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 4 Risk Reset"
  end
  -- Is New Order Bitfield 4 Open Close flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 4 Open Close"
  end
  -- Is New Order Bitfield 4 Cmta Number flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 4 Cmta Number"
  end
  -- Is New Order Bitfield 4 Target Party Id flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 4 Target Party Id"
  end
  -- Is New Order Bitfield 4 Reserved 128 flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 4 Reserved 128"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: New Order Bitfield 4
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_4.bits = function(range, value, packet, parent)

  -- New Order Bitfield 4 Maturity Date: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_4_maturity_date, range, value)

  -- New Order Bitfield 4 Strike Price: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_4_strike_price, range, value)

  -- New Order Bitfield 4 Put Or Call: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_4_put_or_call, range, value)

  -- New Order Bitfield 4 Risk Reset: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_4_risk_reset, range, value)

  -- New Order Bitfield 4 Open Close: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_4_open_close, range, value)

  -- New Order Bitfield 4 Cmta Number: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_4_cmta_number, range, value)

  -- New Order Bitfield 4 Target Party Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_4_target_party_id, range, value)

  -- New Order Bitfield 4 Reserved 128: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_4_reserved_128, range, value)
end

-- Dissect: New Order Bitfield 4
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_4.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_4.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_4.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_4.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_4, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_4.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- New Order Bitfield 3: BitSet NewOrder byte 3.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_3 = {}

-- Size: New Order Bitfield 3
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_3.size = 1

-- Parse: New Order Bitfield 3
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_3.parse = TvbRange.le_uint

-- Display: New Order Bitfield 3
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_3.display = function(range, value, packet, parent)
  local flags = {}

  -- Is New Order Bitfield 3 Account flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 3 Account"
  end
  -- Is New Order Bitfield 3 Display Indicator flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 3 Display Indicator"
  end
  -- Is New Order Bitfield 3 Reserved 4 flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 3 Reserved 4"
  end
  -- Is New Order Bitfield 3 Discretion Amount flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 3 Discretion Amount"
  end
  -- Is New Order Bitfield 3 Peg Difference flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 3 Peg Difference"
  end
  -- Is New Order Bitfield 3 Prevent Match flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 3 Prevent Match"
  end
  -- Is New Order Bitfield 3 Locate Reqd flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 3 Locate Reqd"
  end
  -- Is New Order Bitfield 3 Expire Time flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 3 Expire Time"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: New Order Bitfield 3
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_3.bits = function(range, value, packet, parent)

  -- New Order Bitfield 3 Account: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_3_account, range, value)

  -- New Order Bitfield 3 Display Indicator: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_3_display_indicator, range, value)

  -- New Order Bitfield 3 Reserved 4: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_3_reserved_4, range, value)

  -- New Order Bitfield 3 Discretion Amount: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_3_discretion_amount, range, value)

  -- New Order Bitfield 3 Peg Difference: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_3_peg_difference, range, value)

  -- New Order Bitfield 3 Prevent Match: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_3_prevent_match, range, value)

  -- New Order Bitfield 3 Locate Reqd: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_3_locate_reqd, range, value)

  -- New Order Bitfield 3 Expire Time: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_3_expire_time, range, value)
end

-- Dissect: New Order Bitfield 3
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_3.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_3.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_3.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_3.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_3, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_3.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- New Order Bitfield 2: BitSet NewOrder byte 2.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_2 = {}

-- Size: New Order Bitfield 2
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_2.size = 1

-- Parse: New Order Bitfield 2
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_2.parse = TvbRange.le_uint

-- Display: New Order Bitfield 2
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_2.display = function(range, value, packet, parent)
  local flags = {}

  -- Is New Order Bitfield 2 Symbol flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 2 Symbol"
  end
  -- Is New Order Bitfield 2 Symbol Sfx flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 2 Symbol Sfx"
  end
  -- Is New Order Bitfield 2 Currency flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 2 Currency"
  end
  -- Is New Order Bitfield 2 Id Source flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 2 Id Source"
  end
  -- Is New Order Bitfield 2 Security Id flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 2 Security Id"
  end
  -- Is New Order Bitfield 2 Security Exchange flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 2 Security Exchange"
  end
  -- Is New Order Bitfield 2 Capacity flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 2 Capacity"
  end
  -- Is New Order Bitfield 2 Routing Inst flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 2 Routing Inst"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: New Order Bitfield 2
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_2.bits = function(range, value, packet, parent)

  -- New Order Bitfield 2 Symbol: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_2_symbol, range, value)

  -- New Order Bitfield 2 Symbol Sfx: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_2_symbol_sfx, range, value)

  -- New Order Bitfield 2 Currency: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_2_currency, range, value)

  -- New Order Bitfield 2 Id Source: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_2_id_source, range, value)

  -- New Order Bitfield 2 Security Id: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_2_security_id, range, value)

  -- New Order Bitfield 2 Security Exchange: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_2_security_exchange, range, value)

  -- New Order Bitfield 2 Capacity: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_2_capacity, range, value)

  -- New Order Bitfield 2 Routing Inst: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_2_routing_inst, range, value)
end

-- Dissect: New Order Bitfield 2
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_2.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_2.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_2.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_2.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_2, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_2.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- New Order Bitfield 1: BitSet NewOrder byte 1.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_1 = {}

-- Size: New Order Bitfield 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_1.size = 1

-- Parse: New Order Bitfield 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_1.parse = TvbRange.le_uint

-- Display: New Order Bitfield 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_1.display = function(range, value, packet, parent)
  local flags = {}

  -- Is New Order Bitfield 1 Clearing Firm flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 1 Clearing Firm"
  end
  -- Is New Order Bitfield 1 Clearing Account flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 1 Clearing Account"
  end
  -- Is New Order Bitfield 1 Price flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 1 Price"
  end
  -- Is New Order Bitfield 1 Exec Inst flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 1 Exec Inst"
  end
  -- Is New Order Bitfield 1 Ord Type flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 1 Ord Type"
  end
  -- Is New Order Bitfield 1 Time In Force flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 1 Time In Force"
  end
  -- Is New Order Bitfield 1 Min Qty flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 1 Min Qty"
  end
  -- Is New Order Bitfield 1 Max Floor flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "New Order Bitfield 1 Max Floor"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: New Order Bitfield 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_1.bits = function(range, value, packet, parent)

  -- New Order Bitfield 1 Clearing Firm: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_1_clearing_firm, range, value)

  -- New Order Bitfield 1 Clearing Account: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_1_clearing_account, range, value)

  -- New Order Bitfield 1 Price: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_1_price, range, value)

  -- New Order Bitfield 1 Exec Inst: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_1_exec_inst, range, value)

  -- New Order Bitfield 1 Ord Type: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_1_ord_type, range, value)

  -- New Order Bitfield 1 Time In Force: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_1_time_in_force, range, value)

  -- New Order Bitfield 1 Min Qty: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_1_min_qty, range, value)

  -- New Order Bitfield 1 Max Floor: 1 Bit
  tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_1_max_floor, range, value)
end

-- Dissect: New Order Bitfield 1
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_1.dissect = function(buffer, offset, packet, parent)
  local size = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_1.size
  local range = buffer(offset, size)
  local value = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_1.parse(range)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_1.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_bitfield_1, range, display)

  if show.structs then
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_1.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- New Order Message: A New Order message consists of a number of required fields followed by a
-- number of optional fields. The optional fields used are specified by setting bits in the
-- NewOrderBitfields. Fields must be appended at the end of the message, starting with the lowest
-- order enabled bit in the first bit field first.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_message = {}

-- Read runtime size of: New Order Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 8, 2):le_uint()

  return message_length - 8
end

-- Display: New Order Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_message.fields = function(buffer, offset, packet, parent, size_of_new_order_message)
  local index = offset

  -- Cl Ord Id: Text
  index, cl_ord_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_edgxequities_binaryorderentry_boe_v2_4_55.side.dissect(buffer, index, packet, parent)

  -- Order Qty: Binary
  index, order_qty = cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_qty.dissect(buffer, index, packet, parent)

  -- Number Of New Order Bitfields: Binary
  index, number_of_new_order_bitfields = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_new_order_bitfields.dissect(buffer, index, packet, parent)

  -- Runtime optional field: New Order Bitfield 1
  local new_order_bitfield_1 = nil

  local new_order_bitfield_1_exists = number_of_new_order_bitfields >= 1

  if new_order_bitfield_1_exists then

    -- New Order Bitfield 1: Struct of 8 fields
    index, new_order_bitfield_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_1.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: New Order Bitfield 2
  local new_order_bitfield_2 = nil

  local new_order_bitfield_2_exists = number_of_new_order_bitfields >= 2

  if new_order_bitfield_2_exists then

    -- New Order Bitfield 2: Struct of 8 fields
    index, new_order_bitfield_2 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_2.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: New Order Bitfield 3
  local new_order_bitfield_3 = nil

  local new_order_bitfield_3_exists = number_of_new_order_bitfields >= 3

  if new_order_bitfield_3_exists then

    -- New Order Bitfield 3: Struct of 8 fields
    index, new_order_bitfield_3 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_3.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: New Order Bitfield 4
  local new_order_bitfield_4 = nil

  local new_order_bitfield_4_exists = number_of_new_order_bitfields >= 4

  if new_order_bitfield_4_exists then

    -- New Order Bitfield 4: Struct of 8 fields
    index, new_order_bitfield_4 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_4.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: New Order Bitfield 5
  local new_order_bitfield_5 = nil

  local new_order_bitfield_5_exists = number_of_new_order_bitfields >= 5

  if new_order_bitfield_5_exists then

    -- New Order Bitfield 5: Struct of 8 fields
    index, new_order_bitfield_5 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_5.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: New Order Bitfield 6
  local new_order_bitfield_6 = nil

  local new_order_bitfield_6_exists = number_of_new_order_bitfields >= 6

  if new_order_bitfield_6_exists then

    -- New Order Bitfield 6: Struct of 8 fields
    index, new_order_bitfield_6 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_6.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: New Order Bitfield 7
  local new_order_bitfield_7 = nil

  local new_order_bitfield_7_exists = number_of_new_order_bitfields >= 7

  if new_order_bitfield_7_exists then

    -- New Order Bitfield 7: Struct of 8 fields
    index, new_order_bitfield_7 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_7.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: New Order Bitfield 8
  local new_order_bitfield_8 = nil

  local new_order_bitfield_8_exists = number_of_new_order_bitfields >= 8

  if new_order_bitfield_8_exists then

    -- New Order Bitfield 8: Struct of 8 fields
    index, new_order_bitfield_8 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_8.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: New Order Bitfield 9
  local new_order_bitfield_9 = nil

  local new_order_bitfield_9_exists = number_of_new_order_bitfields >= 9

  if new_order_bitfield_9_exists then

    -- New Order Bitfield 9: Struct of 8 fields
    index, new_order_bitfield_9 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_9.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: New Order Bitfield 10
  local new_order_bitfield_10 = nil

  local new_order_bitfield_10_exists = number_of_new_order_bitfields >= 10

  if new_order_bitfield_10_exists then

    -- New Order Bitfield 10: Struct of 8 fields
    index, new_order_bitfield_10 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_bitfield_10.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Clearing Firm
  local clearing_firm = nil

  local clearing_firm_exists = number_of_new_order_bitfields >= 1 and bit.band(new_order_bitfield_1, 0x01) > 0

  if clearing_firm_exists then
    index, clearing_firm = cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_firm.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Clearing Account
  local clearing_account = nil

  local clearing_account_exists = number_of_new_order_bitfields >= 1 and bit.rshift(bit.band(new_order_bitfield_1, 0x02), 1) > 0

  if clearing_account_exists then
    index, clearing_account = cboe_edgxequities_binaryorderentry_boe_v2_4_55.clearing_account.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Price
  local price = nil

  local price_exists = number_of_new_order_bitfields >= 1 and bit.rshift(bit.band(new_order_bitfield_1, 0x04), 2) > 0

  if price_exists then
    index, price = cboe_edgxequities_binaryorderentry_boe_v2_4_55.price.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Exec Inst
  local exec_inst = nil

  local exec_inst_exists = number_of_new_order_bitfields >= 1 and bit.rshift(bit.band(new_order_bitfield_1, 0x08), 3) > 0

  if exec_inst_exists then
    index, exec_inst = cboe_edgxequities_binaryorderentry_boe_v2_4_55.exec_inst.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Ord Type
  local ord_type = nil

  local ord_type_exists = number_of_new_order_bitfields >= 1 and bit.rshift(bit.band(new_order_bitfield_1, 0x10), 4) > 0

  if ord_type_exists then
    index, ord_type = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ord_type.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Time In Force
  local time_in_force = nil

  local time_in_force_exists = number_of_new_order_bitfields >= 1 and bit.rshift(bit.band(new_order_bitfield_1, 0x20), 5) > 0

  if time_in_force_exists then
    index, time_in_force = cboe_edgxequities_binaryorderentry_boe_v2_4_55.time_in_force.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Min Qty
  local min_qty = nil

  local min_qty_exists = number_of_new_order_bitfields >= 1 and bit.rshift(bit.band(new_order_bitfield_1, 0x40), 6) > 0

  if min_qty_exists then
    index, min_qty = cboe_edgxequities_binaryorderentry_boe_v2_4_55.min_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Max Floor
  local max_floor = nil

  local max_floor_exists = number_of_new_order_bitfields >= 1 and bit.rshift(bit.band(new_order_bitfield_1, 0x80), 7) > 0

  if max_floor_exists then
    index, max_floor = cboe_edgxequities_binaryorderentry_boe_v2_4_55.max_floor.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Symbol
  local symbol = nil

  local symbol_exists = number_of_new_order_bitfields >= 2 and bit.band(new_order_bitfield_2, 0x01) > 0

  if symbol_exists then
    index, symbol = cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Symbol Sfx
  local symbol_sfx = nil

  local symbol_sfx_exists = number_of_new_order_bitfields >= 2 and bit.rshift(bit.band(new_order_bitfield_2, 0x02), 1) > 0

  if symbol_sfx_exists then
    index, symbol_sfx = cboe_edgxequities_binaryorderentry_boe_v2_4_55.symbol_sfx.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Capacity
  local capacity = nil

  local capacity_exists = number_of_new_order_bitfields >= 2 and bit.rshift(bit.band(new_order_bitfield_2, 0x40), 6) > 0

  if capacity_exists then
    index, capacity = cboe_edgxequities_binaryorderentry_boe_v2_4_55.capacity.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Routing Inst
  local routing_inst = nil

  local routing_inst_exists = number_of_new_order_bitfields >= 2 and bit.rshift(bit.band(new_order_bitfield_2, 0x80), 7) > 0

  if routing_inst_exists then
    index, routing_inst = cboe_edgxequities_binaryorderentry_boe_v2_4_55.routing_inst.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Account
  local account = nil

  local account_exists = number_of_new_order_bitfields >= 3 and bit.band(new_order_bitfield_3, 0x01) > 0

  if account_exists then
    index, account = cboe_edgxequities_binaryorderentry_boe_v2_4_55.account.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Display Indicator
  local display_indicator = nil

  local display_indicator_exists = number_of_new_order_bitfields >= 3 and bit.rshift(bit.band(new_order_bitfield_3, 0x02), 1) > 0

  if display_indicator_exists then
    index, display_indicator = cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_indicator.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Discretion Amount
  local discretion_amount = nil

  local discretion_amount_exists = number_of_new_order_bitfields >= 3 and bit.rshift(bit.band(new_order_bitfield_3, 0x08), 3) > 0

  if discretion_amount_exists then
    index, discretion_amount = cboe_edgxequities_binaryorderentry_boe_v2_4_55.discretion_amount.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Peg Difference
  local peg_difference = nil

  local peg_difference_exists = number_of_new_order_bitfields >= 3 and bit.rshift(bit.band(new_order_bitfield_3, 0x10), 4) > 0

  if peg_difference_exists then
    index, peg_difference = cboe_edgxequities_binaryorderentry_boe_v2_4_55.peg_difference.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Prevent Match
  local prevent_match = nil

  local prevent_match_exists = number_of_new_order_bitfields >= 3 and bit.rshift(bit.band(new_order_bitfield_3, 0x20), 5) > 0

  if prevent_match_exists then
    index, prevent_match = cboe_edgxequities_binaryorderentry_boe_v2_4_55.prevent_match.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Locate Reqd
  local locate_reqd = nil

  local locate_reqd_exists = number_of_new_order_bitfields >= 3 and bit.rshift(bit.band(new_order_bitfield_3, 0x40), 6) > 0

  if locate_reqd_exists then
    index, locate_reqd = cboe_edgxequities_binaryorderentry_boe_v2_4_55.locate_reqd.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Expire Time
  local expire_time = nil

  local expire_time_exists = number_of_new_order_bitfields >= 3 and bit.rshift(bit.band(new_order_bitfield_3, 0x80), 7) > 0

  if expire_time_exists then
    index, expire_time = cboe_edgxequities_binaryorderentry_boe_v2_4_55.expire_time.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Risk Reset
  local risk_reset = nil

  local risk_reset_exists = number_of_new_order_bitfields >= 4 and bit.rshift(bit.band(new_order_bitfield_4, 0x08), 3) > 0

  if risk_reset_exists then
    index, risk_reset = cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_reset.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Attributed Quote
  local attributed_quote = nil

  local attributed_quote_exists = number_of_new_order_bitfields >= 5 and bit.rshift(bit.band(new_order_bitfield_5, 0x02), 1) > 0

  if attributed_quote_exists then
    index, attributed_quote = cboe_edgxequities_binaryorderentry_boe_v2_4_55.attributed_quote.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Ext Exec Inst
  local ext_exec_inst = nil

  local ext_exec_inst_exists = number_of_new_order_bitfields >= 5 and bit.rshift(bit.band(new_order_bitfield_5, 0x08), 3) > 0

  if ext_exec_inst_exists then
    index, ext_exec_inst = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ext_exec_inst.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Display Range
  local display_range = nil

  local display_range_exists = number_of_new_order_bitfields >= 6 and bit.band(new_order_bitfield_6, 0x01) > 0

  if display_range_exists then
    index, display_range = cboe_edgxequities_binaryorderentry_boe_v2_4_55.display_range.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Stop Px
  local stop_px = nil

  local stop_px_exists = number_of_new_order_bitfields >= 6 and bit.rshift(bit.band(new_order_bitfield_6, 0x02), 1) > 0

  if stop_px_exists then
    index, stop_px = cboe_edgxequities_binaryorderentry_boe_v2_4_55.stop_px.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Rout Strategy
  local rout_strategy = nil

  local rout_strategy_exists = number_of_new_order_bitfields >= 6 and bit.rshift(bit.band(new_order_bitfield_6, 0x04), 2) > 0

  if rout_strategy_exists then
    index, rout_strategy = cboe_edgxequities_binaryorderentry_boe_v2_4_55.rout_strategy.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Route Delivery Method
  local route_delivery_method = nil

  local route_delivery_method_exists = number_of_new_order_bitfields >= 6 and bit.rshift(bit.band(new_order_bitfield_6, 0x08), 3) > 0

  if route_delivery_method_exists then
    index, route_delivery_method = cboe_edgxequities_binaryorderentry_boe_v2_4_55.route_delivery_method.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Ex Destination
  local ex_destination = nil

  local ex_destination_exists = number_of_new_order_bitfields >= 6 and bit.rshift(bit.band(new_order_bitfield_6, 0x10), 4) > 0

  if ex_destination_exists then
    index, ex_destination = cboe_edgxequities_binaryorderentry_boe_v2_4_55.ex_destination.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Echo Text
  local echo_text = nil

  local echo_text_exists = number_of_new_order_bitfields >= 6 and bit.rshift(bit.band(new_order_bitfield_6, 0x20), 5) > 0

  if echo_text_exists then
    index, echo_text = cboe_edgxequities_binaryorderentry_boe_v2_4_55.echo_text.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Risk Group Id
  local risk_group_id = nil

  local risk_group_id_exists = number_of_new_order_bitfields >= 7 and bit.rshift(bit.band(new_order_bitfield_7, 0x02), 1) > 0

  if risk_group_id_exists then
    index, risk_group_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.risk_group_id.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Cross Trade Flag
  local cross_trade_flag = nil

  local cross_trade_flag_exists = number_of_new_order_bitfields >= 9 and bit.rshift(bit.band(new_order_bitfield_9, 0x40), 6) > 0

  if cross_trade_flag_exists then
    index, cross_trade_flag = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cross_trade_flag.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Locate Broker
  local locate_broker = nil

  local locate_broker_exists = number_of_new_order_bitfields >= 10 and bit.rshift(bit.band(new_order_bitfield_10, 0x02), 1) > 0

  if locate_broker_exists then
    index, locate_broker = cboe_edgxequities_binaryorderentry_boe_v2_4_55.locate_broker.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Cmc Sessions
  local cmc_sessions = nil

  local cmc_sessions_exists = number_of_new_order_bitfields >= 10 and bit.rshift(bit.band(new_order_bitfield_10, 0x04), 2) > 0

  if cmc_sessions_exists then
    index, cmc_sessions = cboe_edgxequities_binaryorderentry_boe_v2_4_55.cmc_sessions.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Step Up Amount
  local step_up_amount = nil

  local step_up_amount_exists = number_of_new_order_bitfields >= 10 and bit.rshift(bit.band(new_order_bitfield_10, 0x08), 3) > 0

  if step_up_amount_exists then
    index, step_up_amount = cboe_edgxequities_binaryorderentry_boe_v2_4_55.step_up_amount.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: New Order Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_message.dissect = function(buffer, offset, packet, parent, size_of_new_order_message)
  local size_of_new_order_message = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_message.size(buffer, offset)
  local index = offset + size_of_new_order_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.new_order_message, buffer(offset, 0))
    local current = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_message.fields(buffer, offset, packet, parent, size_of_new_order_message)
    tree.set_len(parent, size_of_new_order_message)
    local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_message.fields(buffer, offset, packet, parent, size_of_new_order_message)

    return index
  end
end

-- ***********************************************************************
-- Replay Complete Message: Cboe will send a Replay Complete message when replay is finished. If
-- there are no messages to replay, a Replay Complete message will be sent immediately after a Login
-- Response message.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.replay_complete_message = {}

-- Display: Replay Complete Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.replay_complete_message.display = function(packet, parent, length)
  return "Replay Complete Message"
end


-- Dissect: Replay Complete Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.replay_complete_message.dissect = function(buffer, offset, packet, parent)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.replay_complete_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Server Heartbeat Message: Server Heartbeat messages are sent from Cboe to Member if no other data
-- has been sent in that direction for one second.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.server_heartbeat_message = {}

-- Display: Server Heartbeat Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.server_heartbeat_message.display = function(packet, parent, length)
  return "Server Heartbeat Message"
end


-- Dissect: Server Heartbeat Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.server_heartbeat_message.dissect = function(buffer, offset, packet, parent)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.server_heartbeat_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Unit Sequences: Repeating unit/sequence pair appended after NumberOfUnits in Login Response and
-- Logout messages. NumberOfUnits instances follow (count may be 0). Each instance gives the highest
-- Cboe to Member sequence number available for the named matching unit.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequences = {}

-- Size: Unit Sequences
cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequences.size =
  cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_number.size + 
  cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequence.size

-- Display: Unit Sequences
cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequences.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Sequences
cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequences.fields = function(buffer, offset, packet, parent, unit_sequences_index)
  local index = offset

  -- Implicit Unit Sequences Index
  if unit_sequences_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.unit_sequences_index, unit_sequences_index)
    tree.set_generated(iteration)
  end

  -- Unit Number: Binary
  index, unit_number = cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_number.dissect(buffer, index, packet, parent)

  -- Unit Sequence: Binary
  index, unit_sequence = cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequence.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unit Sequences
cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequences.dissect = function(buffer, offset, packet, parent, unit_sequences_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.unit_sequences, buffer(offset, 0))
    local index = cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequences.fields(buffer, offset, packet, parent, unit_sequences_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequences.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequences.fields(buffer, offset, packet, parent, unit_sequences_index)
  end
end

-- ***********************************************************************
-- Logout Message: A Logout message is usually sent in response to a Logout Request message. Any
-- queued data is transmitted, a Logout message is sent, and Cboe will close the connection. A
-- Logout may also be sent if the Member violates the protocol specification (e.g., by moving
-- backwards in sequence number).

cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_message = {}

-- Read runtime size of: Logout Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 8, 2):le_uint()

  return message_length - 8
end

-- Display: Logout Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_message.fields = function(buffer, offset, packet, parent, size_of_logout_message)
  local index = offset

  -- Logout Reason: Alphanumeric
  index, logout_reason = cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_reason.dissect(buffer, index, packet, parent)

  -- Logout Reason Text: Text
  index, logout_reason_text = cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_reason_text.dissect(buffer, index, packet, parent)

  -- Last Received Sequence Number: Binary
  index, last_received_sequence_number = cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_received_sequence_number.dissect(buffer, index, packet, parent)

  -- Number Of Units: Binary
  index, number_of_units = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_units.dissect(buffer, index, packet, parent)

  -- Repeating: Unit Sequences
  for unit_sequences_index = 1, number_of_units do
    index, unit_sequences = cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequences.dissect(buffer, index, packet, parent, unit_sequences_index)
  end

  return index
end

-- Dissect: Logout Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_message.dissect = function(buffer, offset, packet, parent, size_of_logout_message)
  local size_of_logout_message = cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_message.size(buffer, offset)
  local index = offset + size_of_logout_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.logout_message, buffer(offset, 0))
    local current = cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_message.fields(buffer, offset, packet, parent, size_of_logout_message)
    tree.set_len(parent, size_of_logout_message)
    local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_message.fields(buffer, offset, packet, parent, size_of_logout_message)

    return index
  end
end

-- ***********************************************************************
-- Return Bitfields Param Group

cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfields_param_group = {}

-- Calculate size of: Return Bitfields Param Group
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfields_param_group.size = function(buffer, offset)
  local index = 0

  index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_type.size

  index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_return_bitfields.size

  local number_of_return_bitfields = buffer(offset + 1, 1):uint()

  if number_of_return_bitfields >= 1 then
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_1.size

  end

  local number_of_return_bitfields = buffer(offset + 1, 1):uint()

  if number_of_return_bitfields >= 2 then
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_2.size

  end

  local number_of_return_bitfields = buffer(offset + 1, 1):uint()

  if number_of_return_bitfields >= 3 then
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_3.size

  end

  local number_of_return_bitfields = buffer(offset + 1, 1):uint()

  if number_of_return_bitfields >= 4 then
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_4.size

  end

  local number_of_return_bitfields = buffer(offset + 1, 1):uint()

  if number_of_return_bitfields >= 5 then
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_5.size

  end

  local number_of_return_bitfields = buffer(offset + 1, 1):uint()

  if number_of_return_bitfields >= 6 then
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_6.size

  end

  local number_of_return_bitfields = buffer(offset + 1, 1):uint()

  if number_of_return_bitfields >= 7 then
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_7.size

  end

  local number_of_return_bitfields = buffer(offset + 1, 1):uint()

  if number_of_return_bitfields >= 8 then
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_8.size

  end

  local number_of_return_bitfields = buffer(offset + 1, 1):uint()

  if number_of_return_bitfields >= 9 then
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_9.size

  end

  local number_of_return_bitfields = buffer(offset + 1, 1):uint()

  if number_of_return_bitfields >= 10 then
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_10.size

  end

  local number_of_return_bitfields = buffer(offset + 1, 1):uint()

  if number_of_return_bitfields >= 11 then
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_11.size

  end

  local number_of_return_bitfields = buffer(offset + 1, 1):uint()

  if number_of_return_bitfields >= 12 then
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_12.size

  end

  local number_of_return_bitfields = buffer(offset + 1, 1):uint()

  if number_of_return_bitfields >= 13 then
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_13.size

  end

  local number_of_return_bitfields = buffer(offset + 1, 1):uint()

  if number_of_return_bitfields >= 14 then
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_14.size

  end

  local number_of_return_bitfields = buffer(offset + 1, 1):uint()

  if number_of_return_bitfields >= 15 then
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_15.size

  end

  local number_of_return_bitfields = buffer(offset + 1, 1):uint()

  if number_of_return_bitfields >= 16 then
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_16.size

  end

  local number_of_return_bitfields = buffer(offset + 1, 1):uint()

  if number_of_return_bitfields >= 17 then
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_17.size

  end

  local number_of_return_bitfields = buffer(offset + 1, 1):uint()

  if number_of_return_bitfields >= 18 then
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_18.size

  end

  local number_of_return_bitfields = buffer(offset + 1, 1):uint()

  if number_of_return_bitfields >= 19 then
    index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_19.size

  end

  return index
end

-- Display: Return Bitfields Param Group
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfields_param_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Return Bitfields Param Group
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfields_param_group.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: Binary
  index, message_type = cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_type.dissect(buffer, index, packet, parent)

  -- Number Of Return Bitfields: Binary
  index, number_of_return_bitfields = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_return_bitfields.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Return Bitfield 1
  local return_bitfield_1 = nil

  local return_bitfield_1_exists = number_of_return_bitfields >= 1

  if return_bitfield_1_exists then

    -- Return Bitfield 1: Struct of 8 fields
    index, return_bitfield_1 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_1.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 2
  local return_bitfield_2 = nil

  local return_bitfield_2_exists = number_of_return_bitfields >= 2

  if return_bitfield_2_exists then

    -- Return Bitfield 2: Struct of 8 fields
    index, return_bitfield_2 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_2.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 3
  local return_bitfield_3 = nil

  local return_bitfield_3_exists = number_of_return_bitfields >= 3

  if return_bitfield_3_exists then

    -- Return Bitfield 3: Struct of 8 fields
    index, return_bitfield_3 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_3.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 4
  local return_bitfield_4 = nil

  local return_bitfield_4_exists = number_of_return_bitfields >= 4

  if return_bitfield_4_exists then

    -- Return Bitfield 4: Struct of 8 fields
    index, return_bitfield_4 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_4.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 5
  local return_bitfield_5 = nil

  local return_bitfield_5_exists = number_of_return_bitfields >= 5

  if return_bitfield_5_exists then

    -- Return Bitfield 5: Struct of 8 fields
    index, return_bitfield_5 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_5.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 6
  local return_bitfield_6 = nil

  local return_bitfield_6_exists = number_of_return_bitfields >= 6

  if return_bitfield_6_exists then

    -- Return Bitfield 6: Struct of 8 fields
    index, return_bitfield_6 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_6.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 7
  local return_bitfield_7 = nil

  local return_bitfield_7_exists = number_of_return_bitfields >= 7

  if return_bitfield_7_exists then

    -- Return Bitfield 7: Struct of 8 fields
    index, return_bitfield_7 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_7.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 8
  local return_bitfield_8 = nil

  local return_bitfield_8_exists = number_of_return_bitfields >= 8

  if return_bitfield_8_exists then

    -- Return Bitfield 8: Struct of 8 fields
    index, return_bitfield_8 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_8.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 9
  local return_bitfield_9 = nil

  local return_bitfield_9_exists = number_of_return_bitfields >= 9

  if return_bitfield_9_exists then

    -- Return Bitfield 9: Struct of 8 fields
    index, return_bitfield_9 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_9.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 10
  local return_bitfield_10 = nil

  local return_bitfield_10_exists = number_of_return_bitfields >= 10

  if return_bitfield_10_exists then

    -- Return Bitfield 10: Struct of 8 fields
    index, return_bitfield_10 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_10.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 11
  local return_bitfield_11 = nil

  local return_bitfield_11_exists = number_of_return_bitfields >= 11

  if return_bitfield_11_exists then

    -- Return Bitfield 11: Struct of 8 fields
    index, return_bitfield_11 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_11.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 12
  local return_bitfield_12 = nil

  local return_bitfield_12_exists = number_of_return_bitfields >= 12

  if return_bitfield_12_exists then

    -- Return Bitfield 12: Struct of 8 fields
    index, return_bitfield_12 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_12.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 13
  local return_bitfield_13 = nil

  local return_bitfield_13_exists = number_of_return_bitfields >= 13

  if return_bitfield_13_exists then

    -- Return Bitfield 13: Struct of 8 fields
    index, return_bitfield_13 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_13.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 14
  local return_bitfield_14 = nil

  local return_bitfield_14_exists = number_of_return_bitfields >= 14

  if return_bitfield_14_exists then

    -- Return Bitfield 14: Struct of 8 fields
    index, return_bitfield_14 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_14.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 15
  local return_bitfield_15 = nil

  local return_bitfield_15_exists = number_of_return_bitfields >= 15

  if return_bitfield_15_exists then

    -- Return Bitfield 15: Struct of 8 fields
    index, return_bitfield_15 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_15.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 16
  local return_bitfield_16 = nil

  local return_bitfield_16_exists = number_of_return_bitfields >= 16

  if return_bitfield_16_exists then

    -- Return Bitfield 16: Struct of 8 fields
    index, return_bitfield_16 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_16.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 17
  local return_bitfield_17 = nil

  local return_bitfield_17_exists = number_of_return_bitfields >= 17

  if return_bitfield_17_exists then

    -- Return Bitfield 17: Struct of 8 fields
    index, return_bitfield_17 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_17.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 18
  local return_bitfield_18 = nil

  local return_bitfield_18_exists = number_of_return_bitfields >= 18

  if return_bitfield_18_exists then

    -- Return Bitfield 18: Struct of 8 fields
    index, return_bitfield_18 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_18.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Return Bitfield 19
  local return_bitfield_19 = nil

  local return_bitfield_19_exists = number_of_return_bitfields >= 19

  if return_bitfield_19_exists then

    -- Return Bitfield 19: Struct of 8 fields
    index, return_bitfield_19 = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfield_19.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Return Bitfields Param Group
cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfields_param_group.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.return_bitfields_param_group, buffer(offset, 0))
    local index = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfields_param_group.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfields_param_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfields_param_group.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unit Sequences Param Group

cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequences_param_group = {}

-- Calculate size of: Unit Sequences Param Group
cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequences_param_group.size = function(buffer, offset)
  local index = 0

  index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.no_unspecified_unit_replay.size

  index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_units.size

  -- Calculate field size from count
  local unit_sequences_count = buffer(offset + index - 1, 1):uint()
  index = index + unit_sequences_count * 5

  return index
end

-- Display: Unit Sequences Param Group
cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequences_param_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Sequences Param Group
cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequences_param_group.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- No Unspecified Unit Replay: Binary
  index, no_unspecified_unit_replay = cboe_edgxequities_binaryorderentry_boe_v2_4_55.no_unspecified_unit_replay.dissect(buffer, index, packet, parent)

  -- Number Of Units: Binary
  index, number_of_units = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_units.dissect(buffer, index, packet, parent)

  -- Repeating: Unit Sequences
  for unit_sequences_index = 1, number_of_units do
    index, unit_sequences = cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequences.dissect(buffer, index, packet, parent, unit_sequences_index)
  end

  return index
end

-- Dissect: Unit Sequences Param Group
cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequences_param_group.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.unit_sequences_param_group, buffer(offset, 0))
    local index = cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequences_param_group.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequences_param_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequences_param_group.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- ParamGroupPayload: Raw message bytes

cboe_edgxequities_binaryorderentry_boe_v2_4_55.paramgrouppayload = {}

-- Dissect: ParamGroupPayload
cboe_edgxequities_binaryorderentry_boe_v2_4_55.paramgrouppayload.dissect = function(buffer, offset, packet, parent, param_group_type)
  -- Dissect Unit Sequences Param Group
  if param_group_type == 0x80 then
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequences_param_group.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Return Bitfields Param Group
  if param_group_type == 0x81 then
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.return_bitfields_param_group.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Param Group: Repeating parameter group appended to the Login Request and Login Response messages.
-- NumberOfParamGroups instances follow (count may be 0 — the group is optional). Each instance
-- starts with the 2-byte ParamGroupLength + 1-byte ParamGroupType header; the remaining
-- (ParamGroupLength - 3) payload bytes are interpreted per ParamGroupType (0x80 = Unit Sequences
-- Parameter Group, 0x81 = Return Bitfields Parameter Group). New parameter group types may be added
-- without notice; unrecognized types should be skipped using ParamGroupLength.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group = {}

-- Calculate size of: Param Group
cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group.size = function(buffer, offset)
  local index = 0

  index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group_length.size

  index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group_type.size

  -- Calculate runtime size of ParamGroupPayload field
  local paramgrouppayload_offset = offset + index
  local paramgrouppayload_type = buffer(paramgrouppayload_offset - 1, 1):uint()
  index = index + cboe_edgxequities_binaryorderentry_boe_v2_4_55.paramgrouppayload.size(buffer, paramgrouppayload_offset, paramgrouppayload_type)

  return index
end

-- Display: Param Group
cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Param Group
cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group.fields = function(buffer, offset, packet, parent, param_group_index)
  local index = offset

  -- Implicit Param Group Index
  if param_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.param_group_index, param_group_index)
    tree.set_generated(iteration)
  end

  -- Param Group Length: Binary
  index, param_group_length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group_length.dissect(buffer, index, packet, parent)

  -- Param Group Type: Binary
  index, param_group_type = cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group_type.dissect(buffer, index, packet, parent)

  -- ParamGroupPayload: Runtime Type with 2 branches
  index = cboe_edgxequities_binaryorderentry_boe_v2_4_55.paramgrouppayload.dissect(buffer, index, packet, parent, param_group_type)

  return index
end

-- Dissect: Param Group
cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group.dissect = function(buffer, offset, packet, parent, param_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.param_group, buffer(offset, 0))
    local index = cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group.fields(buffer, offset, packet, parent, param_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group.fields(buffer, offset, packet, parent, param_group_index)
  end
end

-- ***********************************************************************
-- Login Response Message: A Login Response message is sent in response to a Login Request message.
-- On a successful login, the LoginResponseStatus will be set to A. On a failed login,
-- LoginResponseStatus will be set to a value other than A, and LoginResponseText will be set to an
-- appropriate failure description.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_response_message = {}

-- Read runtime size of: Login Response Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_response_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 8, 2):le_uint()

  return message_length - 8
end

-- Display: Login Response Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_response_message.fields = function(buffer, offset, packet, parent, size_of_login_response_message)
  local index = offset

  -- Login Response Status: Alphanumeric
  index, login_response_status = cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_response_status.dissect(buffer, index, packet, parent)

  -- Login Response Text: Text
  index, login_response_text = cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_response_text.dissect(buffer, index, packet, parent)

  -- No Unspecified Unit Replay: Binary
  index, no_unspecified_unit_replay = cboe_edgxequities_binaryorderentry_boe_v2_4_55.no_unspecified_unit_replay.dissect(buffer, index, packet, parent)

  -- Last Received Sequence Number: Binary
  index, last_received_sequence_number = cboe_edgxequities_binaryorderentry_boe_v2_4_55.last_received_sequence_number.dissect(buffer, index, packet, parent)

  -- Number Of Units: Binary
  index, number_of_units = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_units.dissect(buffer, index, packet, parent)

  -- Repeating: Unit Sequences
  for unit_sequences_index = 1, number_of_units do
    index, unit_sequences = cboe_edgxequities_binaryorderentry_boe_v2_4_55.unit_sequences.dissect(buffer, index, packet, parent, unit_sequences_index)
  end

  -- Number Of Param Groups: Binary
  index, number_of_param_groups = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_param_groups.dissect(buffer, index, packet, parent)

  -- Repeating: Param Group
  for param_group_index = 1, number_of_param_groups do
    index, param_group = cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group.dissect(buffer, index, packet, parent, param_group_index)
  end

  return index
end

-- Dissect: Login Response Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_response_message.dissect = function(buffer, offset, packet, parent, size_of_login_response_message)
  local size_of_login_response_message = cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_response_message.size(buffer, offset)
  local index = offset + size_of_login_response_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.login_response_message, buffer(offset, 0))
    local current = cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_response_message.fields(buffer, offset, packet, parent, size_of_login_response_message)
    tree.set_len(parent, size_of_login_response_message)
    local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_response_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_response_message.fields(buffer, offset, packet, parent, size_of_login_response_message)

    return index
  end
end

-- ***********************************************************************
-- Client Heartbeat Message: Client Heartbeat messages are sent from Member to Cboe if no other data
-- has been sent in that direction for one second.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.client_heartbeat_message = {}

-- Display: Client Heartbeat Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.client_heartbeat_message.display = function(packet, parent, length)
  return "Client Heartbeat Message"
end


-- Dissect: Client Heartbeat Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.client_heartbeat_message.dissect = function(buffer, offset, packet, parent)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.client_heartbeat_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Logout Request Message: To end the session, the Member should send a Logout Request message. Cboe
-- will finish sending any queued data and finally respond with a Logout message and close the
-- connection.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_request_message = {}

-- Display: Logout Request Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_request_message.display = function(packet, parent, length)
  return "Logout Request Message"
end


-- Dissect: Logout Request Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_request_message.dissect = function(buffer, offset, packet, parent)
  local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_request_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Login Request Message: A Login Request message must be sent as the first message upon connection.
-- A number of repeating parameter groups are sent at the end of the message.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_request_message = {}

-- Read runtime size of: Login Request Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_request_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 8, 2):le_uint()

  return message_length - 8
end

-- Display: Login Request Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_request_message.fields = function(buffer, offset, packet, parent, size_of_login_request_message)
  local index = offset

  -- Session Sub Id: Alphanumeric
  index, session_sub_id = cboe_edgxequities_binaryorderentry_boe_v2_4_55.session_sub_id.dissect(buffer, index, packet, parent)

  -- Username: Alphanumeric
  index, username = cboe_edgxequities_binaryorderentry_boe_v2_4_55.username.dissect(buffer, index, packet, parent)

  -- Password: Alphanumeric
  index, password = cboe_edgxequities_binaryorderentry_boe_v2_4_55.password.dissect(buffer, index, packet, parent)

  -- Number Of Param Groups: Binary
  index, number_of_param_groups = cboe_edgxequities_binaryorderentry_boe_v2_4_55.number_of_param_groups.dissect(buffer, index, packet, parent)

  -- Repeating: Param Group
  for param_group_index = 1, number_of_param_groups do
    index, param_group = cboe_edgxequities_binaryorderentry_boe_v2_4_55.param_group.dissect(buffer, index, packet, parent, param_group_index)
  end

  return index
end

-- Dissect: Login Request Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_request_message.dissect = function(buffer, offset, packet, parent, size_of_login_request_message)
  local size_of_login_request_message = cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_request_message.size(buffer, offset)
  local index = offset + size_of_login_request_message

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.login_request_message, buffer(offset, 0))
    local current = cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_request_message.fields(buffer, offset, packet, parent, size_of_login_request_message)
    tree.set_len(parent, size_of_login_request_message)
    local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_request_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_request_message.fields(buffer, offset, packet, parent, size_of_login_request_message)

    return index
  end
end

-- ***********************************************************************
-- Message: Branch

cboe_edgxequities_binaryorderentry_boe_v2_4_55.message = {}

-- Dissect: Message
cboe_edgxequities_binaryorderentry_boe_v2_4_55.message.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Login Request Message
  if message_type == 0x37 then
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Logout Request Message
  if message_type == 0x02 then
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_request_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Client Heartbeat Message
  if message_type == 0x03 then
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.client_heartbeat_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Login Response Message
  if message_type == 0x24 then
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.login_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Logout Message
  if message_type == 0x08 then
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.logout_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Server Heartbeat Message
  if message_type == 0x09 then
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.server_heartbeat_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Replay Complete Message
  if message_type == 0x13 then
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.replay_complete_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect New Order Message
  if message_type == 0x38 then
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.new_order_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Cancel Order Message
  if message_type == 0x39 then
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_order_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Modify Order Message
  if message_type == 0x3A then
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.modify_order_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Purge Orders Message
  if message_type == 0x47 then
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_orders_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Acknowledgment Message
  if message_type == 0x25 then
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_acknowledgment_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Rejected Message
  if message_type == 0x26 then
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_rejected_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Modified Message
  if message_type == 0x27 then
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_modified_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Restated Message
  if message_type == 0x28 then
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_restated_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect User Modify Rejected Message
  if message_type == 0x29 then
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.user_modify_rejected_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Cancelled Message
  if message_type == 0x2A then
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_cancelled_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Cancel Rejected Message
  if message_type == 0x2B then
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.cancel_rejected_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Execution Message
  if message_type == 0x2C then
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.order_execution_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Cancel Or Correct Message
  if message_type == 0x2D then
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.trade_cancel_or_correct_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Mass Cancel Acknowledgment Message
  if message_type == 0x36 then
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.mass_cancel_acknowledgment_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Purge Rejected Message
  if message_type == 0x48 then
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.purge_rejected_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: 10-byte BOE v2 message header. Every message starts with StartOfMessage = 0xBA
-- 0xBA.

cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_header = {}

-- Size: Message Header
cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_header.size =
  cboe_edgxequities_binaryorderentry_boe_v2_4_55.start_of_message.size + 
  cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_length.size + 
  cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_type.size + 
  cboe_edgxequities_binaryorderentry_boe_v2_4_55.matching_unit.size + 
  cboe_edgxequities_binaryorderentry_boe_v2_4_55.sequence_number.size

-- Display: Message Header
cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Start Of Message: 2 Byte Unsigned Fixed Width Integer
  index, start_of_message = cboe_edgxequities_binaryorderentry_boe_v2_4_55.start_of_message.dissect(buffer, index, packet, parent)

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: Binary
  index, message_type = cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_type.dissect(buffer, index, packet, parent)

  -- Matching Unit: 1 Byte Unsigned Fixed Width Integer
  index, matching_unit = cboe_edgxequities_binaryorderentry_boe_v2_4_55.matching_unit.dissect(buffer, index, packet, parent)

  -- Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, sequence_number = cboe_edgxequities_binaryorderentry_boe_v2_4_55.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.fields.message_header, buffer(offset, 0))
    local index = cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Binary Order Entry Tcp Packet

cboe_edgxequities_binaryorderentry_boe_v2_4_55.packet = {}

-- Verify required size of Tcp packet
cboe_edgxequities_binaryorderentry_boe_v2_4_55.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_header.size
end

-- Dissect Packet
cboe_edgxequities_binaryorderentry_boe_v2_4_55.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Message Header: Struct of 5 fields
  index, message_header = cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 6, 1):uint()

  -- Message: Runtime Type with 22 branches
  index = cboe_edgxequities_binaryorderentry_boe_v2_4_55.message.dissect(buffer, index, packet, parent, message_type)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.init()
end

-- Dissector for Cboe EdgxEquities BinaryOrderEntry Boe 2.4.55
function omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.name

  local length = buffer:len()
  local index = 0

  -- Dissect each message the segment carries
  while index < length do
    local remaining = length - index

    -- The message length lives in the header: wait for the header before reading it
    if remaining < cboe_edgxequities_binaryorderentry_boe_v2_4_55.message_header.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index + 2, 2):le_uint() + 2
    -- Stop where the size cannot hold what it is read from: no message after it can be found
    if size < 10 then
      parent:add_proto_expert_info(omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.experts.message_length_too_small, "Packet of "..size.." bytes ends inside its Message Header")
      return length
    end

    -- A message split across segments: ask TCP for exactly the bytes still missing
    if remaining < size then
      packet.desegment_offset = index
      packet.desegment_len = size - remaining
      return length
    end

    local protocol = tree.add(parent, omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55, buffer(index, size), omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.description, "("..size.." Bytes)")
    cboe_edgxequities_binaryorderentry_boe_v2_4_55.packet.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
cboe_edgxequities_binaryorderentry_boe_v2_4_55.packet.fingerprint = function(buffer)
  if buffer:len() < 5 then
    return false
  end

  local message_type = buffer(4, 1):uint()

  -- Login Request Message
  if message_type == 0x37 then
    return true
  end

  -- Logout Request Message
  if message_type == 0x02 then
    return true
  end

  -- Client Heartbeat Message
  if message_type == 0x03 then
    return true
  end

  -- Login Response Message
  if message_type == 0x24 then
    return true
  end

  -- Logout Message
  if message_type == 0x08 then
    return true
  end

  -- Server Heartbeat Message
  if message_type == 0x09 then
    return true
  end

  -- Replay Complete Message
  if message_type == 0x13 then
    return true
  end

  -- New Order Message
  if message_type == 0x38 then
    return true
  end

  -- Cancel Order Message
  if message_type == 0x39 then
    return true
  end

  -- Modify Order Message
  if message_type == 0x3A then
    return true
  end

  -- Purge Orders Message
  if message_type == 0x47 then
    return true
  end

  -- Order Acknowledgment Message
  if message_type == 0x25 then
    return true
  end

  -- Order Rejected Message
  if message_type == 0x26 then
    return true
  end

  -- Order Modified Message
  if message_type == 0x27 then
    return true
  end

  -- Order Restated Message
  if message_type == 0x28 then
    return true
  end

  -- User Modify Rejected Message
  if message_type == 0x29 then
    return true
  end

  -- Order Cancelled Message
  if message_type == 0x2A then
    return true
  end

  -- Cancel Rejected Message
  if message_type == 0x2B then
    return true
  end

  -- Order Execution Message
  if message_type == 0x2C then
    return true
  end

  -- Trade Cancel Or Correct Message
  if message_type == 0x2D then
    return true
  end

  -- Mass Cancel Acknowledgment Message
  if message_type == 0x36 then
    return true
  end

  -- Purge Rejected Message
  if message_type == 0x48 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe EdgxEquities BinaryOrderEntry Boe 2.4.55 (Tcp)
local function omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_edgxequities_binaryorderentry_boe_v2_4_55.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp packet message dispatch
  if not cboe_edgxequities_binaryorderentry_boe_v2_4_55.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55
  omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe EdgxEquities BinaryOrderEntry Boe 2.4.55
omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55:register_heuristic("tcp", omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55_tcp_heuristic)

-- Register Cboe EdgxEquities BinaryOrderEntry Boe 2.4.55 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_cboe_edgxequities_binaryorderentry_boe_v2_4_55)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 2.4.55
--   Date: Friday, April 24, 2026
--   Specification: Cboe_US_Equities_BOE_Specification.pdf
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
