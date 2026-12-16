-----------------------------------------------------------------------
-- Memx MemxEquities Memo Sbe v1.9 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: The Members Exchange
--   Version: 1.9
--   Publication: Wednesday, May 25, 2022
--   Model: Memx.MemxEquities.Memo.Sbe.v1.9
--   Specification: MEMO SBE-v1_9.pdf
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

-- Memx MemxEquities Memo Sbe 1.9 Protocol
local omi_memx_memxequities_memo_sbe_v1_9 = Proto("Omi.Memx.MemxEquities.Memo.Sbe.v1.9", "Memx MemxEquities Memo Sbe 1.9")

-- Protocol table
local memx_memxequities_memo_sbe_v1_9 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Memx MemxEquities Memo Sbe 1.9 Fields
omi_memx_memxequities_memo_sbe_v1_9.fields.block_length = ProtoField.new("Block Length", "memx.memxequities.memo.sbe.v1.9.blocklength", ftypes.UINT16, nil, nil, nil, "Memx Udp Message Type")
omi_memx_memxequities_memo_sbe_v1_9.fields.cancel_group_id = ProtoField.new("Cancel Group Id", "memx.memxequities.memo.sbe.v1.9.cancelgroupid", ftypes.UINT16, nil, nil, nil, "CancelGroupId")
omi_memx_memxequities_memo_sbe_v1_9.fields.cancel_reason = ProtoField.new("Cancel Reason", "memx.memxequities.memo.sbe.v1.9.cancelreason", ftypes.UINT8, nil, nil, nil, "Reason code for order cancellation.")
omi_memx_memxequities_memo_sbe_v1_9.fields.client_sbe_message = ProtoField.new("Client Sbe Message", "memx.memxequities.memo.sbe.v1.9.clientsbemessage", ftypes.STRING, nil, nil, nil, "Sbe message sent by the firm to Memx")
omi_memx_memxequities_memo_sbe_v1_9.fields.clordid = ProtoField.new("ClOrdId", "memx.memxequities.memo.sbe.v1.9.clordid", ftypes.STRING)
omi_memx_memxequities_memo_sbe_v1_9.fields.count = ProtoField.new("Count", "memx.memxequities.memo.sbe.v1.9.count", ftypes.UINT32, nil, nil, nil, "Total number of messages to include in the replay")
omi_memx_memxequities_memo_sbe_v1_9.fields.cum_qty = ProtoField.new("Cum Qty", "memx.memxequities.memo.sbe.v1.9.cumqty", ftypes.UINT32, nil, nil, nil, "Total quantity (e.g. number of shares) filled.")
omi_memx_memxequities_memo_sbe_v1_9.fields.cust_order_capacity = ProtoField.new("Cust Order Capacity", "memx.memxequities.memo.sbe.v1.9.custordercapacity", ftypes.UINT8, nil, nil, nil, "Capacity of the customer placing the order.")
omi_memx_memxequities_memo_sbe_v1_9.fields.cxl_rej_reason = ProtoField.new("Cxl Rej Reason", "memx.memxequities.memo.sbe.v1.9.cxlrejreason", ftypes.UINT8, nil, nil, nil, "Code to identify reason for cancel rejection.")
omi_memx_memxequities_memo_sbe_v1_9.fields.cxl_rej_response_to = ProtoField.new("Cxl Rej Response To", "memx.memxequities.memo.sbe.v1.9.cxlrejresponseto", ftypes.UINT8, nil, nil, nil, "Identifies the request that this cancel reject is responding to.")
omi_memx_memxequities_memo_sbe_v1_9.fields.display_method = ProtoField.new("Display Method", "memx.memxequities.memo.sbe.v1.9.displaymethod", ftypes.UINT8, nil, nil, nil, "Defines the replenishment size behavior for a reserve order. This should be MEMO SBE v1.12 COPYRIGHT MEMX LLC 2023. ALL RIGHTS RESERVED. 26 Field Offset Length Type Tag Ref Num Req'd Description null for a fully displayed order.")
omi_memx_memxequities_memo_sbe_v1_9.fields.display_min_incr = ProtoField.new("Display Min Incr", "memx.memxequities.memo.sbe.v1.9.displayminincr", ftypes.UINT32, nil, nil, nil, "Defines the minimum increment to be used when calculating a random refresh of DisplayQty.")
omi_memx_memxequities_memo_sbe_v1_9.fields.display_qty = ProtoField.new("Display Qty", "memx.memxequities.memo.sbe.v1.9.displayqty", ftypes.UINT32, nil, nil, nil, "Quantity of the order to be displayed.")
omi_memx_memxequities_memo_sbe_v1_9.fields.exec_id = ProtoField.new("Exec Id", "memx.memxequities.memo.sbe.v1.9.execid", ftypes.UINT64, nil, nil, nil, "Unique identifier of execution message as assigned by the exchange. Uniqueness is guaranteed within a single trading day.")
omi_memx_memxequities_memo_sbe_v1_9.fields.exec_inst = ProtoField.new("Exec Inst", "memx.memxequities.memo.sbe.v1.9.execinst", ftypes.STRING, nil, nil, nil, "ExecInstType bit set")
omi_memx_memxequities_memo_sbe_v1_9.fields.exec_ref_id = ProtoField.new("Exec Ref Id", "memx.memxequities.memo.sbe.v1.9.execrefid", ftypes.UINT64, nil, nil, nil, "The ExecID of the trade being corrected")
omi_memx_memxequities_memo_sbe_v1_9.fields.exec_restatement_reason = ProtoField.new("Exec Restatement Reason", "memx.memxequities.memo.sbe.v1.9.execrestatementreason", ftypes.UINT8, nil, nil, nil, "The reason for the restatement.")
omi_memx_memxequities_memo_sbe_v1_9.fields.expire_time_utc = ProtoField.new("Expire Time", "memx.memxequities.memo.sbe.v1.9.expiretime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The expiration time of a GoodForTime TimeInForce order. Expiration time must be at least a 1 millisecond in the future. If omitted, expiration time will be set to the end of the MEMX post-market trading session. Specified in UTC timestamp since unix epoch in nanoseconds.")
omi_memx_memxequities_memo_sbe_v1_9.fields.expire_time = ProtoField.new("Expire Time", "memx.memxequities.memo.sbe.v1.9.expiretime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The expiration time of a GoodForTime TimeInForce order. Expiration time must be at least a 1 millisecond in the future. If omitted, expiration time will be set to the end of the MEMX post-market trading session. Specified in UTC timestamp since unix epoch in nanoseconds.")
omi_memx_memxequities_memo_sbe_v1_9.fields.extended_restatement_reason = ProtoField.new("Extended Restatement Reason", "memx.memxequities.memo.sbe.v1.9.extendedrestatementreason", ftypes.UINT8, nil, nil, nil, "When ExecRestatementReason = 99 (Other) this field contains additional information about the restatement.")
omi_memx_memxequities_memo_sbe_v1_9.fields.external_routing_not_allowed = ProtoField.new("External Routing Not Allowed", "memx.memxequities.memo.sbe.v1.9.externalroutingnotallowed", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "ExternalRoutingNotAllowed")
omi_memx_memxequities_memo_sbe_v1_9.fields.higher_than_price = ProtoField.new("Higher Than Price", "memx.memxequities.memo.sbe.v1.9.higherthanprice", ftypes.DOUBLE, nil, nil, nil, "For Mass Cancel scenario, Any order with a higher or equal limit price would be included in the cancel filter. This filter can only be used in conjunction with a specific symbol.")
omi_memx_memxequities_memo_sbe_v1_9.fields.intermarket_sweep = ProtoField.new("Intermarket Sweep", "memx.memxequities.memo.sbe.v1.9.intermarketsweep", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "IntermarketSweep")
omi_memx_memxequities_memo_sbe_v1_9.fields.last_liquidity_ind = ProtoField.new("Last Liquidity Ind", "memx.memxequities.memo.sbe.v1.9.lastliquidityind", ftypes.UINT8, nil, nil, nil, "Indicator denoting whether the referenced order removed liquidity from or added MEMO SBE v1.12 COPYRIGHT MEMX LLC 2023. ALL RIGHTS RESERVED. 37 Field Offset Length Type Tag Ref Num Req'd Description liquidity to the MEMX book.")
omi_memx_memxequities_memo_sbe_v1_9.fields.last_mkt = ProtoField.new("Last Mkt", "memx.memxequities.memo.sbe.v1.9.lastmkt", ftypes.STRING, nil, nil, nil, "Market of execution for last fill, or an indication of the market where an order was routed.")
omi_memx_memxequities_memo_sbe_v1_9.fields.last_px = ProtoField.new("Last Px", "memx.memxequities.memo.sbe.v1.9.lastpx", ftypes.DOUBLE, nil, nil, nil, "Price of this (last) fill.")
omi_memx_memxequities_memo_sbe_v1_9.fields.last_px_optional = ProtoField.new("Last Px Optional", "memx.memxequities.memo.sbe.v1.9.lastpxoptional", ftypes.DOUBLE, nil, nil, nil, "Price of this (last) fill.")
omi_memx_memxequities_memo_sbe_v1_9.fields.last_qty = ProtoField.new("Last Qty", "memx.memxequities.memo.sbe.v1.9.lastqty", ftypes.UINT32, nil, nil, nil, "Quantity (e.g. shares) bought/sold on this (last) fill.")
omi_memx_memxequities_memo_sbe_v1_9.fields.last_qty_optional = ProtoField.new("Last Qty Optional", "memx.memxequities.memo.sbe.v1.9.lastqtyoptional", ftypes.UINT32, nil, nil, nil, "Quantity (e.g. shares) bought/sold on this (last) fill.")
omi_memx_memxequities_memo_sbe_v1_9.fields.last_shares = ProtoField.new("Last Shares", "memx.memxequities.memo.sbe.v1.9.lastshares", ftypes.UINT32, nil, nil, nil, "ExecRestatementType(5): The number of shares that would have matched if this order had not been prevented from executing due to STP restrictions.")
omi_memx_memxequities_memo_sbe_v1_9.fields.leaves_qty = ProtoField.new("Leaves Qty", "memx.memxequities.memo.sbe.v1.9.leavesqty", ftypes.UINT32, nil, nil, nil, "Quantity open for further execution.")
omi_memx_memxequities_memo_sbe_v1_9.fields.link_id = ProtoField.new("Link Id", "memx.memxequities.memo.sbe.v1.9.linkid", ftypes.STRING, nil, nil, nil, "LnkId")
omi_memx_memxequities_memo_sbe_v1_9.fields.locate_reqd = ProtoField.new("Locate Reqd", "memx.memxequities.memo.sbe.v1.9.locatereqd", ftypes.STRING, nil, nil, nil, "Required on Short Sell and Short Sell Exempt orders only. Only acceptable value is 'N' which indicates the member has secured the required locate.")
omi_memx_memxequities_memo_sbe_v1_9.fields.login_reject_code = ProtoField.new("Login Reject Code", "memx.memxequities.memo.sbe.v1.9.loginrejectcode", ftypes.STRING, nil, nil, nil, "The code for the rejection type")
omi_memx_memxequities_memo_sbe_v1_9.fields.lower_than_price = ProtoField.new("Lower Than Price", "memx.memxequities.memo.sbe.v1.9.lowerthanprice", ftypes.DOUBLE, nil, nil, nil, "For Mass Cancel scenario, Any order with a lower or equal limit price would be included in the cancel filter. This filter can only be used in conjunction with a specific symbol.")
omi_memx_memxequities_memo_sbe_v1_9.fields.mass_cancel_reject_reason = ProtoField.new("Mass Cancel Reject Reason", "memx.memxequities.memo.sbe.v1.9.masscancelrejectreason", ftypes.UINT8, nil, nil, nil, "Reason code for order rejection.")
omi_memx_memxequities_memo_sbe_v1_9.fields.max_sequence_number = ProtoField.new("Max Sequence Number", "memx.memxequities.memo.sbe.v1.9.maxsequencenumber", ftypes.UINT64, nil, nil, nil, "The maximum sequence number currently published on this stream")
omi_memx_memxequities_memo_sbe_v1_9.fields.message_count = ProtoField.new("Message Count", "memx.memxequities.memo.sbe.v1.9.messagecount", ftypes.UINT32, nil, nil, nil, "The number of messages which were sent in the replay")
omi_memx_memxequities_memo_sbe_v1_9.fields.message_length = ProtoField.new("Message Length", "memx.memxequities.memo.sbe.v1.9.messagelength", ftypes.UINT16, nil, nil, nil, "Total bytes following the header (does not include this header)")
omi_memx_memxequities_memo_sbe_v1_9.fields.message_type = ProtoField.new("Message Type", "memx.memxequities.memo.sbe.v1.9.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_memx_memxequities_memo_sbe_v1_9.fields.min_qty = ProtoField.new("Min Qty", "memx.memxequities.memo.sbe.v1.9.minqty", ftypes.UINT32, nil, nil, nil, "Minimum quantity of an order to be executed.")
omi_memx_memxequities_memo_sbe_v1_9.fields.mpid = ProtoField.new("Mpid", "memx.memxequities.memo.sbe.v1.9.mpid", ftypes.STRING)
omi_memx_memxequities_memo_sbe_v1_9.fields.next_sequence_number = ProtoField.new("Next Sequence Number", "memx.memxequities.memo.sbe.v1.9.nextsequencenumber", ftypes.UINT64, nil, nil, nil, "The first requested sequence number")
omi_memx_memxequities_memo_sbe_v1_9.fields.ord_status = ProtoField.new("Ord Status", "memx.memxequities.memo.sbe.v1.9.ordstatus", ftypes.UINT8, nil, nil, nil, "The status of the order.")
omi_memx_memxequities_memo_sbe_v1_9.fields.ord_type = ProtoField.new("Ord Type", "memx.memxequities.memo.sbe.v1.9.ordtype", ftypes.UINT8, nil, nil, nil, "Type of the order. MEMO SBE v1.12 COPYRIGHT MEMX LLC 2023. ALL RIGHTS RESERVED. 25 Field Offset Length Type Tag Ref Num Req'd Description")
omi_memx_memxequities_memo_sbe_v1_9.fields.order_capacity = ProtoField.new("Order Capacity", "memx.memxequities.memo.sbe.v1.9.ordercapacity", ftypes.UINT8, nil, nil, nil, "Designates the capacity of the firm placing the order.")
omi_memx_memxequities_memo_sbe_v1_9.fields.order_id = ProtoField.new("Order Id", "memx.memxequities.memo.sbe.v1.9.orderid", ftypes.UINT64, nil, nil, nil, "OrderID as assigned by the exchange.")
omi_memx_memxequities_memo_sbe_v1_9.fields.order_id_optional = ProtoField.new("Order Id Optional", "memx.memxequities.memo.sbe.v1.9.orderidoptional", ftypes.UINT64, nil, nil, nil, "OrderID as assigned by the exchange.")
omi_memx_memxequities_memo_sbe_v1_9.fields.order_qty = ProtoField.new("Order Qty", "memx.memxequities.memo.sbe.v1.9.orderqty", ftypes.UINT32, nil, nil, nil, "Quantity ordered. This represents the number of shares. Number of shares may not exceed 1MM. The notional value of an order may not exceed $30MM.")
omi_memx_memxequities_memo_sbe_v1_9.fields.order_reject_reason = ProtoField.new("Order Reject Reason", "memx.memxequities.memo.sbe.v1.9.orderrejectreason", ftypes.UINT8, nil, nil, nil, "Reason code for order rejection.")
omi_memx_memxequities_memo_sbe_v1_9.fields.origclordid = ProtoField.new("OrigClOrdId", "memx.memxequities.memo.sbe.v1.9.origclordid", ftypes.STRING, nil, nil, nil, "ClOrdID (11) of the previous order (NOT the initial order of the day) .")
omi_memx_memxequities_memo_sbe_v1_9.fields.participate_do_not_initiate = ProtoField.new("Participate Do Not Initiate", "memx.memxequities.memo.sbe.v1.9.participatedonotinitiate", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "ParticipateDoNotInitiate")
omi_memx_memxequities_memo_sbe_v1_9.fields.peg_offset_value = ProtoField.new("Peg Offset Value", "memx.memxequities.memo.sbe.v1.9.pegoffsetvalue", ftypes.DOUBLE, nil, nil, nil, "Amount(signed) added to the peg for a pegged order.")
omi_memx_memxequities_memo_sbe_v1_9.fields.peg_price_type = ProtoField.new("Peg Price Type", "memx.memxequities.memo.sbe.v1.9.pegpricetype", ftypes.UINT8, nil, nil, nil, "Defines the type of peg.")
omi_memx_memxequities_memo_sbe_v1_9.fields.pending_message_count = ProtoField.new("Pending Message Count", "memx.memxequities.memo.sbe.v1.9.pendingmessagecount", ftypes.UINT32, nil, nil, nil, "The number of messages to be delivered in this replay")
omi_memx_memxequities_memo_sbe_v1_9.fields.price = ProtoField.new("Price", "memx.memxequities.memo.sbe.v1.9.price", ftypes.DOUBLE, nil, nil, nil, "Price per unit of quantity (e.g. per share).")
omi_memx_memxequities_memo_sbe_v1_9.fields.replay_reject_code = ProtoField.new("Replay Reject Code", "memx.memxequities.memo.sbe.v1.9.replayrejectcode", ftypes.STRING, nil, nil, nil, "The code for the rejection type")
omi_memx_memxequities_memo_sbe_v1_9.fields.reprice_behavior = ProtoField.new("Reprice Behavior", "memx.memxequities.memo.sbe.v1.9.repricebehavior", ftypes.UINT8, nil, nil, nil, "Defines the reprice behavior when market is locked or crossed.")
omi_memx_memxequities_memo_sbe_v1_9.fields.reprice_frequency = ProtoField.new("Reprice Frequency", "memx.memxequities.memo.sbe.v1.9.repricefrequency", ftypes.UINT8, nil, nil, nil, "Defines the frequency of a reprice. If this tag is not sent then the order will not be repriced.")
omi_memx_memxequities_memo_sbe_v1_9.fields.reserve_replenish_timing = ProtoField.new("Reserve Replenish Timing", "memx.memxequities.memo.sbe.v1.9.reservereplenishtiming", ftypes.UINT8, nil, nil, nil, "Defines the replenishment timing behavior for a reserve order.")
omi_memx_memxequities_memo_sbe_v1_9.fields.reserved_4_to_16 = ProtoField.new("Reserved 4 To 16", "memx.memxequities.memo.sbe.v1.9.reserved4to16", ftypes.UINT16, nil, base.DEC, 0xFFF8, "13 reserved bits")
omi_memx_memxequities_memo_sbe_v1_9.fields.risk_group_id = ProtoField.new("Risk Group Id", "memx.memxequities.memo.sbe.v1.9.riskgroupid", ftypes.UINT16, nil, nil, nil, "RiskGroupId")
omi_memx_memxequities_memo_sbe_v1_9.fields.schema_id = ProtoField.new("Schema Id", "memx.memxequities.memo.sbe.v1.9.schemaid", ftypes.UINT8, nil, nil, nil, "The identifier of a message schema")
omi_memx_memxequities_memo_sbe_v1_9.fields.self_trade_prevention = ProtoField.new("Self Trade Prevention", "memx.memxequities.memo.sbe.v1.9.selftradeprevention", ftypes.UINT8, nil, nil, nil, "Defines the desired behavior in the event of a wash. The UINT8 Null (0xFF) value disables self trade prevention.")
omi_memx_memxequities_memo_sbe_v1_9.fields.sending_time_utc = ProtoField.new("Sending Time", "memx.memxequities.memo.sbe.v1.9.sendingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time the ExecutionReport was sent. UTC timestamp since unix epoch with nanosecond precision.")
omi_memx_memxequities_memo_sbe_v1_9.fields.sending_time = ProtoField.new("Sending Time", "memx.memxequities.memo.sbe.v1.9.sendingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time the ExecutionReport was sent. UTC timestamp since unix epoch with nanosecond precision.")
omi_memx_memxequities_memo_sbe_v1_9.fields.server_sbe_message = ProtoField.new("Server Sbe Message", "memx.memxequities.memo.sbe.v1.9.serversbemessage", ftypes.STRING, nil, nil, nil, "Sbe message sent by Memx to the firm")
omi_memx_memxequities_memo_sbe_v1_9.fields.session_id = ProtoField.new("Session Id", "memx.memxequities.memo.sbe.v1.9.sessionid", ftypes.UINT64, nil, nil, nil, "The identifier for the session for which data is desired")
omi_memx_memxequities_memo_sbe_v1_9.fields.side = ProtoField.new("Side", "memx.memxequities.memo.sbe.v1.9.side", ftypes.UINT8, nil, nil, nil, "Side of order.")
omi_memx_memxequities_memo_sbe_v1_9.fields.side_optional = ProtoField.new("Side Optional", "memx.memxequities.memo.sbe.v1.9.sideoptional", ftypes.UINT8, nil, nil, nil, "Side of order.")
omi_memx_memxequities_memo_sbe_v1_9.fields.stp_group_id = ProtoField.new("Stp Group Id", "memx.memxequities.memo.sbe.v1.9.stpgroupid", ftypes.UINT16, nil, nil, nil, "StpGroupId")
omi_memx_memxequities_memo_sbe_v1_9.fields.stream_reject_code = ProtoField.new("Stream Reject Code", "memx.memxequities.memo.sbe.v1.9.streamrejectcode", ftypes.STRING, nil, nil, nil, "The code for the rejection type")
omi_memx_memxequities_memo_sbe_v1_9.fields.supported_request_mode = ProtoField.new("Supported Request Mode", "memx.memxequities.memo.sbe.v1.9.supportedrequestmode", ftypes.STRING, nil, nil, nil, "The request mode that this connection supports")
omi_memx_memxequities_memo_sbe_v1_9.fields.symbol = ProtoField.new("Symbol", "memx.memxequities.memo.sbe.v1.9.symbol", ftypes.STRING, nil, nil, nil, "CMS symbol tradable instrument.")
omi_memx_memxequities_memo_sbe_v1_9.fields.symbol_sfx = ProtoField.new("Symbol Sfx", "memx.memxequities.memo.sbe.v1.9.symbolsfx", ftypes.STRING, nil, nil, nil, "CMS symbol suffix. Additional information about the security (e.g. preferred, warrants, etc.).")
omi_memx_memxequities_memo_sbe_v1_9.fields.template_id = ProtoField.new("Template Id", "memx.memxequities.memo.sbe.v1.9.templateid", ftypes.UINT8, nil, nil, nil, "T8 Identifier of the message template")
omi_memx_memxequities_memo_sbe_v1_9.fields.time_in_force = ProtoField.new("Time In Force", "memx.memxequities.memo.sbe.v1.9.timeinforce", ftypes.UINT8, nil, nil, nil, "Defines the time during which an order is eligible for execution.")
omi_memx_memxequities_memo_sbe_v1_9.fields.token = ProtoField.new("Token", "memx.memxequities.memo.sbe.v1.9.token", ftypes.STRING, nil, nil, nil, "Login Token")
omi_memx_memxequities_memo_sbe_v1_9.fields.token_type = ProtoField.new("Token Type", "memx.memxequities.memo.sbe.v1.9.tokentype", ftypes.STRING, nil, nil, nil, "Login Token type")
omi_memx_memxequities_memo_sbe_v1_9.fields.total_sequence_count = ProtoField.new("Total Sequence Count", "memx.memxequities.memo.sbe.v1.9.totalsequencecount", ftypes.UINT64, nil, nil, nil, "The count of messages that were sent on this stream")
omi_memx_memxequities_memo_sbe_v1_9.fields.transact_time_utc = ProtoField.new("Transact Time", "memx.memxequities.memo.sbe.v1.9.transacttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time at which the transaction occurred. UTC timestamp since epoch with nanosecond precision.")
omi_memx_memxequities_memo_sbe_v1_9.fields.transact_time = ProtoField.new("Transact Time", "memx.memxequities.memo.sbe.v1.9.transacttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time at which the transaction occurred. UTC timestamp since epoch with nanosecond precision.")
omi_memx_memxequities_memo_sbe_v1_9.fields.trd_match_id = ProtoField.new("Trd Match Id", "memx.memxequities.memo.sbe.v1.9.trdmatchid", ftypes.UINT64, nil, nil, nil, "Identifier assigned to the Trade by the matching system. In case of executions on orders routed to another exchange, the TrdMatchID field will be filled on a best-effort basis.")
omi_memx_memxequities_memo_sbe_v1_9.fields.trd_matching_id = ProtoField.new("Trd Matching Id", "memx.memxequities.memo.sbe.v1.9.trdmatchingid", ftypes.UINT64, nil, nil, nil, "TrdMatchingID")
omi_memx_memxequities_memo_sbe_v1_9.fields.version = ProtoField.new("Version", "memx.memxequities.memo.sbe.v1.9.version", ftypes.UINT16, nil, nil, nil, "The version number of the message schema that was used to encode a message")

-- Memx MemxEquities Memo Sbe 1.9 Framing
omi_memx_memxequities_memo_sbe_v1_9.fields.client_packet = ProtoField.new("Client Packet", "memx.memxequities.memo.sbe.v1.9.clientpacket", ftypes.STRING, nil, nil, nil, "Memx Tcp packet sent by the firm to Memx")
omi_memx_memxequities_memo_sbe_v1_9.fields.common_header = ProtoField.new("Common Header", "memx.memxequities.memo.sbe.v1.9.commonheader", ftypes.STRING, nil, nil, nil, "Tcp Common Header")
omi_memx_memxequities_memo_sbe_v1_9.fields.sbe_header = ProtoField.new("Sbe Header", "memx.memxequities.memo.sbe.v1.9.sbeheader", ftypes.STRING)
omi_memx_memxequities_memo_sbe_v1_9.fields.server_packet = ProtoField.new("Server Packet", "memx.memxequities.memo.sbe.v1.9.serverpacket", ftypes.STRING, nil, nil, nil, "Memx Tcp packet sent by Memx to the firm")

-- Memx MemxEquities Memo 1.9 Session Messages
omi_memx_memxequities_memo_sbe_v1_9.fields.end_of_session_message = ProtoField.new("End Of Session Message", "memx.memxequities.memo.sbe.v1.9.endofsessionmessage", ftypes.BYTES, nil, nil, nil, "No additional messages will be received on the previously active session once this message has been received")
omi_memx_memxequities_memo_sbe_v1_9.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "memx.memxequities.memo.sbe.v1.9.heartbeatmessage", ftypes.BYTES, nil, nil, nil, "Heartbeats are sent from the client to the server, and the server to the client periodically")
omi_memx_memxequities_memo_sbe_v1_9.fields.login_accepted_message = ProtoField.new("Login Accepted Message", "memx.memxequities.memo.sbe.v1.9.loginacceptedmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Login Accepted Message")
omi_memx_memxequities_memo_sbe_v1_9.fields.login_rejected_message = ProtoField.new("Login Rejected Message", "memx.memxequities.memo.sbe.v1.9.loginrejectedmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Login Rejected Message")
omi_memx_memxequities_memo_sbe_v1_9.fields.login_request_message = ProtoField.new("Login Request Message", "memx.memxequities.memo.sbe.v1.9.loginrequestmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Login message")
omi_memx_memxequities_memo_sbe_v1_9.fields.replay_all_request_message = ProtoField.new("Replay All Request Message", "memx.memxequities.memo.sbe.v1.9.replayallrequestmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Replay All Request message")
omi_memx_memxequities_memo_sbe_v1_9.fields.replay_begin_message = ProtoField.new("Replay Begin Message", "memx.memxequities.memo.sbe.v1.9.replaybeginmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Replay Begin Message")
omi_memx_memxequities_memo_sbe_v1_9.fields.replay_complete_message = ProtoField.new("Replay Complete Message", "memx.memxequities.memo.sbe.v1.9.replaycompletemessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Replay Complete Message")
omi_memx_memxequities_memo_sbe_v1_9.fields.replay_rejected_message = ProtoField.new("Replay Rejected Message", "memx.memxequities.memo.sbe.v1.9.replayrejectedmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Replay Rejected Message")
omi_memx_memxequities_memo_sbe_v1_9.fields.replay_request_message = ProtoField.new("Replay Request Message", "memx.memxequities.memo.sbe.v1.9.replayrequestmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Replay Request message")
omi_memx_memxequities_memo_sbe_v1_9.fields.sequenced_message = ProtoField.new("Sequenced Message", "memx.memxequities.memo.sbe.v1.9.sequencedmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp sequenced message")
omi_memx_memxequities_memo_sbe_v1_9.fields.start_of_session_message = ProtoField.new("Start Of Session Message", "memx.memxequities.memo.sbe.v1.9.startofsessionmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Start of Session Message")
omi_memx_memxequities_memo_sbe_v1_9.fields.stream_begin_message = ProtoField.new("Stream Begin Message", "memx.memxequities.memo.sbe.v1.9.streambeginmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Stream Begin Message")
omi_memx_memxequities_memo_sbe_v1_9.fields.stream_complete_message = ProtoField.new("Stream Complete Message", "memx.memxequities.memo.sbe.v1.9.streamcompletemessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Stream Complete Message")
omi_memx_memxequities_memo_sbe_v1_9.fields.stream_rejected_message = ProtoField.new("Stream Rejected Message", "memx.memxequities.memo.sbe.v1.9.streamrejectedmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Stream Rejected Message")
omi_memx_memxequities_memo_sbe_v1_9.fields.stream_request_message = ProtoField.new("Stream Request Message", "memx.memxequities.memo.sbe.v1.9.streamrequestmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Stream Request message")
omi_memx_memxequities_memo_sbe_v1_9.fields.unsequenced_message = ProtoField.new("Unsequenced Message", "memx.memxequities.memo.sbe.v1.9.unsequencedmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp unsequenced message")

-- Memx MemxEquities Memo 1.9 Application Messages
omi_memx_memxequities_memo_sbe_v1_9.fields.execution_report_canceled_message = ProtoField.new("Execution Report Canceled Message", "memx.memxequities.memo.sbe.v1.9.executionreportcanceledmessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_CanceledMessage")
omi_memx_memxequities_memo_sbe_v1_9.fields.execution_report_new_message = ProtoField.new("Execution Report New Message", "memx.memxequities.memo.sbe.v1.9.executionreportnewmessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_NewMessage")
omi_memx_memxequities_memo_sbe_v1_9.fields.execution_report_pending_cancel_message = ProtoField.new("Execution Report Pending Cancel Message", "memx.memxequities.memo.sbe.v1.9.executionreportpendingcancelmessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_PendingCancelMessage")
omi_memx_memxequities_memo_sbe_v1_9.fields.execution_report_pending_new_message = ProtoField.new("Execution Report Pending New Message", "memx.memxequities.memo.sbe.v1.9.executionreportpendingnewmessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_PendingNewMessage")
omi_memx_memxequities_memo_sbe_v1_9.fields.execution_report_pending_replace_message = ProtoField.new("Execution Report Pending Replace Message", "memx.memxequities.memo.sbe.v1.9.executionreportpendingreplacemessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_PendingReplaceMessage")
omi_memx_memxequities_memo_sbe_v1_9.fields.execution_report_rejected_message = ProtoField.new("Execution Report Rejected Message", "memx.memxequities.memo.sbe.v1.9.executionreportrejectedmessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_RejectedMessage")
omi_memx_memxequities_memo_sbe_v1_9.fields.execution_report_replaced_message = ProtoField.new("Execution Report Replaced Message", "memx.memxequities.memo.sbe.v1.9.executionreportreplacedmessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_ReplacedMessage")
omi_memx_memxequities_memo_sbe_v1_9.fields.execution_report_restatement_message = ProtoField.new("Execution Report Restatement Message", "memx.memxequities.memo.sbe.v1.9.executionreportrestatementmessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_RestatementMessage")
omi_memx_memxequities_memo_sbe_v1_9.fields.execution_report_trade_break_message = ProtoField.new("Execution Report Trade Break Message", "memx.memxequities.memo.sbe.v1.9.executionreporttradebreakmessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_TradeBreakMessage")
omi_memx_memxequities_memo_sbe_v1_9.fields.execution_report_trade_correction_message = ProtoField.new("Execution Report Trade Correction Message", "memx.memxequities.memo.sbe.v1.9.executionreporttradecorrectionmessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_TradeCorrectionMessage")
omi_memx_memxequities_memo_sbe_v1_9.fields.execution_report_trade_message = ProtoField.new("Execution Report Trade Message", "memx.memxequities.memo.sbe.v1.9.executionreporttrademessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_TradeMessage")
omi_memx_memxequities_memo_sbe_v1_9.fields.mass_cancel_done_message = ProtoField.new("Mass Cancel Done Message", "memx.memxequities.memo.sbe.v1.9.masscanceldonemessage", ftypes.STRING, nil, nil, nil, "MassCancelDoneMessage")
omi_memx_memxequities_memo_sbe_v1_9.fields.mass_cancel_reject_message = ProtoField.new("Mass Cancel Reject Message", "memx.memxequities.memo.sbe.v1.9.masscancelrejectmessage", ftypes.STRING, nil, nil, nil, "MassCancelRejectMessage")
omi_memx_memxequities_memo_sbe_v1_9.fields.mass_cancel_request_message = ProtoField.new("Mass Cancel Request Message", "memx.memxequities.memo.sbe.v1.9.masscancelrequestmessage", ftypes.STRING, nil, nil, nil, "MassCancelRequestMessage")
omi_memx_memxequities_memo_sbe_v1_9.fields.new_order_single_message = ProtoField.new("New Order Single Message", "memx.memxequities.memo.sbe.v1.9.newordersinglemessage", ftypes.STRING, nil, nil, nil, "NewOrderSingleMessage")
omi_memx_memxequities_memo_sbe_v1_9.fields.order_cancel_reject_message = ProtoField.new("Order Cancel Reject Message", "memx.memxequities.memo.sbe.v1.9.ordercancelrejectmessage", ftypes.STRING, nil, nil, nil, "OrderCancelRejectMessage")
omi_memx_memxequities_memo_sbe_v1_9.fields.order_cancel_replace_request_message = ProtoField.new("Order Cancel Replace Request Message", "memx.memxequities.memo.sbe.v1.9.ordercancelreplacerequestmessage", ftypes.STRING, nil, nil, nil, "OrderCancelReplaceRequestMessage")
omi_memx_memxequities_memo_sbe_v1_9.fields.order_cancel_request_message = ProtoField.new("Order Cancel Request Message", "memx.memxequities.memo.sbe.v1.9.ordercancelrequestmessage", ftypes.STRING, nil, nil, nil, "OrderCancelRequestMessage")
omi_memx_memxequities_memo_sbe_v1_9.fields.pending_mass_cancel_message = ProtoField.new("Pending Mass Cancel Message", "memx.memxequities.memo.sbe.v1.9.pendingmasscancelmessage", ftypes.STRING, nil, nil, nil, "PendingMassCancelMessage")

-----------------------------------------------------------------------
-- Memx MemxEquities Memo Sbe 1.9 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
memx_memxequities_memo_sbe_v1_9.timestamp_format = 3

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

-- Memx MemxEquities Memo Sbe 1.9 Element Dissection Options
show.structs = true
show.headers = true
show.application_messages = true
show.session_messages = true

-- Register Memx MemxEquities Memo Sbe 1.9 Show Options
omi_memx_memxequities_memo_sbe_v1_9.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_memx_memxequities_memo_sbe_v1_9.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_memx_memxequities_memo_sbe_v1_9.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_memx_memxequities_memo_sbe_v1_9.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_memx_memxequities_memo_sbe_v1_9.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_memx_memxequities_memo_sbe_v1_9.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_memx_memxequities_memo_sbe_v1_9.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")

omi_memx_memxequities_memo_sbe_v1_9.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_memx_memxequities_memo_sbe_v1_9.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_memx_memxequities_memo_sbe_v1_9.prefs.show_application_messages then
    show.application_messages = omi_memx_memxequities_memo_sbe_v1_9.prefs.show_application_messages
  end
  if show.headers ~= omi_memx_memxequities_memo_sbe_v1_9.prefs.show_headers then
    show.headers = omi_memx_memxequities_memo_sbe_v1_9.prefs.show_headers
  end
  if show.session_messages ~= omi_memx_memxequities_memo_sbe_v1_9.prefs.show_session_messages then
    show.session_messages = omi_memx_memxequities_memo_sbe_v1_9.prefs.show_session_messages
  end
  if show.structs ~= omi_memx_memxequities_memo_sbe_v1_9.prefs.show_structs then
    show.structs = omi_memx_memxequities_memo_sbe_v1_9.prefs.show_structs
  end
  if memx_memxequities_memo_sbe_v1_9.timestamp_format ~= omi_memx_memxequities_memo_sbe_v1_9.prefs.timestamp_format then
    memx_memxequities_memo_sbe_v1_9.timestamp_format = omi_memx_memxequities_memo_sbe_v1_9.prefs.timestamp_format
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
-- Memx MemxEquities Memo Sbe 1.9 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Block Length: Memx Udp Message Type

memx_memxequities_memo_sbe_v1_9.block_length = {}

-- Size: Block Length
memx_memxequities_memo_sbe_v1_9.block_length.size = 2

-- Parse: Block Length
memx_memxequities_memo_sbe_v1_9.block_length.parse = TvbRange.uint

-- Display: Block Length
memx_memxequities_memo_sbe_v1_9.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
memx_memxequities_memo_sbe_v1_9.block_length.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.block_length.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.block_length.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.block_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Group Id

memx_memxequities_memo_sbe_v1_9.cancel_group_id = {}

-- Size: Cancel Group Id
memx_memxequities_memo_sbe_v1_9.cancel_group_id.size = 2

-- Parse: Cancel Group Id
memx_memxequities_memo_sbe_v1_9.cancel_group_id.parse = TvbRange.uint

-- Display: Cancel Group Id
memx_memxequities_memo_sbe_v1_9.cancel_group_id.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Cancel Group Id: No Value"
  end

  return "Cancel Group Id: "..value
end

-- Dissect: Cancel Group Id
memx_memxequities_memo_sbe_v1_9.cancel_group_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.cancel_group_id.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.cancel_group_id.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.cancel_group_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.cancel_group_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Reason: Reason code for order cancellation.

memx_memxequities_memo_sbe_v1_9.cancel_reason = {}

-- Size: Cancel Reason
memx_memxequities_memo_sbe_v1_9.cancel_reason.size = 1

-- Parse: Cancel Reason
memx_memxequities_memo_sbe_v1_9.cancel_reason.parse = TvbRange.uint

-- Display: Cancel Reason
memx_memxequities_memo_sbe_v1_9.cancel_reason.display = function(value)
  if value == 0 then
    return "Cancel Reason: Other (0)"
  end
  if value == 1 then
    return "Cancel Reason: User Requested Cancel (1)"
  end
  if value == 4 then
    return "Cancel Reason: End Of Trading (4)"
  end
  if value == 5 then
    return "Cancel Reason: Limit Up Limit Down (5)"
  end
  if value == 6 then
    return "Cancel Reason: Halted (6)"
  end
  if value == 7 then
    return "Cancel Reason: Exchange Supervisory (7)"
  end
  if value == 8 then
    return "Cancel Reason: Order Expired (8)"
  end
  if value == 9 then
    return "Cancel Reason: Lock Or Cross Book (9)"
  end
  if value == 10 then
    return "Cancel Reason: Self Trade Prevention (10)"
  end
  if value == 11 then
    return "Cancel Reason: Insufficient Quotes (11)"
  end
  if value == 12 then
    return "Cancel Reason: Non Compliant Price (12)"
  end
  if value == 13 then
    return "Cancel Reason: Participant Disconnect (13)"
  end
  if value == 14 then
    return "Cancel Reason: Order Not Bookable (14)"
  end
  if value == 15 then
    return "Cancel Reason: Trade Protection Limits (15)"
  end
  if value == 16 then
    return "Cancel Reason: Unable To Route (16)"
  end
  if value == 17 then
    return "Cancel Reason: Firm Disabled (17)"
  end
  if value == 18 then
    return "Cancel Reason: Mpid Disabled (18)"
  end
  if value == 19 then
    return "Cancel Reason: Account Disabled (19)"
  end
  if value == 20 then
    return "Cancel Reason: Notional Exposure Risk Breached (20)"
  end
  if value == 255 then
    return "Cancel Reason: Null Value (255)"
  end
  if value == 255 then
    return "Cancel Reason: No Value"
  end

  return "Cancel Reason: Unknown("..value..")"
end

-- Dissect: Cancel Reason
memx_memxequities_memo_sbe_v1_9.cancel_reason.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.cancel_reason.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.cancel_reason.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.cancel_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.cancel_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- ClOrdId

memx_memxequities_memo_sbe_v1_9.clordid = {}

-- Size: ClOrdId
memx_memxequities_memo_sbe_v1_9.clordid.size = 16

-- Display: ClOrdId
memx_memxequities_memo_sbe_v1_9.clordid.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "ClOrdId: No Value"
  end

  return "ClOrdId: "..value
end

-- Dissect: ClOrdId
memx_memxequities_memo_sbe_v1_9.clordid.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.clordid.size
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

  local display = memx_memxequities_memo_sbe_v1_9.clordid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.clordid, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Count: Total number of messages to include in the replay

memx_memxequities_memo_sbe_v1_9.count = {}

-- Size: Count
memx_memxequities_memo_sbe_v1_9.count.size = 4

-- Parse: Count
memx_memxequities_memo_sbe_v1_9.count.parse = TvbRange.uint

-- Display: Count
memx_memxequities_memo_sbe_v1_9.count.display = function(value)
  return "Count: "..value
end

-- Dissect: Count
memx_memxequities_memo_sbe_v1_9.count.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.count.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.count.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cum Qty: Total quantity (e.g. number of shares) filled.

memx_memxequities_memo_sbe_v1_9.cum_qty = {}

-- Size: Cum Qty
memx_memxequities_memo_sbe_v1_9.cum_qty.size = 4

-- Parse: Cum Qty
memx_memxequities_memo_sbe_v1_9.cum_qty.parse = TvbRange.uint

-- Display: Cum Qty
memx_memxequities_memo_sbe_v1_9.cum_qty.display = function(value)
  return "Cum Qty: "..value
end

-- Dissect: Cum Qty
memx_memxequities_memo_sbe_v1_9.cum_qty.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.cum_qty.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.cum_qty.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.cum_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.cum_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cust Order Capacity: Capacity of the customer placing the order.

memx_memxequities_memo_sbe_v1_9.cust_order_capacity = {}

-- Size: Cust Order Capacity
memx_memxequities_memo_sbe_v1_9.cust_order_capacity.size = 1

-- Parse: Cust Order Capacity
memx_memxequities_memo_sbe_v1_9.cust_order_capacity.parse = TvbRange.uint

-- Display: Cust Order Capacity
memx_memxequities_memo_sbe_v1_9.cust_order_capacity.labels = {
  [1] = "Cust Order Capacity: Member Trading On Their Own Account (1)",
  [5] = "Cust Order Capacity: Retail Customer (5)",
  [255] = "Cust Order Capacity: Null Value (255)",
}

memx_memxequities_memo_sbe_v1_9.cust_order_capacity.display = function(value)
  return memx_memxequities_memo_sbe_v1_9.cust_order_capacity.labels[value] or "Cust Order Capacity: Unknown("..value..")"
end

-- Dissect: Cust Order Capacity
memx_memxequities_memo_sbe_v1_9.cust_order_capacity.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.cust_order_capacity.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.cust_order_capacity.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.cust_order_capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.cust_order_capacity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cxl Rej Reason: Code to identify reason for cancel rejection.

memx_memxequities_memo_sbe_v1_9.cxl_rej_reason = {}

-- Size: Cxl Rej Reason
memx_memxequities_memo_sbe_v1_9.cxl_rej_reason.size = 1

-- Parse: Cxl Rej Reason
memx_memxequities_memo_sbe_v1_9.cxl_rej_reason.parse = TvbRange.uint

-- Display: Cxl Rej Reason
memx_memxequities_memo_sbe_v1_9.cxl_rej_reason.labels = {
  [0] = "Cxl Rej Reason: Other (0)",
  [1] = "Cxl Rej Reason: Missing Symbol (1)",
  [2] = "Cxl Rej Reason: Missing Cl Ord Id (2)",
  [3] = "Cxl Rej Reason: Missing Orig Order Identifiers (3)",
  [4] = "Cxl Rej Reason: Ambiguous Orig Order Identifiers (4)",
  [5] = "Cxl Rej Reason: Unknown Orig Order (5)",
  [6] = "Cxl Rej Reason: Orig Order Symbol Not Matching Request Symbol (6)",
  [7] = "Cxl Rej Reason: Missing Locate (7)",
  [8] = "Cxl Rej Reason: Invalid Order Quantity (8)",
  [9] = "Cxl Rej Reason: Invalid Symbol (9)",
  [10] = "Cxl Rej Reason: Invalid Limit Price (10)",
  [11] = "Cxl Rej Reason: Invalid Limit Price Increment (11)",
  [12] = "Cxl Rej Reason: Invalid Locate (12)",
  [13] = "Cxl Rej Reason: Symbol Halted Or Paused (13)",
  [14] = "Cxl Rej Reason: Exchange Closed (14)",
  [15] = "Cxl Rej Reason: Duplicate Cl Ord Id (15)",
  [16] = "Cxl Rej Reason: Order Size Exceeds Limit (16)",
  [17] = "Cxl Rej Reason: Exceeded Max Notional Order Amt (17)",
  [18] = "Cxl Rej Reason: Unsupported Display Quantity Change (18)",
  [19] = "Cxl Rej Reason: Unsupported Ord Type Change (19)",
  [20] = "Cxl Rej Reason: Unsupported Side Change (20)",
  [21] = "Cxl Rej Reason: Unsupported Quantity Change (21)",
  [22] = "Cxl Rej Reason: Order In Pending State (22)",
  [23] = "Cxl Rej Reason: Block Session Risk Rule Violated (23)",
  [24] = "Cxl Rej Reason: Block Sell Short Risk Rule Violated (24)",
  [25] = "Cxl Rej Reason: Max Shares Per Order Risk Rule Breach (25)",
  [26] = "Cxl Rej Reason: No Nbbo Available (26)",
  [27] = "Cxl Rej Reason: Max Notional Value Per Order Risk Rule Breach (27)",
  [28] = "Cxl Rej Reason: Max Adv Percent Per Order Risk Rule Breach (28)",
  [29] = "Cxl Rej Reason: Price Percent Collar Risk Rule Violated (29)",
  [30] = "Cxl Rej Reason: Price Value Collar Risk Rule Violated (30)",
  [31] = "Cxl Rej Reason: Hard To Borrow Security Risk Rule Violated (31)",
  [32] = "Cxl Rej Reason: Invalid Side (32)",
  [33] = "Cxl Rej Reason: Invalid Ord Type (33)",
  [34] = "Cxl Rej Reason: Invalid Cl Ord Id (34)",
  [35] = "Cxl Rej Reason: Invalid Lnk Id (35)",
  [255] = "Cxl Rej Reason: Null Value (255)",
}

memx_memxequities_memo_sbe_v1_9.cxl_rej_reason.display = function(value)
  return memx_memxequities_memo_sbe_v1_9.cxl_rej_reason.labels[value] or "Cxl Rej Reason: Unknown("..value..")"
end

-- Dissect: Cxl Rej Reason
memx_memxequities_memo_sbe_v1_9.cxl_rej_reason.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.cxl_rej_reason.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.cxl_rej_reason.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.cxl_rej_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.cxl_rej_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cxl Rej Response To: Identifies the request that this cancel reject is responding to.

memx_memxequities_memo_sbe_v1_9.cxl_rej_response_to = {}

-- Size: Cxl Rej Response To
memx_memxequities_memo_sbe_v1_9.cxl_rej_response_to.size = 1

-- Parse: Cxl Rej Response To
memx_memxequities_memo_sbe_v1_9.cxl_rej_response_to.parse = TvbRange.uint

-- Display: Cxl Rej Response To
memx_memxequities_memo_sbe_v1_9.cxl_rej_response_to.labels = {
  [1] = "Cxl Rej Response To: Order Cancel Request (1)",
  [2] = "Cxl Rej Response To: Order Cancel Replace Request (2)",
  [255] = "Cxl Rej Response To: Null Value (255)",
}

memx_memxequities_memo_sbe_v1_9.cxl_rej_response_to.display = function(value)
  return memx_memxequities_memo_sbe_v1_9.cxl_rej_response_to.labels[value] or "Cxl Rej Response To: Unknown("..value..")"
end

-- Dissect: Cxl Rej Response To
memx_memxequities_memo_sbe_v1_9.cxl_rej_response_to.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.cxl_rej_response_to.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.cxl_rej_response_to.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.cxl_rej_response_to.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.cxl_rej_response_to, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Display Method: Defines the replenishment size behavior for a reserve order. This should be MEMO
-- SBE v1.12 COPYRIGHT MEMX LLC 2023. ALL RIGHTS RESERVED. 26 Field Offset Length Type Tag Ref Num
-- Req'd Description null for a fully displayed order.

memx_memxequities_memo_sbe_v1_9.display_method = {}

-- Size: Display Method
memx_memxequities_memo_sbe_v1_9.display_method.size = 1

-- Parse: Display Method
memx_memxequities_memo_sbe_v1_9.display_method.parse = TvbRange.uint

-- Display: Display Method
memx_memxequities_memo_sbe_v1_9.display_method.display = function(value)
  if value == 1 then
    return "Display Method: Initial (1)"
  end
  if value == 2 then
    return "Display Method: Random (2)"
  end
  if value == 3 then
    return "Display Method: Undisclosed (3)"
  end
  if value == 255 then
    return "Display Method: Null Value (255)"
  end
  if value == 255 then
    return "Display Method: No Value"
  end

  return "Display Method: Unknown("..value..")"
end

-- Dissect: Display Method
memx_memxequities_memo_sbe_v1_9.display_method.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.display_method.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.display_method.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.display_method.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.display_method, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Display Min Incr: Defines the minimum increment to be used when calculating a random refresh of
-- DisplayQty.

memx_memxequities_memo_sbe_v1_9.display_min_incr = {}

-- Size: Display Min Incr
memx_memxequities_memo_sbe_v1_9.display_min_incr.size = 4

-- Parse: Display Min Incr
memx_memxequities_memo_sbe_v1_9.display_min_incr.parse = TvbRange.uint

-- Display: Display Min Incr
memx_memxequities_memo_sbe_v1_9.display_min_incr.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Display Min Incr: No Value"
  end

  return "Display Min Incr: "..value
end

-- Dissect: Display Min Incr
memx_memxequities_memo_sbe_v1_9.display_min_incr.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.display_min_incr.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.display_min_incr.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.display_min_incr.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.display_min_incr, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Display Qty: Quantity of the order to be displayed.

memx_memxequities_memo_sbe_v1_9.display_qty = {}

-- Size: Display Qty
memx_memxequities_memo_sbe_v1_9.display_qty.size = 4

-- Parse: Display Qty
memx_memxequities_memo_sbe_v1_9.display_qty.parse = TvbRange.uint

-- Display: Display Qty
memx_memxequities_memo_sbe_v1_9.display_qty.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Display Qty: No Value"
  end

  return "Display Qty: "..value
end

-- Dissect: Display Qty
memx_memxequities_memo_sbe_v1_9.display_qty.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.display_qty.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.display_qty.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.display_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.display_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Id: Unique identifier of execution message as assigned by the exchange. Uniqueness is
-- guaranteed within a single trading day.

memx_memxequities_memo_sbe_v1_9.exec_id = {}

-- Size: Exec Id
memx_memxequities_memo_sbe_v1_9.exec_id.size = 8

-- Parse: Exec Id
memx_memxequities_memo_sbe_v1_9.exec_id.parse = TvbRange.uint64

-- Display: Exec Id
memx_memxequities_memo_sbe_v1_9.exec_id.display = function(value)
  return "Exec Id: "..value
end

-- Dissect: Exec Id
memx_memxequities_memo_sbe_v1_9.exec_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.exec_id.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.exec_id.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.exec_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Ref Id: The ExecID of the trade being corrected

memx_memxequities_memo_sbe_v1_9.exec_ref_id = {}

-- Size: Exec Ref Id
memx_memxequities_memo_sbe_v1_9.exec_ref_id.size = 8

-- Parse: Exec Ref Id
memx_memxequities_memo_sbe_v1_9.exec_ref_id.parse = TvbRange.uint64

-- Display: Exec Ref Id
memx_memxequities_memo_sbe_v1_9.exec_ref_id.display = function(value)
  return "Exec Ref Id: "..value
end

-- Dissect: Exec Ref Id
memx_memxequities_memo_sbe_v1_9.exec_ref_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.exec_ref_id.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.exec_ref_id.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.exec_ref_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.exec_ref_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Restatement Reason: The reason for the restatement.

memx_memxequities_memo_sbe_v1_9.exec_restatement_reason = {}

-- Size: Exec Restatement Reason
memx_memxequities_memo_sbe_v1_9.exec_restatement_reason.size = 1

-- Parse: Exec Restatement Reason
memx_memxequities_memo_sbe_v1_9.exec_restatement_reason.parse = TvbRange.uint

-- Display: Exec Restatement Reason
memx_memxequities_memo_sbe_v1_9.exec_restatement_reason.labels = {
  [1] = "Exec Restatement Reason: Order Reprice (1)",
  [2] = "Exec Restatement Reason: Self Trade Prevention (2)",
  [99] = "Exec Restatement Reason: Other (99)",
  [255] = "Exec Restatement Reason: Null Value (255)",
}

memx_memxequities_memo_sbe_v1_9.exec_restatement_reason.display = function(value)
  return memx_memxequities_memo_sbe_v1_9.exec_restatement_reason.labels[value] or "Exec Restatement Reason: Unknown("..value..")"
end

-- Dissect: Exec Restatement Reason
memx_memxequities_memo_sbe_v1_9.exec_restatement_reason.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.exec_restatement_reason.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.exec_restatement_reason.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.exec_restatement_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.exec_restatement_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expire Time: The expiration time of a GoodForTime TimeInForce order. Expiration time must be at
-- least a 1 millisecond in the future. If omitted, expiration time will be set to the end of the
-- MEMX post-market trading session. Specified in UTC timestamp since unix epoch in nanoseconds.

memx_memxequities_memo_sbe_v1_9.expire_time = {}

-- Size: Expire Time
memx_memxequities_memo_sbe_v1_9.expire_time.size = 8

-- Parse: Expire Time
memx_memxequities_memo_sbe_v1_9.expire_time.parse = TvbRange.uint64

-- Dissect: Expire Time
memx_memxequities_memo_sbe_v1_9.expire_time.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.expire_time.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.expire_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_memx_memxequities_memo_sbe_v1_9.fields.expire_time
  if memx_memxequities_memo_sbe_v1_9.timestamp_format == 3 then field = omi_memx_memxequities_memo_sbe_v1_9.fields.expire_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Expire Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Extended Restatement Reason: When ExecRestatementReason = 99 (Other) this field contains
-- additional information about the restatement.

memx_memxequities_memo_sbe_v1_9.extended_restatement_reason = {}

-- Size: Extended Restatement Reason
memx_memxequities_memo_sbe_v1_9.extended_restatement_reason.size = 1

-- Parse: Extended Restatement Reason
memx_memxequities_memo_sbe_v1_9.extended_restatement_reason.parse = TvbRange.uint

-- Display: Extended Restatement Reason
memx_memxequities_memo_sbe_v1_9.extended_restatement_reason.display = function(value)
  if value == 0 then
    return "Extended Restatement Reason: None (0)"
  end
  if value == 1 then
    return "Extended Restatement Reason: Set Nbbo (1)"
  end
  if value == 2 then
    return "Extended Restatement Reason: Joined Nbbo (2)"
  end
  if value == 255 then
    return "Extended Restatement Reason: Null Value (255)"
  end
  if value == 255 then
    return "Extended Restatement Reason: No Value"
  end

  return "Extended Restatement Reason: Unknown("..value..")"
end

-- Dissect: Extended Restatement Reason
memx_memxequities_memo_sbe_v1_9.extended_restatement_reason.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.extended_restatement_reason.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.extended_restatement_reason.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.extended_restatement_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.extended_restatement_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Higher Than Price: For Mass Cancel scenario, Any order with a higher or equal limit price would
-- be included in the cancel filter. This filter can only be used in conjunction with a specific
-- symbol.

memx_memxequities_memo_sbe_v1_9.higher_than_price = {}

-- Size: Higher Than Price
memx_memxequities_memo_sbe_v1_9.higher_than_price.size = 8

-- Parse: Higher Than Price
memx_memxequities_memo_sbe_v1_9.higher_than_price.parse = TvbRange.int64

-- Display: Higher Than Price
memx_memxequities_memo_sbe_v1_9.higher_than_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Higher Than Price: No Value"
  end

  return "Higher Than Price: "..value
end

-- Translate: Higher Than Price
memx_memxequities_memo_sbe_v1_9.higher_than_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Higher Than Price
memx_memxequities_memo_sbe_v1_9.higher_than_price.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.higher_than_price.size
  local range = buffer(offset, length)
  local raw = memx_memxequities_memo_sbe_v1_9.higher_than_price.parse(range)
  local value = memx_memxequities_memo_sbe_v1_9.higher_than_price.translate(raw)
  local display = memx_memxequities_memo_sbe_v1_9.higher_than_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.higher_than_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Liquidity Ind: Indicator denoting whether the referenced order removed liquidity from or
-- added MEMO SBE v1.12 COPYRIGHT MEMX LLC 2023. ALL RIGHTS RESERVED. 37 Field Offset Length Type
-- Tag Ref Num Req'd Description liquidity to the MEMX book.

memx_memxequities_memo_sbe_v1_9.last_liquidity_ind = {}

-- Size: Last Liquidity Ind
memx_memxequities_memo_sbe_v1_9.last_liquidity_ind.size = 1

-- Parse: Last Liquidity Ind
memx_memxequities_memo_sbe_v1_9.last_liquidity_ind.parse = TvbRange.uint

-- Display: Last Liquidity Ind
memx_memxequities_memo_sbe_v1_9.last_liquidity_ind.labels = {
  [1] = "Last Liquidity Ind: Add Displayed (1)",
  [2] = "Last Liquidity Ind: Removed (2)",
  [3] = "Last Liquidity Ind: Routed (3)",
  [4] = "Last Liquidity Ind: Cross (4)",
  [5] = "Last Liquidity Ind: Add Hidden (5)",
  [6] = "Last Liquidity Ind: Add Midpoint Peg (6)",
  [7] = "Last Liquidity Ind: Add Displayed Nbbo Improve (7)",
  [8] = "Last Liquidity Ind: Add Displayed Nbbo Join (8)",
  [101] = "Last Liquidity Ind: Retail Add Displayed (101)",
  [102] = "Last Liquidity Ind: Retail Removed (102)",
  [103] = "Last Liquidity Ind: Retail Routed (103)",
  [104] = "Last Liquidity Ind: Retail Cross (104)",
  [105] = "Last Liquidity Ind: Retail Add Hidden (105)",
  [106] = "Last Liquidity Ind: Retail Add Midpoint Peg (106)",
  [107] = "Last Liquidity Ind: Retail Add Displayed Nbbo Improve (107)",
  [108] = "Last Liquidity Ind: Retail Add Displayed Nbbo Join (108)",
  [109] = "Last Liquidity Ind: Retail Removed On Entry (109)",
  [255] = "Last Liquidity Ind: Null Value (255)",
}

memx_memxequities_memo_sbe_v1_9.last_liquidity_ind.display = function(value)
  return memx_memxequities_memo_sbe_v1_9.last_liquidity_ind.labels[value] or "Last Liquidity Ind: Unknown("..value..")"
end

-- Dissect: Last Liquidity Ind
memx_memxequities_memo_sbe_v1_9.last_liquidity_ind.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.last_liquidity_ind.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.last_liquidity_ind.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.last_liquidity_ind.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.last_liquidity_ind, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Mkt: Market of execution for last fill, or an indication of the market where an order was
-- routed.

memx_memxequities_memo_sbe_v1_9.last_mkt = {}

-- Size: Last Mkt
memx_memxequities_memo_sbe_v1_9.last_mkt.size = 1

-- Display: Last Mkt
memx_memxequities_memo_sbe_v1_9.last_mkt.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Last Mkt: No Value"
  end

  if value == "U" then
    return "Last Mkt: Memx (U)"
  end
  if value == "Q" then
    return "Last Mkt: Nasdaq (Q)"
  end
  if value == "B" then
    return "Last Mkt: Nasdaq Bx (B)"
  end
  if value == "X" then
    return "Last Mkt: Nasdaq Psx (X)"
  end
  if value == "N" then
    return "Last Mkt: Nyse (N)"
  end
  if value == "P" then
    return "Last Mkt: Arca (P)"
  end
  if value == "A" then
    return "Last Mkt: Nyse American (A)"
  end
  if value == "M" then
    return "Last Mkt: Nyse Chicago (M)"
  end
  if value == "C" then
    return "Last Mkt: Nyse National (C)"
  end
  if value == "K" then
    return "Last Mkt: Edgx (K)"
  end
  if value == "J" then
    return "Last Mkt: Edga (J)"
  end
  if value == "Z" then
    return "Last Mkt: Bats (Z)"
  end
  if value == "Y" then
    return "Last Mkt: Batsy (Y)"
  end
  if value == "V" then
    return "Last Mkt: Iex (V)"
  end
  if value == "L" then
    return "Last Mkt: Ltse (L)"
  end
  if value == "H" then
    return "Last Mkt: Eprl (H)"
  end
  if value == " " then
    return "Last Mkt: Null Value (<whitespace>)"
  end

  return "Last Mkt: Unknown("..value..")"
end

-- Dissect: Last Mkt
memx_memxequities_memo_sbe_v1_9.last_mkt.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.last_mkt.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = memx_memxequities_memo_sbe_v1_9.last_mkt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.last_mkt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Px: Price of this (last) fill.

memx_memxequities_memo_sbe_v1_9.last_px = {}

-- Size: Last Px
memx_memxequities_memo_sbe_v1_9.last_px.size = 8

-- Parse: Last Px
memx_memxequities_memo_sbe_v1_9.last_px.parse = TvbRange.int64

-- Display: Last Px
memx_memxequities_memo_sbe_v1_9.last_px.display = function(value)
  return "Last Px: "..value
end

-- Translate: Last Px
memx_memxequities_memo_sbe_v1_9.last_px.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Last Px
memx_memxequities_memo_sbe_v1_9.last_px.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.last_px.size
  local range = buffer(offset, length)
  local raw = memx_memxequities_memo_sbe_v1_9.last_px.parse(range)
  local value = memx_memxequities_memo_sbe_v1_9.last_px.translate(raw)
  local display = memx_memxequities_memo_sbe_v1_9.last_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.last_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Px Optional: Price of this (last) fill.

memx_memxequities_memo_sbe_v1_9.last_px_optional = {}

-- Size: Last Px Optional
memx_memxequities_memo_sbe_v1_9.last_px_optional.size = 8

-- Parse: Last Px Optional
memx_memxequities_memo_sbe_v1_9.last_px_optional.parse = TvbRange.int64

-- Display: Last Px Optional
memx_memxequities_memo_sbe_v1_9.last_px_optional.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Last Px Optional: No Value"
  end

  return "Last Px Optional: "..value
end

-- Translate: Last Px Optional
memx_memxequities_memo_sbe_v1_9.last_px_optional.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Last Px Optional
memx_memxequities_memo_sbe_v1_9.last_px_optional.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.last_px_optional.size
  local range = buffer(offset, length)
  local raw = memx_memxequities_memo_sbe_v1_9.last_px_optional.parse(range)
  local value = memx_memxequities_memo_sbe_v1_9.last_px_optional.translate(raw)
  local display = memx_memxequities_memo_sbe_v1_9.last_px_optional.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.last_px_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Qty: Quantity (e.g. shares) bought/sold on this (last) fill.

memx_memxequities_memo_sbe_v1_9.last_qty = {}

-- Size: Last Qty
memx_memxequities_memo_sbe_v1_9.last_qty.size = 4

-- Parse: Last Qty
memx_memxequities_memo_sbe_v1_9.last_qty.parse = TvbRange.uint

-- Display: Last Qty
memx_memxequities_memo_sbe_v1_9.last_qty.display = function(value)
  return "Last Qty: "..value
end

-- Dissect: Last Qty
memx_memxequities_memo_sbe_v1_9.last_qty.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.last_qty.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.last_qty.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.last_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.last_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Qty Optional: Quantity (e.g. shares) bought/sold on this (last) fill.

memx_memxequities_memo_sbe_v1_9.last_qty_optional = {}

-- Size: Last Qty Optional
memx_memxequities_memo_sbe_v1_9.last_qty_optional.size = 4

-- Parse: Last Qty Optional
memx_memxequities_memo_sbe_v1_9.last_qty_optional.parse = TvbRange.uint

-- Display: Last Qty Optional
memx_memxequities_memo_sbe_v1_9.last_qty_optional.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Last Qty Optional: No Value"
  end

  return "Last Qty Optional: "..value
end

-- Dissect: Last Qty Optional
memx_memxequities_memo_sbe_v1_9.last_qty_optional.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.last_qty_optional.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.last_qty_optional.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.last_qty_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.last_qty_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Shares: ExecRestatementType(5): The number of shares that would have matched if this order
-- had not been prevented from executing due to STP restrictions.

memx_memxequities_memo_sbe_v1_9.last_shares = {}

-- Size: Last Shares
memx_memxequities_memo_sbe_v1_9.last_shares.size = 4

-- Parse: Last Shares
memx_memxequities_memo_sbe_v1_9.last_shares.parse = TvbRange.uint

-- Display: Last Shares
memx_memxequities_memo_sbe_v1_9.last_shares.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Last Shares: No Value"
  end

  return "Last Shares: "..value
end

-- Dissect: Last Shares
memx_memxequities_memo_sbe_v1_9.last_shares.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.last_shares.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.last_shares.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.last_shares.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.last_shares, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leaves Qty: Quantity open for further execution.

memx_memxequities_memo_sbe_v1_9.leaves_qty = {}

-- Size: Leaves Qty
memx_memxequities_memo_sbe_v1_9.leaves_qty.size = 4

-- Parse: Leaves Qty
memx_memxequities_memo_sbe_v1_9.leaves_qty.parse = TvbRange.uint

-- Display: Leaves Qty
memx_memxequities_memo_sbe_v1_9.leaves_qty.display = function(value)
  return "Leaves Qty: "..value
end

-- Dissect: Leaves Qty
memx_memxequities_memo_sbe_v1_9.leaves_qty.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.leaves_qty.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.leaves_qty.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.leaves_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.leaves_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Link Id: LnkId

memx_memxequities_memo_sbe_v1_9.link_id = {}

-- Size: Link Id
memx_memxequities_memo_sbe_v1_9.link_id.size = 4

-- Display: Link Id
memx_memxequities_memo_sbe_v1_9.link_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Link Id: No Value"
  end

  return "Link Id: "..value
end

-- Dissect: Link Id
memx_memxequities_memo_sbe_v1_9.link_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.link_id.size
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

  local display = memx_memxequities_memo_sbe_v1_9.link_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.link_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Locate Reqd: Required on Short Sell and Short Sell Exempt orders only. Only acceptable value is
-- 'N' which indicates the member has secured the required locate.

memx_memxequities_memo_sbe_v1_9.locate_reqd = {}

-- Size: Locate Reqd
memx_memxequities_memo_sbe_v1_9.locate_reqd.size = 1

-- Display: Locate Reqd
memx_memxequities_memo_sbe_v1_9.locate_reqd.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Locate Reqd: No Value"
  end

  return "Locate Reqd: "..value
end

-- Dissect: Locate Reqd
memx_memxequities_memo_sbe_v1_9.locate_reqd.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.locate_reqd.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = memx_memxequities_memo_sbe_v1_9.locate_reqd.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Locate Reqd: No Value"
  end

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.locate_reqd, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Login Reject Code: The code for the rejection type

memx_memxequities_memo_sbe_v1_9.login_reject_code = {}

-- Size: Login Reject Code
memx_memxequities_memo_sbe_v1_9.login_reject_code.size = 1

-- Parse: Login Reject Code
memx_memxequities_memo_sbe_v1_9.login_reject_code.parse = TvbRange.string

-- Display: Login Reject Code
memx_memxequities_memo_sbe_v1_9.login_reject_code.labels = {
  ["T"] = "Login Reject Code: Malformed Token (T)",
  ["U"] = "Login Reject Code: Token Type Unsupported (U)",
  ["V"] = "Login Reject Code: Token Type Invalid (V)",
  ["A"] = "Login Reject Code: Authorization Failed (A)",
}

memx_memxequities_memo_sbe_v1_9.login_reject_code.display = function(value)
  return memx_memxequities_memo_sbe_v1_9.login_reject_code.labels[value] or "Login Reject Code: Unknown("..value..")"
end

-- Dissect: Login Reject Code
memx_memxequities_memo_sbe_v1_9.login_reject_code.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.login_reject_code.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.login_reject_code.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.login_reject_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.login_reject_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lower Than Price: For Mass Cancel scenario, Any order with a lower or equal limit price would be
-- included in the cancel filter. This filter can only be used in conjunction with a specific
-- symbol.

memx_memxequities_memo_sbe_v1_9.lower_than_price = {}

-- Size: Lower Than Price
memx_memxequities_memo_sbe_v1_9.lower_than_price.size = 8

-- Parse: Lower Than Price
memx_memxequities_memo_sbe_v1_9.lower_than_price.parse = TvbRange.int64

-- Display: Lower Than Price
memx_memxequities_memo_sbe_v1_9.lower_than_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Lower Than Price: No Value"
  end

  return "Lower Than Price: "..value
end

-- Translate: Lower Than Price
memx_memxequities_memo_sbe_v1_9.lower_than_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Lower Than Price
memx_memxequities_memo_sbe_v1_9.lower_than_price.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.lower_than_price.size
  local range = buffer(offset, length)
  local raw = memx_memxequities_memo_sbe_v1_9.lower_than_price.parse(range)
  local value = memx_memxequities_memo_sbe_v1_9.lower_than_price.translate(raw)
  local display = memx_memxequities_memo_sbe_v1_9.lower_than_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.lower_than_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Reject Reason: Reason code for order rejection.

memx_memxequities_memo_sbe_v1_9.mass_cancel_reject_reason = {}

-- Size: Mass Cancel Reject Reason
memx_memxequities_memo_sbe_v1_9.mass_cancel_reject_reason.size = 1

-- Parse: Mass Cancel Reject Reason
memx_memxequities_memo_sbe_v1_9.mass_cancel_reject_reason.parse = TvbRange.uint

-- Display: Mass Cancel Reject Reason
memx_memxequities_memo_sbe_v1_9.mass_cancel_reject_reason.labels = {
  [0] = "Mass Cancel Reject Reason: Other (0)",
  [1] = "Mass Cancel Reject Reason: Unknown Product (1)",
  [2] = "Mass Cancel Reject Reason: Unknown Side (2)",
  [3] = "Mass Cancel Reject Reason: Unknown Group Id (3)",
  [4] = "Mass Cancel Reject Reason: Higher Price Lower Or Equal To Lower Price (4)",
  [5] = "Mass Cancel Reject Reason: Product Missing For Price Restriction (5)",
  [6] = "Mass Cancel Reject Reason: Duplicate Cl Ord Id (6)",
  [7] = "Mass Cancel Reject Reason: Malformed Request Missing Cl Ord Id Field (7)",
  [8] = "Mass Cancel Reject Reason: Invalid Cancel Group Id (8)",
  [9] = "Mass Cancel Reject Reason: Invalid Cl Ord Id (9)",
  [10] = "Mass Cancel Reject Reason: Invalid Lower Price (10)",
  [11] = "Mass Cancel Reject Reason: Invalid Higher Price (11)",
  [255] = "Mass Cancel Reject Reason: Null Value (255)",
}

memx_memxequities_memo_sbe_v1_9.mass_cancel_reject_reason.display = function(value)
  return memx_memxequities_memo_sbe_v1_9.mass_cancel_reject_reason.labels[value] or "Mass Cancel Reject Reason: Unknown("..value..")"
end

-- Dissect: Mass Cancel Reject Reason
memx_memxequities_memo_sbe_v1_9.mass_cancel_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.mass_cancel_reject_reason.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.mass_cancel_reject_reason.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.mass_cancel_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.mass_cancel_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Max Sequence Number: The maximum sequence number currently published on this stream

memx_memxequities_memo_sbe_v1_9.max_sequence_number = {}

-- Size: Max Sequence Number
memx_memxequities_memo_sbe_v1_9.max_sequence_number.size = 8

-- Parse: Max Sequence Number
memx_memxequities_memo_sbe_v1_9.max_sequence_number.parse = TvbRange.uint64

-- Display: Max Sequence Number
memx_memxequities_memo_sbe_v1_9.max_sequence_number.display = function(value)
  return "Max Sequence Number: "..value
end

-- Dissect: Max Sequence Number
memx_memxequities_memo_sbe_v1_9.max_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.max_sequence_number.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.max_sequence_number.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.max_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.max_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Count: The number of messages which were sent in the replay

memx_memxequities_memo_sbe_v1_9.message_count = {}

-- Size: Message Count
memx_memxequities_memo_sbe_v1_9.message_count.size = 4

-- Parse: Message Count
memx_memxequities_memo_sbe_v1_9.message_count.parse = TvbRange.uint

-- Display: Message Count
memx_memxequities_memo_sbe_v1_9.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
memx_memxequities_memo_sbe_v1_9.message_count.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.message_count.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.message_count.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.message_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Length: Total bytes following the header (does not include this header)

memx_memxequities_memo_sbe_v1_9.message_length = {}

-- Size: Message Length
memx_memxequities_memo_sbe_v1_9.message_length.size = 2

-- Parse: Message Length
memx_memxequities_memo_sbe_v1_9.message_length.parse = TvbRange.uint

-- Display: Message Length
memx_memxequities_memo_sbe_v1_9.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
memx_memxequities_memo_sbe_v1_9.message_length.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.message_length.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.message_length.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: Code identifying this message type

memx_memxequities_memo_sbe_v1_9.message_type = {}

-- Size: Message Type
memx_memxequities_memo_sbe_v1_9.message_type.size = 1

-- Parse: Message Type
memx_memxequities_memo_sbe_v1_9.message_type.parse = TvbRange.uint

-- Display: Message Type
memx_memxequities_memo_sbe_v1_9.message_type.labels = {
  [0] = "Message Type: Heartbeat (0)",
  [100] = "Message Type: Login Request (100)",
  [101] = "Message Type: Replay Request (101)",
  [102] = "Message Type: Replay All Request (102)",
  [103] = "Message Type: Stream Request (103)",
  [104] = "Message Type: Unsequenced Message (104)",
  [1] = "Message Type: Login Accepted (1)",
  [2] = "Message Type: Login Rejected (2)",
  [3] = "Message Type: Start Of Session (3)",
  [4] = "Message Type: End Of Session (4)",
  [5] = "Message Type: Replay Begin (5)",
  [6] = "Message Type: Replay Rejected (6)",
  [7] = "Message Type: Replay Complete (7)",
  [8] = "Message Type: Stream Begin (8)",
  [9] = "Message Type: Stream Rejected (9)",
  [10] = "Message Type: Stream Complete (10)",
  [11] = "Message Type: Sequenced Message (11)",
}

memx_memxequities_memo_sbe_v1_9.message_type.display = function(value)
  return memx_memxequities_memo_sbe_v1_9.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
memx_memxequities_memo_sbe_v1_9.message_type.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.message_type.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.message_type.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Min Qty: Minimum quantity of an order to be executed.

memx_memxequities_memo_sbe_v1_9.min_qty = {}

-- Size: Min Qty
memx_memxequities_memo_sbe_v1_9.min_qty.size = 4

-- Parse: Min Qty
memx_memxequities_memo_sbe_v1_9.min_qty.parse = TvbRange.uint

-- Display: Min Qty
memx_memxequities_memo_sbe_v1_9.min_qty.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Min Qty: No Value"
  end

  return "Min Qty: "..value
end

-- Dissect: Min Qty
memx_memxequities_memo_sbe_v1_9.min_qty.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.min_qty.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.min_qty.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.min_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.min_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mpid

memx_memxequities_memo_sbe_v1_9.mpid = {}

-- Size: Mpid
memx_memxequities_memo_sbe_v1_9.mpid.size = 4

-- Display: Mpid
memx_memxequities_memo_sbe_v1_9.mpid.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Mpid: No Value"
  end

  return "Mpid: "..value
end

-- Dissect: Mpid
memx_memxequities_memo_sbe_v1_9.mpid.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.mpid.size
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

  local display = memx_memxequities_memo_sbe_v1_9.mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.mpid, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Next Sequence Number: The first requested sequence number

memx_memxequities_memo_sbe_v1_9.next_sequence_number = {}

-- Size: Next Sequence Number
memx_memxequities_memo_sbe_v1_9.next_sequence_number.size = 8

-- Parse: Next Sequence Number
memx_memxequities_memo_sbe_v1_9.next_sequence_number.parse = TvbRange.uint64

-- Display: Next Sequence Number
memx_memxequities_memo_sbe_v1_9.next_sequence_number.display = function(value)
  return "Next Sequence Number: "..value
end

-- Dissect: Next Sequence Number
memx_memxequities_memo_sbe_v1_9.next_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.next_sequence_number.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.next_sequence_number.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.next_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.next_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ord Status: The status of the order.

memx_memxequities_memo_sbe_v1_9.ord_status = {}

-- Size: Ord Status
memx_memxequities_memo_sbe_v1_9.ord_status.size = 1

-- Parse: Ord Status
memx_memxequities_memo_sbe_v1_9.ord_status.parse = TvbRange.uint

-- Display: Ord Status
memx_memxequities_memo_sbe_v1_9.ord_status.labels = {
  [1] = "Ord Status: New (1)",
  [2] = "Ord Status: Partial Filled (2)",
  [3] = "Ord Status: Filled (3)",
  [4] = "Ord Status: Canceled (4)",
  [5] = "Ord Status: Pending Cancel (5)",
  [6] = "Ord Status: Rejected (6)",
  [7] = "Ord Status: Pending New (7)",
  [8] = "Ord Status: Pending Replace (8)",
  [9] = "Ord Status: Expired (9)",
  [255] = "Ord Status: Null Value (255)",
}

memx_memxequities_memo_sbe_v1_9.ord_status.display = function(value)
  return memx_memxequities_memo_sbe_v1_9.ord_status.labels[value] or "Ord Status: Unknown("..value..")"
end

-- Dissect: Ord Status
memx_memxequities_memo_sbe_v1_9.ord_status.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.ord_status.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.ord_status.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.ord_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.ord_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ord Type: Type of the order. MEMO SBE v1.12 COPYRIGHT MEMX LLC 2023. ALL RIGHTS RESERVED. 25
-- Field Offset Length Type Tag Ref Num Req'd Description

memx_memxequities_memo_sbe_v1_9.ord_type = {}

-- Size: Ord Type
memx_memxequities_memo_sbe_v1_9.ord_type.size = 1

-- Parse: Ord Type
memx_memxequities_memo_sbe_v1_9.ord_type.parse = TvbRange.uint

-- Display: Ord Type
memx_memxequities_memo_sbe_v1_9.ord_type.labels = {
  [1] = "Ord Type: Market (1)",
  [2] = "Ord Type: Limit (2)",
  [3] = "Ord Type: Pegged (3)",
  [255] = "Ord Type: Null Value (255)",
}

memx_memxequities_memo_sbe_v1_9.ord_type.display = function(value)
  return memx_memxequities_memo_sbe_v1_9.ord_type.labels[value] or "Ord Type: Unknown("..value..")"
end

-- Dissect: Ord Type
memx_memxequities_memo_sbe_v1_9.ord_type.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.ord_type.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.ord_type.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.ord_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.ord_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Capacity: Designates the capacity of the firm placing the order.

memx_memxequities_memo_sbe_v1_9.order_capacity = {}

-- Size: Order Capacity
memx_memxequities_memo_sbe_v1_9.order_capacity.size = 1

-- Parse: Order Capacity
memx_memxequities_memo_sbe_v1_9.order_capacity.parse = TvbRange.uint

-- Display: Order Capacity
memx_memxequities_memo_sbe_v1_9.order_capacity.labels = {
  [1] = "Order Capacity: Agency (1)",
  [2] = "Order Capacity: Principal (2)",
  [3] = "Order Capacity: Riskless Principal (3)",
  [255] = "Order Capacity: Null Value (255)",
}

memx_memxequities_memo_sbe_v1_9.order_capacity.display = function(value)
  return memx_memxequities_memo_sbe_v1_9.order_capacity.labels[value] or "Order Capacity: Unknown("..value..")"
end

-- Dissect: Order Capacity
memx_memxequities_memo_sbe_v1_9.order_capacity.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.order_capacity.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.order_capacity.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.order_capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.order_capacity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id: OrderID as assigned by the exchange.

memx_memxequities_memo_sbe_v1_9.order_id = {}

-- Size: Order Id
memx_memxequities_memo_sbe_v1_9.order_id.size = 8

-- Parse: Order Id
memx_memxequities_memo_sbe_v1_9.order_id.parse = TvbRange.uint64

-- Display: Order Id
memx_memxequities_memo_sbe_v1_9.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
memx_memxequities_memo_sbe_v1_9.order_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.order_id.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.order_id.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id Optional: OrderID as assigned by the exchange.

memx_memxequities_memo_sbe_v1_9.order_id_optional = {}

-- Size: Order Id Optional
memx_memxequities_memo_sbe_v1_9.order_id_optional.size = 8

-- Parse: Order Id Optional
memx_memxequities_memo_sbe_v1_9.order_id_optional.parse = TvbRange.uint64

-- Display: Order Id Optional
memx_memxequities_memo_sbe_v1_9.order_id_optional.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Order Id Optional: No Value"
  end

  return "Order Id Optional: "..value
end

-- Dissect: Order Id Optional
memx_memxequities_memo_sbe_v1_9.order_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.order_id_optional.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.order_id_optional.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.order_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.order_id_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Qty: Quantity ordered. This represents the number of shares. Number of shares may not
-- exceed 1MM. The notional value of an order may not exceed $30MM.

memx_memxequities_memo_sbe_v1_9.order_qty = {}

-- Size: Order Qty
memx_memxequities_memo_sbe_v1_9.order_qty.size = 4

-- Parse: Order Qty
memx_memxequities_memo_sbe_v1_9.order_qty.parse = TvbRange.uint

-- Display: Order Qty
memx_memxequities_memo_sbe_v1_9.order_qty.display = function(value)
  return "Order Qty: "..value
end

-- Dissect: Order Qty
memx_memxequities_memo_sbe_v1_9.order_qty.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.order_qty.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.order_qty.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.order_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Reject Reason: Reason code for order rejection.

memx_memxequities_memo_sbe_v1_9.order_reject_reason = {}

-- Size: Order Reject Reason
memx_memxequities_memo_sbe_v1_9.order_reject_reason.size = 1

-- Parse: Order Reject Reason
memx_memxequities_memo_sbe_v1_9.order_reject_reason.parse = TvbRange.uint

-- Display: Order Reject Reason
memx_memxequities_memo_sbe_v1_9.order_reject_reason.labels = {
  [0] = "Order Reject Reason: Other (0)",
  [1] = "Order Reject Reason: Missing Symbol (1)",
  [2] = "Order Reject Reason: Missing Locate (2)",
  [3] = "Order Reject Reason: Missing Cl Ord Id (3)",
  [4] = "Order Reject Reason: Missing Side (4)",
  [5] = "Order Reject Reason: Missing Order Quantity (5)",
  [6] = "Order Reject Reason: Missing Order Type (6)",
  [7] = "Order Reject Reason: Missing Time In Force (7)",
  [8] = "Order Reject Reason: Missing Order Capacity (8)",
  [9] = "Order Reject Reason: Missing Exec Inst (9)",
  [10] = "Order Reject Reason: Missing Limit Price (10)",
  [11] = "Order Reject Reason: Missing Max Floor (11)",
  [12] = "Order Reject Reason: Missing Reserve Replenish Amount Type (12)",
  [13] = "Order Reject Reason: Missing Reserve Replenish Time Type (13)",
  [14] = "Order Reject Reason: Missing Random Replenish Value (14)",
  [15] = "Order Reject Reason: Missing Reprice Frequency Type (15)",
  [16] = "Order Reject Reason: Missing Reprice Behavior Type (16)",
  [17] = "Order Reject Reason: Missing Customer Capacity Type (17)",
  [18] = "Order Reject Reason: Missing Expire Time (18)",
  [19] = "Order Reject Reason: Missing Peg Type (19)",
  [20] = "Order Reject Reason: Invalid Modifier For Order Type (20)",
  [21] = "Order Reject Reason: Invalid Modifiers Combination (21)",
  [22] = "Order Reject Reason: Invalid Trading Session For Order Type (22)",
  [23] = "Order Reject Reason: Invalid Time In Force For Order Type (23)",
  [24] = "Order Reject Reason: Invalid Min Quantity (24)",
  [25] = "Order Reject Reason: Invalid Order Quantity (25)",
  [26] = "Order Reject Reason: Invalid Side (26)",
  [27] = "Order Reject Reason: Invalid Order Type (27)",
  [28] = "Order Reject Reason: Invalid Time In Force (28)",
  [29] = "Order Reject Reason: Invalid Order Capacity (29)",
  [30] = "Order Reject Reason: Invalid Customer Capacity (30)",
  [31] = "Order Reject Reason: Invalid Symbol (31)",
  [32] = "Order Reject Reason: Invalid Expire Time (32)",
  [33] = "Order Reject Reason: Invalid Limit Price (33)",
  [34] = "Order Reject Reason: Invalid Limit Price Increment (34)",
  [35] = "Order Reject Reason: Invalid Max Floor (35)",
  [36] = "Order Reject Reason: Invalid Random Replenish Value (36)",
  [37] = "Order Reject Reason: Invalid Random Replenish Value For Reserve Type (37)",
  [38] = "Order Reject Reason: Invalid Reserve Replenish Amount Type (38)",
  [39] = "Order Reject Reason: Invalid Reserve Replenish Time Type (39)",
  [40] = "Order Reject Reason: Invalid Reprice Frequency Type (40)",
  [41] = "Order Reject Reason: Invalid Reprice Behavior Type (41)",
  [42] = "Order Reject Reason: Invalid Reprice Behavior For Reprice Frequency (42)",
  [43] = "Order Reject Reason: Invalid Mpid Value (43)",
  [44] = "Order Reject Reason: Invalid Peg Type (44)",
  [45] = "Order Reject Reason: Invalid Modifier For Peg Type (45)",
  [46] = "Order Reject Reason: Invalid Locate (46)",
  [47] = "Order Reject Reason: Symbol Halted Or Paused (47)",
  [48] = "Order Reject Reason: Exchange Closed (48)",
  [49] = "Order Reject Reason: Duplicate Cl Ord Id (49)",
  [50] = "Order Reject Reason: Order Size Exceeds Limit (50)",
  [51] = "Order Reject Reason: Order Notional Exceeds Limit (51)",
  [52] = "Order Reject Reason: Block Iso Risk Rule Violated (52)",
  [53] = "Order Reject Reason: Block Session Risk Rule Violated (53)",
  [54] = "Order Reject Reason: Block Sell Short Risk Rule Violated (54)",
  [55] = "Order Reject Reason: Block Non Test Symbols Risk Rule Violated (55)",
  [56] = "Order Reject Reason: Max Shares Per Order Risk Rule Breach (56)",
  [57] = "Order Reject Reason: Max Notional Value Per Order Risk Rule Breach (57)",
  [58] = "Order Reject Reason: Price Percent Collar Risk Rule Violated (58)",
  [59] = "Order Reject Reason: Price Value Collar Risk Rule Violated (59)",
  [60] = "Order Reject Reason: Max Adv Percent Per Order Risk Rule Breach (60)",
  [61] = "Order Reject Reason: Daily Gross Notional Exposure Risk Rule Breach (61)",
  [62] = "Order Reject Reason: Daily Net Notional Exposure Risk Rule Breach (62)",
  [63] = "Order Reject Reason: Max Num Duplicate Orders Risk Rule Breach (63)",
  [64] = "Order Reject Reason: Max Order Rate Risk Rule Breach (64)",
  [65] = "Order Reject Reason: Restricted Security Risk Rule Violated (65)",
  [66] = "Order Reject Reason: Hard To Borrow Security Risk Rule Violated (66)",
  [67] = "Order Reject Reason: Invalid Self Trade Prevention Configuration (67)",
  [68] = "Order Reject Reason: Invalid Self Trade Prevention Type (68)",
  [69] = "Order Reject Reason: Invalid Risk Group Id (69)",
  [70] = "Order Reject Reason: Firm Disabled (70)",
  [71] = "Order Reject Reason: Mpid Disabled (71)",
  [72] = "Order Reject Reason: Account Disabled (72)",
  [73] = "Order Reject Reason: No Nbbo Available (73)",
  [74] = "Order Reject Reason: Cannot Trade Non Test Symbol (74)",
  [75] = "Order Reject Reason: Missing Firm (75)",
  [76] = "Order Reject Reason: Missing Account (76)",
  [77] = "Order Reject Reason: Missing Mpid (77)",
  [78] = "Order Reject Reason: Missing Risk Group (78)",
  [79] = "Order Reject Reason: Daily Market Order Gross Notional Exposure Risk Rule Breach (79)",
  [80] = "Order Reject Reason: Daily Market Order Net Notional Exposure Risk Rule Breach (80)",
  [81] = "Order Reject Reason: Missing Disp Method Type (81)",
  [82] = "Order Reject Reason: Missing Firm Risk Setting (82)",
  [83] = "Order Reject Reason: Invalid Account Mpid To Firm (83)",
  [84] = "Order Reject Reason: Invalid Peg Offset Value (84)",
  [85] = "Order Reject Reason: Invalid Disp Method Type (85)",
  [86] = "Order Reject Reason: Missing Cancel Group Id (86)",
  [87] = "Order Reject Reason: Invalid Cancel Group Id (87)",
  [88] = "Order Reject Reason: Missing Stp Group Id (88)",
  [89] = "Order Reject Reason: Invalid Stp Group Id (89)",
  [90] = "Order Reject Reason: Invalid Cl Ord Id (90)",
  [91] = "Order Reject Reason: Invalid Lnk Id (91)",
  [255] = "Order Reject Reason: Null Value (255)",
}

memx_memxequities_memo_sbe_v1_9.order_reject_reason.display = function(value)
  return memx_memxequities_memo_sbe_v1_9.order_reject_reason.labels[value] or "Order Reject Reason: Unknown("..value..")"
end

-- Dissect: Order Reject Reason
memx_memxequities_memo_sbe_v1_9.order_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.order_reject_reason.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.order_reject_reason.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.order_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.order_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- OrigClOrdId: ClOrdID (11) of the previous order (NOT the initial order of the day) .

memx_memxequities_memo_sbe_v1_9.origclordid = {}

-- Size: OrigClOrdId
memx_memxequities_memo_sbe_v1_9.origclordid.size = 16

-- Display: OrigClOrdId
memx_memxequities_memo_sbe_v1_9.origclordid.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "OrigClOrdId: No Value"
  end

  return "OrigClOrdId: "..value
end

-- Dissect: OrigClOrdId
memx_memxequities_memo_sbe_v1_9.origclordid.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.origclordid.size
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

  local display = memx_memxequities_memo_sbe_v1_9.origclordid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.origclordid, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Peg Offset Value: Amount(signed) added to the peg for a pegged order.

memx_memxequities_memo_sbe_v1_9.peg_offset_value = {}

-- Size: Peg Offset Value
memx_memxequities_memo_sbe_v1_9.peg_offset_value.size = 8

-- Parse: Peg Offset Value
memx_memxequities_memo_sbe_v1_9.peg_offset_value.parse = TvbRange.int64

-- Display: Peg Offset Value
memx_memxequities_memo_sbe_v1_9.peg_offset_value.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Peg Offset Value: No Value"
  end

  return "Peg Offset Value: "..value
end

-- Translate: Peg Offset Value
memx_memxequities_memo_sbe_v1_9.peg_offset_value.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Peg Offset Value
memx_memxequities_memo_sbe_v1_9.peg_offset_value.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.peg_offset_value.size
  local range = buffer(offset, length)
  local raw = memx_memxequities_memo_sbe_v1_9.peg_offset_value.parse(range)
  local value = memx_memxequities_memo_sbe_v1_9.peg_offset_value.translate(raw)
  local display = memx_memxequities_memo_sbe_v1_9.peg_offset_value.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.peg_offset_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Peg Price Type: Defines the type of peg.

memx_memxequities_memo_sbe_v1_9.peg_price_type = {}

-- Size: Peg Price Type
memx_memxequities_memo_sbe_v1_9.peg_price_type.size = 1

-- Parse: Peg Price Type
memx_memxequities_memo_sbe_v1_9.peg_price_type.parse = TvbRange.uint

-- Display: Peg Price Type
memx_memxequities_memo_sbe_v1_9.peg_price_type.display = function(value)
  if value == 1 then
    return "Peg Price Type: Mid Price Peg (1)"
  end
  if value == 2 then
    return "Peg Price Type: Primary Peg (2)"
  end
  if value == 255 then
    return "Peg Price Type: Null Value (255)"
  end
  if value == 255 then
    return "Peg Price Type: No Value"
  end

  return "Peg Price Type: Unknown("..value..")"
end

-- Dissect: Peg Price Type
memx_memxequities_memo_sbe_v1_9.peg_price_type.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.peg_price_type.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.peg_price_type.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.peg_price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.peg_price_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pending Message Count: The number of messages to be delivered in this replay

memx_memxequities_memo_sbe_v1_9.pending_message_count = {}

-- Size: Pending Message Count
memx_memxequities_memo_sbe_v1_9.pending_message_count.size = 4

-- Parse: Pending Message Count
memx_memxequities_memo_sbe_v1_9.pending_message_count.parse = TvbRange.uint

-- Display: Pending Message Count
memx_memxequities_memo_sbe_v1_9.pending_message_count.display = function(value)
  return "Pending Message Count: "..value
end

-- Dissect: Pending Message Count
memx_memxequities_memo_sbe_v1_9.pending_message_count.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.pending_message_count.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.pending_message_count.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.pending_message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.pending_message_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: Price per unit of quantity (e.g. per share).

memx_memxequities_memo_sbe_v1_9.price = {}

-- Size: Price
memx_memxequities_memo_sbe_v1_9.price.size = 8

-- Parse: Price
memx_memxequities_memo_sbe_v1_9.price.parse = TvbRange.int64

-- Display: Price
memx_memxequities_memo_sbe_v1_9.price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Price: No Value"
  end

  return "Price: "..value
end

-- Translate: Price
memx_memxequities_memo_sbe_v1_9.price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Price
memx_memxequities_memo_sbe_v1_9.price.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.price.size
  local range = buffer(offset, length)
  local raw = memx_memxequities_memo_sbe_v1_9.price.parse(range)
  local value = memx_memxequities_memo_sbe_v1_9.price.translate(raw)
  local display = memx_memxequities_memo_sbe_v1_9.price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replay Reject Code: The code for the rejection type

memx_memxequities_memo_sbe_v1_9.replay_reject_code = {}

-- Size: Replay Reject Code
memx_memxequities_memo_sbe_v1_9.replay_reject_code.size = 1

-- Parse: Replay Reject Code
memx_memxequities_memo_sbe_v1_9.replay_reject_code.parse = TvbRange.string

-- Display: Replay Reject Code
memx_memxequities_memo_sbe_v1_9.replay_reject_code.labels = {
  ["R"] = "Replay Reject Code: Replay Requests Are Not Allowed (R)",
  ["A"] = "Replay Reject Code: Replay All Requests Are Not Allowed (A)",
  ["P"] = "Replay Reject Code: Not The Active Session (P)",
  ["S"] = "Replay Reject Code: Sequence Number Out Of Range (S)",
}

memx_memxequities_memo_sbe_v1_9.replay_reject_code.display = function(value)
  return memx_memxequities_memo_sbe_v1_9.replay_reject_code.labels[value] or "Replay Reject Code: Unknown("..value..")"
end

-- Dissect: Replay Reject Code
memx_memxequities_memo_sbe_v1_9.replay_reject_code.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.replay_reject_code.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.replay_reject_code.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.replay_reject_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.replay_reject_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reprice Behavior: Defines the reprice behavior when market is locked or crossed.

memx_memxequities_memo_sbe_v1_9.reprice_behavior = {}

-- Size: Reprice Behavior
memx_memxequities_memo_sbe_v1_9.reprice_behavior.size = 1

-- Parse: Reprice Behavior
memx_memxequities_memo_sbe_v1_9.reprice_behavior.parse = TvbRange.uint

-- Display: Reprice Behavior
memx_memxequities_memo_sbe_v1_9.reprice_behavior.display = function(value)
  if value == 1 then
    return "Reprice Behavior: Reprice Lock Cancel Cross (1)"
  end
  if value == 2 then
    return "Reprice Behavior: Reprice Lock Reprice Cross (2)"
  end
  if value == 255 then
    return "Reprice Behavior: Null Value (255)"
  end
  if value == 255 then
    return "Reprice Behavior: No Value"
  end

  return "Reprice Behavior: Unknown("..value..")"
end

-- Dissect: Reprice Behavior
memx_memxequities_memo_sbe_v1_9.reprice_behavior.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.reprice_behavior.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.reprice_behavior.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.reprice_behavior.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.reprice_behavior, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reprice Frequency: Defines the frequency of a reprice. If this tag is not sent then the order
-- will not be repriced.

memx_memxequities_memo_sbe_v1_9.reprice_frequency = {}

-- Size: Reprice Frequency
memx_memxequities_memo_sbe_v1_9.reprice_frequency.size = 1

-- Parse: Reprice Frequency
memx_memxequities_memo_sbe_v1_9.reprice_frequency.parse = TvbRange.uint

-- Display: Reprice Frequency
memx_memxequities_memo_sbe_v1_9.reprice_frequency.display = function(value)
  if value == 1 then
    return "Reprice Frequency: Single Reprice (1)"
  end
  if value == 2 then
    return "Reprice Frequency: Continuous Reprice (2)"
  end
  if value == 3 then
    return "Reprice Frequency: None (3)"
  end
  if value == 255 then
    return "Reprice Frequency: Null Value (255)"
  end
  if value == 255 then
    return "Reprice Frequency: No Value"
  end

  return "Reprice Frequency: Unknown("..value..")"
end

-- Dissect: Reprice Frequency
memx_memxequities_memo_sbe_v1_9.reprice_frequency.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.reprice_frequency.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.reprice_frequency.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.reprice_frequency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.reprice_frequency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserve Replenish Timing: Defines the replenishment timing behavior for a reserve order.

memx_memxequities_memo_sbe_v1_9.reserve_replenish_timing = {}

-- Size: Reserve Replenish Timing
memx_memxequities_memo_sbe_v1_9.reserve_replenish_timing.size = 1

-- Parse: Reserve Replenish Timing
memx_memxequities_memo_sbe_v1_9.reserve_replenish_timing.parse = TvbRange.uint

-- Display: Reserve Replenish Timing
memx_memxequities_memo_sbe_v1_9.reserve_replenish_timing.display = function(value)
  if value == 1 then
    return "Reserve Replenish Timing: Immediate (1)"
  end
  if value == 2 then
    return "Reserve Replenish Timing: Random (2)"
  end
  if value == 255 then
    return "Reserve Replenish Timing: Null Value (255)"
  end
  if value == 255 then
    return "Reserve Replenish Timing: No Value"
  end

  return "Reserve Replenish Timing: Unknown("..value..")"
end

-- Dissect: Reserve Replenish Timing
memx_memxequities_memo_sbe_v1_9.reserve_replenish_timing.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.reserve_replenish_timing.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.reserve_replenish_timing.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.reserve_replenish_timing.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.reserve_replenish_timing, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Risk Group Id

memx_memxequities_memo_sbe_v1_9.risk_group_id = {}

-- Size: Risk Group Id
memx_memxequities_memo_sbe_v1_9.risk_group_id.size = 2

-- Parse: Risk Group Id
memx_memxequities_memo_sbe_v1_9.risk_group_id.parse = TvbRange.uint

-- Display: Risk Group Id
memx_memxequities_memo_sbe_v1_9.risk_group_id.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Risk Group Id: No Value"
  end

  return "Risk Group Id: "..value
end

-- Dissect: Risk Group Id
memx_memxequities_memo_sbe_v1_9.risk_group_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.risk_group_id.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.risk_group_id.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.risk_group_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.risk_group_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Schema Id: The identifier of a message schema

memx_memxequities_memo_sbe_v1_9.schema_id = {}

-- Size: Schema Id
memx_memxequities_memo_sbe_v1_9.schema_id.size = 1

-- Parse: Schema Id
memx_memxequities_memo_sbe_v1_9.schema_id.parse = TvbRange.uint

-- Display: Schema Id
memx_memxequities_memo_sbe_v1_9.schema_id.display = function(value)
  if value == 1 then
    return "Schema Id: Com Memx Us Equities Memo Sbe V1 9 (1)"
  end

  return "Schema Id: Unknown("..value..")"
end

-- Dissect: Schema Id
memx_memxequities_memo_sbe_v1_9.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.schema_id.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.schema_id.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.schema_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Self Trade Prevention: Defines the desired behavior in the event of a wash. The UINT8 Null (0xFF)
-- value disables self trade prevention.

memx_memxequities_memo_sbe_v1_9.self_trade_prevention = {}

-- Size: Self Trade Prevention
memx_memxequities_memo_sbe_v1_9.self_trade_prevention.size = 1

-- Parse: Self Trade Prevention
memx_memxequities_memo_sbe_v1_9.self_trade_prevention.parse = TvbRange.uint

-- Display: Self Trade Prevention
memx_memxequities_memo_sbe_v1_9.self_trade_prevention.display = function(value)
  if value == 1 then
    return "Self Trade Prevention: Cancel Newest (1)"
  end
  if value == 2 then
    return "Self Trade Prevention: Cancel Oldest (2)"
  end
  if value == 3 then
    return "Self Trade Prevention: Decrement And Cancel (3)"
  end
  if value == 4 then
    return "Self Trade Prevention: Cancel Both (4)"
  end
  if value == 5 then
    return "Self Trade Prevention: Cancel Smallest (5)"
  end
  if value == 255 then
    return "Self Trade Prevention: Null Value (255)"
  end
  if value == 255 then
    return "Self Trade Prevention: No Value"
  end

  return "Self Trade Prevention: Unknown("..value..")"
end

-- Dissect: Self Trade Prevention
memx_memxequities_memo_sbe_v1_9.self_trade_prevention.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.self_trade_prevention.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.self_trade_prevention.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.self_trade_prevention.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.self_trade_prevention, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sending Time: The time the ExecutionReport was sent. UTC timestamp since unix epoch with
-- nanosecond precision.

memx_memxequities_memo_sbe_v1_9.sending_time = {}

-- Size: Sending Time
memx_memxequities_memo_sbe_v1_9.sending_time.size = 8

-- Parse: Sending Time
memx_memxequities_memo_sbe_v1_9.sending_time.parse = TvbRange.uint64

-- Dissect: Sending Time
memx_memxequities_memo_sbe_v1_9.sending_time.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.sending_time.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.sending_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_memx_memxequities_memo_sbe_v1_9.fields.sending_time
  if memx_memxequities_memo_sbe_v1_9.timestamp_format == 3 then field = omi_memx_memxequities_memo_sbe_v1_9.fields.sending_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Id: The identifier for the session for which data is desired

memx_memxequities_memo_sbe_v1_9.session_id = {}

-- Size: Session Id
memx_memxequities_memo_sbe_v1_9.session_id.size = 8

-- Parse: Session Id
memx_memxequities_memo_sbe_v1_9.session_id.parse = TvbRange.uint64

-- Display: Session Id
memx_memxequities_memo_sbe_v1_9.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
memx_memxequities_memo_sbe_v1_9.session_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.session_id.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.session_id.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side: Side of order.

memx_memxequities_memo_sbe_v1_9.side = {}

-- Size: Side
memx_memxequities_memo_sbe_v1_9.side.size = 1

-- Parse: Side
memx_memxequities_memo_sbe_v1_9.side.parse = TvbRange.uint

-- Display: Side
memx_memxequities_memo_sbe_v1_9.side.labels = {
  [1] = "Side: Buy (1)",
  [2] = "Side: Sell (2)",
  [3] = "Side: Sell Short (3)",
  [4] = "Side: Sell Short Exempt (4)",
  [255] = "Side: Null Value (255)",
}

memx_memxequities_memo_sbe_v1_9.side.display = function(value)
  return memx_memxequities_memo_sbe_v1_9.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
memx_memxequities_memo_sbe_v1_9.side.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.side.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.side.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side Optional: Side of order.

memx_memxequities_memo_sbe_v1_9.side_optional = {}

-- Size: Side Optional
memx_memxequities_memo_sbe_v1_9.side_optional.size = 1

-- Parse: Side Optional
memx_memxequities_memo_sbe_v1_9.side_optional.parse = TvbRange.uint

-- Display: Side Optional
memx_memxequities_memo_sbe_v1_9.side_optional.display = function(value)
  if value == 1 then
    return "Side Optional: Buy (1)"
  end
  if value == 2 then
    return "Side Optional: Sell (2)"
  end
  if value == 3 then
    return "Side Optional: Sell Short (3)"
  end
  if value == 4 then
    return "Side Optional: Sell Short Exempt (4)"
  end
  if value == 255 then
    return "Side Optional: Null Value (255)"
  end
  if value == 255 then
    return "Side Optional: No Value"
  end

  return "Side Optional: Unknown("..value..")"
end

-- Dissect: Side Optional
memx_memxequities_memo_sbe_v1_9.side_optional.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.side_optional.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.side_optional.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.side_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.side_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stp Group Id

memx_memxequities_memo_sbe_v1_9.stp_group_id = {}

-- Size: Stp Group Id
memx_memxequities_memo_sbe_v1_9.stp_group_id.size = 2

-- Parse: Stp Group Id
memx_memxequities_memo_sbe_v1_9.stp_group_id.parse = TvbRange.uint

-- Display: Stp Group Id
memx_memxequities_memo_sbe_v1_9.stp_group_id.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Stp Group Id: No Value"
  end

  return "Stp Group Id: "..value
end

-- Dissect: Stp Group Id
memx_memxequities_memo_sbe_v1_9.stp_group_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.stp_group_id.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.stp_group_id.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.stp_group_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.stp_group_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stream Reject Code: The code for the rejection type

memx_memxequities_memo_sbe_v1_9.stream_reject_code = {}

-- Size: Stream Reject Code
memx_memxequities_memo_sbe_v1_9.stream_reject_code.size = 1

-- Parse: Stream Reject Code
memx_memxequities_memo_sbe_v1_9.stream_reject_code.parse = TvbRange.string

-- Display: Stream Reject Code
memx_memxequities_memo_sbe_v1_9.stream_reject_code.labels = {
  ["R"] = "Stream Reject Code: Stream Requests Are Not Allowed (R)",
  ["P"] = "Stream Reject Code: Not The Active Session (P)",
  ["S"] = "Stream Reject Code: Sequence Number Out Of Range (S)",
}

memx_memxequities_memo_sbe_v1_9.stream_reject_code.display = function(value)
  return memx_memxequities_memo_sbe_v1_9.stream_reject_code.labels[value] or "Stream Reject Code: Unknown("..value..")"
end

-- Dissect: Stream Reject Code
memx_memxequities_memo_sbe_v1_9.stream_reject_code.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.stream_reject_code.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.stream_reject_code.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.stream_reject_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.stream_reject_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Supported Request Mode: The request mode that this connection supports

memx_memxequities_memo_sbe_v1_9.supported_request_mode = {}

-- Size: Supported Request Mode
memx_memxequities_memo_sbe_v1_9.supported_request_mode.size = 1

-- Parse: Supported Request Mode
memx_memxequities_memo_sbe_v1_9.supported_request_mode.parse = TvbRange.string

-- Display: Supported Request Mode
memx_memxequities_memo_sbe_v1_9.supported_request_mode.labels = {
  ["S"] = "Supported Request Mode: Stream (S)",
  ["R"] = "Supported Request Mode: Replay (R)",
  ["T"] = "Supported Request Mode: Snapshot Mode (T)",
}

memx_memxequities_memo_sbe_v1_9.supported_request_mode.display = function(value)
  return memx_memxequities_memo_sbe_v1_9.supported_request_mode.labels[value] or "Supported Request Mode: Unknown("..value..")"
end

-- Dissect: Supported Request Mode
memx_memxequities_memo_sbe_v1_9.supported_request_mode.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.supported_request_mode.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.supported_request_mode.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.supported_request_mode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.supported_request_mode, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol: CMS symbol tradable instrument.

memx_memxequities_memo_sbe_v1_9.symbol = {}

-- Size: Symbol
memx_memxequities_memo_sbe_v1_9.symbol.size = 6

-- Display: Symbol
memx_memxequities_memo_sbe_v1_9.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
memx_memxequities_memo_sbe_v1_9.symbol.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.symbol.size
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

  local display = memx_memxequities_memo_sbe_v1_9.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Sfx: CMS symbol suffix. Additional information about the security (e.g. preferred,
-- warrants, etc.).

memx_memxequities_memo_sbe_v1_9.symbol_sfx = {}

-- Size: Symbol Sfx
memx_memxequities_memo_sbe_v1_9.symbol_sfx.size = 6

-- Display: Symbol Sfx
memx_memxequities_memo_sbe_v1_9.symbol_sfx.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol Sfx: No Value"
  end

  return "Symbol Sfx: "..value
end

-- Dissect: Symbol Sfx
memx_memxequities_memo_sbe_v1_9.symbol_sfx.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.symbol_sfx.size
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

  local display = memx_memxequities_memo_sbe_v1_9.symbol_sfx.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.symbol_sfx, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Template Id: T8 Identifier of the message template

memx_memxequities_memo_sbe_v1_9.template_id = {}

-- Size: Template Id
memx_memxequities_memo_sbe_v1_9.template_id.size = 1

-- Parse: Template Id
memx_memxequities_memo_sbe_v1_9.template_id.parse = TvbRange.uint

-- Display: Template Id
memx_memxequities_memo_sbe_v1_9.template_id.labels = {
  [1] = "Template Id: New Order Single Message (1)",
  [2] = "Template Id: Order Cancel Replace Request Message (2)",
  [3] = "Template Id: Order Cancel Request Message (3)",
  [4] = "Template Id: Mass Cancel Request Message (4)",
  [5] = "Template Id: Execution Report Pending New Message (5)",
  [6] = "Template Id: Execution Report New Message (6)",
  [7] = "Template Id: Execution Report Rejected Message (7)",
  [8] = "Template Id: Execution Report Trade Message (8)",
  [9] = "Template Id: Execution Report Pending Cancel Message (9)",
  [10] = "Template Id: Pending Mass Cancel Message (10)",
  [11] = "Template Id: Execution Report Canceled Message (11)",
  [12] = "Template Id: Mass Cancel Done Message (12)",
  [13] = "Template Id: Execution Report Pending Replace Message (13)",
  [14] = "Template Id: Execution Report Replaced Message (14)",
  [15] = "Template Id: Execution Report Trade Correction Message (15)",
  [16] = "Template Id: Execution Report Trade Break Message (16)",
  [17] = "Template Id: Execution Report Restatement Message (17)",
  [18] = "Template Id: Order Cancel Reject Message (18)",
  [20] = "Template Id: Mass Cancel Reject Message (20)",
}

memx_memxequities_memo_sbe_v1_9.template_id.display = function(value)
  return memx_memxequities_memo_sbe_v1_9.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
memx_memxequities_memo_sbe_v1_9.template_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.template_id.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.template_id.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.template_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time In Force: Defines the time during which an order is eligible for execution.

memx_memxequities_memo_sbe_v1_9.time_in_force = {}

-- Size: Time In Force
memx_memxequities_memo_sbe_v1_9.time_in_force.size = 1

-- Parse: Time In Force
memx_memxequities_memo_sbe_v1_9.time_in_force.parse = TvbRange.uint

-- Display: Time In Force
memx_memxequities_memo_sbe_v1_9.time_in_force.labels = {
  [1] = "Time In Force: Day (1)",
  [2] = "Time In Force: Immediate Or Cancel (2)",
  [3] = "Time In Force: Fill Or Kill (3)",
  [4] = "Time In Force: Good For Time (4)",
  [5] = "Time In Force: Regular Hours Only (5)",
  [255] = "Time In Force: Null Value (255)",
}

memx_memxequities_memo_sbe_v1_9.time_in_force.display = function(value)
  return memx_memxequities_memo_sbe_v1_9.time_in_force.labels[value] or "Time In Force: Unknown("..value..")"
end

-- Dissect: Time In Force
memx_memxequities_memo_sbe_v1_9.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.time_in_force.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.time_in_force.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.time_in_force.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.time_in_force, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Token: Login Token

memx_memxequities_memo_sbe_v1_9.token = {}

-- Display: Token
memx_memxequities_memo_sbe_v1_9.token.display = function(value)
  return "Token: "..value
end

-- Dissect runtime sized field: Token
memx_memxequities_memo_sbe_v1_9.token.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = memx_memxequities_memo_sbe_v1_9.token.display(value, packet, parent, size)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.token, range, value, display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Token Type: Login Token type

memx_memxequities_memo_sbe_v1_9.token_type = {}

-- Size: Token Type
memx_memxequities_memo_sbe_v1_9.token_type.size = 1

-- Parse: Token Type
memx_memxequities_memo_sbe_v1_9.token_type.parse = TvbRange.string

-- Display: Token Type
memx_memxequities_memo_sbe_v1_9.token_type.display = function(value)
  return "Token Type: "..value
end

-- Dissect: Token Type
memx_memxequities_memo_sbe_v1_9.token_type.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.token_type.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.token_type.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.token_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.token_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Sequence Count: The count of messages that were sent on this stream

memx_memxequities_memo_sbe_v1_9.total_sequence_count = {}

-- Size: Total Sequence Count
memx_memxequities_memo_sbe_v1_9.total_sequence_count.size = 8

-- Parse: Total Sequence Count
memx_memxequities_memo_sbe_v1_9.total_sequence_count.parse = TvbRange.uint64

-- Display: Total Sequence Count
memx_memxequities_memo_sbe_v1_9.total_sequence_count.display = function(value)
  return "Total Sequence Count: "..value
end

-- Dissect: Total Sequence Count
memx_memxequities_memo_sbe_v1_9.total_sequence_count.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.total_sequence_count.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.total_sequence_count.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.total_sequence_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.total_sequence_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transact Time: The time at which the transaction occurred. UTC timestamp since epoch with
-- nanosecond precision.

memx_memxequities_memo_sbe_v1_9.transact_time = {}

-- Size: Transact Time
memx_memxequities_memo_sbe_v1_9.transact_time.size = 8

-- Parse: Transact Time
memx_memxequities_memo_sbe_v1_9.transact_time.parse = TvbRange.uint64

-- Dissect: Transact Time
memx_memxequities_memo_sbe_v1_9.transact_time.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.transact_time.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.transact_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_memx_memxequities_memo_sbe_v1_9.fields.transact_time
  if memx_memxequities_memo_sbe_v1_9.timestamp_format == 3 then field = omi_memx_memxequities_memo_sbe_v1_9.fields.transact_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trd Match Id: Identifier assigned to the Trade by the matching system. In case of executions on
-- orders routed to another exchange, the TrdMatchID field will be filled on a best-effort basis.

memx_memxequities_memo_sbe_v1_9.trd_match_id = {}

-- Size: Trd Match Id
memx_memxequities_memo_sbe_v1_9.trd_match_id.size = 8

-- Parse: Trd Match Id
memx_memxequities_memo_sbe_v1_9.trd_match_id.parse = TvbRange.uint64

-- Display: Trd Match Id
memx_memxequities_memo_sbe_v1_9.trd_match_id.display = function(value)
  return "Trd Match Id: "..value
end

-- Dissect: Trd Match Id
memx_memxequities_memo_sbe_v1_9.trd_match_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.trd_match_id.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.trd_match_id.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.trd_match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.trd_match_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trd Matching Id

memx_memxequities_memo_sbe_v1_9.trd_matching_id = {}

-- Size: Trd Matching Id
memx_memxequities_memo_sbe_v1_9.trd_matching_id.size = 8

-- Parse: Trd Matching Id
memx_memxequities_memo_sbe_v1_9.trd_matching_id.parse = TvbRange.uint64

-- Display: Trd Matching Id
memx_memxequities_memo_sbe_v1_9.trd_matching_id.display = function(value)
  return "Trd Matching Id: "..value
end

-- Dissect: Trd Matching Id
memx_memxequities_memo_sbe_v1_9.trd_matching_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.trd_matching_id.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.trd_matching_id.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.trd_matching_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.trd_matching_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Version: The version number of the message schema that was used to encode a message

memx_memxequities_memo_sbe_v1_9.version = {}

-- Size: Version
memx_memxequities_memo_sbe_v1_9.version.size = 2

-- Parse: Version
memx_memxequities_memo_sbe_v1_9.version.parse = TvbRange.uint

-- Display: Version
memx_memxequities_memo_sbe_v1_9.version.display = function(value)
  if value == 265 then
    return "Version: 265"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
memx_memxequities_memo_sbe_v1_9.version.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxequities_memo_sbe_v1_9.version.size
  local range = buffer(offset, length)
  local value = memx_memxequities_memo_sbe_v1_9.version.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Memx MemxEquities Memo Sbe 1.9
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Mass Cancel Reject Message

memx_memxequities_memo_sbe_v1_9.mass_cancel_reject_message = {}

-- Size: Mass Cancel Reject Message
memx_memxequities_memo_sbe_v1_9.mass_cancel_reject_message.size =
  memx_memxequities_memo_sbe_v1_9.sending_time.size + 
  memx_memxequities_memo_sbe_v1_9.clordid.size + 
  memx_memxequities_memo_sbe_v1_9.symbol.size + 
  memx_memxequities_memo_sbe_v1_9.symbol_sfx.size + 
  memx_memxequities_memo_sbe_v1_9.side_optional.size + 
  memx_memxequities_memo_sbe_v1_9.lower_than_price.size + 
  memx_memxequities_memo_sbe_v1_9.higher_than_price.size + 
  memx_memxequities_memo_sbe_v1_9.cancel_group_id.size + 
  memx_memxequities_memo_sbe_v1_9.mass_cancel_reject_reason.size

-- Display: Mass Cancel Reject Message
memx_memxequities_memo_sbe_v1_9.mass_cancel_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Reject Message
memx_memxequities_memo_sbe_v1_9.mass_cancel_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxequities_memo_sbe_v1_9.sending_time.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_CanceledClOrdID
  index, clordid = memx_memxequities_memo_sbe_v1_9.clordid.dissect(buffer, index, packet, parent)

  -- Symbol: ExecutionReport_NewSymbol
  index, symbol = memx_memxequities_memo_sbe_v1_9.symbol.dissect(buffer, index, packet, parent)

  -- Symbol Sfx: ExecutionReport_NewSymbolSfx
  index, symbol_sfx = memx_memxequities_memo_sbe_v1_9.symbol_sfx.dissect(buffer, index, packet, parent)

  -- Side Optional: SideType
  index, side_optional = memx_memxequities_memo_sbe_v1_9.side_optional.dissect(buffer, index, packet, parent)

  -- Lower Than Price: PriceType
  index, lower_than_price = memx_memxequities_memo_sbe_v1_9.lower_than_price.dissect(buffer, index, packet, parent)

  -- Higher Than Price: PriceType
  index, higher_than_price = memx_memxequities_memo_sbe_v1_9.higher_than_price.dissect(buffer, index, packet, parent)

  -- Cancel Group Id: uint16
  index, cancel_group_id = memx_memxequities_memo_sbe_v1_9.cancel_group_id.dissect(buffer, index, packet, parent)

  -- Mass Cancel Reject Reason: MassCancelRejectReasonCode
  index, mass_cancel_reject_reason = memx_memxequities_memo_sbe_v1_9.mass_cancel_reject_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Reject Message
memx_memxequities_memo_sbe_v1_9.mass_cancel_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.mass_cancel_reject_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.mass_cancel_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.mass_cancel_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.mass_cancel_reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Cancel Reject Message

memx_memxequities_memo_sbe_v1_9.order_cancel_reject_message = {}

-- Size: Order Cancel Reject Message
memx_memxequities_memo_sbe_v1_9.order_cancel_reject_message.size =
  memx_memxequities_memo_sbe_v1_9.sending_time.size + 
  memx_memxequities_memo_sbe_v1_9.clordid.size + 
  memx_memxequities_memo_sbe_v1_9.cxl_rej_response_to.size + 
  memx_memxequities_memo_sbe_v1_9.cxl_rej_reason.size + 
  memx_memxequities_memo_sbe_v1_9.link_id.size

-- Display: Order Cancel Reject Message
memx_memxequities_memo_sbe_v1_9.order_cancel_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Reject Message
memx_memxequities_memo_sbe_v1_9.order_cancel_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxequities_memo_sbe_v1_9.sending_time.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_CanceledClOrdID
  index, clordid = memx_memxequities_memo_sbe_v1_9.clordid.dissect(buffer, index, packet, parent)

  -- Cxl Rej Response To: CxlRejResponseToType
  index, cxl_rej_response_to = memx_memxequities_memo_sbe_v1_9.cxl_rej_response_to.dissect(buffer, index, packet, parent)

  -- Cxl Rej Reason: CancelRejectReasonCode
  index, cxl_rej_reason = memx_memxequities_memo_sbe_v1_9.cxl_rej_reason.dissect(buffer, index, packet, parent)

  -- Link Id: ExecutionReport_CanceledLnkId
  index, link_id = memx_memxequities_memo_sbe_v1_9.link_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Reject Message
memx_memxequities_memo_sbe_v1_9.order_cancel_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.order_cancel_reject_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.order_cancel_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.order_cancel_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.order_cancel_reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Report Restatement Message: ExecutionReport_RestatementMessage

memx_memxequities_memo_sbe_v1_9.execution_report_restatement_message = {}

-- Size: Execution Report Restatement Message
memx_memxequities_memo_sbe_v1_9.execution_report_restatement_message.size =
  memx_memxequities_memo_sbe_v1_9.sending_time.size + 
  memx_memxequities_memo_sbe_v1_9.order_id.size + 
  memx_memxequities_memo_sbe_v1_9.clordid.size + 
  memx_memxequities_memo_sbe_v1_9.exec_id.size + 
  memx_memxequities_memo_sbe_v1_9.ord_status.size + 
  memx_memxequities_memo_sbe_v1_9.last_px_optional.size + 
  memx_memxequities_memo_sbe_v1_9.leaves_qty.size + 
  memx_memxequities_memo_sbe_v1_9.cum_qty.size + 
  memx_memxequities_memo_sbe_v1_9.last_shares.size + 
  memx_memxequities_memo_sbe_v1_9.exec_restatement_reason.size + 
  memx_memxequities_memo_sbe_v1_9.transact_time.size + 
  memx_memxequities_memo_sbe_v1_9.extended_restatement_reason.size + 
  memx_memxequities_memo_sbe_v1_9.link_id.size

-- Display: Execution Report Restatement Message
memx_memxequities_memo_sbe_v1_9.execution_report_restatement_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Restatement Message
memx_memxequities_memo_sbe_v1_9.execution_report_restatement_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxequities_memo_sbe_v1_9.sending_time.dissect(buffer, index, packet, parent)

  -- Order Id: uint64
  index, order_id = memx_memxequities_memo_sbe_v1_9.order_id.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_CanceledClOrdID
  index, clordid = memx_memxequities_memo_sbe_v1_9.clordid.dissect(buffer, index, packet, parent)

  -- Exec Id: uint64
  index, exec_id = memx_memxequities_memo_sbe_v1_9.exec_id.dissect(buffer, index, packet, parent)

  -- Ord Status: OrdStatusType
  index, ord_status = memx_memxequities_memo_sbe_v1_9.ord_status.dissect(buffer, index, packet, parent)

  -- Last Px Optional: PriceType
  index, last_px_optional = memx_memxequities_memo_sbe_v1_9.last_px_optional.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint32
  index, leaves_qty = memx_memxequities_memo_sbe_v1_9.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: uint32
  index, cum_qty = memx_memxequities_memo_sbe_v1_9.cum_qty.dissect(buffer, index, packet, parent)

  -- Last Shares: uint32
  index, last_shares = memx_memxequities_memo_sbe_v1_9.last_shares.dissect(buffer, index, packet, parent)

  -- Exec Restatement Reason: ExecRestatementType
  index, exec_restatement_reason = memx_memxequities_memo_sbe_v1_9.exec_restatement_reason.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestampNanos
  index, transact_time = memx_memxequities_memo_sbe_v1_9.transact_time.dissect(buffer, index, packet, parent)

  -- Extended Restatement Reason: ExtendedRestatementReasonType
  index, extended_restatement_reason = memx_memxequities_memo_sbe_v1_9.extended_restatement_reason.dissect(buffer, index, packet, parent)

  -- Link Id: ExecutionReport_CanceledLnkId
  index, link_id = memx_memxequities_memo_sbe_v1_9.link_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Restatement Message
memx_memxequities_memo_sbe_v1_9.execution_report_restatement_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.execution_report_restatement_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.execution_report_restatement_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.execution_report_restatement_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.execution_report_restatement_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Report Trade Break Message: ExecutionReport_TradeBreakMessage

memx_memxequities_memo_sbe_v1_9.execution_report_trade_break_message = {}

-- Size: Execution Report Trade Break Message
memx_memxequities_memo_sbe_v1_9.execution_report_trade_break_message.size =
  memx_memxequities_memo_sbe_v1_9.sending_time.size + 
  memx_memxequities_memo_sbe_v1_9.order_id.size + 
  memx_memxequities_memo_sbe_v1_9.clordid.size + 
  memx_memxequities_memo_sbe_v1_9.exec_id.size + 
  memx_memxequities_memo_sbe_v1_9.exec_ref_id.size + 
  memx_memxequities_memo_sbe_v1_9.trd_match_id.size + 
  memx_memxequities_memo_sbe_v1_9.ord_status.size + 
  memx_memxequities_memo_sbe_v1_9.leaves_qty.size + 
  memx_memxequities_memo_sbe_v1_9.cum_qty.size + 
  memx_memxequities_memo_sbe_v1_9.link_id.size

-- Display: Execution Report Trade Break Message
memx_memxequities_memo_sbe_v1_9.execution_report_trade_break_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Trade Break Message
memx_memxequities_memo_sbe_v1_9.execution_report_trade_break_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxequities_memo_sbe_v1_9.sending_time.dissect(buffer, index, packet, parent)

  -- Order Id: uint64
  index, order_id = memx_memxequities_memo_sbe_v1_9.order_id.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_CanceledClOrdID
  index, clordid = memx_memxequities_memo_sbe_v1_9.clordid.dissect(buffer, index, packet, parent)

  -- Exec Id: uint64
  index, exec_id = memx_memxequities_memo_sbe_v1_9.exec_id.dissect(buffer, index, packet, parent)

  -- Exec Ref Id: uint64
  index, exec_ref_id = memx_memxequities_memo_sbe_v1_9.exec_ref_id.dissect(buffer, index, packet, parent)

  -- Trd Match Id: uint64
  index, trd_match_id = memx_memxequities_memo_sbe_v1_9.trd_match_id.dissect(buffer, index, packet, parent)

  -- Ord Status: OrdStatusType
  index, ord_status = memx_memxequities_memo_sbe_v1_9.ord_status.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint32
  index, leaves_qty = memx_memxequities_memo_sbe_v1_9.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: uint32
  index, cum_qty = memx_memxequities_memo_sbe_v1_9.cum_qty.dissect(buffer, index, packet, parent)

  -- Link Id: ExecutionReport_CanceledLnkId
  index, link_id = memx_memxequities_memo_sbe_v1_9.link_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Trade Break Message
memx_memxequities_memo_sbe_v1_9.execution_report_trade_break_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.execution_report_trade_break_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.execution_report_trade_break_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.execution_report_trade_break_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.execution_report_trade_break_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Report Trade Correction Message: ExecutionReport_TradeCorrectionMessage

memx_memxequities_memo_sbe_v1_9.execution_report_trade_correction_message = {}

-- Size: Execution Report Trade Correction Message
memx_memxequities_memo_sbe_v1_9.execution_report_trade_correction_message.size =
  memx_memxequities_memo_sbe_v1_9.sending_time.size + 
  memx_memxequities_memo_sbe_v1_9.order_id.size + 
  memx_memxequities_memo_sbe_v1_9.clordid.size + 
  memx_memxequities_memo_sbe_v1_9.exec_id.size + 
  memx_memxequities_memo_sbe_v1_9.exec_ref_id.size + 
  memx_memxequities_memo_sbe_v1_9.trd_match_id.size + 
  memx_memxequities_memo_sbe_v1_9.ord_status.size + 
  memx_memxequities_memo_sbe_v1_9.last_px.size + 
  memx_memxequities_memo_sbe_v1_9.last_qty_optional.size + 
  memx_memxequities_memo_sbe_v1_9.leaves_qty.size + 
  memx_memxequities_memo_sbe_v1_9.cum_qty.size + 
  memx_memxequities_memo_sbe_v1_9.link_id.size

-- Display: Execution Report Trade Correction Message
memx_memxequities_memo_sbe_v1_9.execution_report_trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Trade Correction Message
memx_memxequities_memo_sbe_v1_9.execution_report_trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxequities_memo_sbe_v1_9.sending_time.dissect(buffer, index, packet, parent)

  -- Order Id: uint64
  index, order_id = memx_memxequities_memo_sbe_v1_9.order_id.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_CanceledClOrdID
  index, clordid = memx_memxequities_memo_sbe_v1_9.clordid.dissect(buffer, index, packet, parent)

  -- Exec Id: uint64
  index, exec_id = memx_memxequities_memo_sbe_v1_9.exec_id.dissect(buffer, index, packet, parent)

  -- Exec Ref Id: uint64
  index, exec_ref_id = memx_memxequities_memo_sbe_v1_9.exec_ref_id.dissect(buffer, index, packet, parent)

  -- Trd Match Id: uint64
  index, trd_match_id = memx_memxequities_memo_sbe_v1_9.trd_match_id.dissect(buffer, index, packet, parent)

  -- Ord Status: OrdStatusType
  index, ord_status = memx_memxequities_memo_sbe_v1_9.ord_status.dissect(buffer, index, packet, parent)

  -- Last Px: PriceType
  index, last_px = memx_memxequities_memo_sbe_v1_9.last_px.dissect(buffer, index, packet, parent)

  -- Last Qty Optional: uint32
  index, last_qty_optional = memx_memxequities_memo_sbe_v1_9.last_qty_optional.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint32
  index, leaves_qty = memx_memxequities_memo_sbe_v1_9.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: uint32
  index, cum_qty = memx_memxequities_memo_sbe_v1_9.cum_qty.dissect(buffer, index, packet, parent)

  -- Link Id: ExecutionReport_CanceledLnkId
  index, link_id = memx_memxequities_memo_sbe_v1_9.link_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Trade Correction Message
memx_memxequities_memo_sbe_v1_9.execution_report_trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.execution_report_trade_correction_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.execution_report_trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.execution_report_trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.execution_report_trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Report Replaced Message: ExecutionReport_ReplacedMessage

memx_memxequities_memo_sbe_v1_9.execution_report_replaced_message = {}

-- Size: Execution Report Replaced Message
memx_memxequities_memo_sbe_v1_9.execution_report_replaced_message.size =
  memx_memxequities_memo_sbe_v1_9.sending_time.size + 
  memx_memxequities_memo_sbe_v1_9.order_id.size + 
  memx_memxequities_memo_sbe_v1_9.clordid.size + 
  memx_memxequities_memo_sbe_v1_9.origclordid.size + 
  memx_memxequities_memo_sbe_v1_9.exec_id.size + 
  memx_memxequities_memo_sbe_v1_9.symbol.size + 
  memx_memxequities_memo_sbe_v1_9.symbol_sfx.size + 
  memx_memxequities_memo_sbe_v1_9.side.size + 
  memx_memxequities_memo_sbe_v1_9.order_qty.size + 
  memx_memxequities_memo_sbe_v1_9.ord_type.size + 
  memx_memxequities_memo_sbe_v1_9.price.size + 
  memx_memxequities_memo_sbe_v1_9.display_qty.size + 
  memx_memxequities_memo_sbe_v1_9.locate_reqd.size + 
  memx_memxequities_memo_sbe_v1_9.ord_status.size + 
  memx_memxequities_memo_sbe_v1_9.leaves_qty.size + 
  memx_memxequities_memo_sbe_v1_9.cum_qty.size + 
  memx_memxequities_memo_sbe_v1_9.transact_time.size + 
  memx_memxequities_memo_sbe_v1_9.link_id.size

-- Display: Execution Report Replaced Message
memx_memxequities_memo_sbe_v1_9.execution_report_replaced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Replaced Message
memx_memxequities_memo_sbe_v1_9.execution_report_replaced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxequities_memo_sbe_v1_9.sending_time.dissect(buffer, index, packet, parent)

  -- Order Id: uint64
  index, order_id = memx_memxequities_memo_sbe_v1_9.order_id.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_CanceledClOrdID
  index, clordid = memx_memxequities_memo_sbe_v1_9.clordid.dissect(buffer, index, packet, parent)

  -- OrigClOrdId: ExecutionReport_CanceledOrigClOrdID
  index, origclordid = memx_memxequities_memo_sbe_v1_9.origclordid.dissect(buffer, index, packet, parent)

  -- Exec Id: uint64
  index, exec_id = memx_memxequities_memo_sbe_v1_9.exec_id.dissect(buffer, index, packet, parent)

  -- Symbol: ExecutionReport_NewSymbol
  index, symbol = memx_memxequities_memo_sbe_v1_9.symbol.dissect(buffer, index, packet, parent)

  -- Symbol Sfx: ExecutionReport_NewSymbolSfx
  index, symbol_sfx = memx_memxequities_memo_sbe_v1_9.symbol_sfx.dissect(buffer, index, packet, parent)

  -- Side: SideType
  index, side = memx_memxequities_memo_sbe_v1_9.side.dissect(buffer, index, packet, parent)

  -- Order Qty: uint32
  index, order_qty = memx_memxequities_memo_sbe_v1_9.order_qty.dissect(buffer, index, packet, parent)

  -- Ord Type: OrdType
  index, ord_type = memx_memxequities_memo_sbe_v1_9.ord_type.dissect(buffer, index, packet, parent)

  -- Price: PriceType
  index, price = memx_memxequities_memo_sbe_v1_9.price.dissect(buffer, index, packet, parent)

  -- Display Qty: uint32
  index, display_qty = memx_memxequities_memo_sbe_v1_9.display_qty.dissect(buffer, index, packet, parent)

  -- Locate Reqd: char
  index, locate_reqd = memx_memxequities_memo_sbe_v1_9.locate_reqd.dissect(buffer, index, packet, parent)

  -- Ord Status: OrdStatusType
  index, ord_status = memx_memxequities_memo_sbe_v1_9.ord_status.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint32
  index, leaves_qty = memx_memxequities_memo_sbe_v1_9.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: uint32
  index, cum_qty = memx_memxequities_memo_sbe_v1_9.cum_qty.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestampNanos
  index, transact_time = memx_memxequities_memo_sbe_v1_9.transact_time.dissect(buffer, index, packet, parent)

  -- Link Id: ExecutionReport_CanceledLnkId
  index, link_id = memx_memxequities_memo_sbe_v1_9.link_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Replaced Message
memx_memxequities_memo_sbe_v1_9.execution_report_replaced_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.execution_report_replaced_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.execution_report_replaced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.execution_report_replaced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.execution_report_replaced_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Report Pending Replace Message: ExecutionReport_PendingReplaceMessage

memx_memxequities_memo_sbe_v1_9.execution_report_pending_replace_message = {}

-- Size: Execution Report Pending Replace Message
memx_memxequities_memo_sbe_v1_9.execution_report_pending_replace_message.size =
  memx_memxequities_memo_sbe_v1_9.sending_time.size + 
  memx_memxequities_memo_sbe_v1_9.order_id.size + 
  memx_memxequities_memo_sbe_v1_9.clordid.size + 
  memx_memxequities_memo_sbe_v1_9.origclordid.size + 
  memx_memxequities_memo_sbe_v1_9.exec_id.size + 
  memx_memxequities_memo_sbe_v1_9.symbol.size + 
  memx_memxequities_memo_sbe_v1_9.symbol_sfx.size + 
  memx_memxequities_memo_sbe_v1_9.side.size + 
  memx_memxequities_memo_sbe_v1_9.order_qty.size + 
  memx_memxequities_memo_sbe_v1_9.ord_type.size + 
  memx_memxequities_memo_sbe_v1_9.price.size + 
  memx_memxequities_memo_sbe_v1_9.display_qty.size + 
  memx_memxequities_memo_sbe_v1_9.locate_reqd.size + 
  memx_memxequities_memo_sbe_v1_9.ord_status.size + 
  memx_memxequities_memo_sbe_v1_9.leaves_qty.size + 
  memx_memxequities_memo_sbe_v1_9.cum_qty.size + 
  memx_memxequities_memo_sbe_v1_9.link_id.size

-- Display: Execution Report Pending Replace Message
memx_memxequities_memo_sbe_v1_9.execution_report_pending_replace_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Pending Replace Message
memx_memxequities_memo_sbe_v1_9.execution_report_pending_replace_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxequities_memo_sbe_v1_9.sending_time.dissect(buffer, index, packet, parent)

  -- Order Id: uint64
  index, order_id = memx_memxequities_memo_sbe_v1_9.order_id.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_CanceledClOrdID
  index, clordid = memx_memxequities_memo_sbe_v1_9.clordid.dissect(buffer, index, packet, parent)

  -- OrigClOrdId: ExecutionReport_CanceledOrigClOrdID
  index, origclordid = memx_memxequities_memo_sbe_v1_9.origclordid.dissect(buffer, index, packet, parent)

  -- Exec Id: uint64
  index, exec_id = memx_memxequities_memo_sbe_v1_9.exec_id.dissect(buffer, index, packet, parent)

  -- Symbol: ExecutionReport_NewSymbol
  index, symbol = memx_memxequities_memo_sbe_v1_9.symbol.dissect(buffer, index, packet, parent)

  -- Symbol Sfx: ExecutionReport_NewSymbolSfx
  index, symbol_sfx = memx_memxequities_memo_sbe_v1_9.symbol_sfx.dissect(buffer, index, packet, parent)

  -- Side: SideType
  index, side = memx_memxequities_memo_sbe_v1_9.side.dissect(buffer, index, packet, parent)

  -- Order Qty: uint32
  index, order_qty = memx_memxequities_memo_sbe_v1_9.order_qty.dissect(buffer, index, packet, parent)

  -- Ord Type: OrdType
  index, ord_type = memx_memxequities_memo_sbe_v1_9.ord_type.dissect(buffer, index, packet, parent)

  -- Price: PriceType
  index, price = memx_memxequities_memo_sbe_v1_9.price.dissect(buffer, index, packet, parent)

  -- Display Qty: uint32
  index, display_qty = memx_memxequities_memo_sbe_v1_9.display_qty.dissect(buffer, index, packet, parent)

  -- Locate Reqd: char
  index, locate_reqd = memx_memxequities_memo_sbe_v1_9.locate_reqd.dissect(buffer, index, packet, parent)

  -- Ord Status: OrdStatusType
  index, ord_status = memx_memxequities_memo_sbe_v1_9.ord_status.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint32
  index, leaves_qty = memx_memxequities_memo_sbe_v1_9.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: uint32
  index, cum_qty = memx_memxequities_memo_sbe_v1_9.cum_qty.dissect(buffer, index, packet, parent)

  -- Link Id: ExecutionReport_CanceledLnkId
  index, link_id = memx_memxequities_memo_sbe_v1_9.link_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Pending Replace Message
memx_memxequities_memo_sbe_v1_9.execution_report_pending_replace_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.execution_report_pending_replace_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.execution_report_pending_replace_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.execution_report_pending_replace_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.execution_report_pending_replace_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Cancel Done Message

memx_memxequities_memo_sbe_v1_9.mass_cancel_done_message = {}

-- Size: Mass Cancel Done Message
memx_memxequities_memo_sbe_v1_9.mass_cancel_done_message.size =
  memx_memxequities_memo_sbe_v1_9.sending_time.size + 
  memx_memxequities_memo_sbe_v1_9.clordid.size

-- Display: Mass Cancel Done Message
memx_memxequities_memo_sbe_v1_9.mass_cancel_done_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Done Message
memx_memxequities_memo_sbe_v1_9.mass_cancel_done_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxequities_memo_sbe_v1_9.sending_time.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_CanceledClOrdID
  index, clordid = memx_memxequities_memo_sbe_v1_9.clordid.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Done Message
memx_memxequities_memo_sbe_v1_9.mass_cancel_done_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.mass_cancel_done_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.mass_cancel_done_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.mass_cancel_done_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.mass_cancel_done_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Report Canceled Message: ExecutionReport_CanceledMessage

memx_memxequities_memo_sbe_v1_9.execution_report_canceled_message = {}

-- Size: Execution Report Canceled Message
memx_memxequities_memo_sbe_v1_9.execution_report_canceled_message.size =
  memx_memxequities_memo_sbe_v1_9.sending_time.size + 
  memx_memxequities_memo_sbe_v1_9.clordid.size + 
  memx_memxequities_memo_sbe_v1_9.origclordid.size + 
  memx_memxequities_memo_sbe_v1_9.order_id.size + 
  memx_memxequities_memo_sbe_v1_9.exec_id.size + 
  memx_memxequities_memo_sbe_v1_9.ord_status.size + 
  memx_memxequities_memo_sbe_v1_9.leaves_qty.size + 
  memx_memxequities_memo_sbe_v1_9.cum_qty.size + 
  memx_memxequities_memo_sbe_v1_9.cancel_reason.size + 
  memx_memxequities_memo_sbe_v1_9.transact_time.size + 
  memx_memxequities_memo_sbe_v1_9.link_id.size

-- Display: Execution Report Canceled Message
memx_memxequities_memo_sbe_v1_9.execution_report_canceled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Canceled Message
memx_memxequities_memo_sbe_v1_9.execution_report_canceled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxequities_memo_sbe_v1_9.sending_time.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_CanceledClOrdID
  index, clordid = memx_memxequities_memo_sbe_v1_9.clordid.dissect(buffer, index, packet, parent)

  -- OrigClOrdId: ExecutionReport_CanceledOrigClOrdID
  index, origclordid = memx_memxequities_memo_sbe_v1_9.origclordid.dissect(buffer, index, packet, parent)

  -- Order Id: uint64
  index, order_id = memx_memxequities_memo_sbe_v1_9.order_id.dissect(buffer, index, packet, parent)

  -- Exec Id: uint64
  index, exec_id = memx_memxequities_memo_sbe_v1_9.exec_id.dissect(buffer, index, packet, parent)

  -- Ord Status: OrdStatusType
  index, ord_status = memx_memxequities_memo_sbe_v1_9.ord_status.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint32
  index, leaves_qty = memx_memxequities_memo_sbe_v1_9.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: uint32
  index, cum_qty = memx_memxequities_memo_sbe_v1_9.cum_qty.dissect(buffer, index, packet, parent)

  -- Cancel Reason: CancelReasonCode
  index, cancel_reason = memx_memxequities_memo_sbe_v1_9.cancel_reason.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestampNanos
  index, transact_time = memx_memxequities_memo_sbe_v1_9.transact_time.dissect(buffer, index, packet, parent)

  -- Link Id: ExecutionReport_CanceledLnkId
  index, link_id = memx_memxequities_memo_sbe_v1_9.link_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Canceled Message
memx_memxequities_memo_sbe_v1_9.execution_report_canceled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.execution_report_canceled_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.execution_report_canceled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.execution_report_canceled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.execution_report_canceled_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Pending Mass Cancel Message

memx_memxequities_memo_sbe_v1_9.pending_mass_cancel_message = {}

-- Size: Pending Mass Cancel Message
memx_memxequities_memo_sbe_v1_9.pending_mass_cancel_message.size =
  memx_memxequities_memo_sbe_v1_9.sending_time.size + 
  memx_memxequities_memo_sbe_v1_9.clordid.size + 
  memx_memxequities_memo_sbe_v1_9.symbol.size + 
  memx_memxequities_memo_sbe_v1_9.symbol_sfx.size + 
  memx_memxequities_memo_sbe_v1_9.side_optional.size + 
  memx_memxequities_memo_sbe_v1_9.lower_than_price.size + 
  memx_memxequities_memo_sbe_v1_9.higher_than_price.size + 
  memx_memxequities_memo_sbe_v1_9.cancel_group_id.size

-- Display: Pending Mass Cancel Message
memx_memxequities_memo_sbe_v1_9.pending_mass_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Pending Mass Cancel Message
memx_memxequities_memo_sbe_v1_9.pending_mass_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxequities_memo_sbe_v1_9.sending_time.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_CanceledClOrdID
  index, clordid = memx_memxequities_memo_sbe_v1_9.clordid.dissect(buffer, index, packet, parent)

  -- Symbol: ExecutionReport_NewSymbol
  index, symbol = memx_memxequities_memo_sbe_v1_9.symbol.dissect(buffer, index, packet, parent)

  -- Symbol Sfx: ExecutionReport_NewSymbolSfx
  index, symbol_sfx = memx_memxequities_memo_sbe_v1_9.symbol_sfx.dissect(buffer, index, packet, parent)

  -- Side Optional: SideType
  index, side_optional = memx_memxequities_memo_sbe_v1_9.side_optional.dissect(buffer, index, packet, parent)

  -- Lower Than Price: PriceType
  index, lower_than_price = memx_memxequities_memo_sbe_v1_9.lower_than_price.dissect(buffer, index, packet, parent)

  -- Higher Than Price: PriceType
  index, higher_than_price = memx_memxequities_memo_sbe_v1_9.higher_than_price.dissect(buffer, index, packet, parent)

  -- Cancel Group Id: uint16
  index, cancel_group_id = memx_memxequities_memo_sbe_v1_9.cancel_group_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Pending Mass Cancel Message
memx_memxequities_memo_sbe_v1_9.pending_mass_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.pending_mass_cancel_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.pending_mass_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.pending_mass_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.pending_mass_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Report Pending Cancel Message: ExecutionReport_PendingCancelMessage

memx_memxequities_memo_sbe_v1_9.execution_report_pending_cancel_message = {}

-- Size: Execution Report Pending Cancel Message
memx_memxequities_memo_sbe_v1_9.execution_report_pending_cancel_message.size =
  memx_memxequities_memo_sbe_v1_9.sending_time.size + 
  memx_memxequities_memo_sbe_v1_9.order_id.size + 
  memx_memxequities_memo_sbe_v1_9.clordid.size + 
  memx_memxequities_memo_sbe_v1_9.origclordid.size + 
  memx_memxequities_memo_sbe_v1_9.exec_id.size + 
  memx_memxequities_memo_sbe_v1_9.symbol.size + 
  memx_memxequities_memo_sbe_v1_9.symbol_sfx.size + 
  memx_memxequities_memo_sbe_v1_9.ord_status.size + 
  memx_memxequities_memo_sbe_v1_9.leaves_qty.size + 
  memx_memxequities_memo_sbe_v1_9.cum_qty.size + 
  memx_memxequities_memo_sbe_v1_9.link_id.size

-- Display: Execution Report Pending Cancel Message
memx_memxequities_memo_sbe_v1_9.execution_report_pending_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Pending Cancel Message
memx_memxequities_memo_sbe_v1_9.execution_report_pending_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxequities_memo_sbe_v1_9.sending_time.dissect(buffer, index, packet, parent)

  -- Order Id: uint64
  index, order_id = memx_memxequities_memo_sbe_v1_9.order_id.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_CanceledClOrdID
  index, clordid = memx_memxequities_memo_sbe_v1_9.clordid.dissect(buffer, index, packet, parent)

  -- OrigClOrdId: ExecutionReport_CanceledOrigClOrdID
  index, origclordid = memx_memxequities_memo_sbe_v1_9.origclordid.dissect(buffer, index, packet, parent)

  -- Exec Id: uint64
  index, exec_id = memx_memxequities_memo_sbe_v1_9.exec_id.dissect(buffer, index, packet, parent)

  -- Symbol: ExecutionReport_NewSymbol
  index, symbol = memx_memxequities_memo_sbe_v1_9.symbol.dissect(buffer, index, packet, parent)

  -- Symbol Sfx: ExecutionReport_NewSymbolSfx
  index, symbol_sfx = memx_memxequities_memo_sbe_v1_9.symbol_sfx.dissect(buffer, index, packet, parent)

  -- Ord Status: OrdStatusType
  index, ord_status = memx_memxequities_memo_sbe_v1_9.ord_status.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint32
  index, leaves_qty = memx_memxequities_memo_sbe_v1_9.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: uint32
  index, cum_qty = memx_memxequities_memo_sbe_v1_9.cum_qty.dissect(buffer, index, packet, parent)

  -- Link Id: ExecutionReport_CanceledLnkId
  index, link_id = memx_memxequities_memo_sbe_v1_9.link_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Pending Cancel Message
memx_memxequities_memo_sbe_v1_9.execution_report_pending_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.execution_report_pending_cancel_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.execution_report_pending_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.execution_report_pending_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.execution_report_pending_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Report Trade Message: ExecutionReport_TradeMessage

memx_memxequities_memo_sbe_v1_9.execution_report_trade_message = {}

-- Size: Execution Report Trade Message
memx_memxequities_memo_sbe_v1_9.execution_report_trade_message.size =
  memx_memxequities_memo_sbe_v1_9.sending_time.size + 
  memx_memxequities_memo_sbe_v1_9.order_id.size + 
  memx_memxequities_memo_sbe_v1_9.clordid.size + 
  memx_memxequities_memo_sbe_v1_9.exec_id.size + 
  memx_memxequities_memo_sbe_v1_9.ord_status.size + 
  memx_memxequities_memo_sbe_v1_9.last_qty.size + 
  memx_memxequities_memo_sbe_v1_9.last_px.size + 
  memx_memxequities_memo_sbe_v1_9.leaves_qty.size + 
  memx_memxequities_memo_sbe_v1_9.cum_qty.size + 
  memx_memxequities_memo_sbe_v1_9.transact_time.size + 
  memx_memxequities_memo_sbe_v1_9.last_liquidity_ind.size + 
  memx_memxequities_memo_sbe_v1_9.last_mkt.size + 
  memx_memxequities_memo_sbe_v1_9.trd_matching_id.size + 
  memx_memxequities_memo_sbe_v1_9.link_id.size

-- Display: Execution Report Trade Message
memx_memxequities_memo_sbe_v1_9.execution_report_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Trade Message
memx_memxequities_memo_sbe_v1_9.execution_report_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxequities_memo_sbe_v1_9.sending_time.dissect(buffer, index, packet, parent)

  -- Order Id: uint64
  index, order_id = memx_memxequities_memo_sbe_v1_9.order_id.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_CanceledClOrdID
  index, clordid = memx_memxequities_memo_sbe_v1_9.clordid.dissect(buffer, index, packet, parent)

  -- Exec Id: uint64
  index, exec_id = memx_memxequities_memo_sbe_v1_9.exec_id.dissect(buffer, index, packet, parent)

  -- Ord Status: OrdStatusType
  index, ord_status = memx_memxequities_memo_sbe_v1_9.ord_status.dissect(buffer, index, packet, parent)

  -- Last Qty: uint32
  index, last_qty = memx_memxequities_memo_sbe_v1_9.last_qty.dissect(buffer, index, packet, parent)

  -- Last Px: PriceType
  index, last_px = memx_memxequities_memo_sbe_v1_9.last_px.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint32
  index, leaves_qty = memx_memxequities_memo_sbe_v1_9.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: uint32
  index, cum_qty = memx_memxequities_memo_sbe_v1_9.cum_qty.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestampNanos
  index, transact_time = memx_memxequities_memo_sbe_v1_9.transact_time.dissect(buffer, index, packet, parent)

  -- Last Liquidity Ind: LastLiquidityIndType
  index, last_liquidity_ind = memx_memxequities_memo_sbe_v1_9.last_liquidity_ind.dissect(buffer, index, packet, parent)

  -- Last Mkt: ExchangeCode
  index, last_mkt = memx_memxequities_memo_sbe_v1_9.last_mkt.dissect(buffer, index, packet, parent)

  -- Trd Matching Id: uint64
  index, trd_matching_id = memx_memxequities_memo_sbe_v1_9.trd_matching_id.dissect(buffer, index, packet, parent)

  -- Link Id: ExecutionReport_CanceledLnkId
  index, link_id = memx_memxequities_memo_sbe_v1_9.link_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Trade Message
memx_memxequities_memo_sbe_v1_9.execution_report_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.execution_report_trade_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.execution_report_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.execution_report_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.execution_report_trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Report Rejected Message: ExecutionReport_RejectedMessage

memx_memxequities_memo_sbe_v1_9.execution_report_rejected_message = {}

-- Size: Execution Report Rejected Message
memx_memxequities_memo_sbe_v1_9.execution_report_rejected_message.size =
  memx_memxequities_memo_sbe_v1_9.sending_time.size + 
  memx_memxequities_memo_sbe_v1_9.clordid.size + 
  memx_memxequities_memo_sbe_v1_9.exec_id.size + 
  memx_memxequities_memo_sbe_v1_9.ord_status.size + 
  memx_memxequities_memo_sbe_v1_9.symbol.size + 
  memx_memxequities_memo_sbe_v1_9.symbol_sfx.size + 
  memx_memxequities_memo_sbe_v1_9.leaves_qty.size + 
  memx_memxequities_memo_sbe_v1_9.cum_qty.size + 
  memx_memxequities_memo_sbe_v1_9.order_reject_reason.size + 
  memx_memxequities_memo_sbe_v1_9.link_id.size

-- Display: Execution Report Rejected Message
memx_memxequities_memo_sbe_v1_9.execution_report_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Rejected Message
memx_memxequities_memo_sbe_v1_9.execution_report_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxequities_memo_sbe_v1_9.sending_time.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_CanceledClOrdID
  index, clordid = memx_memxequities_memo_sbe_v1_9.clordid.dissect(buffer, index, packet, parent)

  -- Exec Id: uint64
  index, exec_id = memx_memxequities_memo_sbe_v1_9.exec_id.dissect(buffer, index, packet, parent)

  -- Ord Status: OrdStatusType
  index, ord_status = memx_memxequities_memo_sbe_v1_9.ord_status.dissect(buffer, index, packet, parent)

  -- Symbol: ExecutionReport_NewSymbol
  index, symbol = memx_memxequities_memo_sbe_v1_9.symbol.dissect(buffer, index, packet, parent)

  -- Symbol Sfx: ExecutionReport_NewSymbolSfx
  index, symbol_sfx = memx_memxequities_memo_sbe_v1_9.symbol_sfx.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint32
  index, leaves_qty = memx_memxequities_memo_sbe_v1_9.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: uint32
  index, cum_qty = memx_memxequities_memo_sbe_v1_9.cum_qty.dissect(buffer, index, packet, parent)

  -- Order Reject Reason: OrderRejectReasonCode
  index, order_reject_reason = memx_memxequities_memo_sbe_v1_9.order_reject_reason.dissect(buffer, index, packet, parent)

  -- Link Id: ExecutionReport_CanceledLnkId
  index, link_id = memx_memxequities_memo_sbe_v1_9.link_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Rejected Message
memx_memxequities_memo_sbe_v1_9.execution_report_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.execution_report_rejected_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.execution_report_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.execution_report_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.execution_report_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Exec Inst: ExecInstType bit set

memx_memxequities_memo_sbe_v1_9.exec_inst = {}

-- Size: Exec Inst
memx_memxequities_memo_sbe_v1_9.exec_inst.size = 2

-- Parse: Exec Inst
memx_memxequities_memo_sbe_v1_9.exec_inst.parse = TvbRange.uint

-- Display: Exec Inst
memx_memxequities_memo_sbe_v1_9.exec_inst.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Participate Do Not Initiate flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Participate Do Not Initiate"
  end
  -- Is Intermarket Sweep flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Intermarket Sweep"
  end
  -- Is External Routing Not Allowed flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "External Routing Not Allowed"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Exec Inst
memx_memxequities_memo_sbe_v1_9.exec_inst.bits = function(range, value, packet, parent)

  -- Participate Do Not Initiate: 1 Bit
  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.participate_do_not_initiate, range, value)

  -- Intermarket Sweep: 1 Bit
  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.intermarket_sweep, range, value)

  -- External Routing Not Allowed: 1 Bit
  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.external_routing_not_allowed, range, value)

  -- Reserved 4 To 16: 13 Bit
  tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.reserved_4_to_16, range, value)
end

-- Dissect: Exec Inst
memx_memxequities_memo_sbe_v1_9.exec_inst.dissect = function(buffer, offset, packet, parent)
  local size = memx_memxequities_memo_sbe_v1_9.exec_inst.size
  local range = buffer(offset, size)
  local value = memx_memxequities_memo_sbe_v1_9.exec_inst.parse(range)
  local display = memx_memxequities_memo_sbe_v1_9.exec_inst.display(range, value, packet, parent)
  local element = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.exec_inst, range, display)

  if show.structs then
    memx_memxequities_memo_sbe_v1_9.exec_inst.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Execution Report New Message: ExecutionReport_NewMessage

memx_memxequities_memo_sbe_v1_9.execution_report_new_message = {}

-- Size: Execution Report New Message
memx_memxequities_memo_sbe_v1_9.execution_report_new_message.size =
  memx_memxequities_memo_sbe_v1_9.sending_time.size + 
  memx_memxequities_memo_sbe_v1_9.order_id.size + 
  memx_memxequities_memo_sbe_v1_9.clordid.size + 
  memx_memxequities_memo_sbe_v1_9.exec_id.size + 
  memx_memxequities_memo_sbe_v1_9.mpid.size + 
  memx_memxequities_memo_sbe_v1_9.ord_status.size + 
  memx_memxequities_memo_sbe_v1_9.symbol.size + 
  memx_memxequities_memo_sbe_v1_9.symbol_sfx.size + 
  memx_memxequities_memo_sbe_v1_9.side.size + 
  memx_memxequities_memo_sbe_v1_9.ord_type.size + 
  memx_memxequities_memo_sbe_v1_9.order_qty.size + 
  memx_memxequities_memo_sbe_v1_9.price.size + 
  memx_memxequities_memo_sbe_v1_9.time_in_force.size + 
  memx_memxequities_memo_sbe_v1_9.order_capacity.size + 
  memx_memxequities_memo_sbe_v1_9.cust_order_capacity.size + 
  memx_memxequities_memo_sbe_v1_9.exec_inst.size + 
  memx_memxequities_memo_sbe_v1_9.peg_offset_value.size + 
  memx_memxequities_memo_sbe_v1_9.peg_price_type.size + 
  memx_memxequities_memo_sbe_v1_9.expire_time.size + 
  memx_memxequities_memo_sbe_v1_9.min_qty.size + 
  memx_memxequities_memo_sbe_v1_9.display_qty.size + 
  memx_memxequities_memo_sbe_v1_9.display_method.size + 
  memx_memxequities_memo_sbe_v1_9.reserve_replenish_timing.size + 
  memx_memxequities_memo_sbe_v1_9.display_min_incr.size + 
  memx_memxequities_memo_sbe_v1_9.locate_reqd.size + 
  memx_memxequities_memo_sbe_v1_9.reprice_frequency.size + 
  memx_memxequities_memo_sbe_v1_9.reprice_behavior.size + 
  memx_memxequities_memo_sbe_v1_9.cancel_group_id.size + 
  memx_memxequities_memo_sbe_v1_9.stp_group_id.size + 
  memx_memxequities_memo_sbe_v1_9.self_trade_prevention.size + 
  memx_memxequities_memo_sbe_v1_9.risk_group_id.size + 
  memx_memxequities_memo_sbe_v1_9.leaves_qty.size + 
  memx_memxequities_memo_sbe_v1_9.cum_qty.size + 
  memx_memxequities_memo_sbe_v1_9.transact_time.size + 
  memx_memxequities_memo_sbe_v1_9.link_id.size

-- Display: Execution Report New Message
memx_memxequities_memo_sbe_v1_9.execution_report_new_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report New Message
memx_memxequities_memo_sbe_v1_9.execution_report_new_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxequities_memo_sbe_v1_9.sending_time.dissect(buffer, index, packet, parent)

  -- Order Id: uint64
  index, order_id = memx_memxequities_memo_sbe_v1_9.order_id.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_CanceledClOrdID
  index, clordid = memx_memxequities_memo_sbe_v1_9.clordid.dissect(buffer, index, packet, parent)

  -- Exec Id: uint64
  index, exec_id = memx_memxequities_memo_sbe_v1_9.exec_id.dissect(buffer, index, packet, parent)

  -- Mpid: ExecutionReport_NewMPID
  index, mpid = memx_memxequities_memo_sbe_v1_9.mpid.dissect(buffer, index, packet, parent)

  -- Ord Status: OrdStatusType
  index, ord_status = memx_memxequities_memo_sbe_v1_9.ord_status.dissect(buffer, index, packet, parent)

  -- Symbol: ExecutionReport_NewSymbol
  index, symbol = memx_memxequities_memo_sbe_v1_9.symbol.dissect(buffer, index, packet, parent)

  -- Symbol Sfx: ExecutionReport_NewSymbolSfx
  index, symbol_sfx = memx_memxequities_memo_sbe_v1_9.symbol_sfx.dissect(buffer, index, packet, parent)

  -- Side: SideType
  index, side = memx_memxequities_memo_sbe_v1_9.side.dissect(buffer, index, packet, parent)

  -- Ord Type: OrdType
  index, ord_type = memx_memxequities_memo_sbe_v1_9.ord_type.dissect(buffer, index, packet, parent)

  -- Order Qty: uint32
  index, order_qty = memx_memxequities_memo_sbe_v1_9.order_qty.dissect(buffer, index, packet, parent)

  -- Price: PriceType
  index, price = memx_memxequities_memo_sbe_v1_9.price.dissect(buffer, index, packet, parent)

  -- Time In Force: TimeInForceType
  index, time_in_force = memx_memxequities_memo_sbe_v1_9.time_in_force.dissect(buffer, index, packet, parent)

  -- Order Capacity: OrderCapacityType
  index, order_capacity = memx_memxequities_memo_sbe_v1_9.order_capacity.dissect(buffer, index, packet, parent)

  -- Cust Order Capacity: CustOrderCapacityType
  index, cust_order_capacity = memx_memxequities_memo_sbe_v1_9.cust_order_capacity.dissect(buffer, index, packet, parent)

  -- Exec Inst: Struct of 4 fields
  index, exec_inst = memx_memxequities_memo_sbe_v1_9.exec_inst.dissect(buffer, index, packet, parent)

  -- Peg Offset Value: PriceType
  index, peg_offset_value = memx_memxequities_memo_sbe_v1_9.peg_offset_value.dissect(buffer, index, packet, parent)

  -- Peg Price Type: PegType
  index, peg_price_type = memx_memxequities_memo_sbe_v1_9.peg_price_type.dissect(buffer, index, packet, parent)

  -- Expire Time: UTCTimestampNanos
  index, expire_time = memx_memxequities_memo_sbe_v1_9.expire_time.dissect(buffer, index, packet, parent)

  -- Min Qty: uint32
  index, min_qty = memx_memxequities_memo_sbe_v1_9.min_qty.dissect(buffer, index, packet, parent)

  -- Display Qty: uint32
  index, display_qty = memx_memxequities_memo_sbe_v1_9.display_qty.dissect(buffer, index, packet, parent)

  -- Display Method: DispMethodType
  index, display_method = memx_memxequities_memo_sbe_v1_9.display_method.dissect(buffer, index, packet, parent)

  -- Reserve Replenish Timing: ReserveReplenishTimingType
  index, reserve_replenish_timing = memx_memxequities_memo_sbe_v1_9.reserve_replenish_timing.dissect(buffer, index, packet, parent)

  -- Display Min Incr: uint32
  index, display_min_incr = memx_memxequities_memo_sbe_v1_9.display_min_incr.dissect(buffer, index, packet, parent)

  -- Locate Reqd: char
  index, locate_reqd = memx_memxequities_memo_sbe_v1_9.locate_reqd.dissect(buffer, index, packet, parent)

  -- Reprice Frequency: RepriceFrequencyType
  index, reprice_frequency = memx_memxequities_memo_sbe_v1_9.reprice_frequency.dissect(buffer, index, packet, parent)

  -- Reprice Behavior: RepriceBehaviorType
  index, reprice_behavior = memx_memxequities_memo_sbe_v1_9.reprice_behavior.dissect(buffer, index, packet, parent)

  -- Cancel Group Id: uint16
  index, cancel_group_id = memx_memxequities_memo_sbe_v1_9.cancel_group_id.dissect(buffer, index, packet, parent)

  -- Stp Group Id: uint16
  index, stp_group_id = memx_memxequities_memo_sbe_v1_9.stp_group_id.dissect(buffer, index, packet, parent)

  -- Self Trade Prevention: SelfTradePreventionType
  index, self_trade_prevention = memx_memxequities_memo_sbe_v1_9.self_trade_prevention.dissect(buffer, index, packet, parent)

  -- Risk Group Id: uint16
  index, risk_group_id = memx_memxequities_memo_sbe_v1_9.risk_group_id.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint32
  index, leaves_qty = memx_memxequities_memo_sbe_v1_9.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: uint32
  index, cum_qty = memx_memxequities_memo_sbe_v1_9.cum_qty.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestampNanos
  index, transact_time = memx_memxequities_memo_sbe_v1_9.transact_time.dissect(buffer, index, packet, parent)

  -- Link Id: ExecutionReport_CanceledLnkId
  index, link_id = memx_memxequities_memo_sbe_v1_9.link_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report New Message
memx_memxequities_memo_sbe_v1_9.execution_report_new_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.execution_report_new_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.execution_report_new_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.execution_report_new_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.execution_report_new_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Report Pending New Message: ExecutionReport_PendingNewMessage

memx_memxequities_memo_sbe_v1_9.execution_report_pending_new_message = {}

-- Size: Execution Report Pending New Message
memx_memxequities_memo_sbe_v1_9.execution_report_pending_new_message.size =
  memx_memxequities_memo_sbe_v1_9.sending_time.size + 
  memx_memxequities_memo_sbe_v1_9.order_id.size + 
  memx_memxequities_memo_sbe_v1_9.clordid.size + 
  memx_memxequities_memo_sbe_v1_9.exec_id.size + 
  memx_memxequities_memo_sbe_v1_9.mpid.size + 
  memx_memxequities_memo_sbe_v1_9.ord_status.size + 
  memx_memxequities_memo_sbe_v1_9.symbol.size + 
  memx_memxequities_memo_sbe_v1_9.symbol_sfx.size + 
  memx_memxequities_memo_sbe_v1_9.side.size + 
  memx_memxequities_memo_sbe_v1_9.ord_type.size + 
  memx_memxequities_memo_sbe_v1_9.order_qty.size + 
  memx_memxequities_memo_sbe_v1_9.price.size + 
  memx_memxequities_memo_sbe_v1_9.time_in_force.size + 
  memx_memxequities_memo_sbe_v1_9.order_capacity.size + 
  memx_memxequities_memo_sbe_v1_9.cust_order_capacity.size + 
  memx_memxequities_memo_sbe_v1_9.exec_inst.size + 
  memx_memxequities_memo_sbe_v1_9.peg_offset_value.size + 
  memx_memxequities_memo_sbe_v1_9.peg_price_type.size + 
  memx_memxequities_memo_sbe_v1_9.expire_time.size + 
  memx_memxequities_memo_sbe_v1_9.min_qty.size + 
  memx_memxequities_memo_sbe_v1_9.display_qty.size + 
  memx_memxequities_memo_sbe_v1_9.display_method.size + 
  memx_memxequities_memo_sbe_v1_9.reserve_replenish_timing.size + 
  memx_memxequities_memo_sbe_v1_9.display_min_incr.size + 
  memx_memxequities_memo_sbe_v1_9.locate_reqd.size + 
  memx_memxequities_memo_sbe_v1_9.reprice_frequency.size + 
  memx_memxequities_memo_sbe_v1_9.reprice_behavior.size + 
  memx_memxequities_memo_sbe_v1_9.cancel_group_id.size + 
  memx_memxequities_memo_sbe_v1_9.stp_group_id.size + 
  memx_memxequities_memo_sbe_v1_9.self_trade_prevention.size + 
  memx_memxequities_memo_sbe_v1_9.risk_group_id.size + 
  memx_memxequities_memo_sbe_v1_9.leaves_qty.size + 
  memx_memxequities_memo_sbe_v1_9.cum_qty.size + 
  memx_memxequities_memo_sbe_v1_9.link_id.size

-- Display: Execution Report Pending New Message
memx_memxequities_memo_sbe_v1_9.execution_report_pending_new_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Pending New Message
memx_memxequities_memo_sbe_v1_9.execution_report_pending_new_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxequities_memo_sbe_v1_9.sending_time.dissect(buffer, index, packet, parent)

  -- Order Id: uint64
  index, order_id = memx_memxequities_memo_sbe_v1_9.order_id.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_CanceledClOrdID
  index, clordid = memx_memxequities_memo_sbe_v1_9.clordid.dissect(buffer, index, packet, parent)

  -- Exec Id: uint64
  index, exec_id = memx_memxequities_memo_sbe_v1_9.exec_id.dissect(buffer, index, packet, parent)

  -- Mpid: ExecutionReport_NewMPID
  index, mpid = memx_memxequities_memo_sbe_v1_9.mpid.dissect(buffer, index, packet, parent)

  -- Ord Status: OrdStatusType
  index, ord_status = memx_memxequities_memo_sbe_v1_9.ord_status.dissect(buffer, index, packet, parent)

  -- Symbol: ExecutionReport_NewSymbol
  index, symbol = memx_memxequities_memo_sbe_v1_9.symbol.dissect(buffer, index, packet, parent)

  -- Symbol Sfx: ExecutionReport_NewSymbolSfx
  index, symbol_sfx = memx_memxequities_memo_sbe_v1_9.symbol_sfx.dissect(buffer, index, packet, parent)

  -- Side: SideType
  index, side = memx_memxequities_memo_sbe_v1_9.side.dissect(buffer, index, packet, parent)

  -- Ord Type: OrdType
  index, ord_type = memx_memxequities_memo_sbe_v1_9.ord_type.dissect(buffer, index, packet, parent)

  -- Order Qty: uint32
  index, order_qty = memx_memxequities_memo_sbe_v1_9.order_qty.dissect(buffer, index, packet, parent)

  -- Price: PriceType
  index, price = memx_memxequities_memo_sbe_v1_9.price.dissect(buffer, index, packet, parent)

  -- Time In Force: TimeInForceType
  index, time_in_force = memx_memxequities_memo_sbe_v1_9.time_in_force.dissect(buffer, index, packet, parent)

  -- Order Capacity: OrderCapacityType
  index, order_capacity = memx_memxequities_memo_sbe_v1_9.order_capacity.dissect(buffer, index, packet, parent)

  -- Cust Order Capacity: CustOrderCapacityType
  index, cust_order_capacity = memx_memxequities_memo_sbe_v1_9.cust_order_capacity.dissect(buffer, index, packet, parent)

  -- Exec Inst: Struct of 4 fields
  index, exec_inst = memx_memxequities_memo_sbe_v1_9.exec_inst.dissect(buffer, index, packet, parent)

  -- Peg Offset Value: PriceType
  index, peg_offset_value = memx_memxequities_memo_sbe_v1_9.peg_offset_value.dissect(buffer, index, packet, parent)

  -- Peg Price Type: PegType
  index, peg_price_type = memx_memxequities_memo_sbe_v1_9.peg_price_type.dissect(buffer, index, packet, parent)

  -- Expire Time: UTCTimestampNanos
  index, expire_time = memx_memxequities_memo_sbe_v1_9.expire_time.dissect(buffer, index, packet, parent)

  -- Min Qty: uint32
  index, min_qty = memx_memxequities_memo_sbe_v1_9.min_qty.dissect(buffer, index, packet, parent)

  -- Display Qty: uint32
  index, display_qty = memx_memxequities_memo_sbe_v1_9.display_qty.dissect(buffer, index, packet, parent)

  -- Display Method: DispMethodType
  index, display_method = memx_memxequities_memo_sbe_v1_9.display_method.dissect(buffer, index, packet, parent)

  -- Reserve Replenish Timing: ReserveReplenishTimingType
  index, reserve_replenish_timing = memx_memxequities_memo_sbe_v1_9.reserve_replenish_timing.dissect(buffer, index, packet, parent)

  -- Display Min Incr: uint32
  index, display_min_incr = memx_memxequities_memo_sbe_v1_9.display_min_incr.dissect(buffer, index, packet, parent)

  -- Locate Reqd: char
  index, locate_reqd = memx_memxequities_memo_sbe_v1_9.locate_reqd.dissect(buffer, index, packet, parent)

  -- Reprice Frequency: RepriceFrequencyType
  index, reprice_frequency = memx_memxequities_memo_sbe_v1_9.reprice_frequency.dissect(buffer, index, packet, parent)

  -- Reprice Behavior: RepriceBehaviorType
  index, reprice_behavior = memx_memxequities_memo_sbe_v1_9.reprice_behavior.dissect(buffer, index, packet, parent)

  -- Cancel Group Id: uint16
  index, cancel_group_id = memx_memxequities_memo_sbe_v1_9.cancel_group_id.dissect(buffer, index, packet, parent)

  -- Stp Group Id: uint16
  index, stp_group_id = memx_memxequities_memo_sbe_v1_9.stp_group_id.dissect(buffer, index, packet, parent)

  -- Self Trade Prevention: SelfTradePreventionType
  index, self_trade_prevention = memx_memxequities_memo_sbe_v1_9.self_trade_prevention.dissect(buffer, index, packet, parent)

  -- Risk Group Id: uint16
  index, risk_group_id = memx_memxequities_memo_sbe_v1_9.risk_group_id.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint32
  index, leaves_qty = memx_memxequities_memo_sbe_v1_9.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: uint32
  index, cum_qty = memx_memxequities_memo_sbe_v1_9.cum_qty.dissect(buffer, index, packet, parent)

  -- Link Id: ExecutionReport_CanceledLnkId
  index, link_id = memx_memxequities_memo_sbe_v1_9.link_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Pending New Message
memx_memxequities_memo_sbe_v1_9.execution_report_pending_new_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.execution_report_pending_new_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.execution_report_pending_new_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.execution_report_pending_new_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.execution_report_pending_new_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Payload: Memo message body sent by Memx to the firm

memx_memxequities_memo_sbe_v1_9.server_payload = {}

-- Dispatch: Server Payload
memx_memxequities_memo_sbe_v1_9.server_payload.dispatch = {
  [5] = memx_memxequities_memo_sbe_v1_9.execution_report_pending_new_message.dissect,
  [6] = memx_memxequities_memo_sbe_v1_9.execution_report_new_message.dissect,
  [7] = memx_memxequities_memo_sbe_v1_9.execution_report_rejected_message.dissect,
  [8] = memx_memxequities_memo_sbe_v1_9.execution_report_trade_message.dissect,
  [9] = memx_memxequities_memo_sbe_v1_9.execution_report_pending_cancel_message.dissect,
  [10] = memx_memxequities_memo_sbe_v1_9.pending_mass_cancel_message.dissect,
  [11] = memx_memxequities_memo_sbe_v1_9.execution_report_canceled_message.dissect,
  [12] = memx_memxequities_memo_sbe_v1_9.mass_cancel_done_message.dissect,
  [13] = memx_memxequities_memo_sbe_v1_9.execution_report_pending_replace_message.dissect,
  [14] = memx_memxequities_memo_sbe_v1_9.execution_report_replaced_message.dissect,
  [15] = memx_memxequities_memo_sbe_v1_9.execution_report_trade_correction_message.dissect,
  [16] = memx_memxequities_memo_sbe_v1_9.execution_report_trade_break_message.dissect,
  [17] = memx_memxequities_memo_sbe_v1_9.execution_report_restatement_message.dissect,
  [18] = memx_memxequities_memo_sbe_v1_9.order_cancel_reject_message.dissect,
  [20] = memx_memxequities_memo_sbe_v1_9.mass_cancel_reject_message.dissect,
}

-- Dissect: Server Payload
memx_memxequities_memo_sbe_v1_9.server_payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = memx_memxequities_memo_sbe_v1_9.server_payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Sbe Header

memx_memxequities_memo_sbe_v1_9.sbe_header = {}

-- Size: Sbe Header
memx_memxequities_memo_sbe_v1_9.sbe_header.size =
  memx_memxequities_memo_sbe_v1_9.block_length.size + 
  memx_memxequities_memo_sbe_v1_9.template_id.size + 
  memx_memxequities_memo_sbe_v1_9.schema_id.size + 
  memx_memxequities_memo_sbe_v1_9.version.size

-- Display: Sbe Header
memx_memxequities_memo_sbe_v1_9.sbe_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sbe Header
memx_memxequities_memo_sbe_v1_9.sbe_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: 2 Byte Unsigned Fixed Width Integer
  index, block_length = memx_memxequities_memo_sbe_v1_9.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: 1 Byte Unsigned Fixed Width Integer Enum with 19 values
  index, template_id = memx_memxequities_memo_sbe_v1_9.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: 1 Byte Unsigned Fixed Width Integer Static
  index, schema_id = memx_memxequities_memo_sbe_v1_9.schema_id.dissect(buffer, index, packet, parent)

  -- Version: 2 Byte Unsigned Fixed Width Integer Static
  index, version = memx_memxequities_memo_sbe_v1_9.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sbe Header
memx_memxequities_memo_sbe_v1_9.sbe_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.sbe_header, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.sbe_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.sbe_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.sbe_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Sbe Message: Sbe message sent by Memx to the firm

memx_memxequities_memo_sbe_v1_9.server_sbe_message = {}

-- Calculate size of: Server Sbe Message
memx_memxequities_memo_sbe_v1_9.server_sbe_message.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxequities_memo_sbe_v1_9.sbe_header.size

  -- Calculate runtime size of Server Payload field
  local server_payload_offset = offset + index
  local server_payload_type = buffer(server_payload_offset - 4, 1):uint()
  index = index + memx_memxequities_memo_sbe_v1_9.server_payload.size(buffer, server_payload_offset, server_payload_type)

  return index
end

-- Display: Server Sbe Message
memx_memxequities_memo_sbe_v1_9.server_sbe_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Sbe Message
memx_memxequities_memo_sbe_v1_9.server_sbe_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sbe Header: Struct of 4 fields
  index, sbe_header = memx_memxequities_memo_sbe_v1_9.sbe_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 4, 1):uint()

  -- Server Payload: Runtime Type with 15 branches
  index = memx_memxequities_memo_sbe_v1_9.server_payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Server Sbe Message
memx_memxequities_memo_sbe_v1_9.server_sbe_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.server_sbe_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.server_sbe_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.server_sbe_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.server_sbe_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sequenced Message: Memx Tcp sequenced message

memx_memxequities_memo_sbe_v1_9.sequenced_message = {}

-- Calculate size of: Sequenced Message
memx_memxequities_memo_sbe_v1_9.sequenced_message.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxequities_memo_sbe_v1_9.server_sbe_message.size(buffer, offset + index)

  return index
end

-- Display: Sequenced Message
memx_memxequities_memo_sbe_v1_9.sequenced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Message
memx_memxequities_memo_sbe_v1_9.sequenced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Server Sbe Message: Struct of 2 fields
  index, server_sbe_message = memx_memxequities_memo_sbe_v1_9.server_sbe_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequenced Message
memx_memxequities_memo_sbe_v1_9.sequenced_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.sequenced_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.sequenced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.sequenced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.sequenced_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Stream Complete Message: Memx Tcp Stream Complete Message

memx_memxequities_memo_sbe_v1_9.stream_complete_message = {}

-- Size: Stream Complete Message
memx_memxequities_memo_sbe_v1_9.stream_complete_message.size =
  memx_memxequities_memo_sbe_v1_9.total_sequence_count.size

-- Display: Stream Complete Message
memx_memxequities_memo_sbe_v1_9.stream_complete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stream Complete Message
memx_memxequities_memo_sbe_v1_9.stream_complete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Total Sequence Count: 8 Byte Unsigned Fixed Width Integer
  index, total_sequence_count = memx_memxequities_memo_sbe_v1_9.total_sequence_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stream Complete Message
memx_memxequities_memo_sbe_v1_9.stream_complete_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.stream_complete_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.stream_complete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.stream_complete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.stream_complete_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Stream Rejected Message: Memx Tcp Stream Rejected Message

memx_memxequities_memo_sbe_v1_9.stream_rejected_message = {}

-- Size: Stream Rejected Message
memx_memxequities_memo_sbe_v1_9.stream_rejected_message.size =
  memx_memxequities_memo_sbe_v1_9.stream_reject_code.size

-- Display: Stream Rejected Message
memx_memxequities_memo_sbe_v1_9.stream_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stream Rejected Message
memx_memxequities_memo_sbe_v1_9.stream_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stream Reject Code: 1 Byte Ascii String Enum with 3 values
  index, stream_reject_code = memx_memxequities_memo_sbe_v1_9.stream_reject_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stream Rejected Message
memx_memxequities_memo_sbe_v1_9.stream_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.stream_rejected_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.stream_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.stream_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.stream_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Stream Begin Message: Memx Tcp Stream Begin Message

memx_memxequities_memo_sbe_v1_9.stream_begin_message = {}

-- Size: Stream Begin Message
memx_memxequities_memo_sbe_v1_9.stream_begin_message.size =
  memx_memxequities_memo_sbe_v1_9.next_sequence_number.size + 
  memx_memxequities_memo_sbe_v1_9.max_sequence_number.size

-- Display: Stream Begin Message
memx_memxequities_memo_sbe_v1_9.stream_begin_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stream Begin Message
memx_memxequities_memo_sbe_v1_9.stream_begin_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Next Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, next_sequence_number = memx_memxequities_memo_sbe_v1_9.next_sequence_number.dissect(buffer, index, packet, parent)

  -- Max Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, max_sequence_number = memx_memxequities_memo_sbe_v1_9.max_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stream Begin Message
memx_memxequities_memo_sbe_v1_9.stream_begin_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.stream_begin_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.stream_begin_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.stream_begin_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.stream_begin_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replay Complete Message: Memx Tcp Replay Complete Message

memx_memxequities_memo_sbe_v1_9.replay_complete_message = {}

-- Size: Replay Complete Message
memx_memxequities_memo_sbe_v1_9.replay_complete_message.size =
  memx_memxequities_memo_sbe_v1_9.message_count.size

-- Display: Replay Complete Message
memx_memxequities_memo_sbe_v1_9.replay_complete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay Complete Message
memx_memxequities_memo_sbe_v1_9.replay_complete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Count: 4 Byte Unsigned Fixed Width Integer
  index, message_count = memx_memxequities_memo_sbe_v1_9.message_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay Complete Message
memx_memxequities_memo_sbe_v1_9.replay_complete_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.replay_complete_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.replay_complete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.replay_complete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.replay_complete_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replay Rejected Message: Memx Tcp Replay Rejected Message

memx_memxequities_memo_sbe_v1_9.replay_rejected_message = {}

-- Size: Replay Rejected Message
memx_memxequities_memo_sbe_v1_9.replay_rejected_message.size =
  memx_memxequities_memo_sbe_v1_9.replay_reject_code.size

-- Display: Replay Rejected Message
memx_memxequities_memo_sbe_v1_9.replay_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay Rejected Message
memx_memxequities_memo_sbe_v1_9.replay_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Replay Reject Code: 1 Byte Ascii String Enum with 4 values
  index, replay_reject_code = memx_memxequities_memo_sbe_v1_9.replay_reject_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay Rejected Message
memx_memxequities_memo_sbe_v1_9.replay_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.replay_rejected_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.replay_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.replay_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.replay_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replay Begin Message: Memx Tcp Replay Begin Message

memx_memxequities_memo_sbe_v1_9.replay_begin_message = {}

-- Size: Replay Begin Message
memx_memxequities_memo_sbe_v1_9.replay_begin_message.size =
  memx_memxequities_memo_sbe_v1_9.next_sequence_number.size + 
  memx_memxequities_memo_sbe_v1_9.pending_message_count.size

-- Display: Replay Begin Message
memx_memxequities_memo_sbe_v1_9.replay_begin_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay Begin Message
memx_memxequities_memo_sbe_v1_9.replay_begin_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Next Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, next_sequence_number = memx_memxequities_memo_sbe_v1_9.next_sequence_number.dissect(buffer, index, packet, parent)

  -- Pending Message Count: 4 Byte Unsigned Fixed Width Integer
  index, pending_message_count = memx_memxequities_memo_sbe_v1_9.pending_message_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay Begin Message
memx_memxequities_memo_sbe_v1_9.replay_begin_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.replay_begin_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.replay_begin_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.replay_begin_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.replay_begin_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- End Of Session Message: No additional messages will be received on the previously active session
-- once this message has been received

memx_memxequities_memo_sbe_v1_9.end_of_session_message = {}

-- Display: End Of Session Message
memx_memxequities_memo_sbe_v1_9.end_of_session_message.display = function(packet, parent, length)
  return "End Of Session Message"
end


-- Dissect: End Of Session Message
memx_memxequities_memo_sbe_v1_9.end_of_session_message.dissect = function(buffer, offset, packet, parent)
  local display = memx_memxequities_memo_sbe_v1_9.end_of_session_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Start Of Session Message: Memx Tcp Start of Session Message

memx_memxequities_memo_sbe_v1_9.start_of_session_message = {}

-- Size: Start Of Session Message
memx_memxequities_memo_sbe_v1_9.start_of_session_message.size =
  memx_memxequities_memo_sbe_v1_9.session_id.size

-- Display: Start Of Session Message
memx_memxequities_memo_sbe_v1_9.start_of_session_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Start Of Session Message
memx_memxequities_memo_sbe_v1_9.start_of_session_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: 8 Byte Unsigned Fixed Width Integer
  index, session_id = memx_memxequities_memo_sbe_v1_9.session_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Start Of Session Message
memx_memxequities_memo_sbe_v1_9.start_of_session_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.start_of_session_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.start_of_session_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.start_of_session_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.start_of_session_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Rejected Message: Memx Tcp Login Rejected Message

memx_memxequities_memo_sbe_v1_9.login_rejected_message = {}

-- Size: Login Rejected Message
memx_memxequities_memo_sbe_v1_9.login_rejected_message.size =
  memx_memxequities_memo_sbe_v1_9.login_reject_code.size

-- Display: Login Rejected Message
memx_memxequities_memo_sbe_v1_9.login_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Message
memx_memxequities_memo_sbe_v1_9.login_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Login Reject Code: 1 Byte Ascii String Enum with 4 values
  index, login_reject_code = memx_memxequities_memo_sbe_v1_9.login_reject_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Message
memx_memxequities_memo_sbe_v1_9.login_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.login_rejected_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.login_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.login_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.login_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Accepted Message: Memx Tcp Login Accepted Message

memx_memxequities_memo_sbe_v1_9.login_accepted_message = {}

-- Size: Login Accepted Message
memx_memxequities_memo_sbe_v1_9.login_accepted_message.size =
  memx_memxequities_memo_sbe_v1_9.supported_request_mode.size

-- Display: Login Accepted Message
memx_memxequities_memo_sbe_v1_9.login_accepted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Message
memx_memxequities_memo_sbe_v1_9.login_accepted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Supported Request Mode: 1 Byte Ascii String Enum with 3 values
  index, supported_request_mode = memx_memxequities_memo_sbe_v1_9.supported_request_mode.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Accepted Message
memx_memxequities_memo_sbe_v1_9.login_accepted_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.login_accepted_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.login_accepted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.login_accepted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.login_accepted_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Heartbeat Message: Heartbeats are sent from the client to the server, and the server to the
-- client periodically

memx_memxequities_memo_sbe_v1_9.heartbeat_message = {}

-- Display: Heartbeat Message
memx_memxequities_memo_sbe_v1_9.heartbeat_message.display = function(packet, parent, length)
  return "Heartbeat Message"
end


-- Dissect: Heartbeat Message
memx_memxequities_memo_sbe_v1_9.heartbeat_message.dissect = function(buffer, offset, packet, parent)
  local display = memx_memxequities_memo_sbe_v1_9.heartbeat_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Server Data: Session message body sent by Memx to the firm, dispatched on the message type

memx_memxequities_memo_sbe_v1_9.server_data = {}

-- Dispatch: Server Data
memx_memxequities_memo_sbe_v1_9.server_data.dispatch = {
  [0] = memx_memxequities_memo_sbe_v1_9.heartbeat_message.dissect,
  [1] = memx_memxequities_memo_sbe_v1_9.login_accepted_message.dissect,
  [2] = memx_memxequities_memo_sbe_v1_9.login_rejected_message.dissect,
  [3] = memx_memxequities_memo_sbe_v1_9.start_of_session_message.dissect,
  [4] = memx_memxequities_memo_sbe_v1_9.end_of_session_message.dissect,
  [5] = memx_memxequities_memo_sbe_v1_9.replay_begin_message.dissect,
  [6] = memx_memxequities_memo_sbe_v1_9.replay_rejected_message.dissect,
  [7] = memx_memxequities_memo_sbe_v1_9.replay_complete_message.dissect,
  [8] = memx_memxequities_memo_sbe_v1_9.stream_begin_message.dissect,
  [9] = memx_memxequities_memo_sbe_v1_9.stream_rejected_message.dissect,
  [10] = memx_memxequities_memo_sbe_v1_9.stream_complete_message.dissect,
  [11] = memx_memxequities_memo_sbe_v1_9.sequenced_message.dissect,
}

-- Dissect: Server Data
memx_memxequities_memo_sbe_v1_9.server_data.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = memx_memxequities_memo_sbe_v1_9.server_data.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Common Header: Tcp Common Header

memx_memxequities_memo_sbe_v1_9.common_header = {}

-- Size: Common Header
memx_memxequities_memo_sbe_v1_9.common_header.size =
  memx_memxequities_memo_sbe_v1_9.message_type.size + 
  memx_memxequities_memo_sbe_v1_9.message_length.size

-- Display: Common Header
memx_memxequities_memo_sbe_v1_9.common_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Common Header
memx_memxequities_memo_sbe_v1_9.common_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 17 values
  index, message_type = memx_memxequities_memo_sbe_v1_9.message_type.dissect(buffer, index, packet, parent)

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = memx_memxequities_memo_sbe_v1_9.message_length.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Common Header
memx_memxequities_memo_sbe_v1_9.common_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.common_header, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.common_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.common_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.common_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Packet: Memx Tcp packet sent by Memx to the firm

memx_memxequities_memo_sbe_v1_9.server_packet = {}

-- Verify required size of Tcp packet
memx_memxequities_memo_sbe_v1_9.server_packet.requiredsize = function(buffer)
  return buffer:len() >= memx_memxequities_memo_sbe_v1_9.common_header.size
end

-- Dissect Server Packet
memx_memxequities_memo_sbe_v1_9.server_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Common Header: Struct of 2 fields
  index, common_header = memx_memxequities_memo_sbe_v1_9.common_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 3, 1):uint()

  -- Server Data: Runtime Type with 12 branches
  index = memx_memxequities_memo_sbe_v1_9.server_data.dissect(buffer, index, packet, parent, message_type)

  return index
end

-----------------------------------------------------------------------
-- Mass Cancel Request Message

memx_memxequities_memo_sbe_v1_9.mass_cancel_request_message = {}

-- Size: Mass Cancel Request Message
memx_memxequities_memo_sbe_v1_9.mass_cancel_request_message.size =
  memx_memxequities_memo_sbe_v1_9.clordid.size + 
  memx_memxequities_memo_sbe_v1_9.symbol.size + 
  memx_memxequities_memo_sbe_v1_9.symbol_sfx.size + 
  memx_memxequities_memo_sbe_v1_9.side_optional.size + 
  memx_memxequities_memo_sbe_v1_9.lower_than_price.size + 
  memx_memxequities_memo_sbe_v1_9.higher_than_price.size + 
  memx_memxequities_memo_sbe_v1_9.cancel_group_id.size

-- Display: Mass Cancel Request Message
memx_memxequities_memo_sbe_v1_9.mass_cancel_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Request Message
memx_memxequities_memo_sbe_v1_9.mass_cancel_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- ClOrdId: ExecutionReport_CanceledClOrdID
  index, clordid = memx_memxequities_memo_sbe_v1_9.clordid.dissect(buffer, index, packet, parent)

  -- Symbol: ExecutionReport_NewSymbol
  index, symbol = memx_memxequities_memo_sbe_v1_9.symbol.dissect(buffer, index, packet, parent)

  -- Symbol Sfx: ExecutionReport_NewSymbolSfx
  index, symbol_sfx = memx_memxequities_memo_sbe_v1_9.symbol_sfx.dissect(buffer, index, packet, parent)

  -- Side Optional: SideType
  index, side_optional = memx_memxequities_memo_sbe_v1_9.side_optional.dissect(buffer, index, packet, parent)

  -- Lower Than Price: PriceType
  index, lower_than_price = memx_memxequities_memo_sbe_v1_9.lower_than_price.dissect(buffer, index, packet, parent)

  -- Higher Than Price: PriceType
  index, higher_than_price = memx_memxequities_memo_sbe_v1_9.higher_than_price.dissect(buffer, index, packet, parent)

  -- Cancel Group Id: uint16
  index, cancel_group_id = memx_memxequities_memo_sbe_v1_9.cancel_group_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Request Message
memx_memxequities_memo_sbe_v1_9.mass_cancel_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.mass_cancel_request_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.mass_cancel_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.mass_cancel_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.mass_cancel_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Cancel Request Message

memx_memxequities_memo_sbe_v1_9.order_cancel_request_message = {}

-- Size: Order Cancel Request Message
memx_memxequities_memo_sbe_v1_9.order_cancel_request_message.size =
  memx_memxequities_memo_sbe_v1_9.origclordid.size + 
  memx_memxequities_memo_sbe_v1_9.order_id_optional.size + 
  memx_memxequities_memo_sbe_v1_9.clordid.size + 
  memx_memxequities_memo_sbe_v1_9.symbol.size + 
  memx_memxequities_memo_sbe_v1_9.symbol_sfx.size

-- Display: Order Cancel Request Message
memx_memxequities_memo_sbe_v1_9.order_cancel_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Request Message
memx_memxequities_memo_sbe_v1_9.order_cancel_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- OrigClOrdId: ExecutionReport_CanceledOrigClOrdID
  index, origclordid = memx_memxequities_memo_sbe_v1_9.origclordid.dissect(buffer, index, packet, parent)

  -- Order Id Optional: uint64
  index, order_id_optional = memx_memxequities_memo_sbe_v1_9.order_id_optional.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_CanceledClOrdID
  index, clordid = memx_memxequities_memo_sbe_v1_9.clordid.dissect(buffer, index, packet, parent)

  -- Symbol: ExecutionReport_NewSymbol
  index, symbol = memx_memxequities_memo_sbe_v1_9.symbol.dissect(buffer, index, packet, parent)

  -- Symbol Sfx: ExecutionReport_NewSymbolSfx
  index, symbol_sfx = memx_memxequities_memo_sbe_v1_9.symbol_sfx.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Request Message
memx_memxequities_memo_sbe_v1_9.order_cancel_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.order_cancel_request_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.order_cancel_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.order_cancel_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.order_cancel_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Cancel Replace Request Message

memx_memxequities_memo_sbe_v1_9.order_cancel_replace_request_message = {}

-- Size: Order Cancel Replace Request Message
memx_memxequities_memo_sbe_v1_9.order_cancel_replace_request_message.size =
  memx_memxequities_memo_sbe_v1_9.origclordid.size + 
  memx_memxequities_memo_sbe_v1_9.clordid.size + 
  memx_memxequities_memo_sbe_v1_9.symbol.size + 
  memx_memxequities_memo_sbe_v1_9.symbol_sfx.size + 
  memx_memxequities_memo_sbe_v1_9.side.size + 
  memx_memxequities_memo_sbe_v1_9.order_qty.size + 
  memx_memxequities_memo_sbe_v1_9.ord_type.size + 
  memx_memxequities_memo_sbe_v1_9.price.size + 
  memx_memxequities_memo_sbe_v1_9.display_qty.size + 
  memx_memxequities_memo_sbe_v1_9.locate_reqd.size + 
  memx_memxequities_memo_sbe_v1_9.link_id.size

-- Display: Order Cancel Replace Request Message
memx_memxequities_memo_sbe_v1_9.order_cancel_replace_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Replace Request Message
memx_memxequities_memo_sbe_v1_9.order_cancel_replace_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- OrigClOrdId: ExecutionReport_CanceledOrigClOrdID
  index, origclordid = memx_memxequities_memo_sbe_v1_9.origclordid.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_CanceledClOrdID
  index, clordid = memx_memxequities_memo_sbe_v1_9.clordid.dissect(buffer, index, packet, parent)

  -- Symbol: ExecutionReport_NewSymbol
  index, symbol = memx_memxequities_memo_sbe_v1_9.symbol.dissect(buffer, index, packet, parent)

  -- Symbol Sfx: ExecutionReport_NewSymbolSfx
  index, symbol_sfx = memx_memxequities_memo_sbe_v1_9.symbol_sfx.dissect(buffer, index, packet, parent)

  -- Side: SideType
  index, side = memx_memxequities_memo_sbe_v1_9.side.dissect(buffer, index, packet, parent)

  -- Order Qty: uint32
  index, order_qty = memx_memxequities_memo_sbe_v1_9.order_qty.dissect(buffer, index, packet, parent)

  -- Ord Type: OrdType
  index, ord_type = memx_memxequities_memo_sbe_v1_9.ord_type.dissect(buffer, index, packet, parent)

  -- Price: PriceType
  index, price = memx_memxequities_memo_sbe_v1_9.price.dissect(buffer, index, packet, parent)

  -- Display Qty: uint32
  index, display_qty = memx_memxequities_memo_sbe_v1_9.display_qty.dissect(buffer, index, packet, parent)

  -- Locate Reqd: char
  index, locate_reqd = memx_memxequities_memo_sbe_v1_9.locate_reqd.dissect(buffer, index, packet, parent)

  -- Link Id: ExecutionReport_CanceledLnkId
  index, link_id = memx_memxequities_memo_sbe_v1_9.link_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Replace Request Message
memx_memxequities_memo_sbe_v1_9.order_cancel_replace_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.order_cancel_replace_request_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.order_cancel_replace_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.order_cancel_replace_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.order_cancel_replace_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Order Single Message

memx_memxequities_memo_sbe_v1_9.new_order_single_message = {}

-- Size: New Order Single Message
memx_memxequities_memo_sbe_v1_9.new_order_single_message.size =
  memx_memxequities_memo_sbe_v1_9.clordid.size + 
  memx_memxequities_memo_sbe_v1_9.mpid.size + 
  memx_memxequities_memo_sbe_v1_9.symbol.size + 
  memx_memxequities_memo_sbe_v1_9.symbol_sfx.size + 
  memx_memxequities_memo_sbe_v1_9.side.size + 
  memx_memxequities_memo_sbe_v1_9.order_qty.size + 
  memx_memxequities_memo_sbe_v1_9.ord_type.size + 
  memx_memxequities_memo_sbe_v1_9.price.size + 
  memx_memxequities_memo_sbe_v1_9.time_in_force.size + 
  memx_memxequities_memo_sbe_v1_9.order_capacity.size + 
  memx_memxequities_memo_sbe_v1_9.cust_order_capacity.size + 
  memx_memxequities_memo_sbe_v1_9.exec_inst.size + 
  memx_memxequities_memo_sbe_v1_9.peg_offset_value.size + 
  memx_memxequities_memo_sbe_v1_9.peg_price_type.size + 
  memx_memxequities_memo_sbe_v1_9.expire_time.size + 
  memx_memxequities_memo_sbe_v1_9.min_qty.size + 
  memx_memxequities_memo_sbe_v1_9.display_qty.size + 
  memx_memxequities_memo_sbe_v1_9.display_method.size + 
  memx_memxequities_memo_sbe_v1_9.reserve_replenish_timing.size + 
  memx_memxequities_memo_sbe_v1_9.display_min_incr.size + 
  memx_memxequities_memo_sbe_v1_9.locate_reqd.size + 
  memx_memxequities_memo_sbe_v1_9.reprice_frequency.size + 
  memx_memxequities_memo_sbe_v1_9.reprice_behavior.size + 
  memx_memxequities_memo_sbe_v1_9.cancel_group_id.size + 
  memx_memxequities_memo_sbe_v1_9.stp_group_id.size + 
  memx_memxequities_memo_sbe_v1_9.self_trade_prevention.size + 
  memx_memxequities_memo_sbe_v1_9.risk_group_id.size + 
  memx_memxequities_memo_sbe_v1_9.link_id.size

-- Display: New Order Single Message
memx_memxequities_memo_sbe_v1_9.new_order_single_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Single Message
memx_memxequities_memo_sbe_v1_9.new_order_single_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- ClOrdId: ExecutionReport_CanceledClOrdID
  index, clordid = memx_memxequities_memo_sbe_v1_9.clordid.dissect(buffer, index, packet, parent)

  -- Mpid: ExecutionReport_NewMPID
  index, mpid = memx_memxequities_memo_sbe_v1_9.mpid.dissect(buffer, index, packet, parent)

  -- Symbol: ExecutionReport_NewSymbol
  index, symbol = memx_memxequities_memo_sbe_v1_9.symbol.dissect(buffer, index, packet, parent)

  -- Symbol Sfx: ExecutionReport_NewSymbolSfx
  index, symbol_sfx = memx_memxequities_memo_sbe_v1_9.symbol_sfx.dissect(buffer, index, packet, parent)

  -- Side: SideType
  index, side = memx_memxequities_memo_sbe_v1_9.side.dissect(buffer, index, packet, parent)

  -- Order Qty: uint32
  index, order_qty = memx_memxequities_memo_sbe_v1_9.order_qty.dissect(buffer, index, packet, parent)

  -- Ord Type: OrdType
  index, ord_type = memx_memxequities_memo_sbe_v1_9.ord_type.dissect(buffer, index, packet, parent)

  -- Price: PriceType
  index, price = memx_memxequities_memo_sbe_v1_9.price.dissect(buffer, index, packet, parent)

  -- Time In Force: TimeInForceType
  index, time_in_force = memx_memxequities_memo_sbe_v1_9.time_in_force.dissect(buffer, index, packet, parent)

  -- Order Capacity: OrderCapacityType
  index, order_capacity = memx_memxequities_memo_sbe_v1_9.order_capacity.dissect(buffer, index, packet, parent)

  -- Cust Order Capacity: CustOrderCapacityType
  index, cust_order_capacity = memx_memxequities_memo_sbe_v1_9.cust_order_capacity.dissect(buffer, index, packet, parent)

  -- Exec Inst: Struct of 4 fields
  index, exec_inst = memx_memxequities_memo_sbe_v1_9.exec_inst.dissect(buffer, index, packet, parent)

  -- Peg Offset Value: PriceType
  index, peg_offset_value = memx_memxequities_memo_sbe_v1_9.peg_offset_value.dissect(buffer, index, packet, parent)

  -- Peg Price Type: PegType
  index, peg_price_type = memx_memxequities_memo_sbe_v1_9.peg_price_type.dissect(buffer, index, packet, parent)

  -- Expire Time: UTCTimestampNanos
  index, expire_time = memx_memxequities_memo_sbe_v1_9.expire_time.dissect(buffer, index, packet, parent)

  -- Min Qty: uint32
  index, min_qty = memx_memxequities_memo_sbe_v1_9.min_qty.dissect(buffer, index, packet, parent)

  -- Display Qty: uint32
  index, display_qty = memx_memxequities_memo_sbe_v1_9.display_qty.dissect(buffer, index, packet, parent)

  -- Display Method: DispMethodType
  index, display_method = memx_memxequities_memo_sbe_v1_9.display_method.dissect(buffer, index, packet, parent)

  -- Reserve Replenish Timing: ReserveReplenishTimingType
  index, reserve_replenish_timing = memx_memxequities_memo_sbe_v1_9.reserve_replenish_timing.dissect(buffer, index, packet, parent)

  -- Display Min Incr: uint32
  index, display_min_incr = memx_memxequities_memo_sbe_v1_9.display_min_incr.dissect(buffer, index, packet, parent)

  -- Locate Reqd: char
  index, locate_reqd = memx_memxequities_memo_sbe_v1_9.locate_reqd.dissect(buffer, index, packet, parent)

  -- Reprice Frequency: RepriceFrequencyType
  index, reprice_frequency = memx_memxequities_memo_sbe_v1_9.reprice_frequency.dissect(buffer, index, packet, parent)

  -- Reprice Behavior: RepriceBehaviorType
  index, reprice_behavior = memx_memxequities_memo_sbe_v1_9.reprice_behavior.dissect(buffer, index, packet, parent)

  -- Cancel Group Id: uint16
  index, cancel_group_id = memx_memxequities_memo_sbe_v1_9.cancel_group_id.dissect(buffer, index, packet, parent)

  -- Stp Group Id: uint16
  index, stp_group_id = memx_memxequities_memo_sbe_v1_9.stp_group_id.dissect(buffer, index, packet, parent)

  -- Self Trade Prevention: SelfTradePreventionType
  index, self_trade_prevention = memx_memxequities_memo_sbe_v1_9.self_trade_prevention.dissect(buffer, index, packet, parent)

  -- Risk Group Id: uint16
  index, risk_group_id = memx_memxequities_memo_sbe_v1_9.risk_group_id.dissect(buffer, index, packet, parent)

  -- Link Id: ExecutionReport_CanceledLnkId
  index, link_id = memx_memxequities_memo_sbe_v1_9.link_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Single Message
memx_memxequities_memo_sbe_v1_9.new_order_single_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.new_order_single_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.new_order_single_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.new_order_single_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.new_order_single_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Payload: Memo message body sent by the firm to Memx

memx_memxequities_memo_sbe_v1_9.client_payload = {}

-- Dispatch: Client Payload
memx_memxequities_memo_sbe_v1_9.client_payload.dispatch = {
  [1] = memx_memxequities_memo_sbe_v1_9.new_order_single_message.dissect,
  [2] = memx_memxequities_memo_sbe_v1_9.order_cancel_replace_request_message.dissect,
  [3] = memx_memxequities_memo_sbe_v1_9.order_cancel_request_message.dissect,
  [4] = memx_memxequities_memo_sbe_v1_9.mass_cancel_request_message.dissect,
}

-- Dissect: Client Payload
memx_memxequities_memo_sbe_v1_9.client_payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = memx_memxequities_memo_sbe_v1_9.client_payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Client Sbe Message: Sbe message sent by the firm to Memx

memx_memxequities_memo_sbe_v1_9.client_sbe_message = {}

-- Calculate size of: Client Sbe Message
memx_memxequities_memo_sbe_v1_9.client_sbe_message.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxequities_memo_sbe_v1_9.sbe_header.size

  -- Calculate runtime size of Client Payload field
  local client_payload_offset = offset + index
  local client_payload_type = buffer(client_payload_offset - 4, 1):uint()
  index = index + memx_memxequities_memo_sbe_v1_9.client_payload.size(buffer, client_payload_offset, client_payload_type)

  return index
end

-- Display: Client Sbe Message
memx_memxequities_memo_sbe_v1_9.client_sbe_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Sbe Message
memx_memxequities_memo_sbe_v1_9.client_sbe_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sbe Header: Struct of 4 fields
  index, sbe_header = memx_memxequities_memo_sbe_v1_9.sbe_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 4, 1):uint()

  -- Client Payload: Runtime Type with 4 branches
  index = memx_memxequities_memo_sbe_v1_9.client_payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Client Sbe Message
memx_memxequities_memo_sbe_v1_9.client_sbe_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.client_sbe_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.client_sbe_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.client_sbe_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.client_sbe_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Unsequenced Message: Memx Tcp unsequenced message

memx_memxequities_memo_sbe_v1_9.unsequenced_message = {}

-- Calculate size of: Unsequenced Message
memx_memxequities_memo_sbe_v1_9.unsequenced_message.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxequities_memo_sbe_v1_9.client_sbe_message.size(buffer, offset + index)

  return index
end

-- Display: Unsequenced Message
memx_memxequities_memo_sbe_v1_9.unsequenced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Message
memx_memxequities_memo_sbe_v1_9.unsequenced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Sbe Message: Struct of 2 fields
  index, client_sbe_message = memx_memxequities_memo_sbe_v1_9.client_sbe_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unsequenced Message
memx_memxequities_memo_sbe_v1_9.unsequenced_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.unsequenced_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.unsequenced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.unsequenced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.unsequenced_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Stream Request Message: Memx Tcp Stream Request message

memx_memxequities_memo_sbe_v1_9.stream_request_message = {}

-- Size: Stream Request Message
memx_memxequities_memo_sbe_v1_9.stream_request_message.size =
  memx_memxequities_memo_sbe_v1_9.session_id.size + 
  memx_memxequities_memo_sbe_v1_9.next_sequence_number.size

-- Display: Stream Request Message
memx_memxequities_memo_sbe_v1_9.stream_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stream Request Message
memx_memxequities_memo_sbe_v1_9.stream_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: 8 Byte Unsigned Fixed Width Integer
  index, session_id = memx_memxequities_memo_sbe_v1_9.session_id.dissect(buffer, index, packet, parent)

  -- Next Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, next_sequence_number = memx_memxequities_memo_sbe_v1_9.next_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stream Request Message
memx_memxequities_memo_sbe_v1_9.stream_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.stream_request_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.stream_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.stream_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.stream_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replay All Request Message: Memx Tcp Replay All Request message

memx_memxequities_memo_sbe_v1_9.replay_all_request_message = {}

-- Size: Replay All Request Message
memx_memxequities_memo_sbe_v1_9.replay_all_request_message.size =
  memx_memxequities_memo_sbe_v1_9.session_id.size

-- Display: Replay All Request Message
memx_memxequities_memo_sbe_v1_9.replay_all_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay All Request Message
memx_memxequities_memo_sbe_v1_9.replay_all_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: 8 Byte Unsigned Fixed Width Integer
  index, session_id = memx_memxequities_memo_sbe_v1_9.session_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay All Request Message
memx_memxequities_memo_sbe_v1_9.replay_all_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.replay_all_request_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.replay_all_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.replay_all_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.replay_all_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replay Request Message: Memx Tcp Replay Request message

memx_memxequities_memo_sbe_v1_9.replay_request_message = {}

-- Size: Replay Request Message
memx_memxequities_memo_sbe_v1_9.replay_request_message.size =
  memx_memxequities_memo_sbe_v1_9.session_id.size + 
  memx_memxequities_memo_sbe_v1_9.next_sequence_number.size + 
  memx_memxequities_memo_sbe_v1_9.count.size

-- Display: Replay Request Message
memx_memxequities_memo_sbe_v1_9.replay_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay Request Message
memx_memxequities_memo_sbe_v1_9.replay_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: 8 Byte Unsigned Fixed Width Integer
  index, session_id = memx_memxequities_memo_sbe_v1_9.session_id.dissect(buffer, index, packet, parent)

  -- Next Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, next_sequence_number = memx_memxequities_memo_sbe_v1_9.next_sequence_number.dissect(buffer, index, packet, parent)

  -- Count: 4 Byte Unsigned Fixed Width Integer
  index, count = memx_memxequities_memo_sbe_v1_9.count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay Request Message
memx_memxequities_memo_sbe_v1_9.replay_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.replay_request_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.replay_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.replay_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.replay_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Request Message: Memx Tcp Login message

memx_memxequities_memo_sbe_v1_9.login_request_message = {}

-- Calculate size of: Login Request Message
memx_memxequities_memo_sbe_v1_9.login_request_message.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxequities_memo_sbe_v1_9.token_type.size

  -- Parse runtime size of: Token
  local message_length = buffer(offset + index - 3, 2):uint()
  index = index + message_length - 1

  return index
end

-- Display: Login Request Message
memx_memxequities_memo_sbe_v1_9.login_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Message
memx_memxequities_memo_sbe_v1_9.login_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Token Type: 1 Byte Ascii String
  index, token_type = memx_memxequities_memo_sbe_v1_9.token_type.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Length
  local message_length = buffer(offset - 2, 2):uint()

  -- Runtime Size Of: Token
  local size_of_token = message_length - 1

  -- Token: 0 Byte Ascii String
  index, token = memx_memxequities_memo_sbe_v1_9.token.dissect(buffer, index, packet, parent, size_of_token)

  return index
end

-- Dissect: Login Request Message
memx_memxequities_memo_sbe_v1_9.login_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9.fields.login_request_message, buffer(offset, 0))
    local index = memx_memxequities_memo_sbe_v1_9.login_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxequities_memo_sbe_v1_9.login_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxequities_memo_sbe_v1_9.login_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Data: Session message body sent by the firm to Memx, dispatched on the message type

memx_memxequities_memo_sbe_v1_9.client_data = {}

-- Dispatch: Client Data
memx_memxequities_memo_sbe_v1_9.client_data.dispatch = {
  [0] = memx_memxequities_memo_sbe_v1_9.heartbeat_message.dissect,
  [100] = memx_memxequities_memo_sbe_v1_9.login_request_message.dissect,
  [101] = memx_memxequities_memo_sbe_v1_9.replay_request_message.dissect,
  [102] = memx_memxequities_memo_sbe_v1_9.replay_all_request_message.dissect,
  [103] = memx_memxequities_memo_sbe_v1_9.stream_request_message.dissect,
  [104] = memx_memxequities_memo_sbe_v1_9.unsequenced_message.dissect,
}

-- Dissect: Client Data
memx_memxequities_memo_sbe_v1_9.client_data.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = memx_memxequities_memo_sbe_v1_9.client_data.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Client Packet: Memx Tcp packet sent by the firm to Memx

memx_memxequities_memo_sbe_v1_9.client_packet = {}

-- Verify required size of Tcp packet
memx_memxequities_memo_sbe_v1_9.client_packet.requiredsize = function(buffer)
  return buffer:len() >= memx_memxequities_memo_sbe_v1_9.common_header.size
end

-- Dissect Client Packet
memx_memxequities_memo_sbe_v1_9.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Common Header: Struct of 2 fields
  index, common_header = memx_memxequities_memo_sbe_v1_9.common_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 3, 1):uint()

  -- Client Data: Runtime Type with 6 branches
  index = memx_memxequities_memo_sbe_v1_9.client_data.dissect(buffer, index, packet, parent, message_type)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_memx_memxequities_memo_sbe_v1_9.init()
end

-- Connection roles for Memx MemxEquities Memo Sbe 1.9: Client is the initiator, Server is the acceptor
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
memx_memxequities_memo_sbe_v1_9.role = function(packet, buffer)
  if omi_memx_memxequities_memo_sbe_v1_9.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_memx_memxequities_memo_sbe_v1_9.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_memx_memxequities_memo_sbe_v1_9.prefs.acceptor_port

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
    if buffer ~= nil and not memx_memxequities_memo_sbe_v1_9.client_packet.fingerprint(buffer) and memx_memxequities_memo_sbe_v1_9.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_memx_memxequities_memo_sbe_v1_9.prefs.swap_sides then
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
memx_memxequities_memo_sbe_v1_9.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Memx MemxEquities Memo Sbe 1.9
function omi_memx_memxequities_memo_sbe_v1_9.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_memx_memxequities_memo_sbe_v1_9.name

  local role = memx_memxequities_memo_sbe_v1_9.role(packet, buffer)

  if role == "initiator" then
    local length = buffer:len()
    local index = 0

    -- Dissect each message the segment carries
    while index < length do
      local remaining = length - index

      -- The message length lives in the header: wait for the header before reading it
      if remaining < memx_memxequities_memo_sbe_v1_9.common_header.size then
        packet.desegment_offset = index
        packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
        return length
      end

      local size = buffer(index + 1, 2):uint() + 3

      -- A message split across segments: ask TCP for exactly the bytes still missing
      if remaining < size then
        packet.desegment_offset = index
        packet.desegment_len = size - remaining
        return length
      end

      local protocol = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9, buffer(index, size), omi_memx_memxequities_memo_sbe_v1_9.description, "("..size.." Bytes)")
      memx_memxequities_memo_sbe_v1_9.client_packet.dissect(buffer(index, size):tvb(), packet, protocol)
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
    if remaining < memx_memxequities_memo_sbe_v1_9.common_header.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index + 1, 2):uint() + 3

    -- A message split across segments: ask TCP for exactly the bytes still missing
    if remaining < size then
      packet.desegment_offset = index
      packet.desegment_len = size - remaining
      return length
    end

    local protocol = tree.add(parent, omi_memx_memxequities_memo_sbe_v1_9, buffer(index, size), omi_memx_memxequities_memo_sbe_v1_9.description, "("..size.." Bytes)")
    memx_memxequities_memo_sbe_v1_9.server_packet.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
memx_memxequities_memo_sbe_v1_9.client_packet.fingerprint = function(buffer)
  if buffer:len() < 1 then
    return false
  end

  local message_type = buffer(0, 1):uint()

  -- Heartbeat Message
  if message_type == 0 then
    return true
  end

  -- Login Request Message
  if message_type == 100 then
    return true
  end

  -- Replay Request Message
  if message_type == 101 then
    return true
  end

  -- Replay All Request Message
  if message_type == 102 then
    return true
  end

  -- Stream Request Message
  if message_type == 103 then
    return true
  end

  -- Unsequenced Message
  if message_type == 104 then
    return true
  end

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
memx_memxequities_memo_sbe_v1_9.server_packet.fingerprint = function(buffer)
  if buffer:len() < 1 then
    return false
  end

  local message_type = buffer(0, 1):uint()

  -- Heartbeat Message
  if message_type == 0 then
    return true
  end

  -- Login Accepted Message
  if message_type == 1 then
    return true
  end

  -- Login Rejected Message
  if message_type == 2 then
    return true
  end

  -- Start Of Session Message
  if message_type == 3 then
    return true
  end

  -- End Of Session Message
  if message_type == 4 then
    return true
  end

  -- Replay Begin Message
  if message_type == 5 then
    return true
  end

  -- Replay Rejected Message
  if message_type == 6 then
    return true
  end

  -- Replay Complete Message
  if message_type == 7 then
    return true
  end

  -- Stream Begin Message
  if message_type == 8 then
    return true
  end

  -- Stream Rejected Message
  if message_type == 9 then
    return true
  end

  -- Stream Complete Message
  if message_type == 10 then
    return true
  end

  -- Sequenced Message: carries the application messages, which tell this protocol from others sharing the session framing
  if message_type == 11 then
    if buffer:len() < 6 then
      return false
    end

    local template_id = buffer(5, 1):uint()

    -- Execution Report Pending New Message
    if template_id == 5 then
      return true
    end

    -- Execution Report New Message
    if template_id == 6 then
      return true
    end

    -- Execution Report Rejected Message
    if template_id == 7 then
      return true
    end

    -- Execution Report Trade Message
    if template_id == 8 then
      return true
    end

    -- Execution Report Pending Cancel Message
    if template_id == 9 then
      return true
    end

    -- Pending Mass Cancel Message
    if template_id == 10 then
      return true
    end

    -- Execution Report Canceled Message
    if template_id == 11 then
      return true
    end

    -- Mass Cancel Done Message
    if template_id == 12 then
      return true
    end

    -- Execution Report Pending Replace Message
    if template_id == 13 then
      return true
    end

    -- Execution Report Replaced Message
    if template_id == 14 then
      return true
    end

    -- Execution Report Trade Correction Message
    if template_id == 15 then
      return true
    end

    -- Execution Report Trade Break Message
    if template_id == 16 then
      return true
    end

    -- Execution Report Restatement Message
    if template_id == 17 then
      return true
    end

    -- Order Cancel Reject Message
    if template_id == 18 then
      return true
    end

    -- Mass Cancel Reject Message
    if template_id == 20 then
      return true
    end

    return false
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Memx MemxEquities Memo Sbe 1.9 (Tcp)
local function omi_memx_memxequities_memo_sbe_v1_9_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not memx_memxequities_memo_sbe_v1_9.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not memx_memxequities_memo_sbe_v1_9.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_memx_memxequities_memo_sbe_v1_9
  omi_memx_memxequities_memo_sbe_v1_9.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Memx MemxEquities Memo Sbe 1.9 (Tcp)
local function omi_memx_memxequities_memo_sbe_v1_9_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not memx_memxequities_memo_sbe_v1_9.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not memx_memxequities_memo_sbe_v1_9.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_memx_memxequities_memo_sbe_v1_9
  omi_memx_memxequities_memo_sbe_v1_9.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Memx MemxEquities Memo Sbe 1.9 (Tcp): apply the heuristic of the sender's connection role
local function omi_memx_memxequities_memo_sbe_v1_9_tcp_heuristic(buffer, packet, parent)
  local role = memx_memxequities_memo_sbe_v1_9.role(packet)
  local initiator = omi_memx_memxequities_memo_sbe_v1_9_tcp_initiator_heuristic
  local acceptor = omi_memx_memxequities_memo_sbe_v1_9_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  memx_memxequities_memo_sbe_v1_9.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  memx_memxequities_memo_sbe_v1_9.swap(packet)

  return false
end

-- Register Heuristics for Memx MemxEquities Memo Sbe 1.9
omi_memx_memxequities_memo_sbe_v1_9:register_heuristic("tcp", omi_memx_memxequities_memo_sbe_v1_9_tcp_heuristic)

-- Register Memx MemxEquities Memo Sbe 1.9 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_memx_memxequities_memo_sbe_v1_9)
