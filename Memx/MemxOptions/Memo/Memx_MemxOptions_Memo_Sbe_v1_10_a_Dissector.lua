-----------------------------------------------------------------------
-- Memx MemxOptions Memo Sbe v1.10.a Lua Wireshark Dissector
--
-- Protocol:
--   Organization: The Members Exchange
--   Version: 1.10.a
--   Publication: Wednesday, February 25, 2026
--   Model: Memx.MemxOptions.Memo.Sbe.v1.10.a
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

-- Memx MemxOptions Memo Sbe 1.10.a Protocol
local omi_memx_memxoptions_memo_sbe_v1_10_a = Proto("Omi.Memx.MemxOptions.Memo.Sbe.v1.10.a", "Memx MemxOptions Memo Sbe 1.10.a")

-- Protocol table
local memx_memxoptions_memo_sbe_v1_10_a = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Memx MemxOptions Memo Sbe 1.10.a Fields
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.alloc_canc_replace_reason = ProtoField.new("Alloc Canc Replace Reason", "memx.memxoptions.memo.sbe.v1.10.a.alloccancreplacereason", ftypes.UINT16, nil, nil, nil, "AllocCancReplaceReason")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.alloc_id = ProtoField.new("Alloc Id", "memx.memxoptions.memo.sbe.v1.10.a.allocid", ftypes.STRING, nil, nil, nil, "Unique identifier for this allocation instruction message - supplied by customer, similar to ClOrdId. Printable characters only (ascii HEX 0x20 to 0x7E), with the exception of &, <, >, ” and ’.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.alloc_position_effect = ProtoField.new("Alloc Position Effect", "memx.memxoptions.memo.sbe.v1.10.a.allocpositioneffect", ftypes.STRING, nil, nil, nil, "Position Effect of allocation")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.alloc_qty = ProtoField.new("Alloc Qty", "memx.memxoptions.memo.sbe.v1.10.a.allocqty", ftypes.UINT32, nil, nil, nil, "Quantity of allocation")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.alloc_rej_code = ProtoField.new("Alloc Rej Code", "memx.memxoptions.memo.sbe.v1.10.a.allocrejcode", ftypes.UINT16, nil, nil, nil, "AllocRejCode")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.alloc_status = ProtoField.new("Alloc Status", "memx.memxoptions.memo.sbe.v1.10.a.allocstatus", ftypes.UINT8, nil, nil, nil, "Status of request (Accepted or Rejected) AllocRejCode 78 2 AllocRejCodeType 88 C Populated when AllocStatus is not set to ‘Accepted’ NoAllocs - - RepeatingGroupDimensions 78 Y The dimensions of the Allocations Repeating Group. ReportedAllocations - - ReportAllocationsGroup N/A Y The allocations assigned to the trade - NOTE: this group contains IndividualAllocIDs for each unit of allocation, used to make further changes on those units. 5.2.11 AllocationInstructionAlert The AllocationInstructionAlert message provides an unsolicited notification of allocations applied to a previously reported Trade or Allocation. It contains the new state of the allocations with any modified fields updated and cleared fields removed. This message is sent to a customer when the contra party has applied a new Allocation Instruction to a Trade or Allocation. Field Offset Length Type Tag Ref Num Req'd Description SBE Header 0 7 SBE Header N/A Y SBE Header with templateID = 28")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.alloc_trans_type = ProtoField.new("Alloc Trans Type", "memx.memxoptions.memo.sbe.v1.10.a.alloctranstype", ftypes.UINT8, nil, nil, nil, "Identifies allocation transaction type being requested (New or Replace) RefAllocID 37 20 CHAR 72 C Required when AllocTransType = Replace, contains the IndividualAllocID of the MEMO for Options - SBE - v1.10 COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 51 Field Offset Length Type Tag Ref Num Req'd Description allocation unit being changed.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.alloc_type = ProtoField.new("Alloc Type", "memx.memxoptions.memo.sbe.v1.10.a.alloctype", ftypes.UINT8, nil, nil, nil, "Specifies the purpose or type of Allocation message.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.bid_px = ProtoField.new("Bid Px", "memx.memxoptions.memo.sbe.v1.10.a.bidpx", ftypes.DOUBLE, nil, nil, nil, "Bid side price of the quote. Price per unit of quantity.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.bid_px_price_type = ProtoField.new("Bid Px Price Type", "memx.memxoptions.memo.sbe.v1.10.a.bidpxpricetype", ftypes.DOUBLE, nil, nil, nil, "BidPx")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.bid_size = ProtoField.new("Bid Size", "memx.memxoptions.memo.sbe.v1.10.a.bidsize", ftypes.UINT16, nil, nil, nil, "Bid side quantity of the quote.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.bid_size_uint_32 = ProtoField.new("Bid Size Uint 32", "memx.memxoptions.memo.sbe.v1.10.a.bidsizeuint32", ftypes.UINT32, nil, nil, nil, "BidSize")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.block_length = ProtoField.new("Block Length", "memx.memxoptions.memo.sbe.v1.10.a.blocklength", ftypes.UINT16, nil, nil, nil, "Memx Udp Message Type")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.block_length_short = ProtoField.new("Block Length Short", "memx.memxoptions.memo.sbe.v1.10.a.blocklengthshort", ftypes.UINT8, nil, nil, nil, "blockLength")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.cancel_group_id = ProtoField.new("Cancel Group Id", "memx.memxoptions.memo.sbe.v1.10.a.cancelgroupid", ftypes.UINT16, nil, nil, nil, "Unique identifier of custom cancel group.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.cancel_orders_from_this_port_only = ProtoField.new("Cancel Orders From This Port Only", "memx.memxoptions.memo.sbe.v1.10.a.cancelordersfromthisportonly", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "CancelOrdersFromThisPortOnly")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.cancel_reason = ProtoField.new("Cancel Reason", "memx.memxoptions.memo.sbe.v1.10.a.cancelreason", ftypes.UINT8, nil, nil, nil, "Reason code for order cancellation.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.client_sbe_message = ProtoField.new("Client Sbe Message", "memx.memxoptions.memo.sbe.v1.10.a.clientsbemessage", ftypes.STRING, nil, nil, nil, "Sbe message sent by the firm to Memx")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.clordid = ProtoField.new("ClOrdId", "memx.memxoptions.memo.sbe.v1.10.a.clordid", ftypes.STRING, nil, nil, nil, "Unique identifier of the order as assigned by the client.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.contra_trading_capacity = ProtoField.new("Contra Trading Capacity", "memx.memxoptions.memo.sbe.v1.10.a.contratradingcapacity", ftypes.UINT8, nil, nil, nil, "TradingCapacity of the contra order. This field is provided for MEMX exchange executions. This field will not be provided for executions on remote exchanges. NoPartyIDs - - RepeatingGroupDimensions 453 Y The dimensions of the Repeating Group. Parties - - Parties Group N/A N The parties associated with the quotes. 5.2.1.6 ExecutionReport_PendingCancel The ExecutionReport_PendingCancel is a response to OrderCancelRequest request indicating the request has been received by the exchange and is in the process of being handled. Field Offset Length Type Tag Ref Num Req'd Description SBE Header 0 7 SBE Header N/A Y SBE Header with templateID = 16 MEMO for Options - SBE - v1.10 COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 60 Field Offset Length Type Tag Ref Num Req'd Description")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.count = ProtoField.new("Count", "memx.memxoptions.memo.sbe.v1.10.a.count", ftypes.UINT32, nil, nil, nil, "Total number of messages to include in the replay")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.cum_qty = ProtoField.new("Cum Qty", "memx.memxoptions.memo.sbe.v1.10.a.cumqty", ftypes.UINT32, nil, nil, nil, "Total quantity (e.g. number of contracts) filled.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.cxl_rej_reason = ProtoField.new("Cxl Rej Reason", "memx.memxoptions.memo.sbe.v1.10.a.cxlrejreason", ftypes.UINT16, nil, nil, nil, "Code to identify reason for cancel rejection.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.cxl_rej_response_to = ProtoField.new("Cxl Rej Response To", "memx.memxoptions.memo.sbe.v1.10.a.cxlrejresponseto", ftypes.STRING, nil, nil, nil, "Identifies the request that this cancel reject is responding to.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.efid_optional = ProtoField.new("Efid Optional", "memx.memxoptions.memo.sbe.v1.10.a.efidoptional", ftypes.STRING, nil, nil, nil, "Cancel all orders on this EFID.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.exec_id = ProtoField.new("Exec Id", "memx.memxoptions.memo.sbe.v1.10.a.execid", ftypes.UINT64, nil, nil, nil, "Identifier of execution message as assigned by the exchange. The ExecID can be correlated with the Memoir OrderID value.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.exec_inst = ProtoField.new("Exec Inst", "memx.memxoptions.memo.sbe.v1.10.a.execinst", ftypes.STRING, nil, nil, nil, "ExecInstType bit set")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.exec_ref_id = ProtoField.new("Exec Ref Id", "memx.memxoptions.memo.sbe.v1.10.a.execrefid", ftypes.UINT64, nil, nil, nil, "The ExecID of the trade being corrected")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.exec_restatement_reason = ProtoField.new("Exec Restatement Reason", "memx.memxoptions.memo.sbe.v1.10.a.execrestatementreason", ftypes.UINT8, nil, nil, nil, "The reason for the restatement.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_allocations_group = ProtoField.new("Execution Allocations Group", "memx.memxoptions.memo.sbe.v1.10.a.executionallocationsgroup", ftypes.STRING, nil, nil, nil, "ExecutionAllocations")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_allocations_groups = ProtoField.new("Execution Allocations Groups", "memx.memxoptions.memo.sbe.v1.10.a.executionallocationsgroups", ftypes.STRING, nil, nil, nil, "ExecutionAllocations Block")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.extended_restatement_reason = ProtoField.new("Extended Restatement Reason", "memx.memxoptions.memo.sbe.v1.10.a.extendedrestatementreason", ftypes.UINT8, nil, nil, nil, "This field provides more RestatementReason info when applicable/available.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.external_routing_not_allowed = ProtoField.new("External Routing Not Allowed", "memx.memxoptions.memo.sbe.v1.10.a.externalroutingnotallowed", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "ExternalRoutingNotAllowed")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.intermarket_sweep = ProtoField.new("Intermarket Sweep", "memx.memxoptions.memo.sbe.v1.10.a.intermarketsweep", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "IntermarketSweep")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.last_liquidity_ind = ProtoField.new("Last Liquidity Ind", "memx.memxoptions.memo.sbe.v1.10.a.lastliquidityind", ftypes.UINT8, nil, nil, nil, "Indicator denoting whether the MEMO for Options - SBE - v1.10 COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 59 Field Offset Length Type Tag Ref Num Req'd Description referenced order removed liquidity from or added liquidity to the MEMX book.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.last_mkt = ProtoField.new("Last Mkt", "memx.memxoptions.memo.sbe.v1.10.a.lastmkt", ftypes.STRING, nil, nil, nil, "Market of execution for last fill, or an indication of the market where an order was routed.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.last_px = ProtoField.new("Last Px", "memx.memxoptions.memo.sbe.v1.10.a.lastpx", ftypes.DOUBLE, nil, nil, nil, "Price of original Trade 3.3.8 Nested Parties Group (Repeating Group 539) The Nested Parties Group repeating group allows for multiple party identifiers to be supplied inside a Allocation Group entry in post trade allocation messages. This group is always preceded by RepeatingGroupDimensions field that denotes the length of this group and the number of the items in the group in the message. Field Offset Length Type Tag Ref Num Req'd Description")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.last_qty = ProtoField.new("Last Qty", "memx.memxoptions.memo.sbe.v1.10.a.lastqty", ftypes.UINT32, nil, nil, nil, "Qty of original Trade")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.last_qty_optional = ProtoField.new("Last Qty Optional", "memx.memxoptions.memo.sbe.v1.10.a.lastqtyoptional", ftypes.UINT32, nil, nil, nil, "Qty of original Trade")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.leaves_qty = ProtoField.new("Leaves Qty", "memx.memxoptions.memo.sbe.v1.10.a.leavesqty", ftypes.UINT32, nil, nil, nil, "Quantity open for further execution.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.list_seq_no = ProtoField.new("List Seq No", "memx.memxoptions.memo.sbe.v1.10.a.listseqno", ftypes.UINT8, nil, nil, nil, "Unique identifier for a single Quote within the collection. Note the ListSeqNo must be continuous starting with a value of 1 for the quote group.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.lockout = ProtoField.new("Lockout", "memx.memxoptions.memo.sbe.v1.10.a.lockout", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01)
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.lockout_id = ProtoField.new("Lockout Id", "memx.memxoptions.memo.sbe.v1.10.a.lockoutid", ftypes.UINT64, nil, nil, nil, "The LockoutID of a previous lockout, returned in a PendingMassCancel message. 5.1.10 MassCancelBulkClearAllLockoutsRequest The mass cancel clear all lockouts request message requests the clearing of previously placed lockouts. A lockout can be requested as part of a MassCancelRequest using the MassCancelInst field. The MassCancelBulkClearAllLockoutsRequest will clear all existing lockouts for the FIRM associated with the port. A MassCancelBulkClearLockoutAccepted message will be sent on the requesting port if the request is deemed valid else a MassCancelBulkClearLockoutReject will be sent instead with the appropriate reject reason code. note: Lockouts initiated via a different port sent in parallel to this request may be cleared as part of this operation as well. MEMO for Options - SBE - v1.10 COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 49 Field Offset Length Type Tag Ref Num Req'd Description SBE Header 0 7 SBE Header N/A Y SBE Header with templateID = 32")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.lockout_id_optional = ProtoField.new("Lockout Id Optional", "memx.memxoptions.memo.sbe.v1.10.a.lockoutidoptional", ftypes.UINT64, nil, nil, nil, "The LockoutID of a previous lockout, returned in a PendingMassCancel message. 5.1.10 MassCancelBulkClearAllLockoutsRequest The mass cancel clear all lockouts request message requests the clearing of previously placed lockouts. A lockout can be requested as part of a MassCancelRequest using the MassCancelInst field. The MassCancelBulkClearAllLockoutsRequest will clear all existing lockouts for the FIRM associated with the port. A MassCancelBulkClearLockoutAccepted message will be sent on the requesting port if the request is deemed valid else a MassCancelBulkClearLockoutReject will be sent instead with the appropriate reject reason code. note: Lockouts initiated via a different port sent in parallel to this request may be cleared as part of this operation as well. MEMO for Options - SBE - v1.10 COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 49 Field Offset Length Type Tag Ref Num Req'd Description SBE Header 0 7 SBE Header N/A Y SBE Header with templateID = 32")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.login_reject_code = ProtoField.new("Login Reject Code", "memx.memxoptions.memo.sbe.v1.10.a.loginrejectcode", ftypes.STRING, nil, nil, nil, "The code for the rejection type")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.long_one_sided_quotes_group = ProtoField.new("Long One Sided Quotes Group", "memx.memxoptions.memo.sbe.v1.10.a.longonesidedquotesgroup", ftypes.STRING, nil, nil, nil, "Quotes")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.long_one_sided_quotes_groups = ProtoField.new("Long One Sided Quotes Groups", "memx.memxoptions.memo.sbe.v1.10.a.longonesidedquotesgroups", ftypes.STRING, nil, nil, nil, "Quotes Block")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.long_two_sided_quotes_group = ProtoField.new("Long Two Sided Quotes Group", "memx.memxoptions.memo.sbe.v1.10.a.longtwosidedquotesgroup", ftypes.STRING, nil, nil, nil, "Quotes")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.long_two_sided_quotes_groups = ProtoField.new("Long Two Sided Quotes Groups", "memx.memxoptions.memo.sbe.v1.10.a.longtwosidedquotesgroups", ftypes.STRING, nil, nil, nil, "Quotes Block")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.mass_cancel_inst = ProtoField.new("Mass Cancel Inst", "memx.memxoptions.memo.sbe.v1.10.a.masscancelinst", ftypes.STRING, nil, nil, nil, "MassCancelInstType bit set")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.mass_cancel_reject_reason = ProtoField.new("Mass Cancel Reject Reason", "memx.memxoptions.memo.sbe.v1.10.a.masscancelrejectreason", ftypes.UINT16, nil, nil, nil, "Reason code for order rejection.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.match_trade_prevention = ProtoField.new("Match Trade Prevention", "memx.memxoptions.memo.sbe.v1.10.a.matchtradeprevention", ftypes.UINT8, nil, nil, nil, "Defines the desired behavior in the event of a wash. The UINT8 Null (0xFF) value disables match trade prevention.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.max_sequence_number = ProtoField.new("Max Sequence Number", "memx.memxoptions.memo.sbe.v1.10.a.maxsequencenumber", ftypes.UINT64, nil, nil, nil, "The maximum sequence number currently published on this stream")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.message_count = ProtoField.new("Message Count", "memx.memxoptions.memo.sbe.v1.10.a.messagecount", ftypes.UINT32, nil, nil, nil, "The number of messages which were sent in the replay")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.message_length = ProtoField.new("Message Length", "memx.memxoptions.memo.sbe.v1.10.a.messagelength", ftypes.UINT16, nil, nil, nil, "Total bytes following the header (does not include this header)")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.message_type = ProtoField.new("Message Type", "memx.memxoptions.memo.sbe.v1.10.a.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.mtp_group_id = ProtoField.new("Mtp Group Id", "memx.memxoptions.memo.sbe.v1.10.a.mtpgroupid", ftypes.UINT16, nil, nil, nil, "Unique identifier of custom match-trade prevention group.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.nested_parties_group = ProtoField.new("Nested Parties Group", "memx.memxoptions.memo.sbe.v1.10.a.nestedpartiesgroup", ftypes.STRING, nil, nil, nil, "Parties")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.nested_parties_groups = ProtoField.new("Nested Parties Groups", "memx.memxoptions.memo.sbe.v1.10.a.nestedpartiesgroups", ftypes.STRING, nil, nil, nil, "Parties Block")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.nested_party_id = ProtoField.new("Nested Party Id", "memx.memxoptions.memo.sbe.v1.10.a.nestedpartyid", ftypes.STRING, nil, nil, nil, "Party identifier/code. An empty string or whitespace filled string indicates this PartyRole will be cleared. Printable characters only (ascii HEX 0x20 to 0x7E), with the exception of &, <, >, ” and ’.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.nested_party_id_source = ProtoField.new("Nested Party Id Source", "memx.memxoptions.memo.sbe.v1.10.a.nestedpartyidsource", ftypes.STRING, nil, nil, nil, "Identifies class or source of the NestedPartyID (524) value. The exchange currently accepts the following values for this field: • 'D' for Proprietary/Custom Code")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.nested_party_role = ProtoField.new("Nested Party Role", "memx.memxoptions.memo.sbe.v1.10.a.nestedpartyrole", ftypes.UINT8, nil, nil, nil, "Identifies the type or role of the NestedPartyID (524) specified. 3.3.9 Request Allocations Group (Repeating Group 78) The Request Allocations Group repeating group allows for multiple allocations to be supplied in a post-trade request message. MEMO for Options - SBE - v1.10 COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 15 This group is always preceded by RepeatingGroupDimensions field that denotes the length of this group and the number of the items in the group in the message. Field Offset Length Type Tag Ref Num Req'd Description")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.next_sequence_number = ProtoField.new("Next Sequence Number", "memx.memxoptions.memo.sbe.v1.10.a.nextsequencenumber", ftypes.UINT64, nil, nil, nil, "The first requested sequence number")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.num_groups = ProtoField.new("Num Groups", "memx.memxoptions.memo.sbe.v1.10.a.numgroups", ftypes.UINT8, nil, nil, nil, "A count of repeating groups at the root level of the message")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.num_in_group = ProtoField.new("Num In Group", "memx.memxoptions.memo.sbe.v1.10.a.numingroup", ftypes.UINT8, nil, nil, nil, "numInGroup")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.number_of_orders = ProtoField.new("Number Of Orders", "memx.memxoptions.memo.sbe.v1.10.a.numberoforders", ftypes.UINT8, nil, nil, nil, "The number of orders/quote entries in the request. NoPartyIDs - - RepeatingGroupDimensions 453 Y The dimensions of the Repeating Group. Parties - - Parties Group N/A Y The parties associated with the quotes. MEMO for Options - SBE - v1.10 COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 55 5.2.1.3 ExecutionReport_BulkQuote_ComponentNew The ExecutionReport_BulkQuote_ComponentNew is a response to bulk quote requests (ShortTwoSidedBulkQuote, LongTwoSidedBulkQuote, ShortOneSidedBulkQuote, LongOneSidedBulkQuote). This message gives state information about an individual single sided quote within the bulk quote request. The requester will receive a component new message for each side of a two-sided entry. This message echos back to the requester fields configured on the individual single sided quote with additional information about the state of the individual quote handling. Field Offset Length Type Tag Ref Num Req'd Description SBE Header 0 7 SBE Header N/A Y SBE Header with templateID = 13")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.offer_px = ProtoField.new("Offer Px", "memx.memxoptions.memo.sbe.v1.10.a.offerpx", ftypes.DOUBLE, nil, nil, nil, "Ask side price of the quote. Price per unit of quantity. 3.3.3 Long Two Sided Quote Group The Two Sided Quote repeating group allows for up to 20 two sided quotes in messages. This group is used within the LongTwoSidedBulkQuote message. All quotes in a Long Two Sided Quote repeating group must be for the same Underlier. The OptionsSecurityID of the first quote in the repeating group identifies the Underlier that is used to validate all of the following quotes in the repeating group. This group is always preceded by a RepeatingGroupDimensions field that denotes the length of this group and the number of them expected in the message. Field Offset Length Type Tag Ref Num Req'd Description")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.offer_px_price_type = ProtoField.new("Offer Px Price Type", "memx.memxoptions.memo.sbe.v1.10.a.offerpxpricetype", ftypes.DOUBLE, nil, nil, nil, "OfferPx")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.offer_size = ProtoField.new("Offer Size", "memx.memxoptions.memo.sbe.v1.10.a.offersize", ftypes.UINT16, nil, nil, nil, "Ask side quantity of the quote.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.offer_size_uint_32 = ProtoField.new("Offer Size Uint 32", "memx.memxoptions.memo.sbe.v1.10.a.offersizeuint32", ftypes.UINT32, nil, nil, nil, "OfferSize")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.one_sided_quotes_group = ProtoField.new("One Sided Quotes Group", "memx.memxoptions.memo.sbe.v1.10.a.onesidedquotesgroup", ftypes.STRING, nil, nil, nil, "Quotes")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.one_sided_quotes_groups = ProtoField.new("One Sided Quotes Groups", "memx.memxoptions.memo.sbe.v1.10.a.onesidedquotesgroups", ftypes.STRING, nil, nil, nil, "Quotes Block")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.options_security_id_long_one_sided_bulk_quote_options_security_id = ProtoField.new("Options Security Id Long One Sided Bulk Quote Options Security Id", "memx.memxoptions.memo.sbe.v1.10.a.optionssecurityidlongonesidedbulkquoteoptionssecurityid", ftypes.STRING, nil, nil, nil, "OptionsSecurityID")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.options_security_id_long_two_sided_bulk_quote_options_security_id = ProtoField.new("Options Security Id Long Two Sided Bulk Quote Options Security Id", "memx.memxoptions.memo.sbe.v1.10.a.optionssecurityidlongtwosidedbulkquoteoptionssecurityid", ftypes.STRING, nil, nil, nil, "OptionsSecurityID")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.options_security_id_optional = ProtoField.new("Options Security Id Optional", "memx.memxoptions.memo.sbe.v1.10.a.optionssecurityidoptional", ftypes.STRING, nil, nil, nil, "The OptionsSecurityID of the tradable options product for the quote. The Underlier for all quotes in the repeating group must match the Underlier of the first quote in the repeating group.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.ord_status = ProtoField.new("Ord Status", "memx.memxoptions.memo.sbe.v1.10.a.ordstatus", ftypes.STRING, nil, nil, nil, "The status of the order.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.ord_type = ProtoField.new("Ord Type", "memx.memxoptions.memo.sbe.v1.10.a.ordtype", ftypes.STRING, nil, nil, nil, "Type of the order.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.order_id = ProtoField.new("Order Id", "memx.memxoptions.memo.sbe.v1.10.a.orderid", ftypes.UINT64, nil, nil, nil, "OrderID as assigned by the exchange.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.order_id_optional = ProtoField.new("Order Id Optional", "memx.memxoptions.memo.sbe.v1.10.a.orderidoptional", ftypes.UINT64, nil, nil, nil, "OrderID as assigned by the exchange.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.order_qty = ProtoField.new("Order Qty", "memx.memxoptions.memo.sbe.v1.10.a.orderqty", ftypes.UINT32, nil, nil, nil, "Quantity ordered. This represents the number of options contracts.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.order_reject_reason = ProtoField.new("Order Reject Reason", "memx.memxoptions.memo.sbe.v1.10.a.orderrejectreason", ftypes.UINT16, nil, nil, nil, "Reason code for order rejection.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.orig_list_seq_no = ProtoField.new("Orig List Seq No", "memx.memxoptions.memo.sbe.v1.10.a.origlistseqno", ftypes.UINT8, nil, nil, nil, "Original list sequence number MEMO for Options - SBE - v1.10 COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 62 When the client has requested ExecutionRequest_Canceled messages as a result of a mass cancel request the cancels will be reported back to customers as Unsolicited cancel i.e. the ClOrdIDandOrigClOrdIDfields will contain the canceled order identifier. 5.2.1.8 ExecutionReport_PendingReplace The ExecutionReport_PendingReplace message is a response to OrderCancelReplaceRequest request indicating the request has been received by the exchange and is in the process of being handled. Field Offset Length Type Tag Ref Num Req'd Description SBE Header 0 7 SBE Header N/A Y SBE Header with templateID = 18")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.origclordid = ProtoField.new("OrigClOrdId", "memx.memxoptions.memo.sbe.v1.10.a.origclordid", ftypes.STRING, nil, nil, nil, "ClOrdID (11) of the previous order MEMO for Options - SBE - v1.10 COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 45 Field Offset Length Type Tag Ref Num Req'd Description (NOT the initial order of the day).")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.origclordid_optional = ProtoField.new("OrigClOrdId Optional", "memx.memxoptions.memo.sbe.v1.10.a.origclordidoptional", ftypes.STRING, nil, nil, nil, "ClOrdID (11) of the previous order MEMO for Options - SBE - v1.10 COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 45 Field Offset Length Type Tag Ref Num Req'd Description (NOT the initial order of the day).")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.participate_do_not_initiate = ProtoField.new("Participate Do Not Initiate", "memx.memxoptions.memo.sbe.v1.10.a.participatedonotinitiate", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "ParticipateDoNotInitiate")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.parties_group = ProtoField.new("Parties Group", "memx.memxoptions.memo.sbe.v1.10.a.partiesgroup", ftypes.STRING, nil, nil, nil, "Parties")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.parties_groups = ProtoField.new("Parties Groups", "memx.memxoptions.memo.sbe.v1.10.a.partiesgroups", ftypes.STRING, nil, nil, nil, "Parties Block")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.party_id = ProtoField.new("Party Id", "memx.memxoptions.memo.sbe.v1.10.a.partyid", ftypes.STRING, nil, nil, nil, "Party identifier/code. Printable characters only (ascii HEX 0x20 to 0x7E), with the exception of &, <, >, ” and ’.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.party_id_source = ProtoField.new("Party Id Source", "memx.memxoptions.memo.sbe.v1.10.a.partyidsource", ftypes.STRING, nil, nil, nil, "Identifies class or source of the PartyID (448) value. The exchange currently accepts the following values for this field: - 'D' for Proprietary/Custom Code")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.party_role = ProtoField.new("Party Role", "memx.memxoptions.memo.sbe.v1.10.a.partyrole", ftypes.UINT8, nil, nil, nil, "Identifies the type or role of the PartyID (448) specified. MEMO for Options - SBE - v1.10 COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 14 3.3.7 Execution Allocations Group (Repeating Group 124) The Execution Allocations Group repeating group allows for identification of the original Exchange Trade that post trade allocations are occurring on. Though this is denoted as a repeating group, at the current time, this group will always contain a single entry. This group is always preceded by RepeatingGroupDimensions field that denotes the length of this group and the number of the items in the group in the message. (Always set to 1) Field Offset Length Type Tag Ref Num Req'd Description")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.pending_message_count = ProtoField.new("Pending Message Count", "memx.memxoptions.memo.sbe.v1.10.a.pendingmessagecount", ftypes.UINT32, nil, nil, nil, "The number of messages to be delivered in this replay")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.position_effect = ProtoField.new("Position Effect", "memx.memxoptions.memo.sbe.v1.10.a.positioneffect", ftypes.STRING, nil, nil, nil, "Opening or closing a position.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.position_effect_optional = ProtoField.new("Position Effect Optional", "memx.memxoptions.memo.sbe.v1.10.a.positioneffectoptional", ftypes.STRING, nil, nil, nil, "Opening or closing a position.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.price = ProtoField.new("Price", "memx.memxoptions.memo.sbe.v1.10.a.price", ftypes.DOUBLE)
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.price_optional = ProtoField.new("Price Optional", "memx.memxoptions.memo.sbe.v1.10.a.priceoptional", ftypes.DOUBLE, nil, nil, nil, "Price of the quote. Price per unit of quantity. MEMO for Options - SBE - v1.10 COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 13 3.3.5 Long One Sided Quote Group The One Sided Quote repeating group allows for up to 20 one sided quotes in messages. This group is used within the LongOneSidedBulkQuote message. All quotes in a Long One Sided Quote repeating group must be for the same Underlier. The OptionsSecurityID of the first quote in the repeating group identifies the Underlier that is used to validate all of the following quotes in the repeating group. This group is always preceded by RepeatingGroupDimensions field that denotes the length of this group and the number of them expected in the message. Field Offset Length Type Tag Ref Num Req'd Description")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.price_short = ProtoField.new("Price Short", "memx.memxoptions.memo.sbe.v1.10.a.priceshort", ftypes.DOUBLE, nil, nil, nil, "Price of the quote. Price per unit of quantity. MEMO for Options - SBE - v1.10 COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 13 3.3.5 Long One Sided Quote Group The One Sided Quote repeating group allows for up to 20 one sided quotes in messages. This group is used within the LongOneSidedBulkQuote message. All quotes in a Long One Sided Quote repeating group must be for the same Underlier. The OptionsSecurityID of the first quote in the repeating group identifies the Underlier that is used to validate all of the following quotes in the repeating group. This group is always preceded by RepeatingGroupDimensions field that denotes the length of this group and the number of them expected in the message. Field Offset Length Type Tag Ref Num Req'd Description")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.quantity = ProtoField.new("Quantity", "memx.memxoptions.memo.sbe.v1.10.a.quantity", ftypes.UINT16, nil, nil, nil, "Contracts in the quote.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.quantity_long = ProtoField.new("Quantity Long", "memx.memxoptions.memo.sbe.v1.10.a.quantitylong", ftypes.UINT32, nil, nil, nil, "Quantity")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.ref_alloc_id_optional = ProtoField.new("Ref Alloc Id Optional", "memx.memxoptions.memo.sbe.v1.10.a.refallocidoptional", ftypes.STRING, nil, nil, nil, "RefAllocID")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.rej_reason = ProtoField.new("Rej Reason", "memx.memxoptions.memo.sbe.v1.10.a.rejreason", ftypes.UINT16, nil, nil, nil, "Code to identify reason for cancel rejection.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.repeating_group_dimensions = ProtoField.new("Repeating Group Dimensions", "memx.memxoptions.memo.sbe.v1.10.a.repeatinggroupdimensions", ftypes.STRING, nil, nil, nil, "RepeatingGroupDimensions")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.replay_reject_code = ProtoField.new("Replay Reject Code", "memx.memxoptions.memo.sbe.v1.10.a.replayrejectcode", ftypes.STRING, nil, nil, nil, "The code for the rejection type")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.reported_allocations_group = ProtoField.new("Reported Allocations Group", "memx.memxoptions.memo.sbe.v1.10.a.reportedallocationsgroup", ftypes.STRING, nil, nil, nil, "ReportedAllocations")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.reported_allocations_groups = ProtoField.new("Reported Allocations Groups", "memx.memxoptions.memo.sbe.v1.10.a.reportedallocationsgroups", ftypes.STRING, nil, nil, nil, "ReportedAllocations Block")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.reprice_behavior = ProtoField.new("Reprice Behavior", "memx.memxoptions.memo.sbe.v1.10.a.repricebehavior", ftypes.UINT8, nil, nil, nil, "Defines the reprice behavior when market is locked or crossed.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.reprice_frequency = ProtoField.new("Reprice Frequency", "memx.memxoptions.memo.sbe.v1.10.a.repricefrequency", ftypes.UINT8, nil, nil, nil, "Defines the frequency of a MEMO for Options - SBE - v1.10 COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 38 Field Offset Length Type Tag Ref Num Req'd Description reprice. If this tag is not sent then the order will not be repriced.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.requested_allocations_group = ProtoField.new("Requested Allocations Group", "memx.memxoptions.memo.sbe.v1.10.a.requestedallocationsgroup", ftypes.STRING, nil, nil, nil, "RequestedAllocations")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.requested_allocations_groups = ProtoField.new("Requested Allocations Groups", "memx.memxoptions.memo.sbe.v1.10.a.requestedallocationsgroups", ftypes.STRING, nil, nil, nil, "RequestedAllocations Block")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.reserved_4_to_16 = ProtoField.new("Reserved 4 To 16", "memx.memxoptions.memo.sbe.v1.10.a.reserved4to16", ftypes.UINT16, nil, base.DEC, 0xFFF8, "13 reserved bits")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.reserved_4_to_8 = ProtoField.new("Reserved 4 To 8", "memx.memxoptions.memo.sbe.v1.10.a.reserved4to8", ftypes.UINT8, nil, base.DEC, 0xF8, "5 reserved bits")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.risk_group_id = ProtoField.new("Risk Group Id", "memx.memxoptions.memo.sbe.v1.10.a.riskgroupid", ftypes.UINT16, nil, nil, nil, "Unique identifier of a custom risk control set to be applied to this order. The UINT16 Null value (0xFFFF) disables custom risk controls. NoPartyIDs - - RepeatingGroupDimensions 453 Y The dimensions of the Repeating Group. Parties - - Parties Group N/A N The parties associated with the quotes. 5.1.2 ShortTwoSidedBulkQuote The two sided bulk quote message type is used by market makers wishing to electronically submit multiple quotes with similar semantics to the exchange for execution. This messages supports two sided quotes with smaller field sizes for quantities and prices. This message corresponds to FIX message type i. Field Offset Length Type Tag Ref Num Req'd Description SBE Header 0 7 SBE Header N/A Y SBE Header with templateID = 2 MEMO for Options - SBE - v1.10 COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 39 Field Offset Length Type Tag Ref Num Req'd Description")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.schema_id = ProtoField.new("Schema Id", "memx.memxoptions.memo.sbe.v1.10.a.schemaid", ftypes.UINT8, nil, nil, nil, "The identifier of a message schema")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.secondary_alloc_id = ProtoField.new("Secondary Alloc Id", "memx.memxoptions.memo.sbe.v1.10.a.secondaryallocid", ftypes.STRING, nil, nil, nil, "Contains the AllocID from the original Allocation Instruction request MEMO for Options - SBE - v1.10 COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 75 Field Offset Length Type Tag Ref Num Req'd Description supplied by the customer RefAllocID 57 20 CHAR 72 C Required when AllocTransType = Replace, contains the IndividualAllocID of the allocation unit being changed.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.security_id = ProtoField.new("Security Id", "memx.memxoptions.memo.sbe.v1.10.a.securityid", ftypes.STRING, nil, nil, nil, "The OptionsSecurityID of the tradable options product for the quote. The Underlier for all quotes in the repeating group must match the Underlier of the first quote in the repeating group.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.send_cancels = ProtoField.new("Send Cancels", "memx.memxoptions.memo.sbe.v1.10.a.sendcancels", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "SendCancels")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.sending_time_utc = ProtoField.new("Sending Time", "memx.memxoptions.memo.sbe.v1.10.a.sendingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time of message transmission always expressed in UTC (Universal Time Coordinated, also known as GMT)")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.sending_time = ProtoField.new("Sending Time", "memx.memxoptions.memo.sbe.v1.10.a.sendingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time of message transmission always expressed in UTC (Universal Time Coordinated, also known as GMT)")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.server_sbe_message = ProtoField.new("Server Sbe Message", "memx.memxoptions.memo.sbe.v1.10.a.serversbemessage", ftypes.STRING, nil, nil, nil, "Sbe message sent by Memx to the firm")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.session_id = ProtoField.new("Session Id", "memx.memxoptions.memo.sbe.v1.10.a.sessionid", ftypes.UINT64, nil, nil, nil, "The identifier for the session for which data is desired")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.side = ProtoField.new("Side", "memx.memxoptions.memo.sbe.v1.10.a.side", ftypes.STRING, nil, nil, nil, "Side of the quote.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.side_optional = ProtoField.new("Side Optional", "memx.memxoptions.memo.sbe.v1.10.a.sideoptional", ftypes.STRING, nil, nil, nil, "Side of the quote.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.stream_reject_code = ProtoField.new("Stream Reject Code", "memx.memxoptions.memo.sbe.v1.10.a.streamrejectcode", ftypes.STRING, nil, nil, nil, "The code for the rejection type")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.supported_request_mode = ProtoField.new("Supported Request Mode", "memx.memxoptions.memo.sbe.v1.10.a.supportedrequestmode", ftypes.STRING, nil, nil, nil, "The request mode that this connection supports")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.symbol = ProtoField.new("Symbol", "memx.memxoptions.memo.sbe.v1.10.a.symbol", ftypes.STRING)
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.template_id = ProtoField.new("Template Id", "memx.memxoptions.memo.sbe.v1.10.a.templateid", ftypes.UINT8, nil, nil, nil, "T8 Identifier of the message template")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.time_in_force = ProtoField.new("Time In Force", "memx.memxoptions.memo.sbe.v1.10.a.timeinforce", ftypes.STRING, nil, nil, nil, "Defines the time during which an order is eligible for execution.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.token = ProtoField.new("Token", "memx.memxoptions.memo.sbe.v1.10.a.token", ftypes.STRING, nil, nil, nil, "Login Token")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.token_type = ProtoField.new("Token Type", "memx.memxoptions.memo.sbe.v1.10.a.tokentype", ftypes.STRING, nil, nil, nil, "Login Token type")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.total_affected_orders = ProtoField.new("Total Affected Orders", "memx.memxoptions.memo.sbe.v1.10.a.totalaffectedorders", ftypes.UINT32, nil, nil, nil, "The number or orders cancelled.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.total_sequence_count = ProtoField.new("Total Sequence Count", "memx.memxoptions.memo.sbe.v1.10.a.totalsequencecount", ftypes.UINT64, nil, nil, nil, "The count of messages that were sent on this stream")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.trade_date = ProtoField.new("Trade Date", "memx.memxoptions.memo.sbe.v1.10.a.tradedate", ftypes.STRING, nil, nil, nil, "YYYYMMDD NoExecs - - RepeatingGroupDimensions 124 Y Number of Trades being allocated (always 1) MEMO for Options - SBE - v1.10 COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 77 Field Offset Length Type Tag Ref Num Req'd Description ExecutionAllocations - - ExecutionAllocationsGroup N/A Y Specifies the Trade being allocated NoAllocs - - RepeatingGroupDimensions 78 Y The dimensions of the Allocations Repeating Group. ReportedAllocations - - ReportAllocationsGroup N/A Y The allocations assigned to the trade - NOTE: this group contains IndividualAllocIDs for each unit of allocation, used to make further changes on those units. 5.2.12 UserNotification The UserNotification message is used to notify the user of an event or information about the exchange. This message will be used to provide a logical session shutdown warning. This message corresponds to FIX message type CB Field Offset Length Type Tag Ref Num Req’d Meaning SBE Header 0 7 SBE Header Y SBE Header templateID = 29")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.trade_id = ProtoField.new("Trade Id", "memx.memxoptions.memo.sbe.v1.10.a.tradeid", ftypes.UINT64, nil, nil, nil, "TrdMatchID of the original Trade")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.trading_capacity = ProtoField.new("Trading Capacity", "memx.memxoptions.memo.sbe.v1.10.a.tradingcapacity", ftypes.UINT8, nil, nil, nil, "Trading Capacity of allocation")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.trading_capacity_optional = ProtoField.new("Trading Capacity Optional", "memx.memxoptions.memo.sbe.v1.10.a.tradingcapacityoptional", ftypes.UINT8, nil, nil, nil, "Trading Capacity of allocation")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.transact_time_utc = ProtoField.new("Transact Time", "memx.memxoptions.memo.sbe.v1.10.a.transacttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time at which the transaction occurred. UTC timestamp since epoch with nanosecond precision.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.transact_time = ProtoField.new("Transact Time", "memx.memxoptions.memo.sbe.v1.10.a.transacttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time at which the transaction occurred. UTC timestamp since epoch with nanosecond precision.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.trd_match_id = ProtoField.new("Trd Match Id", "memx.memxoptions.memo.sbe.v1.10.a.trdmatchid", ftypes.UINT64, nil, nil, nil, "Identifier assigned to the Trade by the matching system.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.two_sided_quotes_group = ProtoField.new("Two Sided Quotes Group", "memx.memxoptions.memo.sbe.v1.10.a.twosidedquotesgroup", ftypes.STRING, nil, nil, nil, "Quotes")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.two_sided_quotes_groups = ProtoField.new("Two Sided Quotes Groups", "memx.memxoptions.memo.sbe.v1.10.a.twosidedquotesgroups", ftypes.STRING, nil, nil, nil, "Quotes Block")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.underlier = ProtoField.new("Underlier", "memx.memxoptions.memo.sbe.v1.10.a.underlier", ftypes.STRING, nil, nil, nil, "The Underlying symbol on which to cancel orders. If UnderlyingOrSeries is set to CancelAllOnSeries, cancels will be limited in scope for the OptionsSecurityID provided on this message.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.underlier_optional = ProtoField.new("Underlier Optional", "memx.memxoptions.memo.sbe.v1.10.a.underlieroptional", ftypes.STRING, nil, nil, nil, "The Underlying symbol on which to cancel orders. If UnderlyingOrSeries is set to CancelAllOnSeries, cancels will be limited in scope for the OptionsSecurityID provided on this message.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.underlying_or_series = ProtoField.new("Underlying Or Series", "memx.memxoptions.memo.sbe.v1.10.a.underlyingorseries", ftypes.UINT8, nil, nil, nil, "If UnderlyingOrSeries is set to CancelAllOnSeries then OptionsSecurityID must be provided to denote the specific option series (root, put/call, expiration, and strike price) to cancel orders on. This option must be a series of the provided underlying symbol. If UnderlyingOrSeries is set to CancelAllOnUnderlying then all orders on that underlying that match the rest of the filter will be canceled.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.underlying_or_series_optional = ProtoField.new("Underlying Or Series Optional", "memx.memxoptions.memo.sbe.v1.10.a.underlyingorseriesoptional", ftypes.UINT8, nil, nil, nil, "If UnderlyingOrSeries is set to CancelAllOnSeries then OptionsSecurityID must be provided to denote the specific option series (root, put/call, expiration, and strike price) to cancel orders on. This option must be a series of the provided underlying symbol. If UnderlyingOrSeries is set to CancelAllOnUnderlying then all orders on that underlying that match the rest of the filter will be canceled.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.user_status = ProtoField.new("User Status", "memx.memxoptions.memo.sbe.v1.10.a.userstatus", ftypes.UINT8, nil, nil, nil, "Reason for notification.")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.version = ProtoField.new("Version", "memx.memxoptions.memo.sbe.v1.10.a.version", ftypes.UINT16, nil, nil, nil, "The version number of the message schema that was used to encode a message")

-- Memx MemxOptions Memo Sbe 1.10.a Framing
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.client_packet = ProtoField.new("Client Packet", "memx.memxoptions.memo.sbe.v1.10.a.clientpacket", ftypes.STRING, nil, nil, nil, "Memx Tcp packet sent by the firm to Memx")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.common_header = ProtoField.new("Common Header", "memx.memxoptions.memo.sbe.v1.10.a.commonheader", ftypes.STRING, nil, nil, nil, "Tcp Common Header")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.sbe_header = ProtoField.new("Sbe Header", "memx.memxoptions.memo.sbe.v1.10.a.sbeheader", ftypes.STRING)
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.server_packet = ProtoField.new("Server Packet", "memx.memxoptions.memo.sbe.v1.10.a.serverpacket", ftypes.STRING, nil, nil, nil, "Memx Tcp packet sent by Memx to the firm")

-- Memx MemxOptions Memo 1.10.a Application Messages
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.allocation_instruction_ack_message = ProtoField.new("Allocation Instruction Ack Message", "memx.memxoptions.memo.sbe.v1.10.a.allocationinstructionackmessage", ftypes.STRING, nil, nil, nil, "AllocationInstructionAckMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.allocation_instruction_alert_message = ProtoField.new("Allocation Instruction Alert Message", "memx.memxoptions.memo.sbe.v1.10.a.allocationinstructionalertmessage", ftypes.STRING, nil, nil, nil, "AllocationInstructionAlertMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.allocation_instruction_message = ProtoField.new("Allocation Instruction Message", "memx.memxoptions.memo.sbe.v1.10.a.allocationinstructionmessage", ftypes.STRING, nil, nil, nil, "AllocationInstructionMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_report_bulk_quote_component_new_message = ProtoField.new("Execution Report Bulk Quote Component New Message", "memx.memxoptions.memo.sbe.v1.10.a.executionreportbulkquotecomponentnewmessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_BulkQuote_ComponentNewMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_report_bulk_quote_pending_new_message = ProtoField.new("Execution Report Bulk Quote Pending New Message", "memx.memxoptions.memo.sbe.v1.10.a.executionreportbulkquotependingnewmessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_BulkQuote_PendingNewMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_report_canceled_message = ProtoField.new("Execution Report Canceled Message", "memx.memxoptions.memo.sbe.v1.10.a.executionreportcanceledmessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_CanceledMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_report_new_message = ProtoField.new("Execution Report New Message", "memx.memxoptions.memo.sbe.v1.10.a.executionreportnewmessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_NewMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_report_pending_cancel_message = ProtoField.new("Execution Report Pending Cancel Message", "memx.memxoptions.memo.sbe.v1.10.a.executionreportpendingcancelmessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_PendingCancelMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_report_pending_replace_message = ProtoField.new("Execution Report Pending Replace Message", "memx.memxoptions.memo.sbe.v1.10.a.executionreportpendingreplacemessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_PendingReplaceMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_report_rejected_message = ProtoField.new("Execution Report Rejected Message", "memx.memxoptions.memo.sbe.v1.10.a.executionreportrejectedmessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_RejectedMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_report_replaced_message = ProtoField.new("Execution Report Replaced Message", "memx.memxoptions.memo.sbe.v1.10.a.executionreportreplacedmessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_ReplacedMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_report_restatement_message = ProtoField.new("Execution Report Restatement Message", "memx.memxoptions.memo.sbe.v1.10.a.executionreportrestatementmessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_RestatementMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_report_trade_break_message = ProtoField.new("Execution Report Trade Break Message", "memx.memxoptions.memo.sbe.v1.10.a.executionreporttradebreakmessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_TradeBreakMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_report_trade_correction_message = ProtoField.new("Execution Report Trade Correction Message", "memx.memxoptions.memo.sbe.v1.10.a.executionreporttradecorrectionmessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_TradeCorrectionMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_report_trade_message = ProtoField.new("Execution Report Trade Message", "memx.memxoptions.memo.sbe.v1.10.a.executionreporttrademessage", ftypes.STRING, nil, nil, nil, "ExecutionReport_TradeMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.long_one_sided_bulk_quote_message = ProtoField.new("Long One Sided Bulk Quote Message", "memx.memxoptions.memo.sbe.v1.10.a.longonesidedbulkquotemessage", ftypes.STRING, nil, nil, nil, "LongOneSidedBulkQuoteMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.long_two_sided_bulk_quote_message = ProtoField.new("Long Two Sided Bulk Quote Message", "memx.memxoptions.memo.sbe.v1.10.a.longtwosidedbulkquotemessage", ftypes.STRING, nil, nil, nil, "LongTwoSidedBulkQuoteMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.mass_cancel_bulk_clear_all_lockouts_request_message = ProtoField.new("Mass Cancel Bulk Clear All Lockouts Request Message", "memx.memxoptions.memo.sbe.v1.10.a.masscancelbulkclearalllockoutsrequestmessage", ftypes.STRING, nil, nil, nil, "MassCancelBulkClearAllLockoutsRequestMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.mass_cancel_bulk_clear_lockout_accepted_message = ProtoField.new("Mass Cancel Bulk Clear Lockout Accepted Message", "memx.memxoptions.memo.sbe.v1.10.a.masscancelbulkclearlockoutacceptedmessage", ftypes.STRING, nil, nil, nil, "MassCancelBulkClearLockoutAcceptedMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.mass_cancel_bulk_clear_lockout_reject_message = ProtoField.new("Mass Cancel Bulk Clear Lockout Reject Message", "memx.memxoptions.memo.sbe.v1.10.a.masscancelbulkclearlockoutrejectmessage", ftypes.STRING, nil, nil, nil, "MassCancelBulkClearLockoutRejectMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.mass_cancel_bulk_clear_lockouts_by_efid_or_underlier_request_message = ProtoField.new("Mass Cancel Bulk Clear Lockouts By Efid Or Underlier Request Message", "memx.memxoptions.memo.sbe.v1.10.a.masscancelbulkclearlockoutsbyefidorunderlierrequestmessage", ftypes.STRING, nil, nil, nil, "MassCancelBulkClearLockoutsByEFIDOrUnderlierRequestMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.mass_cancel_clear_lockout_done_message = ProtoField.new("Mass Cancel Clear Lockout Done Message", "memx.memxoptions.memo.sbe.v1.10.a.masscancelclearlockoutdonemessage", ftypes.STRING, nil, nil, nil, "MassCancelClearLockoutDoneMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.mass_cancel_clear_lockout_reject_message = ProtoField.new("Mass Cancel Clear Lockout Reject Message", "memx.memxoptions.memo.sbe.v1.10.a.masscancelclearlockoutrejectmessage", ftypes.STRING, nil, nil, nil, "MassCancelClearLockoutRejectMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.mass_cancel_clear_lockout_request_message = ProtoField.new("Mass Cancel Clear Lockout Request Message", "memx.memxoptions.memo.sbe.v1.10.a.masscancelclearlockoutrequestmessage", ftypes.STRING, nil, nil, nil, "MassCancelClearLockoutRequestMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.mass_cancel_done_message = ProtoField.new("Mass Cancel Done Message", "memx.memxoptions.memo.sbe.v1.10.a.masscanceldonemessage", ftypes.STRING, nil, nil, nil, "MassCancelDoneMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.mass_cancel_reject_message = ProtoField.new("Mass Cancel Reject Message", "memx.memxoptions.memo.sbe.v1.10.a.masscancelrejectmessage", ftypes.STRING, nil, nil, nil, "MassCancelRejectMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.mass_cancel_request_message = ProtoField.new("Mass Cancel Request Message", "memx.memxoptions.memo.sbe.v1.10.a.masscancelrequestmessage", ftypes.STRING, nil, nil, nil, "MassCancelRequestMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.new_order_single_message = ProtoField.new("New Order Single Message", "memx.memxoptions.memo.sbe.v1.10.a.newordersinglemessage", ftypes.STRING, nil, nil, nil, "NewOrderSingleMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.order_cancel_reject_message = ProtoField.new("Order Cancel Reject Message", "memx.memxoptions.memo.sbe.v1.10.a.ordercancelrejectmessage", ftypes.STRING, nil, nil, nil, "OrderCancelRejectMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.order_cancel_replace_request_message = ProtoField.new("Order Cancel Replace Request Message", "memx.memxoptions.memo.sbe.v1.10.a.ordercancelreplacerequestmessage", ftypes.STRING, nil, nil, nil, "OrderCancelReplaceRequestMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.order_cancel_request_message = ProtoField.new("Order Cancel Request Message", "memx.memxoptions.memo.sbe.v1.10.a.ordercancelrequestmessage", ftypes.STRING, nil, nil, nil, "OrderCancelRequestMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.pending_mass_cancel_message = ProtoField.new("Pending Mass Cancel Message", "memx.memxoptions.memo.sbe.v1.10.a.pendingmasscancelmessage", ftypes.STRING, nil, nil, nil, "PendingMassCancelMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.short_one_sided_bulk_quote_message = ProtoField.new("Short One Sided Bulk Quote Message", "memx.memxoptions.memo.sbe.v1.10.a.shortonesidedbulkquotemessage", ftypes.STRING, nil, nil, nil, "ShortOneSidedBulkQuoteMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.short_two_sided_bulk_quote_message = ProtoField.new("Short Two Sided Bulk Quote Message", "memx.memxoptions.memo.sbe.v1.10.a.shorttwosidedbulkquotemessage", ftypes.STRING, nil, nil, nil, "ShortTwoSidedBulkQuoteMessage")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.user_notification_message = ProtoField.new("User Notification Message", "memx.memxoptions.memo.sbe.v1.10.a.usernotificationmessage", ftypes.STRING, nil, nil, nil, "UserNotificationMessage")

-- Memx MemxOptions Memo 1.10.a Session Messages
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.end_of_session_message = ProtoField.new("End Of Session Message", "memx.memxoptions.memo.sbe.v1.10.a.endofsessionmessage", ftypes.BYTES, nil, nil, nil, "No additional messages will be received on the previously active session once this message has been received")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "memx.memxoptions.memo.sbe.v1.10.a.heartbeatmessage", ftypes.BYTES, nil, nil, nil, "Heartbeats are sent from the client to the server, and the server to the client periodically")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.login_accepted_message = ProtoField.new("Login Accepted Message", "memx.memxoptions.memo.sbe.v1.10.a.loginacceptedmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Login Accepted Message")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.login_rejected_message = ProtoField.new("Login Rejected Message", "memx.memxoptions.memo.sbe.v1.10.a.loginrejectedmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Login Rejected Message")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.login_request_message = ProtoField.new("Login Request Message", "memx.memxoptions.memo.sbe.v1.10.a.loginrequestmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Login message")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.replay_all_request_message = ProtoField.new("Replay All Request Message", "memx.memxoptions.memo.sbe.v1.10.a.replayallrequestmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Replay All Request message")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.replay_begin_message = ProtoField.new("Replay Begin Message", "memx.memxoptions.memo.sbe.v1.10.a.replaybeginmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Replay Begin Message")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.replay_complete_message = ProtoField.new("Replay Complete Message", "memx.memxoptions.memo.sbe.v1.10.a.replaycompletemessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Replay Complete Message")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.replay_rejected_message = ProtoField.new("Replay Rejected Message", "memx.memxoptions.memo.sbe.v1.10.a.replayrejectedmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Replay Rejected Message")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.replay_request_message = ProtoField.new("Replay Request Message", "memx.memxoptions.memo.sbe.v1.10.a.replayrequestmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Replay Request message")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.sequenced_message = ProtoField.new("Sequenced Message", "memx.memxoptions.memo.sbe.v1.10.a.sequencedmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp sequenced message")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.start_of_session_message = ProtoField.new("Start Of Session Message", "memx.memxoptions.memo.sbe.v1.10.a.startofsessionmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Start of Session Message")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.stream_begin_message = ProtoField.new("Stream Begin Message", "memx.memxoptions.memo.sbe.v1.10.a.streambeginmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Stream Begin Message")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.stream_complete_message = ProtoField.new("Stream Complete Message", "memx.memxoptions.memo.sbe.v1.10.a.streamcompletemessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Stream Complete Message")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.stream_rejected_message = ProtoField.new("Stream Rejected Message", "memx.memxoptions.memo.sbe.v1.10.a.streamrejectedmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Stream Rejected Message")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.stream_request_message = ProtoField.new("Stream Request Message", "memx.memxoptions.memo.sbe.v1.10.a.streamrequestmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp Stream Request message")
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.unsequenced_message = ProtoField.new("Unsequenced Message", "memx.memxoptions.memo.sbe.v1.10.a.unsequencedmessage", ftypes.STRING, nil, nil, nil, "Memx Tcp unsequenced message")

-- Memx MemxOptions Memo Sbe 1.10.a Generated Fields
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_allocations_group_index = ProtoField.new("Execution Allocations Group Index", "memx.memxoptions.memo.sbe.v1.10.a.executionallocationsgroupindex", ftypes.UINT16)
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.long_one_sided_quotes_group_index = ProtoField.new("Long One Sided Quotes Group Index", "memx.memxoptions.memo.sbe.v1.10.a.longonesidedquotesgroupindex", ftypes.UINT16)
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.long_two_sided_quotes_group_index = ProtoField.new("Long Two Sided Quotes Group Index", "memx.memxoptions.memo.sbe.v1.10.a.longtwosidedquotesgroupindex", ftypes.UINT16)
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.nested_parties_group_index = ProtoField.new("Nested Parties Group Index", "memx.memxoptions.memo.sbe.v1.10.a.nestedpartiesgroupindex", ftypes.UINT16)
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.one_sided_quotes_group_index = ProtoField.new("One Sided Quotes Group Index", "memx.memxoptions.memo.sbe.v1.10.a.onesidedquotesgroupindex", ftypes.UINT16)
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.parties_group_index = ProtoField.new("Parties Group Index", "memx.memxoptions.memo.sbe.v1.10.a.partiesgroupindex", ftypes.UINT16)
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.reported_allocations_group_index = ProtoField.new("Reported Allocations Group Index", "memx.memxoptions.memo.sbe.v1.10.a.reportedallocationsgroupindex", ftypes.UINT16)
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.requested_allocations_group_index = ProtoField.new("Requested Allocations Group Index", "memx.memxoptions.memo.sbe.v1.10.a.requestedallocationsgroupindex", ftypes.UINT16)
omi_memx_memxoptions_memo_sbe_v1_10_a.fields.two_sided_quotes_group_index = ProtoField.new("Two Sided Quotes Group Index", "memx.memxoptions.memo.sbe.v1.10.a.twosidedquotesgroupindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Memx MemxOptions Memo Sbe 1.10.a Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
memx_memxoptions_memo_sbe_v1_10_a.timestamp_format = 3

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

-- Memx MemxOptions Memo Sbe 1.10.a Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.repeating_groups = true
show.session_messages = true
show.indexes = true

-- Register Memx MemxOptions Memo Sbe 1.10.a Show Options
omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_memx_memxoptions_memo_sbe_v1_10_a.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.show_application_messages then
    show.application_messages = omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.show_application_messages
  end
  if show.headers ~= omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.show_headers then
    show.headers = omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.show_headers
  end
  if show.repeating_groups ~= omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.show_repeating_groups then
    show.repeating_groups = omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.show_repeating_groups
  end
  if show.session_messages ~= omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.show_session_messages then
    show.session_messages = omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.show_session_messages
  end
  if show.structs ~= omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.show_structs then
    show.structs = omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.show_structs
  end
  if show.indexes ~= omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.show_indexes then
    show.indexes = omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.show_indexes
  end
  if memx_memxoptions_memo_sbe_v1_10_a.timestamp_format ~= omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.timestamp_format then
    memx_memxoptions_memo_sbe_v1_10_a.timestamp_format = omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.timestamp_format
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
-- Memx MemxOptions Memo Sbe 1.10.a Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Alloc Canc Replace Reason

memx_memxoptions_memo_sbe_v1_10_a.alloc_canc_replace_reason = {}

-- Size: Alloc Canc Replace Reason
memx_memxoptions_memo_sbe_v1_10_a.alloc_canc_replace_reason.size = 2

-- Parse: Alloc Canc Replace Reason
memx_memxoptions_memo_sbe_v1_10_a.alloc_canc_replace_reason.parse = TvbRange.uint

-- Display: Alloc Canc Replace Reason
memx_memxoptions_memo_sbe_v1_10_a.alloc_canc_replace_reason.display = function(value)
  if value == 2 then
    return "Alloc Canc Replace Reason: Change In Underlying Order Details (2)"
  end
  if value == 65535 then
    return "Alloc Canc Replace Reason: Null Value (65535)"
  end
  if value == 65535 then
    return "Alloc Canc Replace Reason: No Value"
  end

  return "Alloc Canc Replace Reason: Unknown("..value..")"
end

-- Dissect: Alloc Canc Replace Reason
memx_memxoptions_memo_sbe_v1_10_a.alloc_canc_replace_reason.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.alloc_canc_replace_reason.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.alloc_canc_replace_reason.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.alloc_canc_replace_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.alloc_canc_replace_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Alloc Id: Unique identifier for this allocation instruction message - supplied by customer,
-- similar to ClOrdId. Printable characters only (ascii HEX 0x20 to 0x7E), with the exception of &,
-- <, >, ” and ’.

memx_memxoptions_memo_sbe_v1_10_a.alloc_id = {}

-- Size: Alloc Id
memx_memxoptions_memo_sbe_v1_10_a.alloc_id.size = 20

-- Display: Alloc Id
memx_memxoptions_memo_sbe_v1_10_a.alloc_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Alloc Id: No Value"
  end

  return "Alloc Id: "..value
end

-- Dissect: Alloc Id
memx_memxoptions_memo_sbe_v1_10_a.alloc_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.alloc_id.size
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

  local display = memx_memxoptions_memo_sbe_v1_10_a.alloc_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.alloc_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Alloc Position Effect: Position Effect of allocation

memx_memxoptions_memo_sbe_v1_10_a.alloc_position_effect = {}

-- Size: Alloc Position Effect
memx_memxoptions_memo_sbe_v1_10_a.alloc_position_effect.size = 1

-- Display: Alloc Position Effect
memx_memxoptions_memo_sbe_v1_10_a.alloc_position_effect.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Alloc Position Effect: No Value"
  end

  if value == "O" then
    return "Alloc Position Effect: Open (O)"
  end
  if value == "C" then
    return "Alloc Position Effect: Close (C)"
  end

  return "Alloc Position Effect: Unknown("..value..")"
end

-- Dissect: Alloc Position Effect
memx_memxoptions_memo_sbe_v1_10_a.alloc_position_effect.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.alloc_position_effect.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = memx_memxoptions_memo_sbe_v1_10_a.alloc_position_effect.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.alloc_position_effect, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Alloc Qty: Quantity of allocation

memx_memxoptions_memo_sbe_v1_10_a.alloc_qty = {}

-- Size: Alloc Qty
memx_memxoptions_memo_sbe_v1_10_a.alloc_qty.size = 4

-- Parse: Alloc Qty
memx_memxoptions_memo_sbe_v1_10_a.alloc_qty.parse = TvbRange.uint

-- Display: Alloc Qty
memx_memxoptions_memo_sbe_v1_10_a.alloc_qty.display = function(value)
  return "Alloc Qty: "..value
end

-- Dissect: Alloc Qty
memx_memxoptions_memo_sbe_v1_10_a.alloc_qty.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.alloc_qty.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.alloc_qty.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.alloc_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.alloc_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Alloc Rej Code

memx_memxoptions_memo_sbe_v1_10_a.alloc_rej_code = {}

-- Size: Alloc Rej Code
memx_memxoptions_memo_sbe_v1_10_a.alloc_rej_code.size = 2

-- Parse: Alloc Rej Code
memx_memxoptions_memo_sbe_v1_10_a.alloc_rej_code.parse = TvbRange.uint

-- Display: Alloc Rej Code
memx_memxoptions_memo_sbe_v1_10_a.alloc_rej_code.display = function(value)
  if value == 1 then
    return "Alloc Rej Code: Incorrect Quantity (1)"
  end
  if value == 8 then
    return "Alloc Rej Code: Incorrect Allocated Quantity (8)"
  end
  if value == 10 then
    return "Alloc Rej Code: Unknown Or Stale Exec Id (10)"
  end
  if value == 11 then
    return "Alloc Rej Code: Mismatched Data (11)"
  end
  if value == 14 then
    return "Alloc Rej Code: Duplicate Or Missing Individual Alloc Id (14)"
  end
  if value == 15 then
    return "Alloc Rej Code: Trade Not Recognized (15)"
  end
  if value == 16 then
    return "Alloc Rej Code: Duplicate Trade (16)"
  end
  if value == 17 then
    return "Alloc Rej Code: Incorrect Or Missing Instrument (17)"
  end
  if value == 23 then
    return "Alloc Rej Code: Unknown Or Missing Party (23)"
  end
  if value == 24 then
    return "Alloc Rej Code: Incorrect Or Missing Side (24)"
  end
  if value == 29 then
    return "Alloc Rej Code: Missing Position Effect Type (29)"
  end
  if value == 30 then
    return "Alloc Rej Code: Invalid Position Effect Type (30)"
  end
  if value == 113 then
    return "Alloc Rej Code: Invalid Trading Capacity (113)"
  end
  if value == 150 then
    return "Alloc Rej Code: Missing Party Id (150)"
  end
  if value == 99 then
    return "Alloc Rej Code: Other (99)"
  end
  if value == 65535 then
    return "Alloc Rej Code: Null Value (65535)"
  end
  if value == 65535 then
    return "Alloc Rej Code: No Value"
  end

  return "Alloc Rej Code: Unknown("..value..")"
end

-- Dissect: Alloc Rej Code
memx_memxoptions_memo_sbe_v1_10_a.alloc_rej_code.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.alloc_rej_code.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.alloc_rej_code.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.alloc_rej_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.alloc_rej_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Alloc Status: Status of request (Accepted or Rejected) AllocRejCode 78 2 AllocRejCodeType 88 C
-- Populated when AllocStatus is not set to ‘Accepted’ NoAllocs - - RepeatingGroupDimensions 78 Y
-- The dimensions of the Allocations Repeating Group. ReportedAllocations - - ReportAllocationsGroup
-- N/A Y The allocations assigned to the trade - NOTE: this group contains IndividualAllocIDs for
-- each unit of allocation, used to make further changes on those units. 5.2.11
-- AllocationInstructionAlert The AllocationInstructionAlert message provides an unsolicited
-- notification of allocations applied to a previously reported Trade or Allocation. It contains the
-- new state of the allocations with any modified fields updated and cleared fields removed. This
-- message is sent to a customer when the contra party has applied a new Allocation Instruction to a
-- Trade or Allocation. Field Offset Length Type Tag Ref Num Req'd Description SBE Header 0 7 SBE
-- Header N/A Y SBE Header with templateID = 28

memx_memxoptions_memo_sbe_v1_10_a.alloc_status = {}

-- Size: Alloc Status
memx_memxoptions_memo_sbe_v1_10_a.alloc_status.size = 1

-- Parse: Alloc Status
memx_memxoptions_memo_sbe_v1_10_a.alloc_status.parse = TvbRange.uint

-- Display: Alloc Status
memx_memxoptions_memo_sbe_v1_10_a.alloc_status.labels = {
  [0] = "Alloc Status: Accepted (0)",
  [1] = "Alloc Status: Block Level Reject (1)",
  [2] = "Alloc Status: Account Level Reject (2)",
  [255] = "Alloc Status: Null Value (255)",
}

memx_memxoptions_memo_sbe_v1_10_a.alloc_status.display = function(value)
  return memx_memxoptions_memo_sbe_v1_10_a.alloc_status.labels[value] or "Alloc Status: Unknown("..value..")"
end

-- Dissect: Alloc Status
memx_memxoptions_memo_sbe_v1_10_a.alloc_status.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.alloc_status.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.alloc_status.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.alloc_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.alloc_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Alloc Trans Type: Identifies allocation transaction type being requested (New or Replace)
-- RefAllocID 37 20 CHAR 72 C Required when AllocTransType = Replace, contains the IndividualAllocID
-- of the MEMO for Options - SBE - v1.10 COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 51 Field
-- Offset Length Type Tag Ref Num Req'd Description allocation unit being changed.

memx_memxoptions_memo_sbe_v1_10_a.alloc_trans_type = {}

-- Size: Alloc Trans Type
memx_memxoptions_memo_sbe_v1_10_a.alloc_trans_type.size = 1

-- Parse: Alloc Trans Type
memx_memxoptions_memo_sbe_v1_10_a.alloc_trans_type.parse = TvbRange.uint

-- Display: Alloc Trans Type
memx_memxoptions_memo_sbe_v1_10_a.alloc_trans_type.labels = {
  [0] = "Alloc Trans Type: New (0)",
  [1] = "Alloc Trans Type: Replace (1)",
  [2] = "Alloc Trans Type: Cancel (2)",
  [255] = "Alloc Trans Type: Null Value (255)",
}

memx_memxoptions_memo_sbe_v1_10_a.alloc_trans_type.display = function(value)
  return memx_memxoptions_memo_sbe_v1_10_a.alloc_trans_type.labels[value] or "Alloc Trans Type: Unknown("..value..")"
end

-- Dissect: Alloc Trans Type
memx_memxoptions_memo_sbe_v1_10_a.alloc_trans_type.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.alloc_trans_type.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.alloc_trans_type.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.alloc_trans_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.alloc_trans_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Alloc Type: Specifies the purpose or type of Allocation message.

memx_memxoptions_memo_sbe_v1_10_a.alloc_type = {}

-- Size: Alloc Type
memx_memxoptions_memo_sbe_v1_10_a.alloc_type.size = 1

-- Parse: Alloc Type
memx_memxoptions_memo_sbe_v1_10_a.alloc_type.parse = TvbRange.uint

-- Display: Alloc Type
memx_memxoptions_memo_sbe_v1_10_a.alloc_type.labels = {
  [100] = "Alloc Type: Post Trade Edit (100)",
  [255] = "Alloc Type: Null Value (255)",
}

memx_memxoptions_memo_sbe_v1_10_a.alloc_type.display = function(value)
  return memx_memxoptions_memo_sbe_v1_10_a.alloc_type.labels[value] or "Alloc Type: Unknown("..value..")"
end

-- Dissect: Alloc Type
memx_memxoptions_memo_sbe_v1_10_a.alloc_type.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.alloc_type.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.alloc_type.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.alloc_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.alloc_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Px: Bid side price of the quote. Price per unit of quantity.

memx_memxoptions_memo_sbe_v1_10_a.bid_px = {}

-- Size: Bid Px
memx_memxoptions_memo_sbe_v1_10_a.bid_px.size = 2

-- Parse: Bid Px
memx_memxoptions_memo_sbe_v1_10_a.bid_px.parse = TvbRange.uint

-- Display: Bid Px
memx_memxoptions_memo_sbe_v1_10_a.bid_px.display = function(value)
  return "Bid Px: "..value
end

-- Translate: Bid Px
memx_memxoptions_memo_sbe_v1_10_a.bid_px.translate = function(raw)
  return raw/100
end

-- Dissect: Bid Px
memx_memxoptions_memo_sbe_v1_10_a.bid_px.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.bid_px.size
  local range = buffer(offset, length)
  local raw = memx_memxoptions_memo_sbe_v1_10_a.bid_px.parse(range)
  local value = memx_memxoptions_memo_sbe_v1_10_a.bid_px.translate(raw)
  local display = memx_memxoptions_memo_sbe_v1_10_a.bid_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.bid_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Px Price Type: BidPx

memx_memxoptions_memo_sbe_v1_10_a.bid_px_price_type = {}

-- Size: Bid Px Price Type
memx_memxoptions_memo_sbe_v1_10_a.bid_px_price_type.size = 8

-- Parse: Bid Px Price Type
memx_memxoptions_memo_sbe_v1_10_a.bid_px_price_type.parse = TvbRange.uint64

-- Display: Bid Px Price Type
memx_memxoptions_memo_sbe_v1_10_a.bid_px_price_type.display = function(value)
  return "Bid Px Price Type: "..value
end

-- Translate: Bid Px Price Type
memx_memxoptions_memo_sbe_v1_10_a.bid_px_price_type.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Bid Px Price Type
memx_memxoptions_memo_sbe_v1_10_a.bid_px_price_type.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.bid_px_price_type.size
  local range = buffer(offset, length)
  local raw = memx_memxoptions_memo_sbe_v1_10_a.bid_px_price_type.parse(range)
  local value = memx_memxoptions_memo_sbe_v1_10_a.bid_px_price_type.translate(raw)
  local display = memx_memxoptions_memo_sbe_v1_10_a.bid_px_price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.bid_px_price_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Size: Bid side quantity of the quote.

memx_memxoptions_memo_sbe_v1_10_a.bid_size = {}

-- Size: Bid Size
memx_memxoptions_memo_sbe_v1_10_a.bid_size.size = 2

-- Parse: Bid Size
memx_memxoptions_memo_sbe_v1_10_a.bid_size.parse = TvbRange.uint

-- Display: Bid Size
memx_memxoptions_memo_sbe_v1_10_a.bid_size.display = function(value)
  return "Bid Size: "..value
end

-- Dissect: Bid Size
memx_memxoptions_memo_sbe_v1_10_a.bid_size.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.bid_size.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.bid_size.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.bid_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Size Uint 32: BidSize

memx_memxoptions_memo_sbe_v1_10_a.bid_size_uint_32 = {}

-- Size: Bid Size Uint 32
memx_memxoptions_memo_sbe_v1_10_a.bid_size_uint_32.size = 4

-- Parse: Bid Size Uint 32
memx_memxoptions_memo_sbe_v1_10_a.bid_size_uint_32.parse = TvbRange.uint

-- Display: Bid Size Uint 32
memx_memxoptions_memo_sbe_v1_10_a.bid_size_uint_32.display = function(value)
  return "Bid Size Uint 32: "..value
end

-- Dissect: Bid Size Uint 32
memx_memxoptions_memo_sbe_v1_10_a.bid_size_uint_32.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.bid_size_uint_32.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.bid_size_uint_32.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.bid_size_uint_32.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.bid_size_uint_32, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Block Length: Memx Udp Message Type

memx_memxoptions_memo_sbe_v1_10_a.block_length = {}

-- Size: Block Length
memx_memxoptions_memo_sbe_v1_10_a.block_length.size = 2

-- Parse: Block Length
memx_memxoptions_memo_sbe_v1_10_a.block_length.parse = TvbRange.uint

-- Display: Block Length
memx_memxoptions_memo_sbe_v1_10_a.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
memx_memxoptions_memo_sbe_v1_10_a.block_length.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.block_length.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.block_length.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.block_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Block Length Short: blockLength

memx_memxoptions_memo_sbe_v1_10_a.block_length_short = {}

-- Size: Block Length Short
memx_memxoptions_memo_sbe_v1_10_a.block_length_short.size = 1

-- Parse: Block Length Short
memx_memxoptions_memo_sbe_v1_10_a.block_length_short.parse = TvbRange.uint

-- Display: Block Length Short
memx_memxoptions_memo_sbe_v1_10_a.block_length_short.display = function(value)
  return "Block Length Short: "..value
end

-- Dissect: Block Length Short
memx_memxoptions_memo_sbe_v1_10_a.block_length_short.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.block_length_short.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.block_length_short.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.block_length_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.block_length_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Group Id: Unique identifier of custom cancel group.

memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id = {}

-- Size: Cancel Group Id
memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.size = 2

-- Parse: Cancel Group Id
memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.parse = TvbRange.uint

-- Display: Cancel Group Id
memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Cancel Group Id: No Value"
  end

  return "Cancel Group Id: "..value
end

-- Dissect: Cancel Group Id
memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.cancel_group_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Reason: Reason code for order cancellation.

memx_memxoptions_memo_sbe_v1_10_a.cancel_reason = {}

-- Size: Cancel Reason
memx_memxoptions_memo_sbe_v1_10_a.cancel_reason.size = 1

-- Parse: Cancel Reason
memx_memxoptions_memo_sbe_v1_10_a.cancel_reason.parse = TvbRange.uint

-- Display: Cancel Reason
memx_memxoptions_memo_sbe_v1_10_a.cancel_reason.labels = {
  [0] = "Cancel Reason: Other (0)",
  [1] = "Cancel Reason: User Requested Cancel (1)",
  [5] = "Cancel Reason: Execution Price Collar (5)",
  [6] = "Cancel Reason: Halted (6)",
  [7] = "Cancel Reason: Exchange Supervisory (7)",
  [8] = "Cancel Reason: Order Expired (8)",
  [10] = "Cancel Reason: Match Trade Prevention (10)",
  [13] = "Cancel Reason: Participant Disconnect (13)",
  [14] = "Cancel Reason: Order Not Bookable (14)",
  [16] = "Cancel Reason: Unable To Route (16)",
  [17] = "Cancel Reason: Firm Disabled (17)",
  [18] = "Cancel Reason: Efid Disabled (18)",
  [19] = "Cancel Reason: Account Disabled (19)",
  [22] = "Cancel Reason: Quote Update Rejected Orig Quote Canceled (22)",
  [23] = "Cancel Reason: Active Risk Breach (23)",
  [24] = "Cancel Reason: Manual Risk Breach (24)",
  [25] = "Cancel Reason: Num Contracts Executed Exceeds Threshold (25)",
  [26] = "Cancel Reason: Notional Value Of Executions Exceeds Threshold (26)",
  [27] = "Cancel Reason: Count Of Executions Exceeds Threshold (27)",
  [28] = "Cancel Reason: Outstanding Percentage Threshold Exceeded (28)",
  [29] = "Cancel Reason: Trips Threshold Exceeded (29)",
  [30] = "Cancel Reason: Gross Notional Value Exceeds Threshold (30)",
  [31] = "Cancel Reason: Net Notional Value Exceeds Threshold (31)",
  [32] = "Cancel Reason: Duplicate Order Threshold Exceeded (32)",
  [33] = "Cancel Reason: Order Rate Threshold Exceeded (33)",
  [34] = "Cancel Reason: Market Order Gross Notional Value Exceeds Threshold (34)",
  [35] = "Cancel Reason: Market Order Net Notional Value Exceeds Threshold (35)",
  [36] = "Cancel Reason: Market Order Nbbo Width Exceeded (36)",
  [37] = "Cancel Reason: Market Order No National Best Bid (37)",
  [38] = "Cancel Reason: Market Order No National Best Offer (38)",
  [39] = "Cancel Reason: Drill Through Price Exceeded (39)",
  [40] = "Cancel Reason: Order Would Lock Or Cross (40)",
  [41] = "Cancel Reason: Mass Cancel Request (41)",
  [42] = "Cancel Reason: Locked Or Crossed Market (42)",
  [255] = "Cancel Reason: Null Value (255)",
}

memx_memxoptions_memo_sbe_v1_10_a.cancel_reason.display = function(value)
  return memx_memxoptions_memo_sbe_v1_10_a.cancel_reason.labels[value] or "Cancel Reason: Unknown("..value..")"
end

-- Dissect: Cancel Reason
memx_memxoptions_memo_sbe_v1_10_a.cancel_reason.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.cancel_reason.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.cancel_reason.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.cancel_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.cancel_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- ClOrdId: Unique identifier of the order as assigned by the client.

memx_memxoptions_memo_sbe_v1_10_a.clordid = {}

-- Size: ClOrdId
memx_memxoptions_memo_sbe_v1_10_a.clordid.size = 20

-- Display: ClOrdId
memx_memxoptions_memo_sbe_v1_10_a.clordid.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "ClOrdId: No Value"
  end

  return "ClOrdId: "..value
end

-- Dissect: ClOrdId
memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.clordid.size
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

  local display = memx_memxoptions_memo_sbe_v1_10_a.clordid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.clordid, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contra Trading Capacity: TradingCapacity of the contra order. This field is provided for MEMX
-- exchange executions. This field will not be provided for executions on remote exchanges.
-- NoPartyIDs - - RepeatingGroupDimensions 453 Y The dimensions of the Repeating Group. Parties - -
-- Parties Group N/A N The parties associated with the quotes. 5.2.1.6 ExecutionReport_PendingCancel
-- The ExecutionReport_PendingCancel is a response to OrderCancelRequest request indicating the
-- request has been received by the exchange and is in the process of being handled. Field Offset
-- Length Type Tag Ref Num Req'd Description SBE Header 0 7 SBE Header N/A Y SBE Header with
-- templateID = 16 MEMO for Options - SBE - v1.10 COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 60
-- Field Offset Length Type Tag Ref Num Req'd Description

memx_memxoptions_memo_sbe_v1_10_a.contra_trading_capacity = {}

-- Size: Contra Trading Capacity
memx_memxoptions_memo_sbe_v1_10_a.contra_trading_capacity.size = 1

-- Parse: Contra Trading Capacity
memx_memxoptions_memo_sbe_v1_10_a.contra_trading_capacity.parse = TvbRange.uint

-- Display: Contra Trading Capacity
memx_memxoptions_memo_sbe_v1_10_a.contra_trading_capacity.display = function(value)
  if value == 1 then
    return "Contra Trading Capacity: Customer (1)"
  end
  if value == 2 then
    return "Contra Trading Capacity: Professional Customer (2)"
  end
  if value == 3 then
    return "Contra Trading Capacity: Broker Dealer (3)"
  end
  if value == 4 then
    return "Contra Trading Capacity: Broker Dealer Customer (4)"
  end
  if value == 5 then
    return "Contra Trading Capacity: Firm (5)"
  end
  if value == 6 then
    return "Contra Trading Capacity: Market Maker (6)"
  end
  if value == 7 then
    return "Contra Trading Capacity: Away Market Maker (7)"
  end
  if value == 255 then
    return "Contra Trading Capacity: Null Value (255)"
  end
  if value == 255 then
    return "Contra Trading Capacity: No Value"
  end

  return "Contra Trading Capacity: Unknown("..value..")"
end

-- Dissect: Contra Trading Capacity
memx_memxoptions_memo_sbe_v1_10_a.contra_trading_capacity.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.contra_trading_capacity.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.contra_trading_capacity.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.contra_trading_capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.contra_trading_capacity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Count: Total number of messages to include in the replay

memx_memxoptions_memo_sbe_v1_10_a.count = {}

-- Size: Count
memx_memxoptions_memo_sbe_v1_10_a.count.size = 4

-- Parse: Count
memx_memxoptions_memo_sbe_v1_10_a.count.parse = TvbRange.uint

-- Display: Count
memx_memxoptions_memo_sbe_v1_10_a.count.display = function(value)
  return "Count: "..value
end

-- Dissect: Count
memx_memxoptions_memo_sbe_v1_10_a.count.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.count.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.count.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cum Qty: Total quantity (e.g. number of contracts) filled.

memx_memxoptions_memo_sbe_v1_10_a.cum_qty = {}

-- Size: Cum Qty
memx_memxoptions_memo_sbe_v1_10_a.cum_qty.size = 4

-- Parse: Cum Qty
memx_memxoptions_memo_sbe_v1_10_a.cum_qty.parse = TvbRange.uint

-- Display: Cum Qty
memx_memxoptions_memo_sbe_v1_10_a.cum_qty.display = function(value)
  return "Cum Qty: "..value
end

-- Dissect: Cum Qty
memx_memxoptions_memo_sbe_v1_10_a.cum_qty.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.cum_qty.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.cum_qty.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.cum_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.cum_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cxl Rej Reason: Code to identify reason for cancel rejection.

memx_memxoptions_memo_sbe_v1_10_a.cxl_rej_reason = {}

-- Size: Cxl Rej Reason
memx_memxoptions_memo_sbe_v1_10_a.cxl_rej_reason.size = 2

-- Parse: Cxl Rej Reason
memx_memxoptions_memo_sbe_v1_10_a.cxl_rej_reason.parse = TvbRange.uint

-- Display: Cxl Rej Reason
memx_memxoptions_memo_sbe_v1_10_a.cxl_rej_reason.labels = {
  [0] = "Cxl Rej Reason: Too Late To Cancel (0)",
  [1] = "Cxl Rej Reason: Unknown Order (1)",
  [3] = "Cxl Rej Reason: Order Already Pending Cancel Or Replace (3)",
  [6] = "Cxl Rej Reason: Duplicate Cl Ord Id (6)",
  [8] = "Cxl Rej Reason: Price Exceeds Current Price Band (8)",
  [18] = "Cxl Rej Reason: Invalid Price Increment (18)",
  [99] = "Cxl Rej Reason: Other (99)",
  [100] = "Cxl Rej Reason: Missing Symbol (100)",
  [101] = "Cxl Rej Reason: Invalid Symbol (101)",
  [102] = "Cxl Rej Reason: Missing Cl Ord Id (102)",
  [103] = "Cxl Rej Reason: Invalid Cl Ord Id (103)",
  [104] = "Cxl Rej Reason: Missing Side (104)",
  [105] = "Cxl Rej Reason: Invalid Side (105)",
  [106] = "Cxl Rej Reason: Missing Order Qty (106)",
  [107] = "Cxl Rej Reason: Invalid Order Qty (107)",
  [108] = "Cxl Rej Reason: Missing Order Type (108)",
  [109] = "Cxl Rej Reason: Invalid Order Type (109)",
  [110] = "Cxl Rej Reason: Missing Limit Price (110)",
  [111] = "Cxl Rej Reason: Invalid Limit Price (111)",
  [114] = "Cxl Rej Reason: Missing List Seq No (114)",
  [115] = "Cxl Rej Reason: Invalid List Seq No (115)",
  [116] = "Cxl Rej Reason: Missing Orig Cl Ord Id (116)",
  [117] = "Cxl Rej Reason: Invalid Orig Cl Ord Id (117)",
  [118] = "Cxl Rej Reason: Missing Order Id (118)",
  [119] = "Cxl Rej Reason: Invalid Order Id (119)",
  [120] = "Cxl Rej Reason: Missing Sending Time (120)",
  [121] = "Cxl Rej Reason: Invalid Sending Time (121)",
  [200] = "Cxl Rej Reason: Halted (200)",
  [201] = "Cxl Rej Reason: Firm Disabled (201)",
  [202] = "Cxl Rej Reason: Efid Disabled (202)",
  [203] = "Cxl Rej Reason: Account Disabled (203)",
  [204] = "Cxl Rej Reason: Unsupported Ord Type Change (204)",
  [205] = "Cxl Rej Reason: Unsupported Side Change (205)",
  [206] = "Cxl Rej Reason: Symbol Mismatch (206)",
  [207] = "Cxl Rej Reason: Orig Order Id Mismatch (207)",
  [208] = "Cxl Rej Reason: Unsupported Order Property Change (208)",
  [300] = "Cxl Rej Reason: Non Test Symbols Blocked (300)",
  [301] = "Cxl Rej Reason: Notional Value Exceeds Threshold (301)",
  [302] = "Cxl Rej Reason: Max Notional Value Per Order Risk Rule Violated (302)",
  [303] = "Cxl Rej Reason: Block Non Test Symbol Risk Rule Violated (303)",
  [304] = "Cxl Rej Reason: Max Contracts Per Order Risk Rule Violated (304)",
  [305] = "Cxl Rej Reason: Nbbo Width Exceeds Threshold (305)",
  [306] = "Cxl Rej Reason: Exchange Price Value Collar Risk Rule Violated (306)",
  [307] = "Cxl Rej Reason: Execution Price Higher Than Strike Price (307)",
  [308] = "Cxl Rej Reason: Market Buy When Nbo Is Zero (308)",
  [309] = "Cxl Rej Reason: Market Sell When Nbb Greater Than Threshold (309)",
  [310] = "Cxl Rej Reason: Quote Price Outside Exchange Threshold (310)",
  [312] = "Cxl Rej Reason: Num Contracts Executed Exceeds Threshold (312)",
  [313] = "Cxl Rej Reason: Notional Value Of Executions Exceeds Threshold (313)",
  [314] = "Cxl Rej Reason: Count Of Executions Exceeds Threshold (314)",
  [315] = "Cxl Rej Reason: Outstanding Percentage Threshold Exceeded (315)",
  [316] = "Cxl Rej Reason: Trips Threshold Exceeded (316)",
  [317] = "Cxl Rej Reason: Iso Orders Not Allowed (317)",
  [318] = "Cxl Rej Reason: Market Is Crossed (318)",
  [319] = "Cxl Rej Reason: Active Risk Breach (319)",
  [320] = "Cxl Rej Reason: Manual Risk Breach (320)",
  [321] = "Cxl Rej Reason: Gross Notional Value Exceeds Threshold (321)",
  [322] = "Cxl Rej Reason: Net Notional Value Exceeds Threshold (322)",
  [323] = "Cxl Rej Reason: Duplicate Order Threshold Exceeded (323)",
  [324] = "Cxl Rej Reason: Order Rate Threshold Exceeded (324)",
  [325] = "Cxl Rej Reason: Mass Cancel Lockout In Effect (325)",
  [326] = "Cxl Rej Reason: Market Order Gross Notional Value Exceeds Threshold (326)",
  [327] = "Cxl Rej Reason: Market Order Net Notional Value Exceeds Threshold (327)",
  [328] = "Cxl Rej Reason: Limit Order Fat Finger Check (328)",
  [329] = "Cxl Rej Reason: Bulk Quote Fat Finger Check (329)",
  [65535] = "Cxl Rej Reason: Null Value (65535)",
}

memx_memxoptions_memo_sbe_v1_10_a.cxl_rej_reason.display = function(value)
  return memx_memxoptions_memo_sbe_v1_10_a.cxl_rej_reason.labels[value] or "Cxl Rej Reason: Unknown("..value..")"
end

-- Dissect: Cxl Rej Reason
memx_memxoptions_memo_sbe_v1_10_a.cxl_rej_reason.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.cxl_rej_reason.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.cxl_rej_reason.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.cxl_rej_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.cxl_rej_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cxl Rej Response To: Identifies the request that this cancel reject is responding to.

memx_memxoptions_memo_sbe_v1_10_a.cxl_rej_response_to = {}

-- Size: Cxl Rej Response To
memx_memxoptions_memo_sbe_v1_10_a.cxl_rej_response_to.size = 1

-- Display: Cxl Rej Response To
memx_memxoptions_memo_sbe_v1_10_a.cxl_rej_response_to.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cxl Rej Response To: No Value"
  end

  if value == "1" then
    return "Cxl Rej Response To: Order Cancel Request (1)"
  end
  if value == "2" then
    return "Cxl Rej Response To: Order Cancel Replace Request (2)"
  end

  return "Cxl Rej Response To: Unknown("..value..")"
end

-- Dissect: Cxl Rej Response To
memx_memxoptions_memo_sbe_v1_10_a.cxl_rej_response_to.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.cxl_rej_response_to.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = memx_memxoptions_memo_sbe_v1_10_a.cxl_rej_response_to.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.cxl_rej_response_to, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Efid Optional: Cancel all orders on this EFID.

memx_memxoptions_memo_sbe_v1_10_a.efid_optional = {}

-- Size: Efid Optional
memx_memxoptions_memo_sbe_v1_10_a.efid_optional.size = 4

-- Display: Efid Optional
memx_memxoptions_memo_sbe_v1_10_a.efid_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Efid Optional: No Value"
  end

  return "Efid Optional: "..value
end

-- Dissect: Efid Optional
memx_memxoptions_memo_sbe_v1_10_a.efid_optional.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.efid_optional.size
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

  local display = memx_memxoptions_memo_sbe_v1_10_a.efid_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Efid Optional: No Value"
  end

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.efid_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Id: Identifier of execution message as assigned by the exchange. The ExecID can be
-- correlated with the Memoir OrderID value.

memx_memxoptions_memo_sbe_v1_10_a.exec_id = {}

-- Size: Exec Id
memx_memxoptions_memo_sbe_v1_10_a.exec_id.size = 8

-- Parse: Exec Id
memx_memxoptions_memo_sbe_v1_10_a.exec_id.parse = TvbRange.uint64

-- Display: Exec Id
memx_memxoptions_memo_sbe_v1_10_a.exec_id.display = function(value)
  return "Exec Id: "..value
end

-- Dissect: Exec Id
memx_memxoptions_memo_sbe_v1_10_a.exec_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.exec_id.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.exec_id.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.exec_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Ref Id: The ExecID of the trade being corrected

memx_memxoptions_memo_sbe_v1_10_a.exec_ref_id = {}

-- Size: Exec Ref Id
memx_memxoptions_memo_sbe_v1_10_a.exec_ref_id.size = 8

-- Parse: Exec Ref Id
memx_memxoptions_memo_sbe_v1_10_a.exec_ref_id.parse = TvbRange.uint64

-- Display: Exec Ref Id
memx_memxoptions_memo_sbe_v1_10_a.exec_ref_id.display = function(value)
  return "Exec Ref Id: "..value
end

-- Dissect: Exec Ref Id
memx_memxoptions_memo_sbe_v1_10_a.exec_ref_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.exec_ref_id.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.exec_ref_id.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.exec_ref_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.exec_ref_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Restatement Reason: The reason for the restatement.

memx_memxoptions_memo_sbe_v1_10_a.exec_restatement_reason = {}

-- Size: Exec Restatement Reason
memx_memxoptions_memo_sbe_v1_10_a.exec_restatement_reason.size = 1

-- Parse: Exec Restatement Reason
memx_memxoptions_memo_sbe_v1_10_a.exec_restatement_reason.parse = TvbRange.uint

-- Display: Exec Restatement Reason
memx_memxoptions_memo_sbe_v1_10_a.exec_restatement_reason.labels = {
  [3] = "Exec Restatement Reason: Order Reprice (3)",
  [5] = "Exec Restatement Reason: Match Trade Prevention (5)",
  [99] = "Exec Restatement Reason: Other (99)",
  [255] = "Exec Restatement Reason: Null Value (255)",
}

memx_memxoptions_memo_sbe_v1_10_a.exec_restatement_reason.display = function(value)
  return memx_memxoptions_memo_sbe_v1_10_a.exec_restatement_reason.labels[value] or "Exec Restatement Reason: Unknown("..value..")"
end

-- Dissect: Exec Restatement Reason
memx_memxoptions_memo_sbe_v1_10_a.exec_restatement_reason.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.exec_restatement_reason.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.exec_restatement_reason.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.exec_restatement_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.exec_restatement_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Extended Restatement Reason: This field provides more RestatementReason info when
-- applicable/available.

memx_memxoptions_memo_sbe_v1_10_a.extended_restatement_reason = {}

-- Size: Extended Restatement Reason
memx_memxoptions_memo_sbe_v1_10_a.extended_restatement_reason.size = 1

-- Parse: Extended Restatement Reason
memx_memxoptions_memo_sbe_v1_10_a.extended_restatement_reason.parse = TvbRange.uint

-- Display: Extended Restatement Reason
memx_memxoptions_memo_sbe_v1_10_a.extended_restatement_reason.display = function(value)
  if value == 0 then
    return "Extended Restatement Reason: None (0)"
  end
  if value == 3 then
    return "Extended Restatement Reason: Match Trade Cancel Newest (3)"
  end
  if value == 4 then
    return "Extended Restatement Reason: Match Trade Cancel Oldest (4)"
  end
  if value == 6 then
    return "Extended Restatement Reason: Match Trade Cancel Both (6)"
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
memx_memxoptions_memo_sbe_v1_10_a.extended_restatement_reason.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.extended_restatement_reason.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.extended_restatement_reason.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.extended_restatement_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.extended_restatement_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Liquidity Ind: Indicator denoting whether the MEMO for Options - SBE - v1.10 COPYRIGHT MEMX
-- LLC 2025. ALL RIGHTS RESERVED. 59 Field Offset Length Type Tag Ref Num Req'd Description
-- referenced order removed liquidity from or added liquidity to the MEMX book.

memx_memxoptions_memo_sbe_v1_10_a.last_liquidity_ind = {}

-- Size: Last Liquidity Ind
memx_memxoptions_memo_sbe_v1_10_a.last_liquidity_ind.size = 1

-- Parse: Last Liquidity Ind
memx_memxoptions_memo_sbe_v1_10_a.last_liquidity_ind.parse = TvbRange.uint

-- Display: Last Liquidity Ind
memx_memxoptions_memo_sbe_v1_10_a.last_liquidity_ind.labels = {
  [1] = "Last Liquidity Ind: Added (1)",
  [2] = "Last Liquidity Ind: Removed (2)",
  [3] = "Last Liquidity Ind: Routed (3)",
  [255] = "Last Liquidity Ind: Null Value (255)",
}

memx_memxoptions_memo_sbe_v1_10_a.last_liquidity_ind.display = function(value)
  return memx_memxoptions_memo_sbe_v1_10_a.last_liquidity_ind.labels[value] or "Last Liquidity Ind: Unknown("..value..")"
end

-- Dissect: Last Liquidity Ind
memx_memxoptions_memo_sbe_v1_10_a.last_liquidity_ind.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.last_liquidity_ind.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.last_liquidity_ind.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.last_liquidity_ind.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.last_liquidity_ind, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Mkt: Market of execution for last fill, or an indication of the market where an order was
-- routed.

memx_memxoptions_memo_sbe_v1_10_a.last_mkt = {}

-- Size: Last Mkt
memx_memxoptions_memo_sbe_v1_10_a.last_mkt.size = 4

-- Display: Last Mkt
memx_memxoptions_memo_sbe_v1_10_a.last_mkt.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Last Mkt: No Value"
  end

  return "Last Mkt: "..value
end

-- Dissect: Last Mkt
memx_memxoptions_memo_sbe_v1_10_a.last_mkt.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.last_mkt.size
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

  local display = memx_memxoptions_memo_sbe_v1_10_a.last_mkt.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.last_mkt, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Px: Price of original Trade 3.3.8 Nested Parties Group (Repeating Group 539) The Nested
-- Parties Group repeating group allows for multiple party identifiers to be supplied inside a
-- Allocation Group entry in post trade allocation messages. This group is always preceded by
-- RepeatingGroupDimensions field that denotes the length of this group and the number of the items
-- in the group in the message. Field Offset Length Type Tag Ref Num Req'd Description

memx_memxoptions_memo_sbe_v1_10_a.last_px = {}

-- Size: Last Px
memx_memxoptions_memo_sbe_v1_10_a.last_px.size = 8

-- Parse: Last Px
memx_memxoptions_memo_sbe_v1_10_a.last_px.parse = TvbRange.uint64

-- Display: Last Px
memx_memxoptions_memo_sbe_v1_10_a.last_px.display = function(value)
  return "Last Px: "..value
end

-- Translate: Last Px
memx_memxoptions_memo_sbe_v1_10_a.last_px.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Last Px
memx_memxoptions_memo_sbe_v1_10_a.last_px.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.last_px.size
  local range = buffer(offset, length)
  local raw = memx_memxoptions_memo_sbe_v1_10_a.last_px.parse(range)
  local value = memx_memxoptions_memo_sbe_v1_10_a.last_px.translate(raw)
  local display = memx_memxoptions_memo_sbe_v1_10_a.last_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.last_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Qty: Qty of original Trade

memx_memxoptions_memo_sbe_v1_10_a.last_qty = {}

-- Size: Last Qty
memx_memxoptions_memo_sbe_v1_10_a.last_qty.size = 4

-- Parse: Last Qty
memx_memxoptions_memo_sbe_v1_10_a.last_qty.parse = TvbRange.uint

-- Display: Last Qty
memx_memxoptions_memo_sbe_v1_10_a.last_qty.display = function(value)
  return "Last Qty: "..value
end

-- Dissect: Last Qty
memx_memxoptions_memo_sbe_v1_10_a.last_qty.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.last_qty.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.last_qty.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.last_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.last_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Qty Optional: Qty of original Trade

memx_memxoptions_memo_sbe_v1_10_a.last_qty_optional = {}

-- Size: Last Qty Optional
memx_memxoptions_memo_sbe_v1_10_a.last_qty_optional.size = 4

-- Parse: Last Qty Optional
memx_memxoptions_memo_sbe_v1_10_a.last_qty_optional.parse = TvbRange.uint

-- Display: Last Qty Optional
memx_memxoptions_memo_sbe_v1_10_a.last_qty_optional.display = function(value)
  -- Check if field has value
  if value == 4294967295 then
    return "Last Qty Optional: No Value"
  end

  return "Last Qty Optional: "..value
end

-- Dissect: Last Qty Optional
memx_memxoptions_memo_sbe_v1_10_a.last_qty_optional.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.last_qty_optional.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.last_qty_optional.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.last_qty_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.last_qty_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leaves Qty: Quantity open for further execution.

memx_memxoptions_memo_sbe_v1_10_a.leaves_qty = {}

-- Size: Leaves Qty
memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.size = 4

-- Parse: Leaves Qty
memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.parse = TvbRange.uint

-- Display: Leaves Qty
memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.display = function(value)
  return "Leaves Qty: "..value
end

-- Dissect: Leaves Qty
memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.leaves_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- List Seq No: Unique identifier for a single Quote within the collection. Note the ListSeqNo must
-- be continuous starting with a value of 1 for the quote group.

memx_memxoptions_memo_sbe_v1_10_a.list_seq_no = {}

-- Size: List Seq No
memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.size = 1

-- Parse: List Seq No
memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.parse = TvbRange.uint

-- Display: List Seq No
memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.display = function(value)
  return "List Seq No: "..value
end

-- Dissect: List Seq No
memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.list_seq_no, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lockout Id: The LockoutID of a previous lockout, returned in a PendingMassCancel message. 5.1.10
-- MassCancelBulkClearAllLockoutsRequest The mass cancel clear all lockouts request message requests
-- the clearing of previously placed lockouts. A lockout can be requested as part of a
-- MassCancelRequest using the MassCancelInst field. The MassCancelBulkClearAllLockoutsRequest will
-- clear all existing lockouts for the FIRM associated with the port. A
-- MassCancelBulkClearLockoutAccepted message will be sent on the requesting port if the request is
-- deemed valid else a MassCancelBulkClearLockoutReject will be sent instead with the appropriate
-- reject reason code. note: Lockouts initiated via a different port sent in parallel to this
-- request may be cleared as part of this operation as well. MEMO for Options - SBE - v1.10
-- COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 49 Field Offset Length Type Tag Ref Num Req'd
-- Description SBE Header 0 7 SBE Header N/A Y SBE Header with templateID = 32

memx_memxoptions_memo_sbe_v1_10_a.lockout_id = {}

-- Size: Lockout Id
memx_memxoptions_memo_sbe_v1_10_a.lockout_id.size = 8

-- Parse: Lockout Id
memx_memxoptions_memo_sbe_v1_10_a.lockout_id.parse = TvbRange.uint64

-- Display: Lockout Id
memx_memxoptions_memo_sbe_v1_10_a.lockout_id.display = function(value)
  return "Lockout Id: "..value
end

-- Dissect: Lockout Id
memx_memxoptions_memo_sbe_v1_10_a.lockout_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.lockout_id.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.lockout_id.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.lockout_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.lockout_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lockout Id Optional: The LockoutID of a previous lockout, returned in a PendingMassCancel
-- message. 5.1.10 MassCancelBulkClearAllLockoutsRequest The mass cancel clear all lockouts request
-- message requests the clearing of previously placed lockouts. A lockout can be requested as part
-- of a MassCancelRequest using the MassCancelInst field. The MassCancelBulkClearAllLockoutsRequest
-- will clear all existing lockouts for the FIRM associated with the port. A
-- MassCancelBulkClearLockoutAccepted message will be sent on the requesting port if the request is
-- deemed valid else a MassCancelBulkClearLockoutReject will be sent instead with the appropriate
-- reject reason code. note: Lockouts initiated via a different port sent in parallel to this
-- request may be cleared as part of this operation as well. MEMO for Options - SBE - v1.10
-- COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 49 Field Offset Length Type Tag Ref Num Req'd
-- Description SBE Header 0 7 SBE Header N/A Y SBE Header with templateID = 32

memx_memxoptions_memo_sbe_v1_10_a.lockout_id_optional = {}

-- Size: Lockout Id Optional
memx_memxoptions_memo_sbe_v1_10_a.lockout_id_optional.size = 8

-- Parse: Lockout Id Optional
memx_memxoptions_memo_sbe_v1_10_a.lockout_id_optional.parse = TvbRange.uint64

-- Display: Lockout Id Optional
memx_memxoptions_memo_sbe_v1_10_a.lockout_id_optional.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Lockout Id Optional: No Value"
  end

  return "Lockout Id Optional: "..value
end

-- Dissect: Lockout Id Optional
memx_memxoptions_memo_sbe_v1_10_a.lockout_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.lockout_id_optional.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.lockout_id_optional.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.lockout_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.lockout_id_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Login Reject Code: The code for the rejection type

memx_memxoptions_memo_sbe_v1_10_a.login_reject_code = {}

-- Size: Login Reject Code
memx_memxoptions_memo_sbe_v1_10_a.login_reject_code.size = 1

-- Parse: Login Reject Code
memx_memxoptions_memo_sbe_v1_10_a.login_reject_code.parse = TvbRange.string

-- Display: Login Reject Code
memx_memxoptions_memo_sbe_v1_10_a.login_reject_code.labels = {
  ["T"] = "Login Reject Code: Malformed Token (T)",
  ["U"] = "Login Reject Code: Token Type Unsupported (U)",
  ["V"] = "Login Reject Code: Token Type Invalid (V)",
  ["A"] = "Login Reject Code: Authorization Failed (A)",
}

memx_memxoptions_memo_sbe_v1_10_a.login_reject_code.display = function(value)
  return memx_memxoptions_memo_sbe_v1_10_a.login_reject_code.labels[value] or "Login Reject Code: Unknown("..value..")"
end

-- Dissect: Login Reject Code
memx_memxoptions_memo_sbe_v1_10_a.login_reject_code.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.login_reject_code.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.login_reject_code.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.login_reject_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.login_reject_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Reject Reason: Reason code for order rejection.

memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_reject_reason = {}

-- Size: Mass Cancel Reject Reason
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_reject_reason.size = 2

-- Parse: Mass Cancel Reject Reason
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_reject_reason.parse = TvbRange.uint

-- Display: Mass Cancel Reject Reason
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_reject_reason.labels = {
  [0] = "Mass Cancel Reject Reason: Other (0)",
  [1] = "Mass Cancel Reject Reason: Duplicate Cl Ord Id (1)",
  [2] = "Mass Cancel Reject Reason: Missing Cl Ord Id (2)",
  [3] = "Mass Cancel Reject Reason: Invalid Cl Ord Id (3)",
  [4] = "Mass Cancel Reject Reason: Missing Efid (4)",
  [5] = "Mass Cancel Reject Reason: Invalid Efid (5)",
  [6] = "Mass Cancel Reject Reason: Missing Underlying Or Series (6)",
  [7] = "Mass Cancel Reject Reason: Invalid Underlying Or Series (7)",
  [8] = "Mass Cancel Reject Reason: Missing Underlier (8)",
  [9] = "Mass Cancel Reject Reason: Invalid Underlier (9)",
  [10] = "Mass Cancel Reject Reason: Missing Options Security Id (10)",
  [11] = "Mass Cancel Reject Reason: Invalid Options Security Id (11)",
  [12] = "Mass Cancel Reject Reason: Missing Cancel Group Id (12)",
  [13] = "Mass Cancel Reject Reason: Invalid Cancel Group Id (13)",
  [14] = "Mass Cancel Reject Reason: Missing Mass Cancel Inst (14)",
  [15] = "Mass Cancel Reject Reason: Invalid Mass Cancel Inst (15)",
  [17] = "Mass Cancel Reject Reason: Mass Cancel In Progress (17)",
  [18] = "Mass Cancel Reject Reason: Missing Sending Time (18)",
  [19] = "Mass Cancel Reject Reason: Invalid Sending Time (19)",
  [20] = "Mass Cancel Reject Reason: Invalid Options Security Id For Underlier (20)",
  [65535] = "Mass Cancel Reject Reason: Null Value (65535)",
}

memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_reject_reason.display = function(value)
  return memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_reject_reason.labels[value] or "Mass Cancel Reject Reason: Unknown("..value..")"
end

-- Dissect: Mass Cancel Reject Reason
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_reject_reason.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_reject_reason.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.mass_cancel_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Match Trade Prevention: Defines the desired behavior in the event of a wash. The UINT8 Null
-- (0xFF) value disables match trade prevention.

memx_memxoptions_memo_sbe_v1_10_a.match_trade_prevention = {}

-- Size: Match Trade Prevention
memx_memxoptions_memo_sbe_v1_10_a.match_trade_prevention.size = 1

-- Parse: Match Trade Prevention
memx_memxoptions_memo_sbe_v1_10_a.match_trade_prevention.parse = TvbRange.uint

-- Display: Match Trade Prevention
memx_memxoptions_memo_sbe_v1_10_a.match_trade_prevention.display = function(value)
  if value == 0 then
    return "Match Trade Prevention: Cancel Newest (0)"
  end
  if value == 1 then
    return "Match Trade Prevention: Cancel Oldest (1)"
  end
  if value == 3 then
    return "Match Trade Prevention: Cancel Both (3)"
  end
  if value == 255 then
    return "Match Trade Prevention: Null Value (255)"
  end
  if value == 255 then
    return "Match Trade Prevention: No Value"
  end

  return "Match Trade Prevention: Unknown("..value..")"
end

-- Dissect: Match Trade Prevention
memx_memxoptions_memo_sbe_v1_10_a.match_trade_prevention.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.match_trade_prevention.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.match_trade_prevention.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.match_trade_prevention.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.match_trade_prevention, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Max Sequence Number: The maximum sequence number currently published on this stream

memx_memxoptions_memo_sbe_v1_10_a.max_sequence_number = {}

-- Size: Max Sequence Number
memx_memxoptions_memo_sbe_v1_10_a.max_sequence_number.size = 8

-- Parse: Max Sequence Number
memx_memxoptions_memo_sbe_v1_10_a.max_sequence_number.parse = TvbRange.uint64

-- Display: Max Sequence Number
memx_memxoptions_memo_sbe_v1_10_a.max_sequence_number.display = function(value)
  return "Max Sequence Number: "..value
end

-- Dissect: Max Sequence Number
memx_memxoptions_memo_sbe_v1_10_a.max_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.max_sequence_number.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.max_sequence_number.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.max_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.max_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Count: The number of messages which were sent in the replay

memx_memxoptions_memo_sbe_v1_10_a.message_count = {}

-- Size: Message Count
memx_memxoptions_memo_sbe_v1_10_a.message_count.size = 4

-- Parse: Message Count
memx_memxoptions_memo_sbe_v1_10_a.message_count.parse = TvbRange.uint

-- Display: Message Count
memx_memxoptions_memo_sbe_v1_10_a.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
memx_memxoptions_memo_sbe_v1_10_a.message_count.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.message_count.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.message_count.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.message_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Length: Total bytes following the header (does not include this header)

memx_memxoptions_memo_sbe_v1_10_a.message_length = {}

-- Size: Message Length
memx_memxoptions_memo_sbe_v1_10_a.message_length.size = 2

-- Parse: Message Length
memx_memxoptions_memo_sbe_v1_10_a.message_length.parse = TvbRange.uint

-- Display: Message Length
memx_memxoptions_memo_sbe_v1_10_a.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
memx_memxoptions_memo_sbe_v1_10_a.message_length.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.message_length.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.message_length.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: Code identifying this message type

memx_memxoptions_memo_sbe_v1_10_a.message_type = {}

-- Size: Message Type
memx_memxoptions_memo_sbe_v1_10_a.message_type.size = 1

-- Parse: Message Type
memx_memxoptions_memo_sbe_v1_10_a.message_type.parse = TvbRange.uint

-- Display: Message Type
memx_memxoptions_memo_sbe_v1_10_a.message_type.labels = {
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

memx_memxoptions_memo_sbe_v1_10_a.message_type.display = function(value)
  return memx_memxoptions_memo_sbe_v1_10_a.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
memx_memxoptions_memo_sbe_v1_10_a.message_type.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.message_type.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.message_type.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mtp Group Id: Unique identifier of custom match-trade prevention group.

memx_memxoptions_memo_sbe_v1_10_a.mtp_group_id = {}

-- Size: Mtp Group Id
memx_memxoptions_memo_sbe_v1_10_a.mtp_group_id.size = 2

-- Parse: Mtp Group Id
memx_memxoptions_memo_sbe_v1_10_a.mtp_group_id.parse = TvbRange.uint

-- Display: Mtp Group Id
memx_memxoptions_memo_sbe_v1_10_a.mtp_group_id.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Mtp Group Id: No Value"
  end

  return "Mtp Group Id: "..value
end

-- Dissect: Mtp Group Id
memx_memxoptions_memo_sbe_v1_10_a.mtp_group_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.mtp_group_id.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.mtp_group_id.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.mtp_group_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.mtp_group_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nested Party Id: Party identifier/code. An empty string or whitespace filled string indicates
-- this PartyRole will be cleared. Printable characters only (ascii HEX 0x20 to 0x7E), with the
-- exception of &, <, >, ” and ’.

memx_memxoptions_memo_sbe_v1_10_a.nested_party_id = {}

-- Size: Nested Party Id
memx_memxoptions_memo_sbe_v1_10_a.nested_party_id.size = 16

-- Display: Nested Party Id
memx_memxoptions_memo_sbe_v1_10_a.nested_party_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Nested Party Id: No Value"
  end

  return "Nested Party Id: "..value
end

-- Dissect: Nested Party Id
memx_memxoptions_memo_sbe_v1_10_a.nested_party_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.nested_party_id.size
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

  local display = memx_memxoptions_memo_sbe_v1_10_a.nested_party_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.nested_party_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nested Party Id Source: Identifies class or source of the NestedPartyID (524) value. The exchange
-- currently accepts the following values for this field: • 'D' for Proprietary/Custom Code

memx_memxoptions_memo_sbe_v1_10_a.nested_party_id_source = {}

-- Size: Nested Party Id Source
memx_memxoptions_memo_sbe_v1_10_a.nested_party_id_source.size = 1

-- Display: Nested Party Id Source
memx_memxoptions_memo_sbe_v1_10_a.nested_party_id_source.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Nested Party Id Source: No Value"
  end

  return "Nested Party Id Source: "..value
end

-- Dissect: Nested Party Id Source
memx_memxoptions_memo_sbe_v1_10_a.nested_party_id_source.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.nested_party_id_source.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = memx_memxoptions_memo_sbe_v1_10_a.nested_party_id_source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.nested_party_id_source, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nested Party Role: Identifies the type or role of the NestedPartyID (524) specified. 3.3.9
-- Request Allocations Group (Repeating Group 78) The Request Allocations Group repeating group
-- allows for multiple allocations to be supplied in a post-trade request message. MEMO for Options
-- - SBE - v1.10 COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 15 This group is always preceded by
-- RepeatingGroupDimensions field that denotes the length of this group and the number of the items
-- in the group in the message. Field Offset Length Type Tag Ref Num Req'd Description

memx_memxoptions_memo_sbe_v1_10_a.nested_party_role = {}

-- Size: Nested Party Role
memx_memxoptions_memo_sbe_v1_10_a.nested_party_role.size = 1

-- Parse: Nested Party Role
memx_memxoptions_memo_sbe_v1_10_a.nested_party_role.parse = TvbRange.uint

-- Display: Nested Party Role
memx_memxoptions_memo_sbe_v1_10_a.nested_party_role.labels = {
  [1] = "Nested Party Role: Executing Firm Id (1)",
  [3] = "Nested Party Role: Actionable Identifier (3)",
  [4] = "Nested Party Role: Clearing Firm (4)",
  [14] = "Nested Party Role: Give Up Clearing Firm (14)",
  [17] = "Nested Party Role: Contra Efid (17)",
  [18] = "Nested Party Role: Contra Clearing Firm (18)",
  [24] = "Nested Party Role: Optional Occ Data (24)",
  [37] = "Nested Party Role: Contra Mm Sub Account (37)",
  [40] = "Nested Party Role: Cmta (40)",
  [41] = "Nested Party Role: Contra Cmta (41)",
  [56] = "Nested Party Role: Acceptable Counterparty (56)",
  [66] = "Nested Party Role: Market Maker Sub Account (66)",
}

memx_memxoptions_memo_sbe_v1_10_a.nested_party_role.display = function(value)
  return memx_memxoptions_memo_sbe_v1_10_a.nested_party_role.labels[value] or "Nested Party Role: Unknown("..value..")"
end

-- Dissect: Nested Party Role
memx_memxoptions_memo_sbe_v1_10_a.nested_party_role.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.nested_party_role.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.nested_party_role.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.nested_party_role.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.nested_party_role, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Next Sequence Number: The first requested sequence number

memx_memxoptions_memo_sbe_v1_10_a.next_sequence_number = {}

-- Size: Next Sequence Number
memx_memxoptions_memo_sbe_v1_10_a.next_sequence_number.size = 8

-- Parse: Next Sequence Number
memx_memxoptions_memo_sbe_v1_10_a.next_sequence_number.parse = TvbRange.uint64

-- Display: Next Sequence Number
memx_memxoptions_memo_sbe_v1_10_a.next_sequence_number.display = function(value)
  return "Next Sequence Number: "..value
end

-- Dissect: Next Sequence Number
memx_memxoptions_memo_sbe_v1_10_a.next_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.next_sequence_number.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.next_sequence_number.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.next_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.next_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Num Groups: A count of repeating groups at the root level of the message

memx_memxoptions_memo_sbe_v1_10_a.num_groups = {}

-- Size: Num Groups
memx_memxoptions_memo_sbe_v1_10_a.num_groups.size = 1

-- Parse: Num Groups
memx_memxoptions_memo_sbe_v1_10_a.num_groups.parse = TvbRange.uint

-- Display: Num Groups
memx_memxoptions_memo_sbe_v1_10_a.num_groups.display = function(value)
  return "Num Groups: "..value
end

-- Dissect: Num Groups
memx_memxoptions_memo_sbe_v1_10_a.num_groups.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.num_groups.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.num_groups.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.num_groups.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.num_groups, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Num In Group

memx_memxoptions_memo_sbe_v1_10_a.num_in_group = {}

-- Size: Num In Group
memx_memxoptions_memo_sbe_v1_10_a.num_in_group.size = 1

-- Parse: Num In Group
memx_memxoptions_memo_sbe_v1_10_a.num_in_group.parse = TvbRange.uint

-- Display: Num In Group
memx_memxoptions_memo_sbe_v1_10_a.num_in_group.display = function(value)
  return "Num In Group: "..value
end

-- Dissect: Num In Group
memx_memxoptions_memo_sbe_v1_10_a.num_in_group.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.num_in_group.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.num_in_group.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.num_in_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.num_in_group, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Orders: The number of orders/quote entries in the request. NoPartyIDs - -
-- RepeatingGroupDimensions 453 Y The dimensions of the Repeating Group. Parties - - Parties Group
-- N/A Y The parties associated with the quotes. MEMO for Options - SBE - v1.10 COPYRIGHT MEMX LLC
-- 2025. ALL RIGHTS RESERVED. 55 5.2.1.3 ExecutionReport_BulkQuote_ComponentNew The
-- ExecutionReport_BulkQuote_ComponentNew is a response to bulk quote requests
-- (ShortTwoSidedBulkQuote, LongTwoSidedBulkQuote, ShortOneSidedBulkQuote, LongOneSidedBulkQuote).
-- This message gives state information about an individual single sided quote within the bulk quote
-- request. The requester will receive a component new message for each side of a two-sided entry.
-- This message echos back to the requester fields configured on the individual single sided quote
-- with additional information about the state of the individual quote handling. Field Offset Length
-- Type Tag Ref Num Req'd Description SBE Header 0 7 SBE Header N/A Y SBE Header with templateID =
-- 13

memx_memxoptions_memo_sbe_v1_10_a.number_of_orders = {}

-- Size: Number Of Orders
memx_memxoptions_memo_sbe_v1_10_a.number_of_orders.size = 1

-- Parse: Number Of Orders
memx_memxoptions_memo_sbe_v1_10_a.number_of_orders.parse = TvbRange.uint

-- Display: Number Of Orders
memx_memxoptions_memo_sbe_v1_10_a.number_of_orders.display = function(value)
  return "Number Of Orders: "..value
end

-- Dissect: Number Of Orders
memx_memxoptions_memo_sbe_v1_10_a.number_of_orders.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.number_of_orders.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.number_of_orders.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.number_of_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.number_of_orders, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Px: Ask side price of the quote. Price per unit of quantity. 3.3.3 Long Two Sided Quote
-- Group The Two Sided Quote repeating group allows for up to 20 two sided quotes in messages. This
-- group is used within the LongTwoSidedBulkQuote message. All quotes in a Long Two Sided Quote
-- repeating group must be for the same Underlier. The OptionsSecurityID of the first quote in the
-- repeating group identifies the Underlier that is used to validate all of the following quotes in
-- the repeating group. This group is always preceded by a RepeatingGroupDimensions field that
-- denotes the length of this group and the number of them expected in the message. Field Offset
-- Length Type Tag Ref Num Req'd Description

memx_memxoptions_memo_sbe_v1_10_a.offer_px = {}

-- Size: Offer Px
memx_memxoptions_memo_sbe_v1_10_a.offer_px.size = 2

-- Parse: Offer Px
memx_memxoptions_memo_sbe_v1_10_a.offer_px.parse = TvbRange.uint

-- Display: Offer Px
memx_memxoptions_memo_sbe_v1_10_a.offer_px.display = function(value)
  return "Offer Px: "..value
end

-- Translate: Offer Px
memx_memxoptions_memo_sbe_v1_10_a.offer_px.translate = function(raw)
  return raw/100
end

-- Dissect: Offer Px
memx_memxoptions_memo_sbe_v1_10_a.offer_px.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.offer_px.size
  local range = buffer(offset, length)
  local raw = memx_memxoptions_memo_sbe_v1_10_a.offer_px.parse(range)
  local value = memx_memxoptions_memo_sbe_v1_10_a.offer_px.translate(raw)
  local display = memx_memxoptions_memo_sbe_v1_10_a.offer_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.offer_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Px Price Type: OfferPx

memx_memxoptions_memo_sbe_v1_10_a.offer_px_price_type = {}

-- Size: Offer Px Price Type
memx_memxoptions_memo_sbe_v1_10_a.offer_px_price_type.size = 8

-- Parse: Offer Px Price Type
memx_memxoptions_memo_sbe_v1_10_a.offer_px_price_type.parse = TvbRange.uint64

-- Display: Offer Px Price Type
memx_memxoptions_memo_sbe_v1_10_a.offer_px_price_type.display = function(value)
  return "Offer Px Price Type: "..value
end

-- Translate: Offer Px Price Type
memx_memxoptions_memo_sbe_v1_10_a.offer_px_price_type.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Offer Px Price Type
memx_memxoptions_memo_sbe_v1_10_a.offer_px_price_type.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.offer_px_price_type.size
  local range = buffer(offset, length)
  local raw = memx_memxoptions_memo_sbe_v1_10_a.offer_px_price_type.parse(range)
  local value = memx_memxoptions_memo_sbe_v1_10_a.offer_px_price_type.translate(raw)
  local display = memx_memxoptions_memo_sbe_v1_10_a.offer_px_price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.offer_px_price_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Size: Ask side quantity of the quote.

memx_memxoptions_memo_sbe_v1_10_a.offer_size = {}

-- Size: Offer Size
memx_memxoptions_memo_sbe_v1_10_a.offer_size.size = 2

-- Parse: Offer Size
memx_memxoptions_memo_sbe_v1_10_a.offer_size.parse = TvbRange.uint

-- Display: Offer Size
memx_memxoptions_memo_sbe_v1_10_a.offer_size.display = function(value)
  return "Offer Size: "..value
end

-- Dissect: Offer Size
memx_memxoptions_memo_sbe_v1_10_a.offer_size.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.offer_size.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.offer_size.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.offer_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Size Uint 32: OfferSize

memx_memxoptions_memo_sbe_v1_10_a.offer_size_uint_32 = {}

-- Size: Offer Size Uint 32
memx_memxoptions_memo_sbe_v1_10_a.offer_size_uint_32.size = 4

-- Parse: Offer Size Uint 32
memx_memxoptions_memo_sbe_v1_10_a.offer_size_uint_32.parse = TvbRange.uint

-- Display: Offer Size Uint 32
memx_memxoptions_memo_sbe_v1_10_a.offer_size_uint_32.display = function(value)
  return "Offer Size Uint 32: "..value
end

-- Dissect: Offer Size Uint 32
memx_memxoptions_memo_sbe_v1_10_a.offer_size_uint_32.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.offer_size_uint_32.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.offer_size_uint_32.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.offer_size_uint_32.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.offer_size_uint_32, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Options Security Id Long One Sided Bulk Quote Options Security Id: OptionsSecurityID

memx_memxoptions_memo_sbe_v1_10_a.options_security_id_long_one_sided_bulk_quote_options_security_id = {}

-- Size: Options Security Id Long One Sided Bulk Quote Options Security Id
memx_memxoptions_memo_sbe_v1_10_a.options_security_id_long_one_sided_bulk_quote_options_security_id.size = 8

-- Display: Options Security Id Long One Sided Bulk Quote Options Security Id
memx_memxoptions_memo_sbe_v1_10_a.options_security_id_long_one_sided_bulk_quote_options_security_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Options Security Id Long One Sided Bulk Quote Options Security Id: No Value"
  end

  return "Options Security Id Long One Sided Bulk Quote Options Security Id: "..value
end

-- Dissect: Options Security Id Long One Sided Bulk Quote Options Security Id
memx_memxoptions_memo_sbe_v1_10_a.options_security_id_long_one_sided_bulk_quote_options_security_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.options_security_id_long_one_sided_bulk_quote_options_security_id.size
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

  local display = memx_memxoptions_memo_sbe_v1_10_a.options_security_id_long_one_sided_bulk_quote_options_security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.options_security_id_long_one_sided_bulk_quote_options_security_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Options Security Id Long Two Sided Bulk Quote Options Security Id: OptionsSecurityID

memx_memxoptions_memo_sbe_v1_10_a.options_security_id_long_two_sided_bulk_quote_options_security_id = {}

-- Size: Options Security Id Long Two Sided Bulk Quote Options Security Id
memx_memxoptions_memo_sbe_v1_10_a.options_security_id_long_two_sided_bulk_quote_options_security_id.size = 8

-- Display: Options Security Id Long Two Sided Bulk Quote Options Security Id
memx_memxoptions_memo_sbe_v1_10_a.options_security_id_long_two_sided_bulk_quote_options_security_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Options Security Id Long Two Sided Bulk Quote Options Security Id: No Value"
  end

  return "Options Security Id Long Two Sided Bulk Quote Options Security Id: "..value
end

-- Dissect: Options Security Id Long Two Sided Bulk Quote Options Security Id
memx_memxoptions_memo_sbe_v1_10_a.options_security_id_long_two_sided_bulk_quote_options_security_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.options_security_id_long_two_sided_bulk_quote_options_security_id.size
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

  local display = memx_memxoptions_memo_sbe_v1_10_a.options_security_id_long_two_sided_bulk_quote_options_security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.options_security_id_long_two_sided_bulk_quote_options_security_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Options Security Id Optional: The OptionsSecurityID of the tradable options product for the
-- quote. The Underlier for all quotes in the repeating group must match the Underlier of the first
-- quote in the repeating group.

memx_memxoptions_memo_sbe_v1_10_a.options_security_id_optional = {}

-- Size: Options Security Id Optional
memx_memxoptions_memo_sbe_v1_10_a.options_security_id_optional.size = 8

-- Display: Options Security Id Optional
memx_memxoptions_memo_sbe_v1_10_a.options_security_id_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Options Security Id Optional: No Value"
  end

  return "Options Security Id Optional: "..value
end

-- Dissect: Options Security Id Optional
memx_memxoptions_memo_sbe_v1_10_a.options_security_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.options_security_id_optional.size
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

  local display = memx_memxoptions_memo_sbe_v1_10_a.options_security_id_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Options Security Id Optional: No Value"
  end

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.options_security_id_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ord Status: The status of the order.

memx_memxoptions_memo_sbe_v1_10_a.ord_status = {}

-- Size: Ord Status
memx_memxoptions_memo_sbe_v1_10_a.ord_status.size = 1

-- Display: Ord Status
memx_memxoptions_memo_sbe_v1_10_a.ord_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Ord Status: No Value"
  end

  if value == "0" then
    return "Ord Status: New (0)"
  end
  if value == "1" then
    return "Ord Status: Partial Filled (1)"
  end
  if value == "2" then
    return "Ord Status: Filled (2)"
  end
  if value == "4" then
    return "Ord Status: Canceled (4)"
  end
  if value == "6" then
    return "Ord Status: Pending Cancel (6)"
  end
  if value == "8" then
    return "Ord Status: Rejected (8)"
  end
  if value == "E" then
    return "Ord Status: Pending Replace (E)"
  end
  if value == "C" then
    return "Ord Status: Expired (C)"
  end

  return "Ord Status: Unknown("..value..")"
end

-- Dissect: Ord Status
memx_memxoptions_memo_sbe_v1_10_a.ord_status.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.ord_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = memx_memxoptions_memo_sbe_v1_10_a.ord_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.ord_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ord Type: Type of the order.

memx_memxoptions_memo_sbe_v1_10_a.ord_type = {}

-- Size: Ord Type
memx_memxoptions_memo_sbe_v1_10_a.ord_type.size = 1

-- Display: Ord Type
memx_memxoptions_memo_sbe_v1_10_a.ord_type.display = function(value)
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

  return "Ord Type: Unknown("..value..")"
end

-- Dissect: Ord Type
memx_memxoptions_memo_sbe_v1_10_a.ord_type.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.ord_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = memx_memxoptions_memo_sbe_v1_10_a.ord_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.ord_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id: OrderID as assigned by the exchange.

memx_memxoptions_memo_sbe_v1_10_a.order_id = {}

-- Size: Order Id
memx_memxoptions_memo_sbe_v1_10_a.order_id.size = 8

-- Parse: Order Id
memx_memxoptions_memo_sbe_v1_10_a.order_id.parse = TvbRange.uint64

-- Display: Order Id
memx_memxoptions_memo_sbe_v1_10_a.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
memx_memxoptions_memo_sbe_v1_10_a.order_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.order_id.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.order_id.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id Optional: OrderID as assigned by the exchange.

memx_memxoptions_memo_sbe_v1_10_a.order_id_optional = {}

-- Size: Order Id Optional
memx_memxoptions_memo_sbe_v1_10_a.order_id_optional.size = 8

-- Parse: Order Id Optional
memx_memxoptions_memo_sbe_v1_10_a.order_id_optional.parse = TvbRange.uint64

-- Display: Order Id Optional
memx_memxoptions_memo_sbe_v1_10_a.order_id_optional.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Order Id Optional: No Value"
  end

  return "Order Id Optional: "..value
end

-- Dissect: Order Id Optional
memx_memxoptions_memo_sbe_v1_10_a.order_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.order_id_optional.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.order_id_optional.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.order_id_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.order_id_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Qty: Quantity ordered. This represents the number of options contracts.

memx_memxoptions_memo_sbe_v1_10_a.order_qty = {}

-- Size: Order Qty
memx_memxoptions_memo_sbe_v1_10_a.order_qty.size = 4

-- Parse: Order Qty
memx_memxoptions_memo_sbe_v1_10_a.order_qty.parse = TvbRange.uint

-- Display: Order Qty
memx_memxoptions_memo_sbe_v1_10_a.order_qty.display = function(value)
  return "Order Qty: "..value
end

-- Dissect: Order Qty
memx_memxoptions_memo_sbe_v1_10_a.order_qty.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.order_qty.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.order_qty.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.order_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Reject Reason: Reason code for order rejection.

memx_memxoptions_memo_sbe_v1_10_a.order_reject_reason = {}

-- Size: Order Reject Reason
memx_memxoptions_memo_sbe_v1_10_a.order_reject_reason.size = 2

-- Parse: Order Reject Reason
memx_memxoptions_memo_sbe_v1_10_a.order_reject_reason.parse = TvbRange.uint

-- Display: Order Reject Reason
memx_memxoptions_memo_sbe_v1_10_a.order_reject_reason.labels = {
  [1] = "Order Reject Reason: Unknown Symbol (1)",
  [2] = "Order Reject Reason: Exchange Closed (2)",
  [6] = "Order Reject Reason: Duplicate Order (6)",
  [16] = "Order Reject Reason: Price Exceeds Current Price Band (16)",
  [18] = "Order Reject Reason: Invalid Price Increment (18)",
  [27] = "Order Reject Reason: Max Notional Value Per Order Risk Rule Breach (27)",
  [99] = "Order Reject Reason: Other (99)",
  [100] = "Order Reject Reason: Missing Symbol (100)",
  [101] = "Order Reject Reason: Invalid Symbol (101)",
  [102] = "Order Reject Reason: Missing Cl Ord Id (102)",
  [103] = "Order Reject Reason: Invalid Cl Ord Id (103)",
  [104] = "Order Reject Reason: Missing Side (104)",
  [105] = "Order Reject Reason: Invalid Side (105)",
  [106] = "Order Reject Reason: Missing Order Qty (106)",
  [107] = "Order Reject Reason: Invalid Order Qty (107)",
  [108] = "Order Reject Reason: Missing Order Type (108)",
  [109] = "Order Reject Reason: Invalid Order Type (109)",
  [110] = "Order Reject Reason: Missing Time In Force (110)",
  [111] = "Order Reject Reason: Invalid Time In Force (111)",
  [112] = "Order Reject Reason: Missing Trading Capacity (112)",
  [113] = "Order Reject Reason: Invalid Trading Capacity (113)",
  [114] = "Order Reject Reason: Missing Exec Inst (114)",
  [115] = "Order Reject Reason: Invalid Exec Inst (115)",
  [118] = "Order Reject Reason: Missing Limit Price (118)",
  [119] = "Order Reject Reason: Invalid Limit Price (119)",
  [124] = "Order Reject Reason: Missing Match Trade Prevention Type (124)",
  [125] = "Order Reject Reason: Invalid Match Trade Prevention Type (125)",
  [126] = "Order Reject Reason: Missing Cancel Group Id (126)",
  [127] = "Order Reject Reason: Invalid Cancel Group Id (127)",
  [128] = "Order Reject Reason: Missing Mtp Group Id (128)",
  [129] = "Order Reject Reason: Invalid Mtp Group Id (129)",
  [134] = "Order Reject Reason: Missing Risk Group Id (134)",
  [135] = "Order Reject Reason: Invalid Risk Group Id (135)",
  [136] = "Order Reject Reason: Missing Efid (136)",
  [137] = "Order Reject Reason: Invalid Efid (137)",
  [138] = "Order Reject Reason: Missing List Seq No (138)",
  [139] = "Order Reject Reason: Invalid List Seq No (139)",
  [140] = "Order Reject Reason: Quotes Have Different Underliers (140)",
  [141] = "Order Reject Reason: Two Sided Quotes Cross (141)",
  [142] = "Order Reject Reason: Missing Position Effect (142)",
  [143] = "Order Reject Reason: Invalid Position Effect (143)",
  [144] = "Order Reject Reason: Missing Reprice Behavior Type (144)",
  [145] = "Order Reject Reason: Invalid Reprice Behavior Type (145)",
  [146] = "Order Reject Reason: Missing Reprice Frequency Type (146)",
  [147] = "Order Reject Reason: Invalid Reprice Frequency Type (147)",
  [148] = "Order Reject Reason: Missing Party Role Type (148)",
  [149] = "Order Reject Reason: Invalid Party Role Type (149)",
  [150] = "Order Reject Reason: Missing Party Id (150)",
  [151] = "Order Reject Reason: Invalid Party Id (151)",
  [152] = "Order Reject Reason: Missing Party Id Source (152)",
  [153] = "Order Reject Reason: Invalid Party Id Source (153)",
  [154] = "Order Reject Reason: Underlying Symbol Not Open (154)",
  [155] = "Order Reject Reason: Missing Sending Time (155)",
  [156] = "Order Reject Reason: Invalid Sending Time (156)",
  [157] = "Order Reject Reason: Missing Sub Account (157)",
  [158] = "Order Reject Reason: Invalid Sub Account (158)",
  [159] = "Order Reject Reason: Missing Give Up (159)",
  [160] = "Order Reject Reason: Invalid Give Up (160)",
  [161] = "Order Reject Reason: Missing Cmta (161)",
  [162] = "Order Reject Reason: Invalid Cmta (162)",
  [163] = "Order Reject Reason: Missing Actionable Id (163)",
  [164] = "Order Reject Reason: Invalid Actionable Id (164)",
  [165] = "Order Reject Reason: Missing Optional Occ Data (165)",
  [166] = "Order Reject Reason: Invalid Optional Occ Data (166)",
  [167] = "Order Reject Reason: Missing Preferred Market Maker (167)",
  [168] = "Order Reject Reason: Invalid Preferred Market Maker (168)",
  [200] = "Order Reject Reason: Halted (200)",
  [201] = "Order Reject Reason: Firm Disabled (201)",
  [202] = "Order Reject Reason: Efid Disabled (202)",
  [203] = "Order Reject Reason: Account Disabled (203)",
  [204] = "Order Reject Reason: Invalid Modifier For Order Type (204)",
  [205] = "Order Reject Reason: Invalid Time In Force For Order Type (205)",
  [206] = "Order Reject Reason: Invalid Modifiers Combination (206)",
  [207] = "Order Reject Reason: Post Only Not Allowed (207)",
  [208] = "Order Reject Reason: Quote Modify Rejected (208)",
  [209] = "Order Reject Reason: Quoting Disabled (209)",
  [210] = "Order Reject Reason: Invalid Quote Component Count (210)",
  [212] = "Order Reject Reason: Invalid Preferred Market Maker For Trading Capacity (212)",
  [300] = "Order Reject Reason: Non Test Symbols Blocked (300)",
  [301] = "Order Reject Reason: Notional Value Exceeds Threshold (301)",
  [302] = "Order Reject Reason: Max Notional Value Per Order Risk Rule Violated (302)",
  [303] = "Order Reject Reason: Block Non Test Symbol Risk Rule Violated (303)",
  [304] = "Order Reject Reason: Max Contracts Per Order Risk Rule Violated (304)",
  [305] = "Order Reject Reason: Nbbo Width Exceeds Threshold (305)",
  [306] = "Order Reject Reason: Exchange Price Value Collar Risk Rule Violated (306)",
  [307] = "Order Reject Reason: Execution Price Higher Than Strike Price (307)",
  [308] = "Order Reject Reason: Market Buy When Nbo Is Zero (308)",
  [309] = "Order Reject Reason: Market Sell When Nbb Greater Than Threshold (309)",
  [310] = "Order Reject Reason: Quote Price Outside Exchange Threshold (310)",
  [312] = "Order Reject Reason: Num Contracts Executed Exceeds Threshold (312)",
  [313] = "Order Reject Reason: Notional Value Of Executions Exceeds Threshold (313)",
  [314] = "Order Reject Reason: Count Of Executions Exceeds Threshold (314)",
  [315] = "Order Reject Reason: Outstanding Percentage Threshold Exceeded (315)",
  [316] = "Order Reject Reason: Trips Threshold Exceeded (316)",
  [317] = "Order Reject Reason: Iso Orders Not Allowed (317)",
  [318] = "Order Reject Reason: Market Is Crossed (318)",
  [319] = "Order Reject Reason: Active Risk Breach (319)",
  [320] = "Order Reject Reason: Manual Risk Breach (320)",
  [321] = "Order Reject Reason: Gross Notional Value Exceeds Threshold (321)",
  [322] = "Order Reject Reason: Net Notional Value Exceeds Threshold (322)",
  [323] = "Order Reject Reason: Duplicate Order Threshold Exceeded (323)",
  [324] = "Order Reject Reason: Order Rate Threshold Exceeded (324)",
  [325] = "Order Reject Reason: Mass Cancel Lockout In Effect (325)",
  [326] = "Order Reject Reason: Market Order Gross Notional Value Exceeds Threshold (326)",
  [327] = "Order Reject Reason: Market Order Net Notional Value Exceeds Threshold (327)",
  [328] = "Order Reject Reason: Limit Order Fat Finger Check (328)",
  [329] = "Order Reject Reason: Bulk Quote Fat Finger Check (329)",
  [330] = "Order Reject Reason: Market Orders Not Allowed (330)",
  [331] = "Order Reject Reason: Underlier On Restricted List (331)",
  [65535] = "Order Reject Reason: Null Value (65535)",
}

memx_memxoptions_memo_sbe_v1_10_a.order_reject_reason.display = function(value)
  return memx_memxoptions_memo_sbe_v1_10_a.order_reject_reason.labels[value] or "Order Reject Reason: Unknown("..value..")"
end

-- Dissect: Order Reject Reason
memx_memxoptions_memo_sbe_v1_10_a.order_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.order_reject_reason.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.order_reject_reason.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.order_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.order_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Orig List Seq No: Original list sequence number MEMO for Options - SBE - v1.10 COPYRIGHT MEMX LLC
-- 2025. ALL RIGHTS RESERVED. 62 When the client has requested ExecutionRequest_Canceled messages as
-- a result of a mass cancel request the cancels will be reported back to customers as Unsolicited
-- cancel i.e. the ClOrdIDandOrigClOrdIDfields will contain the canceled order identifier. 5.2.1.8
-- ExecutionReport_PendingReplace The ExecutionReport_PendingReplace message is a response to
-- OrderCancelReplaceRequest request indicating the request has been received by the exchange and is
-- in the process of being handled. Field Offset Length Type Tag Ref Num Req'd Description SBE
-- Header 0 7 SBE Header N/A Y SBE Header with templateID = 18

memx_memxoptions_memo_sbe_v1_10_a.orig_list_seq_no = {}

-- Size: Orig List Seq No
memx_memxoptions_memo_sbe_v1_10_a.orig_list_seq_no.size = 1

-- Parse: Orig List Seq No
memx_memxoptions_memo_sbe_v1_10_a.orig_list_seq_no.parse = TvbRange.uint

-- Display: Orig List Seq No
memx_memxoptions_memo_sbe_v1_10_a.orig_list_seq_no.display = function(value)
  return "Orig List Seq No: "..value
end

-- Dissect: Orig List Seq No
memx_memxoptions_memo_sbe_v1_10_a.orig_list_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.orig_list_seq_no.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.orig_list_seq_no.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.orig_list_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.orig_list_seq_no, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- OrigClOrdId: ClOrdID (11) of the previous order MEMO for Options - SBE - v1.10 COPYRIGHT MEMX LLC
-- 2025. ALL RIGHTS RESERVED. 45 Field Offset Length Type Tag Ref Num Req'd Description (NOT the
-- initial order of the day).

memx_memxoptions_memo_sbe_v1_10_a.origclordid = {}

-- Size: OrigClOrdId
memx_memxoptions_memo_sbe_v1_10_a.origclordid.size = 20

-- Display: OrigClOrdId
memx_memxoptions_memo_sbe_v1_10_a.origclordid.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "OrigClOrdId: No Value"
  end

  return "OrigClOrdId: "..value
end

-- Dissect: OrigClOrdId
memx_memxoptions_memo_sbe_v1_10_a.origclordid.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.origclordid.size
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

  local display = memx_memxoptions_memo_sbe_v1_10_a.origclordid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.origclordid, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- OrigClOrdId Optional: ClOrdID (11) of the previous order MEMO for Options - SBE - v1.10 COPYRIGHT
-- MEMX LLC 2025. ALL RIGHTS RESERVED. 45 Field Offset Length Type Tag Ref Num Req'd Description
-- (NOT the initial order of the day).

memx_memxoptions_memo_sbe_v1_10_a.origclordid_optional = {}

-- Size: OrigClOrdId Optional
memx_memxoptions_memo_sbe_v1_10_a.origclordid_optional.size = 20

-- Display: OrigClOrdId Optional
memx_memxoptions_memo_sbe_v1_10_a.origclordid_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "OrigClOrdId Optional: No Value"
  end

  return "OrigClOrdId Optional: "..value
end

-- Dissect: OrigClOrdId Optional
memx_memxoptions_memo_sbe_v1_10_a.origclordid_optional.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.origclordid_optional.size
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

  local display = memx_memxoptions_memo_sbe_v1_10_a.origclordid_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "OrigClOrdId Optional: No Value"
  end

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.origclordid_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Party Id: Party identifier/code. Printable characters only (ascii HEX 0x20 to 0x7E), with the
-- exception of &, <, >, ” and ’.

memx_memxoptions_memo_sbe_v1_10_a.party_id = {}

-- Size: Party Id
memx_memxoptions_memo_sbe_v1_10_a.party_id.size = 16

-- Display: Party Id
memx_memxoptions_memo_sbe_v1_10_a.party_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Party Id: No Value"
  end

  return "Party Id: "..value
end

-- Dissect: Party Id
memx_memxoptions_memo_sbe_v1_10_a.party_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.party_id.size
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

  local display = memx_memxoptions_memo_sbe_v1_10_a.party_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.party_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Party Id Source: Identifies class or source of the PartyID (448) value. The exchange currently
-- accepts the following values for this field: - 'D' for Proprietary/Custom Code

memx_memxoptions_memo_sbe_v1_10_a.party_id_source = {}

-- Size: Party Id Source
memx_memxoptions_memo_sbe_v1_10_a.party_id_source.size = 1

-- Display: Party Id Source
memx_memxoptions_memo_sbe_v1_10_a.party_id_source.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Party Id Source: No Value"
  end

  return "Party Id Source: "..value
end

-- Dissect: Party Id Source
memx_memxoptions_memo_sbe_v1_10_a.party_id_source.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.party_id_source.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = memx_memxoptions_memo_sbe_v1_10_a.party_id_source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.party_id_source, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Party Role: Identifies the type or role of the PartyID (448) specified. MEMO for Options - SBE -
-- v1.10 COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 14 3.3.7 Execution Allocations Group
-- (Repeating Group 124) The Execution Allocations Group repeating group allows for identification
-- of the original Exchange Trade that post trade allocations are occurring on. Though this is
-- denoted as a repeating group, at the current time, this group will always contain a single entry.
-- This group is always preceded by RepeatingGroupDimensions field that denotes the length of this
-- group and the number of the items in the group in the message. (Always set to 1) Field Offset
-- Length Type Tag Ref Num Req'd Description

memx_memxoptions_memo_sbe_v1_10_a.party_role = {}

-- Size: Party Role
memx_memxoptions_memo_sbe_v1_10_a.party_role.size = 1

-- Parse: Party Role
memx_memxoptions_memo_sbe_v1_10_a.party_role.parse = TvbRange.uint

-- Display: Party Role
memx_memxoptions_memo_sbe_v1_10_a.party_role.labels = {
  [1] = "Party Role: Executing Firm Id (1)",
  [3] = "Party Role: Actionable Identifier (3)",
  [4] = "Party Role: Clearing Firm (4)",
  [14] = "Party Role: Give Up Clearing Firm (14)",
  [17] = "Party Role: Contra Efid (17)",
  [18] = "Party Role: Contra Clearing Firm (18)",
  [24] = "Party Role: Optional Occ Data (24)",
  [37] = "Party Role: Contra Mm Sub Account (37)",
  [40] = "Party Role: Cmta (40)",
  [41] = "Party Role: Contra Cmta (41)",
  [56] = "Party Role: Acceptable Counterparty (56)",
  [66] = "Party Role: Market Maker Sub Account (66)",
}

memx_memxoptions_memo_sbe_v1_10_a.party_role.display = function(value)
  return memx_memxoptions_memo_sbe_v1_10_a.party_role.labels[value] or "Party Role: Unknown("..value..")"
end

-- Dissect: Party Role
memx_memxoptions_memo_sbe_v1_10_a.party_role.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.party_role.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.party_role.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.party_role.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.party_role, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pending Message Count: The number of messages to be delivered in this replay

memx_memxoptions_memo_sbe_v1_10_a.pending_message_count = {}

-- Size: Pending Message Count
memx_memxoptions_memo_sbe_v1_10_a.pending_message_count.size = 4

-- Parse: Pending Message Count
memx_memxoptions_memo_sbe_v1_10_a.pending_message_count.parse = TvbRange.uint

-- Display: Pending Message Count
memx_memxoptions_memo_sbe_v1_10_a.pending_message_count.display = function(value)
  return "Pending Message Count: "..value
end

-- Dissect: Pending Message Count
memx_memxoptions_memo_sbe_v1_10_a.pending_message_count.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.pending_message_count.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.pending_message_count.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.pending_message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.pending_message_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Position Effect: Opening or closing a position.

memx_memxoptions_memo_sbe_v1_10_a.position_effect = {}

-- Size: Position Effect
memx_memxoptions_memo_sbe_v1_10_a.position_effect.size = 1

-- Display: Position Effect
memx_memxoptions_memo_sbe_v1_10_a.position_effect.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Position Effect: No Value"
  end

  if value == "O" then
    return "Position Effect: Open (O)"
  end
  if value == "C" then
    return "Position Effect: Close (C)"
  end

  return "Position Effect: Unknown("..value..")"
end

-- Dissect: Position Effect
memx_memxoptions_memo_sbe_v1_10_a.position_effect.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.position_effect.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = memx_memxoptions_memo_sbe_v1_10_a.position_effect.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.position_effect, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Position Effect Optional: Opening or closing a position.

memx_memxoptions_memo_sbe_v1_10_a.position_effect_optional = {}

-- Size: Position Effect Optional
memx_memxoptions_memo_sbe_v1_10_a.position_effect_optional.size = 1

-- Display: Position Effect Optional
memx_memxoptions_memo_sbe_v1_10_a.position_effect_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Position Effect Optional: No Value"
  end

  if value == "O" then
    return "Position Effect Optional: Open (O)"
  end
  if value == "C" then
    return "Position Effect Optional: Close (C)"
  end
  if value == 0 then
    return "Position Effect Optional: No Value"
  end

  return "Position Effect Optional: Unknown("..value..")"
end

-- Dissect: Position Effect Optional
memx_memxoptions_memo_sbe_v1_10_a.position_effect_optional.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.position_effect_optional.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = memx_memxoptions_memo_sbe_v1_10_a.position_effect_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Position Effect Optional: No Value"
  end

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.position_effect_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price

memx_memxoptions_memo_sbe_v1_10_a.price = {}

-- Size: Price
memx_memxoptions_memo_sbe_v1_10_a.price.size = 8

-- Parse: Price
memx_memxoptions_memo_sbe_v1_10_a.price.parse = TvbRange.uint64

-- Display: Price
memx_memxoptions_memo_sbe_v1_10_a.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
memx_memxoptions_memo_sbe_v1_10_a.price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Price
memx_memxoptions_memo_sbe_v1_10_a.price.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.price.size
  local range = buffer(offset, length)
  local raw = memx_memxoptions_memo_sbe_v1_10_a.price.parse(range)
  local value = memx_memxoptions_memo_sbe_v1_10_a.price.translate(raw)
  local display = memx_memxoptions_memo_sbe_v1_10_a.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Optional: Price of the quote. Price per unit of quantity. MEMO for Options - SBE - v1.10
-- COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 13 3.3.5 Long One Sided Quote Group The One Sided
-- Quote repeating group allows for up to 20 one sided quotes in messages. This group is used within
-- the LongOneSidedBulkQuote message. All quotes in a Long One Sided Quote repeating group must be
-- for the same Underlier. The OptionsSecurityID of the first quote in the repeating group
-- identifies the Underlier that is used to validate all of the following quotes in the repeating
-- group. This group is always preceded by RepeatingGroupDimensions field that denotes the length of
-- this group and the number of them expected in the message. Field Offset Length Type Tag Ref Num
-- Req'd Description

memx_memxoptions_memo_sbe_v1_10_a.price_optional = {}

-- Size: Price Optional
memx_memxoptions_memo_sbe_v1_10_a.price_optional.size = 8

-- Parse: Price Optional
memx_memxoptions_memo_sbe_v1_10_a.price_optional.parse = TvbRange.uint64

-- Display: Price Optional
memx_memxoptions_memo_sbe_v1_10_a.price_optional.display = function(raw, value)
  -- Check null sentinel value
  if raw == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Price Optional: No Value"
  end

  return "Price Optional: "..value
end

-- Translate: Price Optional
memx_memxoptions_memo_sbe_v1_10_a.price_optional.translate = function(raw)
  -- Check null sentinel value
  if raw == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Price Optional
memx_memxoptions_memo_sbe_v1_10_a.price_optional.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.price_optional.size
  local range = buffer(offset, length)
  local raw = memx_memxoptions_memo_sbe_v1_10_a.price_optional.parse(range)
  local value = memx_memxoptions_memo_sbe_v1_10_a.price_optional.translate(raw)
  local display = memx_memxoptions_memo_sbe_v1_10_a.price_optional.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.price_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Short: Price of the quote. Price per unit of quantity. MEMO for Options - SBE - v1.10
-- COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 13 3.3.5 Long One Sided Quote Group The One Sided
-- Quote repeating group allows for up to 20 one sided quotes in messages. This group is used within
-- the LongOneSidedBulkQuote message. All quotes in a Long One Sided Quote repeating group must be
-- for the same Underlier. The OptionsSecurityID of the first quote in the repeating group
-- identifies the Underlier that is used to validate all of the following quotes in the repeating
-- group. This group is always preceded by RepeatingGroupDimensions field that denotes the length of
-- this group and the number of them expected in the message. Field Offset Length Type Tag Ref Num
-- Req'd Description

memx_memxoptions_memo_sbe_v1_10_a.price_short = {}

-- Size: Price Short
memx_memxoptions_memo_sbe_v1_10_a.price_short.size = 2

-- Parse: Price Short
memx_memxoptions_memo_sbe_v1_10_a.price_short.parse = TvbRange.uint

-- Display: Price Short
memx_memxoptions_memo_sbe_v1_10_a.price_short.display = function(value)
  return "Price Short: "..value
end

-- Translate: Price Short
memx_memxoptions_memo_sbe_v1_10_a.price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Price Short
memx_memxoptions_memo_sbe_v1_10_a.price_short.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.price_short.size
  local range = buffer(offset, length)
  local raw = memx_memxoptions_memo_sbe_v1_10_a.price_short.parse(range)
  local value = memx_memxoptions_memo_sbe_v1_10_a.price_short.translate(raw)
  local display = memx_memxoptions_memo_sbe_v1_10_a.price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.price_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity: Contracts in the quote.

memx_memxoptions_memo_sbe_v1_10_a.quantity = {}

-- Size: Quantity
memx_memxoptions_memo_sbe_v1_10_a.quantity.size = 2

-- Parse: Quantity
memx_memxoptions_memo_sbe_v1_10_a.quantity.parse = TvbRange.uint

-- Display: Quantity
memx_memxoptions_memo_sbe_v1_10_a.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
memx_memxoptions_memo_sbe_v1_10_a.quantity.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.quantity.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.quantity.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity Long: Quantity

memx_memxoptions_memo_sbe_v1_10_a.quantity_long = {}

-- Size: Quantity Long
memx_memxoptions_memo_sbe_v1_10_a.quantity_long.size = 4

-- Parse: Quantity Long
memx_memxoptions_memo_sbe_v1_10_a.quantity_long.parse = TvbRange.uint

-- Display: Quantity Long
memx_memxoptions_memo_sbe_v1_10_a.quantity_long.display = function(value)
  return "Quantity Long: "..value
end

-- Dissect: Quantity Long
memx_memxoptions_memo_sbe_v1_10_a.quantity_long.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.quantity_long.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.quantity_long.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.quantity_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.quantity_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ref Alloc Id Optional: RefAllocID

memx_memxoptions_memo_sbe_v1_10_a.ref_alloc_id_optional = {}

-- Size: Ref Alloc Id Optional
memx_memxoptions_memo_sbe_v1_10_a.ref_alloc_id_optional.size = 20

-- Display: Ref Alloc Id Optional
memx_memxoptions_memo_sbe_v1_10_a.ref_alloc_id_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Ref Alloc Id Optional: No Value"
  end

  return "Ref Alloc Id Optional: "..value
end

-- Dissect: Ref Alloc Id Optional
memx_memxoptions_memo_sbe_v1_10_a.ref_alloc_id_optional.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.ref_alloc_id_optional.size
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

  local display = memx_memxoptions_memo_sbe_v1_10_a.ref_alloc_id_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Ref Alloc Id Optional: No Value"
  end

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.ref_alloc_id_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rej Reason: Code to identify reason for cancel rejection.

memx_memxoptions_memo_sbe_v1_10_a.rej_reason = {}

-- Size: Rej Reason
memx_memxoptions_memo_sbe_v1_10_a.rej_reason.size = 2

-- Parse: Rej Reason
memx_memxoptions_memo_sbe_v1_10_a.rej_reason.parse = TvbRange.uint

-- Display: Rej Reason
memx_memxoptions_memo_sbe_v1_10_a.rej_reason.labels = {
  [0] = "Rej Reason: Other (0)",
  [1] = "Rej Reason: Missing Cl Ord Id (1)",
  [2] = "Rej Reason: Invalid Cl Ord Id (2)",
  [3] = "Rej Reason: Missing Lockout Id (3)",
  [4] = "Rej Reason: Invalid Lockout Id (4)",
  [5] = "Rej Reason: Unknown Lockout Id (5)",
  [6] = "Rej Reason: No Lockouts Active (6)",
  [7] = "Rej Reason: Missing Efid (7)",
  [8] = "Rej Reason: Invalid Efid (8)",
  [9] = "Rej Reason: Missing Underlier (9)",
  [10] = "Rej Reason: Invalid Underlier (10)",
  [11] = "Rej Reason: Missing Efid Or Underlier (11)",
  [12] = "Rej Reason: Invalid Underlier For Lockout Id (12)",
  [65535] = "Rej Reason: Null Value (65535)",
}

memx_memxoptions_memo_sbe_v1_10_a.rej_reason.display = function(value)
  return memx_memxoptions_memo_sbe_v1_10_a.rej_reason.labels[value] or "Rej Reason: Unknown("..value..")"
end

-- Dissect: Rej Reason
memx_memxoptions_memo_sbe_v1_10_a.rej_reason.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.rej_reason.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.rej_reason.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.rej_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.rej_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replay Reject Code: The code for the rejection type

memx_memxoptions_memo_sbe_v1_10_a.replay_reject_code = {}

-- Size: Replay Reject Code
memx_memxoptions_memo_sbe_v1_10_a.replay_reject_code.size = 1

-- Parse: Replay Reject Code
memx_memxoptions_memo_sbe_v1_10_a.replay_reject_code.parse = TvbRange.string

-- Display: Replay Reject Code
memx_memxoptions_memo_sbe_v1_10_a.replay_reject_code.labels = {
  ["R"] = "Replay Reject Code: Replay Requests Are Not Allowed (R)",
  ["A"] = "Replay Reject Code: Replay All Requests Are Not Allowed (A)",
  ["P"] = "Replay Reject Code: Not The Active Session (P)",
  ["S"] = "Replay Reject Code: Sequence Number Out Of Range (S)",
}

memx_memxoptions_memo_sbe_v1_10_a.replay_reject_code.display = function(value)
  return memx_memxoptions_memo_sbe_v1_10_a.replay_reject_code.labels[value] or "Replay Reject Code: Unknown("..value..")"
end

-- Dissect: Replay Reject Code
memx_memxoptions_memo_sbe_v1_10_a.replay_reject_code.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.replay_reject_code.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.replay_reject_code.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.replay_reject_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.replay_reject_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reprice Behavior: Defines the reprice behavior when market is locked or crossed.

memx_memxoptions_memo_sbe_v1_10_a.reprice_behavior = {}

-- Size: Reprice Behavior
memx_memxoptions_memo_sbe_v1_10_a.reprice_behavior.size = 1

-- Parse: Reprice Behavior
memx_memxoptions_memo_sbe_v1_10_a.reprice_behavior.parse = TvbRange.uint

-- Display: Reprice Behavior
memx_memxoptions_memo_sbe_v1_10_a.reprice_behavior.display = function(value)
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
memx_memxoptions_memo_sbe_v1_10_a.reprice_behavior.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.reprice_behavior.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.reprice_behavior.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.reprice_behavior.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.reprice_behavior, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reprice Frequency: Defines the frequency of a MEMO for Options - SBE - v1.10 COPYRIGHT MEMX LLC
-- 2025. ALL RIGHTS RESERVED. 38 Field Offset Length Type Tag Ref Num Req'd Description reprice. If
-- this tag is not sent then the order will not be repriced.

memx_memxoptions_memo_sbe_v1_10_a.reprice_frequency = {}

-- Size: Reprice Frequency
memx_memxoptions_memo_sbe_v1_10_a.reprice_frequency.size = 1

-- Parse: Reprice Frequency
memx_memxoptions_memo_sbe_v1_10_a.reprice_frequency.parse = TvbRange.uint

-- Display: Reprice Frequency
memx_memxoptions_memo_sbe_v1_10_a.reprice_frequency.display = function(value)
  if value == 0 then
    return "Reprice Frequency: Single Reprice (0)"
  end
  if value == 1 then
    return "Reprice Frequency: Continuous Reprice (1)"
  end
  if value == 2 then
    return "Reprice Frequency: None (2)"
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
memx_memxoptions_memo_sbe_v1_10_a.reprice_frequency.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.reprice_frequency.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.reprice_frequency.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.reprice_frequency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.reprice_frequency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Risk Group Id: Unique identifier of a custom risk control set to be applied to this order. The
-- UINT16 Null value (0xFFFF) disables custom risk controls. NoPartyIDs - - RepeatingGroupDimensions
-- 453 Y The dimensions of the Repeating Group. Parties - - Parties Group N/A N The parties
-- associated with the quotes. 5.1.2 ShortTwoSidedBulkQuote The two sided bulk quote message type is
-- used by market makers wishing to electronically submit multiple quotes with similar semantics to
-- the exchange for execution. This messages supports two sided quotes with smaller field sizes for
-- quantities and prices. This message corresponds to FIX message type i. Field Offset Length Type
-- Tag Ref Num Req'd Description SBE Header 0 7 SBE Header N/A Y SBE Header with templateID = 2 MEMO
-- for Options - SBE - v1.10 COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 39 Field Offset Length
-- Type Tag Ref Num Req'd Description

memx_memxoptions_memo_sbe_v1_10_a.risk_group_id = {}

-- Size: Risk Group Id
memx_memxoptions_memo_sbe_v1_10_a.risk_group_id.size = 2

-- Parse: Risk Group Id
memx_memxoptions_memo_sbe_v1_10_a.risk_group_id.parse = TvbRange.uint

-- Display: Risk Group Id
memx_memxoptions_memo_sbe_v1_10_a.risk_group_id.display = function(value)
  -- Check if field has value
  if value == 65535 then
    return "Risk Group Id: No Value"
  end

  return "Risk Group Id: "..value
end

-- Dissect: Risk Group Id
memx_memxoptions_memo_sbe_v1_10_a.risk_group_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.risk_group_id.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.risk_group_id.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.risk_group_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.risk_group_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Schema Id: The identifier of a message schema

memx_memxoptions_memo_sbe_v1_10_a.schema_id = {}

-- Size: Schema Id
memx_memxoptions_memo_sbe_v1_10_a.schema_id.size = 1

-- Parse: Schema Id
memx_memxoptions_memo_sbe_v1_10_a.schema_id.parse = TvbRange.uint

-- Display: Schema Id
memx_memxoptions_memo_sbe_v1_10_a.schema_id.display = function(value)
  if value == 9 then
    return "Schema Id: Com Memx Us Options Memo Sbe V1 10 (9)"
  end

  return "Schema Id: Unknown("..value..")"
end

-- Dissect: Schema Id
memx_memxoptions_memo_sbe_v1_10_a.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.schema_id.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.schema_id.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.schema_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Secondary Alloc Id: Contains the AllocID from the original Allocation Instruction request MEMO
-- for Options - SBE - v1.10 COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 75 Field Offset Length
-- Type Tag Ref Num Req'd Description supplied by the customer RefAllocID 57 20 CHAR 72 C Required
-- when AllocTransType = Replace, contains the IndividualAllocID of the allocation unit being
-- changed.

memx_memxoptions_memo_sbe_v1_10_a.secondary_alloc_id = {}

-- Size: Secondary Alloc Id
memx_memxoptions_memo_sbe_v1_10_a.secondary_alloc_id.size = 20

-- Display: Secondary Alloc Id
memx_memxoptions_memo_sbe_v1_10_a.secondary_alloc_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Secondary Alloc Id: No Value"
  end

  return "Secondary Alloc Id: "..value
end

-- Dissect: Secondary Alloc Id
memx_memxoptions_memo_sbe_v1_10_a.secondary_alloc_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.secondary_alloc_id.size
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

  local display = memx_memxoptions_memo_sbe_v1_10_a.secondary_alloc_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.secondary_alloc_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Id: The OptionsSecurityID of the tradable options product for the quote. The Underlier
-- for all quotes in the repeating group must match the Underlier of the first quote in the
-- repeating group.

memx_memxoptions_memo_sbe_v1_10_a.security_id = {}

-- Size: Security Id
memx_memxoptions_memo_sbe_v1_10_a.security_id.size = 8

-- Display: Security Id
memx_memxoptions_memo_sbe_v1_10_a.security_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Id: No Value"
  end

  return "Security Id: "..value
end

-- Dissect: Security Id
memx_memxoptions_memo_sbe_v1_10_a.security_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.security_id.size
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

  local display = memx_memxoptions_memo_sbe_v1_10_a.security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.security_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sending Time: Time of message transmission always expressed in UTC (Universal Time Coordinated,
-- also known as GMT)

memx_memxoptions_memo_sbe_v1_10_a.sending_time = {}

-- Size: Sending Time
memx_memxoptions_memo_sbe_v1_10_a.sending_time.size = 8

-- Parse: Sending Time
memx_memxoptions_memo_sbe_v1_10_a.sending_time.parse = TvbRange.uint64

-- Dissect: Sending Time
memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.sending_time.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.sending_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_memx_memxoptions_memo_sbe_v1_10_a.fields.sending_time
  if memx_memxoptions_memo_sbe_v1_10_a.timestamp_format == 3 then field = omi_memx_memxoptions_memo_sbe_v1_10_a.fields.sending_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Id: The identifier for the session for which data is desired

memx_memxoptions_memo_sbe_v1_10_a.session_id = {}

-- Size: Session Id
memx_memxoptions_memo_sbe_v1_10_a.session_id.size = 8

-- Parse: Session Id
memx_memxoptions_memo_sbe_v1_10_a.session_id.parse = TvbRange.uint64

-- Display: Session Id
memx_memxoptions_memo_sbe_v1_10_a.session_id.display = function(value)
  return "Session Id: "..value
end

-- Dissect: Session Id
memx_memxoptions_memo_sbe_v1_10_a.session_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.session_id.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.session_id.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side: Side of the quote.

memx_memxoptions_memo_sbe_v1_10_a.side = {}

-- Size: Side
memx_memxoptions_memo_sbe_v1_10_a.side.size = 1

-- Display: Side
memx_memxoptions_memo_sbe_v1_10_a.side.display = function(value)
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
  if value == "B" then
    return "Side: As Defined (B)"
  end

  return "Side: Unknown("..value..")"
end

-- Dissect: Side
memx_memxoptions_memo_sbe_v1_10_a.side.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.side.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = memx_memxoptions_memo_sbe_v1_10_a.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side Optional: Side of the quote.

memx_memxoptions_memo_sbe_v1_10_a.side_optional = {}

-- Size: Side Optional
memx_memxoptions_memo_sbe_v1_10_a.side_optional.size = 1

-- Display: Side Optional
memx_memxoptions_memo_sbe_v1_10_a.side_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Side Optional: No Value"
  end

  if value == "1" then
    return "Side Optional: Buy (1)"
  end
  if value == "2" then
    return "Side Optional: Sell (2)"
  end
  if value == "B" then
    return "Side Optional: As Defined (B)"
  end
  if value == 0 then
    return "Side Optional: No Value"
  end

  return "Side Optional: Unknown("..value..")"
end

-- Dissect: Side Optional
memx_memxoptions_memo_sbe_v1_10_a.side_optional.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.side_optional.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = memx_memxoptions_memo_sbe_v1_10_a.side_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Side Optional: No Value"
  end

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.side_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stream Reject Code: The code for the rejection type

memx_memxoptions_memo_sbe_v1_10_a.stream_reject_code = {}

-- Size: Stream Reject Code
memx_memxoptions_memo_sbe_v1_10_a.stream_reject_code.size = 1

-- Parse: Stream Reject Code
memx_memxoptions_memo_sbe_v1_10_a.stream_reject_code.parse = TvbRange.string

-- Display: Stream Reject Code
memx_memxoptions_memo_sbe_v1_10_a.stream_reject_code.labels = {
  ["R"] = "Stream Reject Code: Stream Requests Are Not Allowed (R)",
  ["P"] = "Stream Reject Code: Not The Active Session (P)",
  ["S"] = "Stream Reject Code: Sequence Number Out Of Range (S)",
}

memx_memxoptions_memo_sbe_v1_10_a.stream_reject_code.display = function(value)
  return memx_memxoptions_memo_sbe_v1_10_a.stream_reject_code.labels[value] or "Stream Reject Code: Unknown("..value..")"
end

-- Dissect: Stream Reject Code
memx_memxoptions_memo_sbe_v1_10_a.stream_reject_code.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.stream_reject_code.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.stream_reject_code.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.stream_reject_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.stream_reject_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Supported Request Mode: The request mode that this connection supports

memx_memxoptions_memo_sbe_v1_10_a.supported_request_mode = {}

-- Size: Supported Request Mode
memx_memxoptions_memo_sbe_v1_10_a.supported_request_mode.size = 1

-- Parse: Supported Request Mode
memx_memxoptions_memo_sbe_v1_10_a.supported_request_mode.parse = TvbRange.string

-- Display: Supported Request Mode
memx_memxoptions_memo_sbe_v1_10_a.supported_request_mode.labels = {
  ["S"] = "Supported Request Mode: Stream (S)",
  ["R"] = "Supported Request Mode: Replay (R)",
  ["T"] = "Supported Request Mode: Snapshot Mode (T)",
}

memx_memxoptions_memo_sbe_v1_10_a.supported_request_mode.display = function(value)
  return memx_memxoptions_memo_sbe_v1_10_a.supported_request_mode.labels[value] or "Supported Request Mode: Unknown("..value..")"
end

-- Dissect: Supported Request Mode
memx_memxoptions_memo_sbe_v1_10_a.supported_request_mode.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.supported_request_mode.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.supported_request_mode.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.supported_request_mode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.supported_request_mode, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol

memx_memxoptions_memo_sbe_v1_10_a.symbol = {}

-- Size: Symbol
memx_memxoptions_memo_sbe_v1_10_a.symbol.size = 6

-- Display: Symbol
memx_memxoptions_memo_sbe_v1_10_a.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
memx_memxoptions_memo_sbe_v1_10_a.symbol.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.symbol.size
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

  local display = memx_memxoptions_memo_sbe_v1_10_a.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Template Id: T8 Identifier of the message template

memx_memxoptions_memo_sbe_v1_10_a.template_id = {}

-- Size: Template Id
memx_memxoptions_memo_sbe_v1_10_a.template_id.size = 1

-- Parse: Template Id
memx_memxoptions_memo_sbe_v1_10_a.template_id.parse = TvbRange.uint

-- Display: Template Id
memx_memxoptions_memo_sbe_v1_10_a.template_id.labels = {
  [1] = "Template Id: New Order Single Message (1)",
  [2] = "Template Id: Short Two Sided Bulk Quote Message (2)",
  [3] = "Template Id: Long Two Sided Bulk Quote Message (3)",
  [4] = "Template Id: Short One Sided Bulk Quote Message (4)",
  [5] = "Template Id: Long One Sided Bulk Quote Message (5)",
  [6] = "Template Id: Order Cancel Replace Request Message (6)",
  [7] = "Template Id: Order Cancel Request Message (7)",
  [8] = "Template Id: Mass Cancel Request Message (8)",
  [9] = "Template Id: Mass Cancel Clear Lockout Request Message (9)",
  [32] = "Template Id: Mass Cancel Bulk Clear All Lockouts Request Message (32)",
  [33] = "Template Id: Mass Cancel Bulk Clear Lockouts By Efid Or Underlier Request Message (33)",
  [10] = "Template Id: Allocation Instruction Message (10)",
  [11] = "Template Id: Execution Report New Message (11)",
  [12] = "Template Id: Execution Report Bulk Quote Pending New Message (12)",
  [13] = "Template Id: Execution Report Bulk Quote Component New Message (13)",
  [14] = "Template Id: Execution Report Rejected Message (14)",
  [15] = "Template Id: Execution Report Trade Message (15)",
  [16] = "Template Id: Execution Report Pending Cancel Message (16)",
  [17] = "Template Id: Execution Report Canceled Message (17)",
  [18] = "Template Id: Execution Report Pending Replace Message (18)",
  [19] = "Template Id: Execution Report Replaced Message (19)",
  [20] = "Template Id: Execution Report Trade Correction Message (20)",
  [21] = "Template Id: Execution Report Trade Break Message (21)",
  [22] = "Template Id: Execution Report Restatement Message (22)",
  [23] = "Template Id: Pending Mass Cancel Message (23)",
  [24] = "Template Id: Mass Cancel Reject Message (24)",
  [25] = "Template Id: Mass Cancel Done Message (25)",
  [26] = "Template Id: Order Cancel Reject Message (26)",
  [27] = "Template Id: Allocation Instruction Ack Message (27)",
  [28] = "Template Id: Allocation Instruction Alert Message (28)",
  [29] = "Template Id: User Notification Message (29)",
  [30] = "Template Id: Mass Cancel Clear Lockout Reject Message (30)",
  [31] = "Template Id: Mass Cancel Clear Lockout Done Message (31)",
  [35] = "Template Id: Mass Cancel Bulk Clear Lockout Reject Message (35)",
  [36] = "Template Id: Mass Cancel Bulk Clear Lockout Accepted Message (36)",
}

memx_memxoptions_memo_sbe_v1_10_a.template_id.display = function(value)
  return memx_memxoptions_memo_sbe_v1_10_a.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
memx_memxoptions_memo_sbe_v1_10_a.template_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.template_id.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.template_id.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.template_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time In Force: Defines the time during which an order is eligible for execution.

memx_memxoptions_memo_sbe_v1_10_a.time_in_force = {}

-- Size: Time In Force
memx_memxoptions_memo_sbe_v1_10_a.time_in_force.size = 1

-- Display: Time In Force
memx_memxoptions_memo_sbe_v1_10_a.time_in_force.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Time In Force: No Value"
  end

  if value == "0" then
    return "Time In Force: Day (0)"
  end
  if value == "3" then
    return "Time In Force: Immediate Or Cancel (3)"
  end

  return "Time In Force: Unknown("..value..")"
end

-- Dissect: Time In Force
memx_memxoptions_memo_sbe_v1_10_a.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.time_in_force.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = memx_memxoptions_memo_sbe_v1_10_a.time_in_force.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.time_in_force, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Token: Login Token

memx_memxoptions_memo_sbe_v1_10_a.token = {}

-- Display: Token
memx_memxoptions_memo_sbe_v1_10_a.token.display = function(value)
  return "Token: "..value
end

-- Dissect runtime sized field: Token
memx_memxoptions_memo_sbe_v1_10_a.token.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = memx_memxoptions_memo_sbe_v1_10_a.token.display(value, packet, parent, size)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.token, range, value, display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Token Type: Login Token type

memx_memxoptions_memo_sbe_v1_10_a.token_type = {}

-- Size: Token Type
memx_memxoptions_memo_sbe_v1_10_a.token_type.size = 1

-- Parse: Token Type
memx_memxoptions_memo_sbe_v1_10_a.token_type.parse = TvbRange.string

-- Display: Token Type
memx_memxoptions_memo_sbe_v1_10_a.token_type.display = function(value)
  return "Token Type: "..value
end

-- Dissect: Token Type
memx_memxoptions_memo_sbe_v1_10_a.token_type.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.token_type.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.token_type.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.token_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.token_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Affected Orders: The number or orders cancelled.

memx_memxoptions_memo_sbe_v1_10_a.total_affected_orders = {}

-- Size: Total Affected Orders
memx_memxoptions_memo_sbe_v1_10_a.total_affected_orders.size = 4

-- Parse: Total Affected Orders
memx_memxoptions_memo_sbe_v1_10_a.total_affected_orders.parse = TvbRange.uint

-- Display: Total Affected Orders
memx_memxoptions_memo_sbe_v1_10_a.total_affected_orders.display = function(value)
  return "Total Affected Orders: "..value
end

-- Dissect: Total Affected Orders
memx_memxoptions_memo_sbe_v1_10_a.total_affected_orders.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.total_affected_orders.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.total_affected_orders.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.total_affected_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.total_affected_orders, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Sequence Count: The count of messages that were sent on this stream

memx_memxoptions_memo_sbe_v1_10_a.total_sequence_count = {}

-- Size: Total Sequence Count
memx_memxoptions_memo_sbe_v1_10_a.total_sequence_count.size = 8

-- Parse: Total Sequence Count
memx_memxoptions_memo_sbe_v1_10_a.total_sequence_count.parse = TvbRange.uint64

-- Display: Total Sequence Count
memx_memxoptions_memo_sbe_v1_10_a.total_sequence_count.display = function(value)
  return "Total Sequence Count: "..value
end

-- Dissect: Total Sequence Count
memx_memxoptions_memo_sbe_v1_10_a.total_sequence_count.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.total_sequence_count.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.total_sequence_count.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.total_sequence_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.total_sequence_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Date: YYYYMMDD NoExecs - - RepeatingGroupDimensions 124 Y Number of Trades being allocated
-- (always 1) MEMO for Options - SBE - v1.10 COPYRIGHT MEMX LLC 2025. ALL RIGHTS RESERVED. 77 Field
-- Offset Length Type Tag Ref Num Req'd Description ExecutionAllocations - -
-- ExecutionAllocationsGroup N/A Y Specifies the Trade being allocated NoAllocs - -
-- RepeatingGroupDimensions 78 Y The dimensions of the Allocations Repeating Group.
-- ReportedAllocations - - ReportAllocationsGroup N/A Y The allocations assigned to the trade -
-- NOTE: this group contains IndividualAllocIDs for each unit of allocation, used to make further
-- changes on those units. 5.2.12 UserNotification The UserNotification message is used to notify
-- the user of an event or information about the exchange. This message will be used to provide a
-- logical session shutdown warning. This message corresponds to FIX message type CB Field Offset
-- Length Type Tag Ref Num Req’d Meaning SBE Header 0 7 SBE Header Y SBE Header templateID = 29

memx_memxoptions_memo_sbe_v1_10_a.trade_date = {}

-- Size: Trade Date
memx_memxoptions_memo_sbe_v1_10_a.trade_date.size = 8

-- Display: Trade Date
memx_memxoptions_memo_sbe_v1_10_a.trade_date.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Trade Date: No Value"
  end

  return "Trade Date: "..value
end

-- Dissect: Trade Date
memx_memxoptions_memo_sbe_v1_10_a.trade_date.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.trade_date.size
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

  local display = memx_memxoptions_memo_sbe_v1_10_a.trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.trade_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Id: TrdMatchID of the original Trade

memx_memxoptions_memo_sbe_v1_10_a.trade_id = {}

-- Size: Trade Id
memx_memxoptions_memo_sbe_v1_10_a.trade_id.size = 8

-- Parse: Trade Id
memx_memxoptions_memo_sbe_v1_10_a.trade_id.parse = TvbRange.uint64

-- Display: Trade Id
memx_memxoptions_memo_sbe_v1_10_a.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
memx_memxoptions_memo_sbe_v1_10_a.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.trade_id.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.trade_id.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.trade_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Capacity: Trading Capacity of allocation

memx_memxoptions_memo_sbe_v1_10_a.trading_capacity = {}

-- Size: Trading Capacity
memx_memxoptions_memo_sbe_v1_10_a.trading_capacity.size = 1

-- Parse: Trading Capacity
memx_memxoptions_memo_sbe_v1_10_a.trading_capacity.parse = TvbRange.uint

-- Display: Trading Capacity
memx_memxoptions_memo_sbe_v1_10_a.trading_capacity.labels = {
  [1] = "Trading Capacity: Customer (1)",
  [2] = "Trading Capacity: Professional Customer (2)",
  [3] = "Trading Capacity: Broker Dealer (3)",
  [4] = "Trading Capacity: Broker Dealer Customer (4)",
  [5] = "Trading Capacity: Firm (5)",
  [6] = "Trading Capacity: Market Maker (6)",
  [7] = "Trading Capacity: Away Market Maker (7)",
  [255] = "Trading Capacity: Null Value (255)",
}

memx_memxoptions_memo_sbe_v1_10_a.trading_capacity.display = function(value)
  return memx_memxoptions_memo_sbe_v1_10_a.trading_capacity.labels[value] or "Trading Capacity: Unknown("..value..")"
end

-- Dissect: Trading Capacity
memx_memxoptions_memo_sbe_v1_10_a.trading_capacity.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.trading_capacity.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.trading_capacity.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.trading_capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.trading_capacity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Capacity Optional: Trading Capacity of allocation

memx_memxoptions_memo_sbe_v1_10_a.trading_capacity_optional = {}

-- Size: Trading Capacity Optional
memx_memxoptions_memo_sbe_v1_10_a.trading_capacity_optional.size = 1

-- Parse: Trading Capacity Optional
memx_memxoptions_memo_sbe_v1_10_a.trading_capacity_optional.parse = TvbRange.uint

-- Display: Trading Capacity Optional
memx_memxoptions_memo_sbe_v1_10_a.trading_capacity_optional.display = function(value)
  if value == 1 then
    return "Trading Capacity Optional: Customer (1)"
  end
  if value == 2 then
    return "Trading Capacity Optional: Professional Customer (2)"
  end
  if value == 3 then
    return "Trading Capacity Optional: Broker Dealer (3)"
  end
  if value == 4 then
    return "Trading Capacity Optional: Broker Dealer Customer (4)"
  end
  if value == 5 then
    return "Trading Capacity Optional: Firm (5)"
  end
  if value == 6 then
    return "Trading Capacity Optional: Market Maker (6)"
  end
  if value == 7 then
    return "Trading Capacity Optional: Away Market Maker (7)"
  end
  if value == 255 then
    return "Trading Capacity Optional: Null Value (255)"
  end
  if value == 255 then
    return "Trading Capacity Optional: No Value"
  end

  return "Trading Capacity Optional: Unknown("..value..")"
end

-- Dissect: Trading Capacity Optional
memx_memxoptions_memo_sbe_v1_10_a.trading_capacity_optional.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.trading_capacity_optional.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.trading_capacity_optional.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.trading_capacity_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.trading_capacity_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transact Time: The time at which the transaction occurred. UTC timestamp since epoch with
-- nanosecond precision.

memx_memxoptions_memo_sbe_v1_10_a.transact_time = {}

-- Size: Transact Time
memx_memxoptions_memo_sbe_v1_10_a.transact_time.size = 8

-- Parse: Transact Time
memx_memxoptions_memo_sbe_v1_10_a.transact_time.parse = TvbRange.uint64

-- Dissect: Transact Time
memx_memxoptions_memo_sbe_v1_10_a.transact_time.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.transact_time.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.transact_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_memx_memxoptions_memo_sbe_v1_10_a.fields.transact_time
  if memx_memxoptions_memo_sbe_v1_10_a.timestamp_format == 3 then field = omi_memx_memxoptions_memo_sbe_v1_10_a.fields.transact_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trd Match Id: Identifier assigned to the Trade by the matching system.

memx_memxoptions_memo_sbe_v1_10_a.trd_match_id = {}

-- Size: Trd Match Id
memx_memxoptions_memo_sbe_v1_10_a.trd_match_id.size = 8

-- Parse: Trd Match Id
memx_memxoptions_memo_sbe_v1_10_a.trd_match_id.parse = TvbRange.uint64

-- Display: Trd Match Id
memx_memxoptions_memo_sbe_v1_10_a.trd_match_id.display = function(value)
  return "Trd Match Id: "..value
end

-- Dissect: Trd Match Id
memx_memxoptions_memo_sbe_v1_10_a.trd_match_id.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.trd_match_id.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.trd_match_id.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.trd_match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.trd_match_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlier: The Underlying symbol on which to cancel orders. If UnderlyingOrSeries is set to
-- CancelAllOnSeries, cancels will be limited in scope for the OptionsSecurityID provided on this
-- message.

memx_memxoptions_memo_sbe_v1_10_a.underlier = {}

-- Size: Underlier
memx_memxoptions_memo_sbe_v1_10_a.underlier.size = 6

-- Display: Underlier
memx_memxoptions_memo_sbe_v1_10_a.underlier.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlier: No Value"
  end

  return "Underlier: "..value
end

-- Dissect: Underlier
memx_memxoptions_memo_sbe_v1_10_a.underlier.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.underlier.size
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

  local display = memx_memxoptions_memo_sbe_v1_10_a.underlier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.underlier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlier Optional: The Underlying symbol on which to cancel orders. If UnderlyingOrSeries is set
-- to CancelAllOnSeries, cancels will be limited in scope for the OptionsSecurityID provided on this
-- message.

memx_memxoptions_memo_sbe_v1_10_a.underlier_optional = {}

-- Size: Underlier Optional
memx_memxoptions_memo_sbe_v1_10_a.underlier_optional.size = 6

-- Display: Underlier Optional
memx_memxoptions_memo_sbe_v1_10_a.underlier_optional.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlier Optional: No Value"
  end

  return "Underlier Optional: "..value
end

-- Dissect: Underlier Optional
memx_memxoptions_memo_sbe_v1_10_a.underlier_optional.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.underlier_optional.size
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

  local display = memx_memxoptions_memo_sbe_v1_10_a.underlier_optional.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Underlier Optional: No Value"
  end

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.underlier_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Or Series: If UnderlyingOrSeries is set to CancelAllOnSeries then OptionsSecurityID
-- must be provided to denote the specific option series (root, put/call, expiration, and strike
-- price) to cancel orders on. This option must be a series of the provided underlying symbol. If
-- UnderlyingOrSeries is set to CancelAllOnUnderlying then all orders on that underlying that match
-- the rest of the filter will be canceled.

memx_memxoptions_memo_sbe_v1_10_a.underlying_or_series = {}

-- Size: Underlying Or Series
memx_memxoptions_memo_sbe_v1_10_a.underlying_or_series.size = 1

-- Parse: Underlying Or Series
memx_memxoptions_memo_sbe_v1_10_a.underlying_or_series.parse = TvbRange.uint

-- Display: Underlying Or Series
memx_memxoptions_memo_sbe_v1_10_a.underlying_or_series.labels = {
  [0] = "Underlying Or Series: Cancel All On Underlying (0)",
  [1] = "Underlying Or Series: Cancel All On Series (1)",
  [255] = "Underlying Or Series: Null Value (255)",
}

memx_memxoptions_memo_sbe_v1_10_a.underlying_or_series.display = function(value)
  return memx_memxoptions_memo_sbe_v1_10_a.underlying_or_series.labels[value] or "Underlying Or Series: Unknown("..value..")"
end

-- Dissect: Underlying Or Series
memx_memxoptions_memo_sbe_v1_10_a.underlying_or_series.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.underlying_or_series.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.underlying_or_series.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.underlying_or_series.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.underlying_or_series, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Or Series Optional: If UnderlyingOrSeries is set to CancelAllOnSeries then
-- OptionsSecurityID must be provided to denote the specific option series (root, put/call,
-- expiration, and strike price) to cancel orders on. This option must be a series of the provided
-- underlying symbol. If UnderlyingOrSeries is set to CancelAllOnUnderlying then all orders on that
-- underlying that match the rest of the filter will be canceled.

memx_memxoptions_memo_sbe_v1_10_a.underlying_or_series_optional = {}

-- Size: Underlying Or Series Optional
memx_memxoptions_memo_sbe_v1_10_a.underlying_or_series_optional.size = 1

-- Parse: Underlying Or Series Optional
memx_memxoptions_memo_sbe_v1_10_a.underlying_or_series_optional.parse = TvbRange.uint

-- Display: Underlying Or Series Optional
memx_memxoptions_memo_sbe_v1_10_a.underlying_or_series_optional.display = function(value)
  if value == 0 then
    return "Underlying Or Series Optional: Cancel All On Underlying (0)"
  end
  if value == 1 then
    return "Underlying Or Series Optional: Cancel All On Series (1)"
  end
  if value == 255 then
    return "Underlying Or Series Optional: Null Value (255)"
  end
  if value == 255 then
    return "Underlying Or Series Optional: No Value"
  end

  return "Underlying Or Series Optional: Unknown("..value..")"
end

-- Dissect: Underlying Or Series Optional
memx_memxoptions_memo_sbe_v1_10_a.underlying_or_series_optional.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.underlying_or_series_optional.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.underlying_or_series_optional.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.underlying_or_series_optional.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.underlying_or_series_optional, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- User Status: Reason for notification.

memx_memxoptions_memo_sbe_v1_10_a.user_status = {}

-- Size: User Status
memx_memxoptions_memo_sbe_v1_10_a.user_status.size = 1

-- Parse: User Status
memx_memxoptions_memo_sbe_v1_10_a.user_status.parse = TvbRange.uint

-- Display: User Status
memx_memxoptions_memo_sbe_v1_10_a.user_status.labels = {
  [8] = "User Status: Session Shutdown Warning (8)",
  [100] = "User Status: End Of Events For Session (100)",
  [255] = "User Status: Null Value (255)",
}

memx_memxoptions_memo_sbe_v1_10_a.user_status.display = function(value)
  return memx_memxoptions_memo_sbe_v1_10_a.user_status.labels[value] or "User Status: Unknown("..value..")"
end

-- Dissect: User Status
memx_memxoptions_memo_sbe_v1_10_a.user_status.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.user_status.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.user_status.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.user_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.user_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Version: The version number of the message schema that was used to encode a message

memx_memxoptions_memo_sbe_v1_10_a.version = {}

-- Size: Version
memx_memxoptions_memo_sbe_v1_10_a.version.size = 2

-- Parse: Version
memx_memxoptions_memo_sbe_v1_10_a.version.parse = TvbRange.uint

-- Display: Version
memx_memxoptions_memo_sbe_v1_10_a.version.display = function(value)
  if value == 266 then
    return "Version: 266"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
memx_memxoptions_memo_sbe_v1_10_a.version.dissect = function(buffer, offset, packet, parent)
  local length = memx_memxoptions_memo_sbe_v1_10_a.version.size
  local range = buffer(offset, length)
  local value = memx_memxoptions_memo_sbe_v1_10_a.version.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Memx MemxOptions Memo Sbe 1.10.a
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Mass Cancel Bulk Clear Lockout Accepted Message

memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockout_accepted_message = {}

-- Size: Mass Cancel Bulk Clear Lockout Accepted Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockout_accepted_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.clordid.size + 
  memx_memxoptions_memo_sbe_v1_10_a.sending_time.size

-- Display: Mass Cancel Bulk Clear Lockout Accepted Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockout_accepted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Bulk Clear Lockout Accepted Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockout_accepted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Bulk Clear Lockout Accepted Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockout_accepted_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.mass_cancel_bulk_clear_lockout_accepted_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockout_accepted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockout_accepted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockout_accepted_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Cancel Bulk Clear Lockout Reject Message

memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockout_reject_message = {}

-- Size: Mass Cancel Bulk Clear Lockout Reject Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockout_reject_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.clordid.size + 
  memx_memxoptions_memo_sbe_v1_10_a.rej_reason.size + 
  memx_memxoptions_memo_sbe_v1_10_a.sending_time.size

-- Display: Mass Cancel Bulk Clear Lockout Reject Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockout_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Bulk Clear Lockout Reject Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockout_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- Rej Reason: MassCancelClearLockoutRejCode
  index, rej_reason = memx_memxoptions_memo_sbe_v1_10_a.rej_reason.dissect(buffer, index, packet, parent)

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Bulk Clear Lockout Reject Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockout_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.mass_cancel_bulk_clear_lockout_reject_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockout_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockout_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockout_reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Cancel Clear Lockout Done Message

memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_done_message = {}

-- Size: Mass Cancel Clear Lockout Done Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_done_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.clordid.size + 
  memx_memxoptions_memo_sbe_v1_10_a.underlier.size + 
  memx_memxoptions_memo_sbe_v1_10_a.lockout_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.sending_time.size + 
  memx_memxoptions_memo_sbe_v1_10_a.transact_time.size

-- Display: Mass Cancel Clear Lockout Done Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_done_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Clear Lockout Done Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_done_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- Underlier: MassCancelRequestUnderlier
  index, underlier = memx_memxoptions_memo_sbe_v1_10_a.underlier.dissect(buffer, index, packet, parent)

  -- Lockout Id: uint64
  index, lockout_id = memx_memxoptions_memo_sbe_v1_10_a.lockout_id.dissect(buffer, index, packet, parent)

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestampNanos
  index, transact_time = memx_memxoptions_memo_sbe_v1_10_a.transact_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Clear Lockout Done Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_done_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.mass_cancel_clear_lockout_done_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_done_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_done_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_done_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Cancel Clear Lockout Reject Message

memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_reject_message = {}

-- Size: Mass Cancel Clear Lockout Reject Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_reject_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.clordid.size + 
  memx_memxoptions_memo_sbe_v1_10_a.underlier.size + 
  memx_memxoptions_memo_sbe_v1_10_a.lockout_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.rej_reason.size + 
  memx_memxoptions_memo_sbe_v1_10_a.sending_time.size

-- Display: Mass Cancel Clear Lockout Reject Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Clear Lockout Reject Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- Underlier: MassCancelRequestUnderlier
  index, underlier = memx_memxoptions_memo_sbe_v1_10_a.underlier.dissect(buffer, index, packet, parent)

  -- Lockout Id: uint64
  index, lockout_id = memx_memxoptions_memo_sbe_v1_10_a.lockout_id.dissect(buffer, index, packet, parent)

  -- Rej Reason: MassCancelClearLockoutRejCode
  index, rej_reason = memx_memxoptions_memo_sbe_v1_10_a.rej_reason.dissect(buffer, index, packet, parent)

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Clear Lockout Reject Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.mass_cancel_clear_lockout_reject_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- User Notification Message

memx_memxoptions_memo_sbe_v1_10_a.user_notification_message = {}

-- Size: User Notification Message
memx_memxoptions_memo_sbe_v1_10_a.user_notification_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.sending_time.size + 
  memx_memxoptions_memo_sbe_v1_10_a.user_status.size

-- Display: User Notification Message
memx_memxoptions_memo_sbe_v1_10_a.user_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Notification Message
memx_memxoptions_memo_sbe_v1_10_a.user_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  -- User Status: UserStatusType
  index, user_status = memx_memxoptions_memo_sbe_v1_10_a.user_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: User Notification Message
memx_memxoptions_memo_sbe_v1_10_a.user_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.user_notification_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.user_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.user_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.user_notification_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Nested Parties Group: Parties

memx_memxoptions_memo_sbe_v1_10_a.nested_parties_group = {}

-- Size: Nested Parties Group
memx_memxoptions_memo_sbe_v1_10_a.nested_parties_group.size =
  memx_memxoptions_memo_sbe_v1_10_a.nested_party_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.nested_party_id_source.size + 
  memx_memxoptions_memo_sbe_v1_10_a.nested_party_role.size

-- Display: Nested Parties Group
memx_memxoptions_memo_sbe_v1_10_a.nested_parties_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Nested Parties Group
memx_memxoptions_memo_sbe_v1_10_a.nested_parties_group.fields = function(buffer, offset, packet, parent, nested_parties_group_index)
  local index = offset

  -- Implicit Nested Parties Group Index
  if nested_parties_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.nested_parties_group_index, nested_parties_group_index)
    tree.set_generated(iteration)
  end

  -- Nested Party Id: AllocationInstructionAckNestedPartyID
  index, nested_party_id = memx_memxoptions_memo_sbe_v1_10_a.nested_party_id.dissect(buffer, index, packet, parent)

  -- Nested Party Id Source: char
  index, nested_party_id_source = memx_memxoptions_memo_sbe_v1_10_a.nested_party_id_source.dissect(buffer, index, packet, parent)

  -- Nested Party Role: PartyRoleType
  index, nested_party_role = memx_memxoptions_memo_sbe_v1_10_a.nested_party_role.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Nested Parties Group
memx_memxoptions_memo_sbe_v1_10_a.nested_parties_group.dissect = function(buffer, offset, packet, parent, nested_parties_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.nested_parties_group, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.nested_parties_group.fields(buffer, offset, packet, parent, nested_parties_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.nested_parties_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.nested_parties_group.fields(buffer, offset, packet, parent, nested_parties_group_index)
  end
end

-----------------------------------------------------------------------
-- Repeating Group Dimensions

memx_memxoptions_memo_sbe_v1_10_a.repeating_group_dimensions = {}

-- Size: Repeating Group Dimensions
memx_memxoptions_memo_sbe_v1_10_a.repeating_group_dimensions.size =
  memx_memxoptions_memo_sbe_v1_10_a.block_length_short.size + 
  memx_memxoptions_memo_sbe_v1_10_a.num_in_group.size

-- Display: Repeating Group Dimensions
memx_memxoptions_memo_sbe_v1_10_a.repeating_group_dimensions.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Repeating Group Dimensions
memx_memxoptions_memo_sbe_v1_10_a.repeating_group_dimensions.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length Short: uint8
  index, block_length_short = memx_memxoptions_memo_sbe_v1_10_a.block_length_short.dissect(buffer, index, packet, parent)

  -- Num In Group: uint8
  index, num_in_group = memx_memxoptions_memo_sbe_v1_10_a.num_in_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Repeating Group Dimensions
memx_memxoptions_memo_sbe_v1_10_a.repeating_group_dimensions.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.repeating_group_dimensions, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.repeating_group_dimensions.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.repeating_group_dimensions.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.repeating_group_dimensions.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Nested Parties Groups: Parties Block

memx_memxoptions_memo_sbe_v1_10_a.nested_parties_groups = {}

-- Calculate size of: Nested Parties Groups
memx_memxoptions_memo_sbe_v1_10_a.nested_parties_groups.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.repeating_group_dimensions.size

  -- Calculate field size from count
  local nested_parties_group_count = buffer(offset + index - 1, 1):uint()
  index = index + nested_parties_group_count * 18

  return index
end

-- Display: Nested Parties Groups
memx_memxoptions_memo_sbe_v1_10_a.nested_parties_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Nested Parties Groups
memx_memxoptions_memo_sbe_v1_10_a.nested_parties_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Repeating Group Dimensions: Struct of 2 fields
  index, repeating_group_dimensions = memx_memxoptions_memo_sbe_v1_10_a.repeating_group_dimensions.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Nested Parties Group
  for nested_parties_group_index = 1, num_in_group do
    index, nested_parties_group = memx_memxoptions_memo_sbe_v1_10_a.nested_parties_group.dissect(buffer, index, packet, parent, nested_parties_group_index)
  end

  return index
end

-- Dissect: Nested Parties Groups
memx_memxoptions_memo_sbe_v1_10_a.nested_parties_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.nested_parties_groups, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.nested_parties_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.nested_parties_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.nested_parties_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Reported Allocations Group: ReportedAllocations

memx_memxoptions_memo_sbe_v1_10_a.reported_allocations_group = {}

-- Calculate size of: Reported Allocations Group
memx_memxoptions_memo_sbe_v1_10_a.reported_allocations_group.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.alloc_qty.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.alloc_position_effect.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.trading_capacity_optional.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.alloc_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.nested_parties_groups.size(buffer, offset + index)

  return index
end

-- Display: Reported Allocations Group
memx_memxoptions_memo_sbe_v1_10_a.reported_allocations_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reported Allocations Group
memx_memxoptions_memo_sbe_v1_10_a.reported_allocations_group.fields = function(buffer, offset, packet, parent, reported_allocations_group_index)
  local index = offset

  -- Implicit Reported Allocations Group Index
  if reported_allocations_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.reported_allocations_group_index, reported_allocations_group_index)
    tree.set_generated(iteration)
  end

  -- Alloc Qty: uint32
  index, alloc_qty = memx_memxoptions_memo_sbe_v1_10_a.alloc_qty.dissect(buffer, index, packet, parent)

  -- Alloc Position Effect: PositionEffectType
  index, alloc_position_effect = memx_memxoptions_memo_sbe_v1_10_a.alloc_position_effect.dissect(buffer, index, packet, parent)

  -- Trading Capacity Optional: TradingCapacityType
  index, trading_capacity_optional = memx_memxoptions_memo_sbe_v1_10_a.trading_capacity_optional.dissect(buffer, index, packet, parent)

  -- Alloc Id: AllocationInstructionAckAllocID
  index, alloc_id = memx_memxoptions_memo_sbe_v1_10_a.alloc_id.dissect(buffer, index, packet, parent)

  -- Nested Parties Groups: Struct of 2 fields
  index, nested_parties_groups = memx_memxoptions_memo_sbe_v1_10_a.nested_parties_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reported Allocations Group
memx_memxoptions_memo_sbe_v1_10_a.reported_allocations_group.dissect = function(buffer, offset, packet, parent, reported_allocations_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.reported_allocations_group, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.reported_allocations_group.fields(buffer, offset, packet, parent, reported_allocations_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.reported_allocations_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.reported_allocations_group.fields(buffer, offset, packet, parent, reported_allocations_group_index)
  end
end

-----------------------------------------------------------------------
-- Reported Allocations Groups: ReportedAllocations Block

memx_memxoptions_memo_sbe_v1_10_a.reported_allocations_groups = {}

-- Calculate size of: Reported Allocations Groups
memx_memxoptions_memo_sbe_v1_10_a.reported_allocations_groups.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.repeating_group_dimensions.size

  -- Calculate field size from count
  local reported_allocations_group_count = buffer(offset + index - 1, 1):uint()
  for i = 1, reported_allocations_group_count do
    index = index + memx_memxoptions_memo_sbe_v1_10_a.reported_allocations_group.size(buffer, offset + index)
  end
  return index
end

-- Display: Reported Allocations Groups
memx_memxoptions_memo_sbe_v1_10_a.reported_allocations_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reported Allocations Groups
memx_memxoptions_memo_sbe_v1_10_a.reported_allocations_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Repeating Group Dimensions: Struct of 2 fields
  index, repeating_group_dimensions = memx_memxoptions_memo_sbe_v1_10_a.repeating_group_dimensions.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Reported Allocations Group
  for reported_allocations_group_index = 1, num_in_group do
    index, reported_allocations_group = memx_memxoptions_memo_sbe_v1_10_a.reported_allocations_group.dissect(buffer, index, packet, parent, reported_allocations_group_index)
  end

  return index
end

-- Dissect: Reported Allocations Groups
memx_memxoptions_memo_sbe_v1_10_a.reported_allocations_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.reported_allocations_groups, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.reported_allocations_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.reported_allocations_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.reported_allocations_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Allocations Group: ExecutionAllocations

memx_memxoptions_memo_sbe_v1_10_a.execution_allocations_group = {}

-- Size: Execution Allocations Group
memx_memxoptions_memo_sbe_v1_10_a.execution_allocations_group.size =
  memx_memxoptions_memo_sbe_v1_10_a.trade_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.last_qty.size + 
  memx_memxoptions_memo_sbe_v1_10_a.last_px.size

-- Display: Execution Allocations Group
memx_memxoptions_memo_sbe_v1_10_a.execution_allocations_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Allocations Group
memx_memxoptions_memo_sbe_v1_10_a.execution_allocations_group.fields = function(buffer, offset, packet, parent, execution_allocations_group_index)
  local index = offset

  -- Implicit Execution Allocations Group Index
  if execution_allocations_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_allocations_group_index, execution_allocations_group_index)
    tree.set_generated(iteration)
  end

  -- Trade Id: uint64
  index, trade_id = memx_memxoptions_memo_sbe_v1_10_a.trade_id.dissect(buffer, index, packet, parent)

  -- Last Qty: uint32
  index, last_qty = memx_memxoptions_memo_sbe_v1_10_a.last_qty.dissect(buffer, index, packet, parent)

  -- Last Px: PriceType
  index, last_px = memx_memxoptions_memo_sbe_v1_10_a.last_px.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Allocations Group
memx_memxoptions_memo_sbe_v1_10_a.execution_allocations_group.dissect = function(buffer, offset, packet, parent, execution_allocations_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_allocations_group, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.execution_allocations_group.fields(buffer, offset, packet, parent, execution_allocations_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.execution_allocations_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.execution_allocations_group.fields(buffer, offset, packet, parent, execution_allocations_group_index)
  end
end

-----------------------------------------------------------------------
-- Execution Allocations Groups: ExecutionAllocations Block

memx_memxoptions_memo_sbe_v1_10_a.execution_allocations_groups = {}

-- Calculate size of: Execution Allocations Groups
memx_memxoptions_memo_sbe_v1_10_a.execution_allocations_groups.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.repeating_group_dimensions.size

  -- Calculate field size from count
  local execution_allocations_group_count = buffer(offset + index - 1, 1):uint()
  index = index + execution_allocations_group_count * 20

  return index
end

-- Display: Execution Allocations Groups
memx_memxoptions_memo_sbe_v1_10_a.execution_allocations_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Allocations Groups
memx_memxoptions_memo_sbe_v1_10_a.execution_allocations_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Repeating Group Dimensions: Struct of 2 fields
  index, repeating_group_dimensions = memx_memxoptions_memo_sbe_v1_10_a.repeating_group_dimensions.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Execution Allocations Group
  for execution_allocations_group_index = 1, num_in_group do
    index, execution_allocations_group = memx_memxoptions_memo_sbe_v1_10_a.execution_allocations_group.dissect(buffer, index, packet, parent, execution_allocations_group_index)
  end

  return index
end

-- Dissect: Execution Allocations Groups
memx_memxoptions_memo_sbe_v1_10_a.execution_allocations_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_allocations_groups, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.execution_allocations_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.execution_allocations_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.execution_allocations_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Allocation Instruction Alert Message

memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_alert_message = {}

-- Calculate size of: Allocation Instruction Alert Message
memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_alert_message.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.sending_time.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.alloc_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.alloc_type.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.alloc_trans_type.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.ref_alloc_id_optional.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.alloc_canc_replace_reason.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.side.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.security_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.trade_date.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.execution_allocations_groups.size(buffer, offset + index)

  index = index + memx_memxoptions_memo_sbe_v1_10_a.reported_allocations_groups.size(buffer, offset + index)

  return index
end

-- Display: Allocation Instruction Alert Message
memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_alert_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Allocation Instruction Alert Message
memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_alert_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  -- Alloc Id: AllocationInstructionAckAllocID
  index, alloc_id = memx_memxoptions_memo_sbe_v1_10_a.alloc_id.dissect(buffer, index, packet, parent)

  -- Alloc Type: AllocType
  index, alloc_type = memx_memxoptions_memo_sbe_v1_10_a.alloc_type.dissect(buffer, index, packet, parent)

  -- Alloc Trans Type: AllocTransType
  index, alloc_trans_type = memx_memxoptions_memo_sbe_v1_10_a.alloc_trans_type.dissect(buffer, index, packet, parent)

  -- Ref Alloc Id Optional: AllocationInstructionAckRefAllocID
  index, ref_alloc_id_optional = memx_memxoptions_memo_sbe_v1_10_a.ref_alloc_id_optional.dissect(buffer, index, packet, parent)

  -- Alloc Canc Replace Reason: AllocCancReplaceReasonType
  index, alloc_canc_replace_reason = memx_memxoptions_memo_sbe_v1_10_a.alloc_canc_replace_reason.dissect(buffer, index, packet, parent)

  -- Side: SideType
  index, side = memx_memxoptions_memo_sbe_v1_10_a.side.dissect(buffer, index, packet, parent)

  -- Security Id: AllocationInstructionOptionsSecurityID
  index, security_id = memx_memxoptions_memo_sbe_v1_10_a.security_id.dissect(buffer, index, packet, parent)

  -- Trade Date: AllocationInstructionAlertTradeDate
  index, trade_date = memx_memxoptions_memo_sbe_v1_10_a.trade_date.dissect(buffer, index, packet, parent)

  -- Execution Allocations Groups: Struct of 2 fields
  index, execution_allocations_groups = memx_memxoptions_memo_sbe_v1_10_a.execution_allocations_groups.dissect(buffer, index, packet, parent)

  -- Reported Allocations Groups: Struct of 2 fields
  index, reported_allocations_groups = memx_memxoptions_memo_sbe_v1_10_a.reported_allocations_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Allocation Instruction Alert Message
memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_alert_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.allocation_instruction_alert_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_alert_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_alert_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_alert_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Allocation Instruction Ack Message

memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_ack_message = {}

-- Calculate size of: Allocation Instruction Ack Message
memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_ack_message.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.sending_time.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.alloc_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.alloc_type.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.alloc_trans_type.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.secondary_alloc_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.ref_alloc_id_optional.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.alloc_status.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.alloc_rej_code.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.reported_allocations_groups.size(buffer, offset + index)

  return index
end

-- Display: Allocation Instruction Ack Message
memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_ack_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Allocation Instruction Ack Message
memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_ack_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  -- Alloc Id: AllocationInstructionAckAllocID
  index, alloc_id = memx_memxoptions_memo_sbe_v1_10_a.alloc_id.dissect(buffer, index, packet, parent)

  -- Alloc Type: AllocType
  index, alloc_type = memx_memxoptions_memo_sbe_v1_10_a.alloc_type.dissect(buffer, index, packet, parent)

  -- Alloc Trans Type: AllocTransType
  index, alloc_trans_type = memx_memxoptions_memo_sbe_v1_10_a.alloc_trans_type.dissect(buffer, index, packet, parent)

  -- Secondary Alloc Id: AllocationInstructionAckSecondaryAllocID
  index, secondary_alloc_id = memx_memxoptions_memo_sbe_v1_10_a.secondary_alloc_id.dissect(buffer, index, packet, parent)

  -- Ref Alloc Id Optional: AllocationInstructionAckRefAllocID
  index, ref_alloc_id_optional = memx_memxoptions_memo_sbe_v1_10_a.ref_alloc_id_optional.dissect(buffer, index, packet, parent)

  -- Alloc Status: AllocStatusType
  index, alloc_status = memx_memxoptions_memo_sbe_v1_10_a.alloc_status.dissect(buffer, index, packet, parent)

  -- Alloc Rej Code: AllocRejCodeType
  index, alloc_rej_code = memx_memxoptions_memo_sbe_v1_10_a.alloc_rej_code.dissect(buffer, index, packet, parent)

  -- Reported Allocations Groups: Struct of 2 fields
  index, reported_allocations_groups = memx_memxoptions_memo_sbe_v1_10_a.reported_allocations_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Allocation Instruction Ack Message
memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_ack_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.allocation_instruction_ack_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_ack_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_ack_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_ack_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Cancel Reject Message

memx_memxoptions_memo_sbe_v1_10_a.order_cancel_reject_message = {}

-- Size: Order Cancel Reject Message
memx_memxoptions_memo_sbe_v1_10_a.order_cancel_reject_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.clordid.size + 
  memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.size + 
  memx_memxoptions_memo_sbe_v1_10_a.cxl_rej_response_to.size + 
  memx_memxoptions_memo_sbe_v1_10_a.cxl_rej_reason.size + 
  memx_memxoptions_memo_sbe_v1_10_a.options_security_id_optional.size + 
  memx_memxoptions_memo_sbe_v1_10_a.side_optional.size + 
  memx_memxoptions_memo_sbe_v1_10_a.sending_time.size

-- Display: Order Cancel Reject Message
memx_memxoptions_memo_sbe_v1_10_a.order_cancel_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Reject Message
memx_memxoptions_memo_sbe_v1_10_a.order_cancel_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- List Seq No: uint8
  index, list_seq_no = memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.dissect(buffer, index, packet, parent)

  -- Cxl Rej Response To: CxlRejResponseToType
  index, cxl_rej_response_to = memx_memxoptions_memo_sbe_v1_10_a.cxl_rej_response_to.dissect(buffer, index, packet, parent)

  -- Cxl Rej Reason: CxlRejReasonCode
  index, cxl_rej_reason = memx_memxoptions_memo_sbe_v1_10_a.cxl_rej_reason.dissect(buffer, index, packet, parent)

  -- Options Security Id Optional: MassCancelRejectOptionsSecurityID
  index, options_security_id_optional = memx_memxoptions_memo_sbe_v1_10_a.options_security_id_optional.dissect(buffer, index, packet, parent)

  -- Side Optional: SideType
  index, side_optional = memx_memxoptions_memo_sbe_v1_10_a.side_optional.dissect(buffer, index, packet, parent)

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Reject Message
memx_memxoptions_memo_sbe_v1_10_a.order_cancel_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.order_cancel_reject_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.order_cancel_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.order_cancel_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.order_cancel_reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Cancel Done Message

memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_done_message = {}

-- Size: Mass Cancel Done Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_done_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.clordid.size + 
  memx_memxoptions_memo_sbe_v1_10_a.total_affected_orders.size + 
  memx_memxoptions_memo_sbe_v1_10_a.sending_time.size + 
  memx_memxoptions_memo_sbe_v1_10_a.transact_time.size

-- Display: Mass Cancel Done Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_done_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Done Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_done_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- Total Affected Orders: uint32
  index, total_affected_orders = memx_memxoptions_memo_sbe_v1_10_a.total_affected_orders.dissect(buffer, index, packet, parent)

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestampNanos
  index, transact_time = memx_memxoptions_memo_sbe_v1_10_a.transact_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Done Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_done_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.mass_cancel_done_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_done_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_done_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_done_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Cancel Inst: MassCancelInstType bit set

memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_inst = {}

-- Size: Mass Cancel Inst
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_inst.size = 1

-- Parse: Mass Cancel Inst
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_inst.parse = TvbRange.le_uint

-- Display: Mass Cancel Inst
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_inst.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Lockout flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Lockout"
  end
  -- Is Send Cancels flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Send Cancels"
  end
  -- Is Cancel Orders From This Port Only flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Cancel Orders From This Port Only"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Mass Cancel Inst
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_inst.bits = function(range, value, packet, parent)

  -- Lockout: 1 Bit
  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.lockout, range, value)

  -- Send Cancels: 1 Bit
  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.send_cancels, range, value)

  -- Cancel Orders From This Port Only: 1 Bit
  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.cancel_orders_from_this_port_only, range, value)

  -- Reserved 4 To 8: 5 Bit
  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.reserved_4_to_8, range, value)
end

-- Dissect: Mass Cancel Inst
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_inst.dissect = function(buffer, offset, packet, parent)
  local size = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_inst.size
  local range = buffer(offset, size)
  local value = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_inst.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_inst.display(range, value, packet, parent)
  local element = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.mass_cancel_inst, range, display)

  if show.structs then
    memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_inst.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Mass Cancel Reject Message

memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_reject_message = {}

-- Size: Mass Cancel Reject Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_reject_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.clordid.size + 
  memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_reject_reason.size + 
  memx_memxoptions_memo_sbe_v1_10_a.efid_optional.size + 
  memx_memxoptions_memo_sbe_v1_10_a.underlying_or_series_optional.size + 
  memx_memxoptions_memo_sbe_v1_10_a.underlier_optional.size + 
  memx_memxoptions_memo_sbe_v1_10_a.options_security_id_optional.size + 
  memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_inst.size + 
  memx_memxoptions_memo_sbe_v1_10_a.sending_time.size

-- Display: Mass Cancel Reject Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Reject Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- Mass Cancel Reject Reason: MassCxlRejReasonCode
  index, mass_cancel_reject_reason = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_reject_reason.dissect(buffer, index, packet, parent)

  -- Efid Optional: MassCancelRejectEFID
  index, efid_optional = memx_memxoptions_memo_sbe_v1_10_a.efid_optional.dissect(buffer, index, packet, parent)

  -- Underlying Or Series Optional: UnderlyingOrSeriesType
  index, underlying_or_series_optional = memx_memxoptions_memo_sbe_v1_10_a.underlying_or_series_optional.dissect(buffer, index, packet, parent)

  -- Underlier Optional: MassCancelRejectUnderlier
  index, underlier_optional = memx_memxoptions_memo_sbe_v1_10_a.underlier_optional.dissect(buffer, index, packet, parent)

  -- Options Security Id Optional: MassCancelRejectOptionsSecurityID
  index, options_security_id_optional = memx_memxoptions_memo_sbe_v1_10_a.options_security_id_optional.dissect(buffer, index, packet, parent)

  -- Cancel Group Id: uint16
  index, cancel_group_id = memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.dissect(buffer, index, packet, parent)

  -- Mass Cancel Inst: Struct of 4 fields
  index, mass_cancel_inst = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_inst.dissect(buffer, index, packet, parent)

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Reject Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.mass_cancel_reject_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Pending Mass Cancel Message

memx_memxoptions_memo_sbe_v1_10_a.pending_mass_cancel_message = {}

-- Size: Pending Mass Cancel Message
memx_memxoptions_memo_sbe_v1_10_a.pending_mass_cancel_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.clordid.size + 
  memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_inst.size + 
  memx_memxoptions_memo_sbe_v1_10_a.lockout_id_optional.size + 
  memx_memxoptions_memo_sbe_v1_10_a.efid_optional.size + 
  memx_memxoptions_memo_sbe_v1_10_a.underlying_or_series.size + 
  memx_memxoptions_memo_sbe_v1_10_a.underlier.size + 
  memx_memxoptions_memo_sbe_v1_10_a.options_security_id_optional.size + 
  memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.sending_time.size

-- Display: Pending Mass Cancel Message
memx_memxoptions_memo_sbe_v1_10_a.pending_mass_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Pending Mass Cancel Message
memx_memxoptions_memo_sbe_v1_10_a.pending_mass_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- Mass Cancel Inst: Struct of 4 fields
  index, mass_cancel_inst = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_inst.dissect(buffer, index, packet, parent)

  -- Lockout Id Optional: uint64
  index, lockout_id_optional = memx_memxoptions_memo_sbe_v1_10_a.lockout_id_optional.dissect(buffer, index, packet, parent)

  -- Efid Optional: MassCancelRejectEFID
  index, efid_optional = memx_memxoptions_memo_sbe_v1_10_a.efid_optional.dissect(buffer, index, packet, parent)

  -- Underlying Or Series: UnderlyingOrSeriesType
  index, underlying_or_series = memx_memxoptions_memo_sbe_v1_10_a.underlying_or_series.dissect(buffer, index, packet, parent)

  -- Underlier: MassCancelRequestUnderlier
  index, underlier = memx_memxoptions_memo_sbe_v1_10_a.underlier.dissect(buffer, index, packet, parent)

  -- Options Security Id Optional: MassCancelRejectOptionsSecurityID
  index, options_security_id_optional = memx_memxoptions_memo_sbe_v1_10_a.options_security_id_optional.dissect(buffer, index, packet, parent)

  -- Cancel Group Id: uint16
  index, cancel_group_id = memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.dissect(buffer, index, packet, parent)

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Pending Mass Cancel Message
memx_memxoptions_memo_sbe_v1_10_a.pending_mass_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.pending_mass_cancel_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.pending_mass_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.pending_mass_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.pending_mass_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Report Restatement Message: ExecutionReport_RestatementMessage

memx_memxoptions_memo_sbe_v1_10_a.execution_report_restatement_message = {}

-- Size: Execution Report Restatement Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_restatement_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.order_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.clordid.size + 
  memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.size + 
  memx_memxoptions_memo_sbe_v1_10_a.exec_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.ord_status.size + 
  memx_memxoptions_memo_sbe_v1_10_a.security_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.exec_restatement_reason.size + 
  memx_memxoptions_memo_sbe_v1_10_a.extended_restatement_reason.size + 
  memx_memxoptions_memo_sbe_v1_10_a.side.size + 
  memx_memxoptions_memo_sbe_v1_10_a.last_px.size + 
  memx_memxoptions_memo_sbe_v1_10_a.last_qty_optional.size + 
  memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.size + 
  memx_memxoptions_memo_sbe_v1_10_a.cum_qty.size + 
  memx_memxoptions_memo_sbe_v1_10_a.sending_time.size + 
  memx_memxoptions_memo_sbe_v1_10_a.transact_time.size

-- Display: Execution Report Restatement Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_restatement_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Restatement Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_restatement_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: uint64
  index, order_id = memx_memxoptions_memo_sbe_v1_10_a.order_id.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- List Seq No: uint8
  index, list_seq_no = memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.dissect(buffer, index, packet, parent)

  -- Exec Id: uint64
  index, exec_id = memx_memxoptions_memo_sbe_v1_10_a.exec_id.dissect(buffer, index, packet, parent)

  -- Ord Status: OrdStatusType
  index, ord_status = memx_memxoptions_memo_sbe_v1_10_a.ord_status.dissect(buffer, index, packet, parent)

  -- Security Id: AllocationInstructionOptionsSecurityID
  index, security_id = memx_memxoptions_memo_sbe_v1_10_a.security_id.dissect(buffer, index, packet, parent)

  -- Exec Restatement Reason: ExecRestatementType
  index, exec_restatement_reason = memx_memxoptions_memo_sbe_v1_10_a.exec_restatement_reason.dissect(buffer, index, packet, parent)

  -- Extended Restatement Reason: ExtendedRestatementReasonType
  index, extended_restatement_reason = memx_memxoptions_memo_sbe_v1_10_a.extended_restatement_reason.dissect(buffer, index, packet, parent)

  -- Side: SideType
  index, side = memx_memxoptions_memo_sbe_v1_10_a.side.dissect(buffer, index, packet, parent)

  -- Last Px: PriceType
  index, last_px = memx_memxoptions_memo_sbe_v1_10_a.last_px.dissect(buffer, index, packet, parent)

  -- Last Qty Optional: uint32
  index, last_qty_optional = memx_memxoptions_memo_sbe_v1_10_a.last_qty_optional.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint32
  index, leaves_qty = memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: uint32
  index, cum_qty = memx_memxoptions_memo_sbe_v1_10_a.cum_qty.dissect(buffer, index, packet, parent)

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestampNanos
  index, transact_time = memx_memxoptions_memo_sbe_v1_10_a.transact_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Restatement Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_restatement_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_report_restatement_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.execution_report_restatement_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.execution_report_restatement_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.execution_report_restatement_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Report Trade Break Message: ExecutionReport_TradeBreakMessage

memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_break_message = {}

-- Size: Execution Report Trade Break Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_break_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.order_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.clordid.size + 
  memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.size + 
  memx_memxoptions_memo_sbe_v1_10_a.trd_match_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.exec_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.exec_ref_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.ord_status.size + 
  memx_memxoptions_memo_sbe_v1_10_a.security_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.side.size + 
  memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.size + 
  memx_memxoptions_memo_sbe_v1_10_a.cum_qty.size + 
  memx_memxoptions_memo_sbe_v1_10_a.sending_time.size

-- Display: Execution Report Trade Break Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_break_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Trade Break Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_break_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: uint64
  index, order_id = memx_memxoptions_memo_sbe_v1_10_a.order_id.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- List Seq No: uint8
  index, list_seq_no = memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.dissect(buffer, index, packet, parent)

  -- Trd Match Id: uint64
  index, trd_match_id = memx_memxoptions_memo_sbe_v1_10_a.trd_match_id.dissect(buffer, index, packet, parent)

  -- Exec Id: uint64
  index, exec_id = memx_memxoptions_memo_sbe_v1_10_a.exec_id.dissect(buffer, index, packet, parent)

  -- Exec Ref Id: uint64
  index, exec_ref_id = memx_memxoptions_memo_sbe_v1_10_a.exec_ref_id.dissect(buffer, index, packet, parent)

  -- Ord Status: OrdStatusType
  index, ord_status = memx_memxoptions_memo_sbe_v1_10_a.ord_status.dissect(buffer, index, packet, parent)

  -- Security Id: AllocationInstructionOptionsSecurityID
  index, security_id = memx_memxoptions_memo_sbe_v1_10_a.security_id.dissect(buffer, index, packet, parent)

  -- Side: SideType
  index, side = memx_memxoptions_memo_sbe_v1_10_a.side.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint32
  index, leaves_qty = memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: uint32
  index, cum_qty = memx_memxoptions_memo_sbe_v1_10_a.cum_qty.dissect(buffer, index, packet, parent)

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Trade Break Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_break_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_report_trade_break_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_break_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_break_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_break_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Report Trade Correction Message: ExecutionReport_TradeCorrectionMessage

memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_correction_message = {}

-- Size: Execution Report Trade Correction Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_correction_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.order_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.clordid.size + 
  memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.size + 
  memx_memxoptions_memo_sbe_v1_10_a.trd_match_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.exec_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.exec_ref_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.ord_status.size + 
  memx_memxoptions_memo_sbe_v1_10_a.security_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.side.size + 
  memx_memxoptions_memo_sbe_v1_10_a.last_qty.size + 
  memx_memxoptions_memo_sbe_v1_10_a.last_px.size + 
  memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.size + 
  memx_memxoptions_memo_sbe_v1_10_a.cum_qty.size + 
  memx_memxoptions_memo_sbe_v1_10_a.sending_time.size

-- Display: Execution Report Trade Correction Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Trade Correction Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: uint64
  index, order_id = memx_memxoptions_memo_sbe_v1_10_a.order_id.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- List Seq No: uint8
  index, list_seq_no = memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.dissect(buffer, index, packet, parent)

  -- Trd Match Id: uint64
  index, trd_match_id = memx_memxoptions_memo_sbe_v1_10_a.trd_match_id.dissect(buffer, index, packet, parent)

  -- Exec Id: uint64
  index, exec_id = memx_memxoptions_memo_sbe_v1_10_a.exec_id.dissect(buffer, index, packet, parent)

  -- Exec Ref Id: uint64
  index, exec_ref_id = memx_memxoptions_memo_sbe_v1_10_a.exec_ref_id.dissect(buffer, index, packet, parent)

  -- Ord Status: OrdStatusType
  index, ord_status = memx_memxoptions_memo_sbe_v1_10_a.ord_status.dissect(buffer, index, packet, parent)

  -- Security Id: AllocationInstructionOptionsSecurityID
  index, security_id = memx_memxoptions_memo_sbe_v1_10_a.security_id.dissect(buffer, index, packet, parent)

  -- Side: SideType
  index, side = memx_memxoptions_memo_sbe_v1_10_a.side.dissect(buffer, index, packet, parent)

  -- Last Qty: uint32
  index, last_qty = memx_memxoptions_memo_sbe_v1_10_a.last_qty.dissect(buffer, index, packet, parent)

  -- Last Px: PriceType
  index, last_px = memx_memxoptions_memo_sbe_v1_10_a.last_px.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint32
  index, leaves_qty = memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: uint32
  index, cum_qty = memx_memxoptions_memo_sbe_v1_10_a.cum_qty.dissect(buffer, index, packet, parent)

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Trade Correction Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_report_trade_correction_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Report Replaced Message: ExecutionReport_ReplacedMessage

memx_memxoptions_memo_sbe_v1_10_a.execution_report_replaced_message = {}

-- Size: Execution Report Replaced Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_replaced_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.order_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.clordid.size + 
  memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.size + 
  memx_memxoptions_memo_sbe_v1_10_a.origclordid.size + 
  memx_memxoptions_memo_sbe_v1_10_a.exec_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.ord_status.size + 
  memx_memxoptions_memo_sbe_v1_10_a.security_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.side.size + 
  memx_memxoptions_memo_sbe_v1_10_a.order_qty.size + 
  memx_memxoptions_memo_sbe_v1_10_a.ord_type.size + 
  memx_memxoptions_memo_sbe_v1_10_a.price_optional.size + 
  memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.size + 
  memx_memxoptions_memo_sbe_v1_10_a.cum_qty.size + 
  memx_memxoptions_memo_sbe_v1_10_a.sending_time.size + 
  memx_memxoptions_memo_sbe_v1_10_a.transact_time.size + 
  memx_memxoptions_memo_sbe_v1_10_a.orig_list_seq_no.size

-- Display: Execution Report Replaced Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_replaced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Replaced Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_replaced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: uint64
  index, order_id = memx_memxoptions_memo_sbe_v1_10_a.order_id.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- List Seq No: uint8
  index, list_seq_no = memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.dissect(buffer, index, packet, parent)

  -- OrigClOrdId: ExecutionReport_PendingCancelOrigClOrdID
  index, origclordid = memx_memxoptions_memo_sbe_v1_10_a.origclordid.dissect(buffer, index, packet, parent)

  -- Exec Id: uint64
  index, exec_id = memx_memxoptions_memo_sbe_v1_10_a.exec_id.dissect(buffer, index, packet, parent)

  -- Ord Status: OrdStatusType
  index, ord_status = memx_memxoptions_memo_sbe_v1_10_a.ord_status.dissect(buffer, index, packet, parent)

  -- Security Id: AllocationInstructionOptionsSecurityID
  index, security_id = memx_memxoptions_memo_sbe_v1_10_a.security_id.dissect(buffer, index, packet, parent)

  -- Side: SideType
  index, side = memx_memxoptions_memo_sbe_v1_10_a.side.dissect(buffer, index, packet, parent)

  -- Order Qty: uint32
  index, order_qty = memx_memxoptions_memo_sbe_v1_10_a.order_qty.dissect(buffer, index, packet, parent)

  -- Ord Type: OrdType
  index, ord_type = memx_memxoptions_memo_sbe_v1_10_a.ord_type.dissect(buffer, index, packet, parent)

  -- Price Optional: PriceType
  index, price_optional = memx_memxoptions_memo_sbe_v1_10_a.price_optional.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint32
  index, leaves_qty = memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: uint32
  index, cum_qty = memx_memxoptions_memo_sbe_v1_10_a.cum_qty.dissect(buffer, index, packet, parent)

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestampNanos
  index, transact_time = memx_memxoptions_memo_sbe_v1_10_a.transact_time.dissect(buffer, index, packet, parent)

  -- Orig List Seq No: uint8
  index, orig_list_seq_no = memx_memxoptions_memo_sbe_v1_10_a.orig_list_seq_no.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Replaced Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_replaced_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_report_replaced_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.execution_report_replaced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.execution_report_replaced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.execution_report_replaced_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Report Pending Replace Message: ExecutionReport_PendingReplaceMessage

memx_memxoptions_memo_sbe_v1_10_a.execution_report_pending_replace_message = {}

-- Size: Execution Report Pending Replace Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_pending_replace_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.order_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.clordid.size + 
  memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.size + 
  memx_memxoptions_memo_sbe_v1_10_a.origclordid.size + 
  memx_memxoptions_memo_sbe_v1_10_a.exec_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.ord_status.size + 
  memx_memxoptions_memo_sbe_v1_10_a.security_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.side.size + 
  memx_memxoptions_memo_sbe_v1_10_a.order_qty.size + 
  memx_memxoptions_memo_sbe_v1_10_a.ord_type.size + 
  memx_memxoptions_memo_sbe_v1_10_a.price_optional.size + 
  memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.size + 
  memx_memxoptions_memo_sbe_v1_10_a.cum_qty.size + 
  memx_memxoptions_memo_sbe_v1_10_a.sending_time.size

-- Display: Execution Report Pending Replace Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_pending_replace_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Pending Replace Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_pending_replace_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: uint64
  index, order_id = memx_memxoptions_memo_sbe_v1_10_a.order_id.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- List Seq No: uint8
  index, list_seq_no = memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.dissect(buffer, index, packet, parent)

  -- OrigClOrdId: ExecutionReport_PendingCancelOrigClOrdID
  index, origclordid = memx_memxoptions_memo_sbe_v1_10_a.origclordid.dissect(buffer, index, packet, parent)

  -- Exec Id: uint64
  index, exec_id = memx_memxoptions_memo_sbe_v1_10_a.exec_id.dissect(buffer, index, packet, parent)

  -- Ord Status: OrdStatusType
  index, ord_status = memx_memxoptions_memo_sbe_v1_10_a.ord_status.dissect(buffer, index, packet, parent)

  -- Security Id: AllocationInstructionOptionsSecurityID
  index, security_id = memx_memxoptions_memo_sbe_v1_10_a.security_id.dissect(buffer, index, packet, parent)

  -- Side: SideType
  index, side = memx_memxoptions_memo_sbe_v1_10_a.side.dissect(buffer, index, packet, parent)

  -- Order Qty: uint32
  index, order_qty = memx_memxoptions_memo_sbe_v1_10_a.order_qty.dissect(buffer, index, packet, parent)

  -- Ord Type: OrdType
  index, ord_type = memx_memxoptions_memo_sbe_v1_10_a.ord_type.dissect(buffer, index, packet, parent)

  -- Price Optional: PriceType
  index, price_optional = memx_memxoptions_memo_sbe_v1_10_a.price_optional.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint32
  index, leaves_qty = memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: uint32
  index, cum_qty = memx_memxoptions_memo_sbe_v1_10_a.cum_qty.dissect(buffer, index, packet, parent)

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Pending Replace Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_pending_replace_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_report_pending_replace_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.execution_report_pending_replace_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.execution_report_pending_replace_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.execution_report_pending_replace_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Report Canceled Message: ExecutionReport_CanceledMessage

memx_memxoptions_memo_sbe_v1_10_a.execution_report_canceled_message = {}

-- Size: Execution Report Canceled Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_canceled_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.order_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.clordid.size + 
  memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.size + 
  memx_memxoptions_memo_sbe_v1_10_a.origclordid_optional.size + 
  memx_memxoptions_memo_sbe_v1_10_a.exec_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.ord_status.size + 
  memx_memxoptions_memo_sbe_v1_10_a.cancel_reason.size + 
  memx_memxoptions_memo_sbe_v1_10_a.security_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.side_optional.size + 
  memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.size + 
  memx_memxoptions_memo_sbe_v1_10_a.cum_qty.size + 
  memx_memxoptions_memo_sbe_v1_10_a.sending_time.size + 
  memx_memxoptions_memo_sbe_v1_10_a.transact_time.size + 
  memx_memxoptions_memo_sbe_v1_10_a.orig_list_seq_no.size

-- Display: Execution Report Canceled Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_canceled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Canceled Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_canceled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: uint64
  index, order_id = memx_memxoptions_memo_sbe_v1_10_a.order_id.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- List Seq No: uint8
  index, list_seq_no = memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.dissect(buffer, index, packet, parent)

  -- OrigClOrdId Optional: ExecutionReport_CanceledOrigClOrdID
  index, origclordid_optional = memx_memxoptions_memo_sbe_v1_10_a.origclordid_optional.dissect(buffer, index, packet, parent)

  -- Exec Id: uint64
  index, exec_id = memx_memxoptions_memo_sbe_v1_10_a.exec_id.dissect(buffer, index, packet, parent)

  -- Ord Status: OrdStatusType
  index, ord_status = memx_memxoptions_memo_sbe_v1_10_a.ord_status.dissect(buffer, index, packet, parent)

  -- Cancel Reason: CancelReasonCode
  index, cancel_reason = memx_memxoptions_memo_sbe_v1_10_a.cancel_reason.dissect(buffer, index, packet, parent)

  -- Security Id: AllocationInstructionOptionsSecurityID
  index, security_id = memx_memxoptions_memo_sbe_v1_10_a.security_id.dissect(buffer, index, packet, parent)

  -- Side Optional: SideType
  index, side_optional = memx_memxoptions_memo_sbe_v1_10_a.side_optional.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint32
  index, leaves_qty = memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: uint32
  index, cum_qty = memx_memxoptions_memo_sbe_v1_10_a.cum_qty.dissect(buffer, index, packet, parent)

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestampNanos
  index, transact_time = memx_memxoptions_memo_sbe_v1_10_a.transact_time.dissect(buffer, index, packet, parent)

  -- Orig List Seq No: uint8
  index, orig_list_seq_no = memx_memxoptions_memo_sbe_v1_10_a.orig_list_seq_no.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Canceled Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_canceled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_report_canceled_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.execution_report_canceled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.execution_report_canceled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.execution_report_canceled_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Report Pending Cancel Message: ExecutionReport_PendingCancelMessage

memx_memxoptions_memo_sbe_v1_10_a.execution_report_pending_cancel_message = {}

-- Size: Execution Report Pending Cancel Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_pending_cancel_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.order_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.clordid.size + 
  memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.size + 
  memx_memxoptions_memo_sbe_v1_10_a.origclordid.size + 
  memx_memxoptions_memo_sbe_v1_10_a.ord_status.size + 
  memx_memxoptions_memo_sbe_v1_10_a.security_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.side_optional.size + 
  memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.size + 
  memx_memxoptions_memo_sbe_v1_10_a.cum_qty.size + 
  memx_memxoptions_memo_sbe_v1_10_a.sending_time.size

-- Display: Execution Report Pending Cancel Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_pending_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Pending Cancel Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_pending_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: uint64
  index, order_id = memx_memxoptions_memo_sbe_v1_10_a.order_id.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- List Seq No: uint8
  index, list_seq_no = memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.dissect(buffer, index, packet, parent)

  -- OrigClOrdId: ExecutionReport_PendingCancelOrigClOrdID
  index, origclordid = memx_memxoptions_memo_sbe_v1_10_a.origclordid.dissect(buffer, index, packet, parent)

  -- Ord Status: OrdStatusType
  index, ord_status = memx_memxoptions_memo_sbe_v1_10_a.ord_status.dissect(buffer, index, packet, parent)

  -- Security Id: AllocationInstructionOptionsSecurityID
  index, security_id = memx_memxoptions_memo_sbe_v1_10_a.security_id.dissect(buffer, index, packet, parent)

  -- Side Optional: SideType
  index, side_optional = memx_memxoptions_memo_sbe_v1_10_a.side_optional.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint32
  index, leaves_qty = memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: uint32
  index, cum_qty = memx_memxoptions_memo_sbe_v1_10_a.cum_qty.dissect(buffer, index, packet, parent)

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Pending Cancel Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_pending_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_report_pending_cancel_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.execution_report_pending_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.execution_report_pending_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.execution_report_pending_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Parties Group: Parties

memx_memxoptions_memo_sbe_v1_10_a.parties_group = {}

-- Size: Parties Group
memx_memxoptions_memo_sbe_v1_10_a.parties_group.size =
  memx_memxoptions_memo_sbe_v1_10_a.party_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.party_id_source.size + 
  memx_memxoptions_memo_sbe_v1_10_a.party_role.size

-- Display: Parties Group
memx_memxoptions_memo_sbe_v1_10_a.parties_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Parties Group
memx_memxoptions_memo_sbe_v1_10_a.parties_group.fields = function(buffer, offset, packet, parent, parties_group_index)
  local index = offset

  -- Implicit Parties Group Index
  if parties_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.parties_group_index, parties_group_index)
    tree.set_generated(iteration)
  end

  -- Party Id: NewOrderSinglePartyID
  index, party_id = memx_memxoptions_memo_sbe_v1_10_a.party_id.dissect(buffer, index, packet, parent)

  -- Party Id Source: char
  index, party_id_source = memx_memxoptions_memo_sbe_v1_10_a.party_id_source.dissect(buffer, index, packet, parent)

  -- Party Role: PartyRoleType
  index, party_role = memx_memxoptions_memo_sbe_v1_10_a.party_role.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Parties Group
memx_memxoptions_memo_sbe_v1_10_a.parties_group.dissect = function(buffer, offset, packet, parent, parties_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.parties_group, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.parties_group.fields(buffer, offset, packet, parent, parties_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.parties_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.parties_group.fields(buffer, offset, packet, parent, parties_group_index)
  end
end

-----------------------------------------------------------------------
-- Parties Groups: Parties Block

memx_memxoptions_memo_sbe_v1_10_a.parties_groups = {}

-- Calculate size of: Parties Groups
memx_memxoptions_memo_sbe_v1_10_a.parties_groups.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.repeating_group_dimensions.size

  -- Calculate field size from count
  local parties_group_count = buffer(offset + index - 1, 1):uint()
  index = index + parties_group_count * 18

  return index
end

-- Display: Parties Groups
memx_memxoptions_memo_sbe_v1_10_a.parties_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Parties Groups
memx_memxoptions_memo_sbe_v1_10_a.parties_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Repeating Group Dimensions: Struct of 2 fields
  index, repeating_group_dimensions = memx_memxoptions_memo_sbe_v1_10_a.repeating_group_dimensions.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Parties Group
  for parties_group_index = 1, num_in_group do
    index, parties_group = memx_memxoptions_memo_sbe_v1_10_a.parties_group.dissect(buffer, index, packet, parent, parties_group_index)
  end

  return index
end

-- Dissect: Parties Groups
memx_memxoptions_memo_sbe_v1_10_a.parties_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.parties_groups, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.parties_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.parties_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.parties_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Report Trade Message: ExecutionReport_TradeMessage

memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_message = {}

-- Calculate size of: Execution Report Trade Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_message.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.order_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.clordid.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.trd_match_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.exec_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.ord_status.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.security_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.side.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.last_qty.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.last_px.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.cum_qty.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.sending_time.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.transact_time.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.last_liquidity_ind.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.last_mkt.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.position_effect.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.trading_capacity.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.contra_trading_capacity.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.parties_groups.size(buffer, offset + index)

  return index
end

-- Display: Execution Report Trade Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Trade Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: uint64
  index, order_id = memx_memxoptions_memo_sbe_v1_10_a.order_id.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- List Seq No: uint8
  index, list_seq_no = memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.dissect(buffer, index, packet, parent)

  -- Trd Match Id: uint64
  index, trd_match_id = memx_memxoptions_memo_sbe_v1_10_a.trd_match_id.dissect(buffer, index, packet, parent)

  -- Exec Id: uint64
  index, exec_id = memx_memxoptions_memo_sbe_v1_10_a.exec_id.dissect(buffer, index, packet, parent)

  -- Ord Status: OrdStatusType
  index, ord_status = memx_memxoptions_memo_sbe_v1_10_a.ord_status.dissect(buffer, index, packet, parent)

  -- Security Id: AllocationInstructionOptionsSecurityID
  index, security_id = memx_memxoptions_memo_sbe_v1_10_a.security_id.dissect(buffer, index, packet, parent)

  -- Side: SideType
  index, side = memx_memxoptions_memo_sbe_v1_10_a.side.dissect(buffer, index, packet, parent)

  -- Last Qty: uint32
  index, last_qty = memx_memxoptions_memo_sbe_v1_10_a.last_qty.dissect(buffer, index, packet, parent)

  -- Last Px: PriceType
  index, last_px = memx_memxoptions_memo_sbe_v1_10_a.last_px.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint32
  index, leaves_qty = memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: uint32
  index, cum_qty = memx_memxoptions_memo_sbe_v1_10_a.cum_qty.dissect(buffer, index, packet, parent)

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestampNanos
  index, transact_time = memx_memxoptions_memo_sbe_v1_10_a.transact_time.dissect(buffer, index, packet, parent)

  -- Last Liquidity Ind: LastLiquidityIndType
  index, last_liquidity_ind = memx_memxoptions_memo_sbe_v1_10_a.last_liquidity_ind.dissect(buffer, index, packet, parent)

  -- Last Mkt: ExecutionReport_TradeLastMkt
  index, last_mkt = memx_memxoptions_memo_sbe_v1_10_a.last_mkt.dissect(buffer, index, packet, parent)

  -- Position Effect: PositionEffectType
  index, position_effect = memx_memxoptions_memo_sbe_v1_10_a.position_effect.dissect(buffer, index, packet, parent)

  -- Trading Capacity: TradingCapacityType
  index, trading_capacity = memx_memxoptions_memo_sbe_v1_10_a.trading_capacity.dissect(buffer, index, packet, parent)

  -- Contra Trading Capacity: TradingCapacityType
  index, contra_trading_capacity = memx_memxoptions_memo_sbe_v1_10_a.contra_trading_capacity.dissect(buffer, index, packet, parent)

  -- Parties Groups: Struct of 2 fields
  index, parties_groups = memx_memxoptions_memo_sbe_v1_10_a.parties_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Trade Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_report_trade_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Report Rejected Message: ExecutionReport_RejectedMessage

memx_memxoptions_memo_sbe_v1_10_a.execution_report_rejected_message = {}

-- Size: Execution Report Rejected Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_rejected_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.clordid.size + 
  memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.size + 
  memx_memxoptions_memo_sbe_v1_10_a.exec_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.ord_status.size + 
  memx_memxoptions_memo_sbe_v1_10_a.order_reject_reason.size + 
  memx_memxoptions_memo_sbe_v1_10_a.security_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.side.size + 
  memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.size + 
  memx_memxoptions_memo_sbe_v1_10_a.cum_qty.size + 
  memx_memxoptions_memo_sbe_v1_10_a.sending_time.size

-- Display: Execution Report Rejected Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Rejected Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- List Seq No: uint8
  index, list_seq_no = memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.dissect(buffer, index, packet, parent)

  -- Exec Id: uint64
  index, exec_id = memx_memxoptions_memo_sbe_v1_10_a.exec_id.dissect(buffer, index, packet, parent)

  -- Ord Status: OrdStatusType
  index, ord_status = memx_memxoptions_memo_sbe_v1_10_a.ord_status.dissect(buffer, index, packet, parent)

  -- Order Reject Reason: OrderRejectReasonCode
  index, order_reject_reason = memx_memxoptions_memo_sbe_v1_10_a.order_reject_reason.dissect(buffer, index, packet, parent)

  -- Security Id: AllocationInstructionOptionsSecurityID
  index, security_id = memx_memxoptions_memo_sbe_v1_10_a.security_id.dissect(buffer, index, packet, parent)

  -- Side: SideType
  index, side = memx_memxoptions_memo_sbe_v1_10_a.side.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint32
  index, leaves_qty = memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: uint32
  index, cum_qty = memx_memxoptions_memo_sbe_v1_10_a.cum_qty.dissect(buffer, index, packet, parent)

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Rejected Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_report_rejected_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.execution_report_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.execution_report_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.execution_report_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Report Bulk Quote Component New Message: ExecutionReport_BulkQuote_ComponentNewMessage

memx_memxoptions_memo_sbe_v1_10_a.execution_report_bulk_quote_component_new_message = {}

-- Size: Execution Report Bulk Quote Component New Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_bulk_quote_component_new_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.order_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.clordid.size + 
  memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.size + 
  memx_memxoptions_memo_sbe_v1_10_a.exec_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.ord_status.size + 
  memx_memxoptions_memo_sbe_v1_10_a.security_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.side.size + 
  memx_memxoptions_memo_sbe_v1_10_a.order_qty.size + 
  memx_memxoptions_memo_sbe_v1_10_a.price_optional.size + 
  memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.size + 
  memx_memxoptions_memo_sbe_v1_10_a.cum_qty.size + 
  memx_memxoptions_memo_sbe_v1_10_a.sending_time.size + 
  memx_memxoptions_memo_sbe_v1_10_a.transact_time.size

-- Display: Execution Report Bulk Quote Component New Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_bulk_quote_component_new_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Bulk Quote Component New Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_bulk_quote_component_new_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: uint64
  index, order_id = memx_memxoptions_memo_sbe_v1_10_a.order_id.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- List Seq No: uint8
  index, list_seq_no = memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.dissect(buffer, index, packet, parent)

  -- Exec Id: uint64
  index, exec_id = memx_memxoptions_memo_sbe_v1_10_a.exec_id.dissect(buffer, index, packet, parent)

  -- Ord Status: OrdStatusType
  index, ord_status = memx_memxoptions_memo_sbe_v1_10_a.ord_status.dissect(buffer, index, packet, parent)

  -- Security Id: AllocationInstructionOptionsSecurityID
  index, security_id = memx_memxoptions_memo_sbe_v1_10_a.security_id.dissect(buffer, index, packet, parent)

  -- Side: SideType
  index, side = memx_memxoptions_memo_sbe_v1_10_a.side.dissect(buffer, index, packet, parent)

  -- Order Qty: uint32
  index, order_qty = memx_memxoptions_memo_sbe_v1_10_a.order_qty.dissect(buffer, index, packet, parent)

  -- Price Optional: PriceType
  index, price_optional = memx_memxoptions_memo_sbe_v1_10_a.price_optional.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint32
  index, leaves_qty = memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: uint32
  index, cum_qty = memx_memxoptions_memo_sbe_v1_10_a.cum_qty.dissect(buffer, index, packet, parent)

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestampNanos
  index, transact_time = memx_memxoptions_memo_sbe_v1_10_a.transact_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Bulk Quote Component New Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_bulk_quote_component_new_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_report_bulk_quote_component_new_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.execution_report_bulk_quote_component_new_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.execution_report_bulk_quote_component_new_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.execution_report_bulk_quote_component_new_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Exec Inst: ExecInstType bit set

memx_memxoptions_memo_sbe_v1_10_a.exec_inst = {}

-- Size: Exec Inst
memx_memxoptions_memo_sbe_v1_10_a.exec_inst.size = 2

-- Parse: Exec Inst
memx_memxoptions_memo_sbe_v1_10_a.exec_inst.parse = TvbRange.uint

-- Display: Exec Inst
memx_memxoptions_memo_sbe_v1_10_a.exec_inst.display = function(range, value, packet, parent)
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
memx_memxoptions_memo_sbe_v1_10_a.exec_inst.bits = function(range, value, packet, parent)

  -- Participate Do Not Initiate: 1 Bit
  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.participate_do_not_initiate, range, value)

  -- Intermarket Sweep: 1 Bit
  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.intermarket_sweep, range, value)

  -- External Routing Not Allowed: 1 Bit
  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.external_routing_not_allowed, range, value)

  -- Reserved 4 To 16: 13 Bit
  tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.reserved_4_to_16, range, value)
end

-- Dissect: Exec Inst
memx_memxoptions_memo_sbe_v1_10_a.exec_inst.dissect = function(buffer, offset, packet, parent)
  local size = memx_memxoptions_memo_sbe_v1_10_a.exec_inst.size
  local range = buffer(offset, size)
  local value = memx_memxoptions_memo_sbe_v1_10_a.exec_inst.parse(range)
  local display = memx_memxoptions_memo_sbe_v1_10_a.exec_inst.display(range, value, packet, parent)
  local element = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.exec_inst, range, display)

  if show.structs then
    memx_memxoptions_memo_sbe_v1_10_a.exec_inst.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Execution Report Bulk Quote Pending New Message: ExecutionReport_BulkQuote_PendingNewMessage

memx_memxoptions_memo_sbe_v1_10_a.execution_report_bulk_quote_pending_new_message = {}

-- Calculate size of: Execution Report Bulk Quote Pending New Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_bulk_quote_pending_new_message.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.clordid.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.symbol.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.time_in_force.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.exec_inst.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.trading_capacity.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.sending_time.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.transact_time.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.mtp_group_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.match_trade_prevention.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.risk_group_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.number_of_orders.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.parties_groups.size(buffer, offset + index)

  return index
end

-- Display: Execution Report Bulk Quote Pending New Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_bulk_quote_pending_new_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Bulk Quote Pending New Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_bulk_quote_pending_new_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- Symbol: ExecutionReport_BulkQuote_PendingNewSymbol
  index, symbol = memx_memxoptions_memo_sbe_v1_10_a.symbol.dissect(buffer, index, packet, parent)

  -- Time In Force: TimeInForceType
  index, time_in_force = memx_memxoptions_memo_sbe_v1_10_a.time_in_force.dissect(buffer, index, packet, parent)

  -- Exec Inst: Struct of 4 fields
  index, exec_inst = memx_memxoptions_memo_sbe_v1_10_a.exec_inst.dissect(buffer, index, packet, parent)

  -- Trading Capacity: TradingCapacityType
  index, trading_capacity = memx_memxoptions_memo_sbe_v1_10_a.trading_capacity.dissect(buffer, index, packet, parent)

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestampNanos
  index, transact_time = memx_memxoptions_memo_sbe_v1_10_a.transact_time.dissect(buffer, index, packet, parent)

  -- Mtp Group Id: uint16
  index, mtp_group_id = memx_memxoptions_memo_sbe_v1_10_a.mtp_group_id.dissect(buffer, index, packet, parent)

  -- Match Trade Prevention: MatchTradePreventionType
  index, match_trade_prevention = memx_memxoptions_memo_sbe_v1_10_a.match_trade_prevention.dissect(buffer, index, packet, parent)

  -- Cancel Group Id: uint16
  index, cancel_group_id = memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.dissect(buffer, index, packet, parent)

  -- Risk Group Id: uint16
  index, risk_group_id = memx_memxoptions_memo_sbe_v1_10_a.risk_group_id.dissect(buffer, index, packet, parent)

  -- Number Of Orders: uint8
  index, number_of_orders = memx_memxoptions_memo_sbe_v1_10_a.number_of_orders.dissect(buffer, index, packet, parent)

  -- Parties Groups: Struct of 2 fields
  index, parties_groups = memx_memxoptions_memo_sbe_v1_10_a.parties_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Bulk Quote Pending New Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_bulk_quote_pending_new_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_report_bulk_quote_pending_new_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.execution_report_bulk_quote_pending_new_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.execution_report_bulk_quote_pending_new_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.execution_report_bulk_quote_pending_new_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Report New Message: ExecutionReport_NewMessage

memx_memxoptions_memo_sbe_v1_10_a.execution_report_new_message = {}

-- Calculate size of: Execution Report New Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_new_message.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.order_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.clordid.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.exec_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.ord_status.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.security_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.side.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.order_qty.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.ord_type.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.price_optional.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.time_in_force.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.position_effect_optional.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.exec_inst.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.trading_capacity.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.reprice_frequency.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.reprice_behavior.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.cum_qty.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.sending_time.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.transact_time.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.mtp_group_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.match_trade_prevention.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.risk_group_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.parties_groups.size(buffer, offset + index)

  return index
end

-- Display: Execution Report New Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_new_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report New Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_new_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Id: uint64
  index, order_id = memx_memxoptions_memo_sbe_v1_10_a.order_id.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- List Seq No: uint8
  index, list_seq_no = memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.dissect(buffer, index, packet, parent)

  -- Exec Id: uint64
  index, exec_id = memx_memxoptions_memo_sbe_v1_10_a.exec_id.dissect(buffer, index, packet, parent)

  -- Ord Status: OrdStatusType
  index, ord_status = memx_memxoptions_memo_sbe_v1_10_a.ord_status.dissect(buffer, index, packet, parent)

  -- Security Id: AllocationInstructionOptionsSecurityID
  index, security_id = memx_memxoptions_memo_sbe_v1_10_a.security_id.dissect(buffer, index, packet, parent)

  -- Side: SideType
  index, side = memx_memxoptions_memo_sbe_v1_10_a.side.dissect(buffer, index, packet, parent)

  -- Order Qty: uint32
  index, order_qty = memx_memxoptions_memo_sbe_v1_10_a.order_qty.dissect(buffer, index, packet, parent)

  -- Ord Type: OrdType
  index, ord_type = memx_memxoptions_memo_sbe_v1_10_a.ord_type.dissect(buffer, index, packet, parent)

  -- Price Optional: PriceType
  index, price_optional = memx_memxoptions_memo_sbe_v1_10_a.price_optional.dissect(buffer, index, packet, parent)

  -- Time In Force: TimeInForceType
  index, time_in_force = memx_memxoptions_memo_sbe_v1_10_a.time_in_force.dissect(buffer, index, packet, parent)

  -- Position Effect Optional: PositionEffectType
  index, position_effect_optional = memx_memxoptions_memo_sbe_v1_10_a.position_effect_optional.dissect(buffer, index, packet, parent)

  -- Exec Inst: Struct of 4 fields
  index, exec_inst = memx_memxoptions_memo_sbe_v1_10_a.exec_inst.dissect(buffer, index, packet, parent)

  -- Trading Capacity: TradingCapacityType
  index, trading_capacity = memx_memxoptions_memo_sbe_v1_10_a.trading_capacity.dissect(buffer, index, packet, parent)

  -- Reprice Frequency: RepriceFrequencyType
  index, reprice_frequency = memx_memxoptions_memo_sbe_v1_10_a.reprice_frequency.dissect(buffer, index, packet, parent)

  -- Reprice Behavior: RepriceBehaviorType
  index, reprice_behavior = memx_memxoptions_memo_sbe_v1_10_a.reprice_behavior.dissect(buffer, index, packet, parent)

  -- Leaves Qty: uint32
  index, leaves_qty = memx_memxoptions_memo_sbe_v1_10_a.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: uint32
  index, cum_qty = memx_memxoptions_memo_sbe_v1_10_a.cum_qty.dissect(buffer, index, packet, parent)

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestampNanos
  index, transact_time = memx_memxoptions_memo_sbe_v1_10_a.transact_time.dissect(buffer, index, packet, parent)

  -- Mtp Group Id: uint16
  index, mtp_group_id = memx_memxoptions_memo_sbe_v1_10_a.mtp_group_id.dissect(buffer, index, packet, parent)

  -- Match Trade Prevention: MatchTradePreventionType
  index, match_trade_prevention = memx_memxoptions_memo_sbe_v1_10_a.match_trade_prevention.dissect(buffer, index, packet, parent)

  -- Cancel Group Id: uint16
  index, cancel_group_id = memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.dissect(buffer, index, packet, parent)

  -- Risk Group Id: uint16
  index, risk_group_id = memx_memxoptions_memo_sbe_v1_10_a.risk_group_id.dissect(buffer, index, packet, parent)

  -- Parties Groups: Struct of 2 fields
  index, parties_groups = memx_memxoptions_memo_sbe_v1_10_a.parties_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report New Message
memx_memxoptions_memo_sbe_v1_10_a.execution_report_new_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.execution_report_new_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.execution_report_new_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.execution_report_new_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.execution_report_new_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Payload: Memo message body sent by Memx to the firm

memx_memxoptions_memo_sbe_v1_10_a.server_payload = {}

-- Dispatch: Server Payload
memx_memxoptions_memo_sbe_v1_10_a.server_payload.dispatch = {
  [11] = memx_memxoptions_memo_sbe_v1_10_a.execution_report_new_message.dissect,
  [12] = memx_memxoptions_memo_sbe_v1_10_a.execution_report_bulk_quote_pending_new_message.dissect,
  [13] = memx_memxoptions_memo_sbe_v1_10_a.execution_report_bulk_quote_component_new_message.dissect,
  [14] = memx_memxoptions_memo_sbe_v1_10_a.execution_report_rejected_message.dissect,
  [15] = memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_message.dissect,
  [16] = memx_memxoptions_memo_sbe_v1_10_a.execution_report_pending_cancel_message.dissect,
  [17] = memx_memxoptions_memo_sbe_v1_10_a.execution_report_canceled_message.dissect,
  [18] = memx_memxoptions_memo_sbe_v1_10_a.execution_report_pending_replace_message.dissect,
  [19] = memx_memxoptions_memo_sbe_v1_10_a.execution_report_replaced_message.dissect,
  [20] = memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_correction_message.dissect,
  [21] = memx_memxoptions_memo_sbe_v1_10_a.execution_report_trade_break_message.dissect,
  [22] = memx_memxoptions_memo_sbe_v1_10_a.execution_report_restatement_message.dissect,
  [23] = memx_memxoptions_memo_sbe_v1_10_a.pending_mass_cancel_message.dissect,
  [24] = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_reject_message.dissect,
  [25] = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_done_message.dissect,
  [26] = memx_memxoptions_memo_sbe_v1_10_a.order_cancel_reject_message.dissect,
  [27] = memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_ack_message.dissect,
  [28] = memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_alert_message.dissect,
  [29] = memx_memxoptions_memo_sbe_v1_10_a.user_notification_message.dissect,
  [30] = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_reject_message.dissect,
  [31] = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_done_message.dissect,
  [35] = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockout_reject_message.dissect,
  [36] = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockout_accepted_message.dissect,
}

-- Dissect: Server Payload
memx_memxoptions_memo_sbe_v1_10_a.server_payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = memx_memxoptions_memo_sbe_v1_10_a.server_payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Sbe Header

memx_memxoptions_memo_sbe_v1_10_a.sbe_header = {}

-- Size: Sbe Header
memx_memxoptions_memo_sbe_v1_10_a.sbe_header.size =
  memx_memxoptions_memo_sbe_v1_10_a.block_length.size + 
  memx_memxoptions_memo_sbe_v1_10_a.template_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.schema_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.version.size + 
  memx_memxoptions_memo_sbe_v1_10_a.num_groups.size

-- Display: Sbe Header
memx_memxoptions_memo_sbe_v1_10_a.sbe_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sbe Header
memx_memxoptions_memo_sbe_v1_10_a.sbe_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: 2 Byte Unsigned Fixed Width Integer
  index, block_length = memx_memxoptions_memo_sbe_v1_10_a.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: 1 Byte Unsigned Fixed Width Integer Enum with 35 values
  index, template_id = memx_memxoptions_memo_sbe_v1_10_a.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: 1 Byte Unsigned Fixed Width Integer Static
  index, schema_id = memx_memxoptions_memo_sbe_v1_10_a.schema_id.dissect(buffer, index, packet, parent)

  -- Version: 2 Byte Unsigned Fixed Width Integer Static
  index, version = memx_memxoptions_memo_sbe_v1_10_a.version.dissect(buffer, index, packet, parent)

  -- Num Groups: 1 Byte Unsigned Fixed Width Integer
  index, num_groups = memx_memxoptions_memo_sbe_v1_10_a.num_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sbe Header
memx_memxoptions_memo_sbe_v1_10_a.sbe_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.sbe_header, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.sbe_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.sbe_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.sbe_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Sbe Message: Sbe message sent by Memx to the firm

memx_memxoptions_memo_sbe_v1_10_a.server_sbe_message = {}

-- Calculate size of: Server Sbe Message
memx_memxoptions_memo_sbe_v1_10_a.server_sbe_message.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.sbe_header.size

  -- Calculate runtime size of Server Payload field
  local server_payload_offset = offset + index
  local server_payload_type = buffer(server_payload_offset - 5, 1):uint()
  index = index + memx_memxoptions_memo_sbe_v1_10_a.server_payload.size(buffer, server_payload_offset, server_payload_type)

  return index
end

-- Display: Server Sbe Message
memx_memxoptions_memo_sbe_v1_10_a.server_sbe_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Sbe Message
memx_memxoptions_memo_sbe_v1_10_a.server_sbe_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sbe Header: Struct of 5 fields
  index, sbe_header = memx_memxoptions_memo_sbe_v1_10_a.sbe_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 5, 1):uint()

  -- Server Payload: Runtime Type with 23 branches
  index = memx_memxoptions_memo_sbe_v1_10_a.server_payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Server Sbe Message
memx_memxoptions_memo_sbe_v1_10_a.server_sbe_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.server_sbe_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.server_sbe_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.server_sbe_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.server_sbe_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sequenced Message: Memx Tcp sequenced message

memx_memxoptions_memo_sbe_v1_10_a.sequenced_message = {}

-- Calculate size of: Sequenced Message
memx_memxoptions_memo_sbe_v1_10_a.sequenced_message.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.server_sbe_message.size(buffer, offset + index)

  return index
end

-- Display: Sequenced Message
memx_memxoptions_memo_sbe_v1_10_a.sequenced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Message
memx_memxoptions_memo_sbe_v1_10_a.sequenced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Server Sbe Message: Struct of 2 fields
  index, server_sbe_message = memx_memxoptions_memo_sbe_v1_10_a.server_sbe_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequenced Message
memx_memxoptions_memo_sbe_v1_10_a.sequenced_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.sequenced_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.sequenced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.sequenced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.sequenced_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Stream Complete Message: Memx Tcp Stream Complete Message

memx_memxoptions_memo_sbe_v1_10_a.stream_complete_message = {}

-- Size: Stream Complete Message
memx_memxoptions_memo_sbe_v1_10_a.stream_complete_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.total_sequence_count.size

-- Display: Stream Complete Message
memx_memxoptions_memo_sbe_v1_10_a.stream_complete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stream Complete Message
memx_memxoptions_memo_sbe_v1_10_a.stream_complete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Total Sequence Count: 8 Byte Unsigned Fixed Width Integer
  index, total_sequence_count = memx_memxoptions_memo_sbe_v1_10_a.total_sequence_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stream Complete Message
memx_memxoptions_memo_sbe_v1_10_a.stream_complete_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.stream_complete_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.stream_complete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.stream_complete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.stream_complete_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Stream Rejected Message: Memx Tcp Stream Rejected Message

memx_memxoptions_memo_sbe_v1_10_a.stream_rejected_message = {}

-- Size: Stream Rejected Message
memx_memxoptions_memo_sbe_v1_10_a.stream_rejected_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.stream_reject_code.size

-- Display: Stream Rejected Message
memx_memxoptions_memo_sbe_v1_10_a.stream_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stream Rejected Message
memx_memxoptions_memo_sbe_v1_10_a.stream_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stream Reject Code: 1 Byte Ascii String Enum with 3 values
  index, stream_reject_code = memx_memxoptions_memo_sbe_v1_10_a.stream_reject_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stream Rejected Message
memx_memxoptions_memo_sbe_v1_10_a.stream_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.stream_rejected_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.stream_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.stream_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.stream_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Stream Begin Message: Memx Tcp Stream Begin Message

memx_memxoptions_memo_sbe_v1_10_a.stream_begin_message = {}

-- Size: Stream Begin Message
memx_memxoptions_memo_sbe_v1_10_a.stream_begin_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.next_sequence_number.size + 
  memx_memxoptions_memo_sbe_v1_10_a.max_sequence_number.size

-- Display: Stream Begin Message
memx_memxoptions_memo_sbe_v1_10_a.stream_begin_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stream Begin Message
memx_memxoptions_memo_sbe_v1_10_a.stream_begin_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Next Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, next_sequence_number = memx_memxoptions_memo_sbe_v1_10_a.next_sequence_number.dissect(buffer, index, packet, parent)

  -- Max Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, max_sequence_number = memx_memxoptions_memo_sbe_v1_10_a.max_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stream Begin Message
memx_memxoptions_memo_sbe_v1_10_a.stream_begin_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.stream_begin_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.stream_begin_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.stream_begin_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.stream_begin_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replay Complete Message: Memx Tcp Replay Complete Message

memx_memxoptions_memo_sbe_v1_10_a.replay_complete_message = {}

-- Size: Replay Complete Message
memx_memxoptions_memo_sbe_v1_10_a.replay_complete_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.message_count.size

-- Display: Replay Complete Message
memx_memxoptions_memo_sbe_v1_10_a.replay_complete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay Complete Message
memx_memxoptions_memo_sbe_v1_10_a.replay_complete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Count: 4 Byte Unsigned Fixed Width Integer
  index, message_count = memx_memxoptions_memo_sbe_v1_10_a.message_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay Complete Message
memx_memxoptions_memo_sbe_v1_10_a.replay_complete_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.replay_complete_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.replay_complete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.replay_complete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.replay_complete_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replay Rejected Message: Memx Tcp Replay Rejected Message

memx_memxoptions_memo_sbe_v1_10_a.replay_rejected_message = {}

-- Size: Replay Rejected Message
memx_memxoptions_memo_sbe_v1_10_a.replay_rejected_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.replay_reject_code.size

-- Display: Replay Rejected Message
memx_memxoptions_memo_sbe_v1_10_a.replay_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay Rejected Message
memx_memxoptions_memo_sbe_v1_10_a.replay_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Replay Reject Code: 1 Byte Ascii String Enum with 4 values
  index, replay_reject_code = memx_memxoptions_memo_sbe_v1_10_a.replay_reject_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay Rejected Message
memx_memxoptions_memo_sbe_v1_10_a.replay_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.replay_rejected_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.replay_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.replay_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.replay_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replay Begin Message: Memx Tcp Replay Begin Message

memx_memxoptions_memo_sbe_v1_10_a.replay_begin_message = {}

-- Size: Replay Begin Message
memx_memxoptions_memo_sbe_v1_10_a.replay_begin_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.next_sequence_number.size + 
  memx_memxoptions_memo_sbe_v1_10_a.pending_message_count.size

-- Display: Replay Begin Message
memx_memxoptions_memo_sbe_v1_10_a.replay_begin_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay Begin Message
memx_memxoptions_memo_sbe_v1_10_a.replay_begin_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Next Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, next_sequence_number = memx_memxoptions_memo_sbe_v1_10_a.next_sequence_number.dissect(buffer, index, packet, parent)

  -- Pending Message Count: 4 Byte Unsigned Fixed Width Integer
  index, pending_message_count = memx_memxoptions_memo_sbe_v1_10_a.pending_message_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay Begin Message
memx_memxoptions_memo_sbe_v1_10_a.replay_begin_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.replay_begin_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.replay_begin_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.replay_begin_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.replay_begin_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- End Of Session Message: No additional messages will be received on the previously active session
-- once this message has been received

memx_memxoptions_memo_sbe_v1_10_a.end_of_session_message = {}

-- Display: End Of Session Message
memx_memxoptions_memo_sbe_v1_10_a.end_of_session_message.display = function(packet, parent, length)
  return "End Of Session Message"
end


-- Dissect: End Of Session Message
memx_memxoptions_memo_sbe_v1_10_a.end_of_session_message.dissect = function(buffer, offset, packet, parent)
  local display = memx_memxoptions_memo_sbe_v1_10_a.end_of_session_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Start Of Session Message: Memx Tcp Start of Session Message

memx_memxoptions_memo_sbe_v1_10_a.start_of_session_message = {}

-- Size: Start Of Session Message
memx_memxoptions_memo_sbe_v1_10_a.start_of_session_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.session_id.size

-- Display: Start Of Session Message
memx_memxoptions_memo_sbe_v1_10_a.start_of_session_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Start Of Session Message
memx_memxoptions_memo_sbe_v1_10_a.start_of_session_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: 8 Byte Unsigned Fixed Width Integer
  index, session_id = memx_memxoptions_memo_sbe_v1_10_a.session_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Start Of Session Message
memx_memxoptions_memo_sbe_v1_10_a.start_of_session_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.start_of_session_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.start_of_session_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.start_of_session_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.start_of_session_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Rejected Message: Memx Tcp Login Rejected Message

memx_memxoptions_memo_sbe_v1_10_a.login_rejected_message = {}

-- Size: Login Rejected Message
memx_memxoptions_memo_sbe_v1_10_a.login_rejected_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.login_reject_code.size

-- Display: Login Rejected Message
memx_memxoptions_memo_sbe_v1_10_a.login_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Message
memx_memxoptions_memo_sbe_v1_10_a.login_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Login Reject Code: 1 Byte Ascii String Enum with 4 values
  index, login_reject_code = memx_memxoptions_memo_sbe_v1_10_a.login_reject_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Message
memx_memxoptions_memo_sbe_v1_10_a.login_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.login_rejected_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.login_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.login_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.login_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Accepted Message: Memx Tcp Login Accepted Message

memx_memxoptions_memo_sbe_v1_10_a.login_accepted_message = {}

-- Size: Login Accepted Message
memx_memxoptions_memo_sbe_v1_10_a.login_accepted_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.supported_request_mode.size

-- Display: Login Accepted Message
memx_memxoptions_memo_sbe_v1_10_a.login_accepted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Message
memx_memxoptions_memo_sbe_v1_10_a.login_accepted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Supported Request Mode: 1 Byte Ascii String Enum with 3 values
  index, supported_request_mode = memx_memxoptions_memo_sbe_v1_10_a.supported_request_mode.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Accepted Message
memx_memxoptions_memo_sbe_v1_10_a.login_accepted_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.login_accepted_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.login_accepted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.login_accepted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.login_accepted_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Heartbeat Message: Heartbeats are sent from the client to the server, and the server to the
-- client periodically

memx_memxoptions_memo_sbe_v1_10_a.heartbeat_message = {}

-- Display: Heartbeat Message
memx_memxoptions_memo_sbe_v1_10_a.heartbeat_message.display = function(packet, parent, length)
  return "Heartbeat Message"
end


-- Dissect: Heartbeat Message
memx_memxoptions_memo_sbe_v1_10_a.heartbeat_message.dissect = function(buffer, offset, packet, parent)
  local display = memx_memxoptions_memo_sbe_v1_10_a.heartbeat_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Server Data: Session message body sent by Memx to the firm, dispatched on the message type

memx_memxoptions_memo_sbe_v1_10_a.server_data = {}

-- Dispatch: Server Data
memx_memxoptions_memo_sbe_v1_10_a.server_data.dispatch = {
  [0] = memx_memxoptions_memo_sbe_v1_10_a.heartbeat_message.dissect,
  [1] = memx_memxoptions_memo_sbe_v1_10_a.login_accepted_message.dissect,
  [2] = memx_memxoptions_memo_sbe_v1_10_a.login_rejected_message.dissect,
  [3] = memx_memxoptions_memo_sbe_v1_10_a.start_of_session_message.dissect,
  [4] = memx_memxoptions_memo_sbe_v1_10_a.end_of_session_message.dissect,
  [5] = memx_memxoptions_memo_sbe_v1_10_a.replay_begin_message.dissect,
  [6] = memx_memxoptions_memo_sbe_v1_10_a.replay_rejected_message.dissect,
  [7] = memx_memxoptions_memo_sbe_v1_10_a.replay_complete_message.dissect,
  [8] = memx_memxoptions_memo_sbe_v1_10_a.stream_begin_message.dissect,
  [9] = memx_memxoptions_memo_sbe_v1_10_a.stream_rejected_message.dissect,
  [10] = memx_memxoptions_memo_sbe_v1_10_a.stream_complete_message.dissect,
  [11] = memx_memxoptions_memo_sbe_v1_10_a.sequenced_message.dissect,
}

-- Dissect: Server Data
memx_memxoptions_memo_sbe_v1_10_a.server_data.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = memx_memxoptions_memo_sbe_v1_10_a.server_data.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Common Header: Tcp Common Header

memx_memxoptions_memo_sbe_v1_10_a.common_header = {}

-- Size: Common Header
memx_memxoptions_memo_sbe_v1_10_a.common_header.size =
  memx_memxoptions_memo_sbe_v1_10_a.message_type.size + 
  memx_memxoptions_memo_sbe_v1_10_a.message_length.size

-- Display: Common Header
memx_memxoptions_memo_sbe_v1_10_a.common_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Common Header
memx_memxoptions_memo_sbe_v1_10_a.common_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 17 values
  index, message_type = memx_memxoptions_memo_sbe_v1_10_a.message_type.dissect(buffer, index, packet, parent)

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = memx_memxoptions_memo_sbe_v1_10_a.message_length.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Common Header
memx_memxoptions_memo_sbe_v1_10_a.common_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.common_header, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.common_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.common_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.common_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Packet: Memx Tcp packet sent by Memx to the firm

memx_memxoptions_memo_sbe_v1_10_a.server_packet = {}

-- Verify required size of Tcp packet
memx_memxoptions_memo_sbe_v1_10_a.server_packet.requiredsize = function(buffer)
  return buffer:len() >= memx_memxoptions_memo_sbe_v1_10_a.common_header.size
end

-- Dissect Server Packet
memx_memxoptions_memo_sbe_v1_10_a.server_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Common Header: Struct of 2 fields
  index, common_header = memx_memxoptions_memo_sbe_v1_10_a.common_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 3, 1):uint()

  -- Server Data: Runtime Type with 12 branches
  index = memx_memxoptions_memo_sbe_v1_10_a.server_data.dissect(buffer, index, packet, parent, message_type)

  return index
end

-----------------------------------------------------------------------
-- Requested Allocations Group: RequestedAllocations

memx_memxoptions_memo_sbe_v1_10_a.requested_allocations_group = {}

-- Calculate size of: Requested Allocations Group
memx_memxoptions_memo_sbe_v1_10_a.requested_allocations_group.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.alloc_qty.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.alloc_position_effect.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.trading_capacity_optional.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.nested_parties_groups.size(buffer, offset + index)

  return index
end

-- Display: Requested Allocations Group
memx_memxoptions_memo_sbe_v1_10_a.requested_allocations_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Requested Allocations Group
memx_memxoptions_memo_sbe_v1_10_a.requested_allocations_group.fields = function(buffer, offset, packet, parent, requested_allocations_group_index)
  local index = offset

  -- Implicit Requested Allocations Group Index
  if requested_allocations_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.requested_allocations_group_index, requested_allocations_group_index)
    tree.set_generated(iteration)
  end

  -- Alloc Qty: uint32
  index, alloc_qty = memx_memxoptions_memo_sbe_v1_10_a.alloc_qty.dissect(buffer, index, packet, parent)

  -- Alloc Position Effect: PositionEffectType
  index, alloc_position_effect = memx_memxoptions_memo_sbe_v1_10_a.alloc_position_effect.dissect(buffer, index, packet, parent)

  -- Trading Capacity Optional: TradingCapacityType
  index, trading_capacity_optional = memx_memxoptions_memo_sbe_v1_10_a.trading_capacity_optional.dissect(buffer, index, packet, parent)

  -- Nested Parties Groups: Struct of 2 fields
  index, nested_parties_groups = memx_memxoptions_memo_sbe_v1_10_a.nested_parties_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Requested Allocations Group
memx_memxoptions_memo_sbe_v1_10_a.requested_allocations_group.dissect = function(buffer, offset, packet, parent, requested_allocations_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.requested_allocations_group, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.requested_allocations_group.fields(buffer, offset, packet, parent, requested_allocations_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.requested_allocations_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.requested_allocations_group.fields(buffer, offset, packet, parent, requested_allocations_group_index)
  end
end

-----------------------------------------------------------------------
-- Requested Allocations Groups: RequestedAllocations Block

memx_memxoptions_memo_sbe_v1_10_a.requested_allocations_groups = {}

-- Calculate size of: Requested Allocations Groups
memx_memxoptions_memo_sbe_v1_10_a.requested_allocations_groups.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.repeating_group_dimensions.size

  -- Calculate field size from count
  local requested_allocations_group_count = buffer(offset + index - 1, 1):uint()
  for i = 1, requested_allocations_group_count do
    index = index + memx_memxoptions_memo_sbe_v1_10_a.requested_allocations_group.size(buffer, offset + index)
  end
  return index
end

-- Display: Requested Allocations Groups
memx_memxoptions_memo_sbe_v1_10_a.requested_allocations_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Requested Allocations Groups
memx_memxoptions_memo_sbe_v1_10_a.requested_allocations_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Repeating Group Dimensions: Struct of 2 fields
  index, repeating_group_dimensions = memx_memxoptions_memo_sbe_v1_10_a.repeating_group_dimensions.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Requested Allocations Group
  for requested_allocations_group_index = 1, num_in_group do
    index, requested_allocations_group = memx_memxoptions_memo_sbe_v1_10_a.requested_allocations_group.dissect(buffer, index, packet, parent, requested_allocations_group_index)
  end

  return index
end

-- Dissect: Requested Allocations Groups
memx_memxoptions_memo_sbe_v1_10_a.requested_allocations_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.requested_allocations_groups, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.requested_allocations_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.requested_allocations_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.requested_allocations_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Allocation Instruction Message

memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_message = {}

-- Calculate size of: Allocation Instruction Message
memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_message.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.sending_time.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.alloc_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.alloc_type.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.alloc_trans_type.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.ref_alloc_id_optional.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.security_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.side.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.execution_allocations_groups.size(buffer, offset + index)

  index = index + memx_memxoptions_memo_sbe_v1_10_a.requested_allocations_groups.size(buffer, offset + index)

  return index
end

-- Display: Allocation Instruction Message
memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Allocation Instruction Message
memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  -- Alloc Id: AllocationInstructionAckAllocID
  index, alloc_id = memx_memxoptions_memo_sbe_v1_10_a.alloc_id.dissect(buffer, index, packet, parent)

  -- Alloc Type: AllocType
  index, alloc_type = memx_memxoptions_memo_sbe_v1_10_a.alloc_type.dissect(buffer, index, packet, parent)

  -- Alloc Trans Type: AllocTransType
  index, alloc_trans_type = memx_memxoptions_memo_sbe_v1_10_a.alloc_trans_type.dissect(buffer, index, packet, parent)

  -- Ref Alloc Id Optional: AllocationInstructionAckRefAllocID
  index, ref_alloc_id_optional = memx_memxoptions_memo_sbe_v1_10_a.ref_alloc_id_optional.dissect(buffer, index, packet, parent)

  -- Security Id: AllocationInstructionOptionsSecurityID
  index, security_id = memx_memxoptions_memo_sbe_v1_10_a.security_id.dissect(buffer, index, packet, parent)

  -- Side: SideType
  index, side = memx_memxoptions_memo_sbe_v1_10_a.side.dissect(buffer, index, packet, parent)

  -- Execution Allocations Groups: Struct of 2 fields
  index, execution_allocations_groups = memx_memxoptions_memo_sbe_v1_10_a.execution_allocations_groups.dissect(buffer, index, packet, parent)

  -- Requested Allocations Groups: Struct of 2 fields
  index, requested_allocations_groups = memx_memxoptions_memo_sbe_v1_10_a.requested_allocations_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Allocation Instruction Message
memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.allocation_instruction_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Cancel Bulk Clear Lockouts By Efid Or Underlier Request Message

memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockouts_by_efid_or_underlier_request_message = {}

-- Size: Mass Cancel Bulk Clear Lockouts By Efid Or Underlier Request Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockouts_by_efid_or_underlier_request_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.sending_time.size + 
  memx_memxoptions_memo_sbe_v1_10_a.clordid.size + 
  memx_memxoptions_memo_sbe_v1_10_a.efid_optional.size + 
  memx_memxoptions_memo_sbe_v1_10_a.underlier_optional.size

-- Display: Mass Cancel Bulk Clear Lockouts By Efid Or Underlier Request Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockouts_by_efid_or_underlier_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Bulk Clear Lockouts By Efid Or Underlier Request Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockouts_by_efid_or_underlier_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- Efid Optional: MassCancelRejectEFID
  index, efid_optional = memx_memxoptions_memo_sbe_v1_10_a.efid_optional.dissect(buffer, index, packet, parent)

  -- Underlier Optional: MassCancelRejectUnderlier
  index, underlier_optional = memx_memxoptions_memo_sbe_v1_10_a.underlier_optional.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Bulk Clear Lockouts By Efid Or Underlier Request Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockouts_by_efid_or_underlier_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.mass_cancel_bulk_clear_lockouts_by_efid_or_underlier_request_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockouts_by_efid_or_underlier_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockouts_by_efid_or_underlier_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockouts_by_efid_or_underlier_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Cancel Bulk Clear All Lockouts Request Message

memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_all_lockouts_request_message = {}

-- Size: Mass Cancel Bulk Clear All Lockouts Request Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_all_lockouts_request_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.sending_time.size + 
  memx_memxoptions_memo_sbe_v1_10_a.clordid.size

-- Display: Mass Cancel Bulk Clear All Lockouts Request Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_all_lockouts_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Bulk Clear All Lockouts Request Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_all_lockouts_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Bulk Clear All Lockouts Request Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_all_lockouts_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.mass_cancel_bulk_clear_all_lockouts_request_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_all_lockouts_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_all_lockouts_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_all_lockouts_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Cancel Clear Lockout Request Message

memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_request_message = {}

-- Size: Mass Cancel Clear Lockout Request Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_request_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.sending_time.size + 
  memx_memxoptions_memo_sbe_v1_10_a.clordid.size + 
  memx_memxoptions_memo_sbe_v1_10_a.underlier.size + 
  memx_memxoptions_memo_sbe_v1_10_a.lockout_id.size

-- Display: Mass Cancel Clear Lockout Request Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Clear Lockout Request Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- Underlier: MassCancelRequestUnderlier
  index, underlier = memx_memxoptions_memo_sbe_v1_10_a.underlier.dissect(buffer, index, packet, parent)

  -- Lockout Id: uint64
  index, lockout_id = memx_memxoptions_memo_sbe_v1_10_a.lockout_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Clear Lockout Request Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.mass_cancel_clear_lockout_request_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Cancel Request Message

memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_request_message = {}

-- Size: Mass Cancel Request Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_request_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.sending_time.size + 
  memx_memxoptions_memo_sbe_v1_10_a.clordid.size + 
  memx_memxoptions_memo_sbe_v1_10_a.efid_optional.size + 
  memx_memxoptions_memo_sbe_v1_10_a.underlying_or_series.size + 
  memx_memxoptions_memo_sbe_v1_10_a.underlier.size + 
  memx_memxoptions_memo_sbe_v1_10_a.options_security_id_optional.size + 
  memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_inst.size

-- Display: Mass Cancel Request Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Request Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- Efid Optional: MassCancelRejectEFID
  index, efid_optional = memx_memxoptions_memo_sbe_v1_10_a.efid_optional.dissect(buffer, index, packet, parent)

  -- Underlying Or Series: UnderlyingOrSeriesType
  index, underlying_or_series = memx_memxoptions_memo_sbe_v1_10_a.underlying_or_series.dissect(buffer, index, packet, parent)

  -- Underlier: MassCancelRequestUnderlier
  index, underlier = memx_memxoptions_memo_sbe_v1_10_a.underlier.dissect(buffer, index, packet, parent)

  -- Options Security Id Optional: MassCancelRejectOptionsSecurityID
  index, options_security_id_optional = memx_memxoptions_memo_sbe_v1_10_a.options_security_id_optional.dissect(buffer, index, packet, parent)

  -- Cancel Group Id: uint16
  index, cancel_group_id = memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.dissect(buffer, index, packet, parent)

  -- Mass Cancel Inst: Struct of 4 fields
  index, mass_cancel_inst = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_inst.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Request Message
memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.mass_cancel_request_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Cancel Request Message

memx_memxoptions_memo_sbe_v1_10_a.order_cancel_request_message = {}

-- Size: Order Cancel Request Message
memx_memxoptions_memo_sbe_v1_10_a.order_cancel_request_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.sending_time.size + 
  memx_memxoptions_memo_sbe_v1_10_a.order_id_optional.size + 
  memx_memxoptions_memo_sbe_v1_10_a.clordid.size + 
  memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.size + 
  memx_memxoptions_memo_sbe_v1_10_a.origclordid_optional.size + 
  memx_memxoptions_memo_sbe_v1_10_a.security_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.side_optional.size

-- Display: Order Cancel Request Message
memx_memxoptions_memo_sbe_v1_10_a.order_cancel_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Request Message
memx_memxoptions_memo_sbe_v1_10_a.order_cancel_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  -- Order Id Optional: uint64
  index, order_id_optional = memx_memxoptions_memo_sbe_v1_10_a.order_id_optional.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- List Seq No: uint8
  index, list_seq_no = memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.dissect(buffer, index, packet, parent)

  -- OrigClOrdId Optional: ExecutionReport_CanceledOrigClOrdID
  index, origclordid_optional = memx_memxoptions_memo_sbe_v1_10_a.origclordid_optional.dissect(buffer, index, packet, parent)

  -- Security Id: AllocationInstructionOptionsSecurityID
  index, security_id = memx_memxoptions_memo_sbe_v1_10_a.security_id.dissect(buffer, index, packet, parent)

  -- Side Optional: SideType
  index, side_optional = memx_memxoptions_memo_sbe_v1_10_a.side_optional.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Request Message
memx_memxoptions_memo_sbe_v1_10_a.order_cancel_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.order_cancel_request_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.order_cancel_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.order_cancel_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.order_cancel_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Cancel Replace Request Message

memx_memxoptions_memo_sbe_v1_10_a.order_cancel_replace_request_message = {}

-- Size: Order Cancel Replace Request Message
memx_memxoptions_memo_sbe_v1_10_a.order_cancel_replace_request_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.sending_time.size + 
  memx_memxoptions_memo_sbe_v1_10_a.order_id_optional.size + 
  memx_memxoptions_memo_sbe_v1_10_a.clordid.size + 
  memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.size + 
  memx_memxoptions_memo_sbe_v1_10_a.origclordid.size + 
  memx_memxoptions_memo_sbe_v1_10_a.security_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.side.size + 
  memx_memxoptions_memo_sbe_v1_10_a.order_qty.size + 
  memx_memxoptions_memo_sbe_v1_10_a.ord_type.size + 
  memx_memxoptions_memo_sbe_v1_10_a.price_optional.size

-- Display: Order Cancel Replace Request Message
memx_memxoptions_memo_sbe_v1_10_a.order_cancel_replace_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Replace Request Message
memx_memxoptions_memo_sbe_v1_10_a.order_cancel_replace_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  -- Order Id Optional: uint64
  index, order_id_optional = memx_memxoptions_memo_sbe_v1_10_a.order_id_optional.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- List Seq No: uint8
  index, list_seq_no = memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.dissect(buffer, index, packet, parent)

  -- OrigClOrdId: ExecutionReport_PendingCancelOrigClOrdID
  index, origclordid = memx_memxoptions_memo_sbe_v1_10_a.origclordid.dissect(buffer, index, packet, parent)

  -- Security Id: AllocationInstructionOptionsSecurityID
  index, security_id = memx_memxoptions_memo_sbe_v1_10_a.security_id.dissect(buffer, index, packet, parent)

  -- Side: SideType
  index, side = memx_memxoptions_memo_sbe_v1_10_a.side.dissect(buffer, index, packet, parent)

  -- Order Qty: uint32
  index, order_qty = memx_memxoptions_memo_sbe_v1_10_a.order_qty.dissect(buffer, index, packet, parent)

  -- Ord Type: OrdType
  index, ord_type = memx_memxoptions_memo_sbe_v1_10_a.ord_type.dissect(buffer, index, packet, parent)

  -- Price Optional: PriceType
  index, price_optional = memx_memxoptions_memo_sbe_v1_10_a.price_optional.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Replace Request Message
memx_memxoptions_memo_sbe_v1_10_a.order_cancel_replace_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.order_cancel_replace_request_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.order_cancel_replace_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.order_cancel_replace_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.order_cancel_replace_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Long One Sided Quotes Group: Quotes

memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_quotes_group = {}

-- Size: Long One Sided Quotes Group
memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_quotes_group.size =
  memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.size + 
  memx_memxoptions_memo_sbe_v1_10_a.options_security_id_long_one_sided_bulk_quote_options_security_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.side.size + 
  memx_memxoptions_memo_sbe_v1_10_a.quantity_long.size + 
  memx_memxoptions_memo_sbe_v1_10_a.price.size

-- Display: Long One Sided Quotes Group
memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_quotes_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long One Sided Quotes Group
memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_quotes_group.fields = function(buffer, offset, packet, parent, long_one_sided_quotes_group_index)
  local index = offset

  -- Implicit Long One Sided Quotes Group Index
  if long_one_sided_quotes_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.long_one_sided_quotes_group_index, long_one_sided_quotes_group_index)
    tree.set_generated(iteration)
  end

  -- List Seq No: uint8
  index, list_seq_no = memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.dissect(buffer, index, packet, parent)

  -- Options Security Id Long One Sided Bulk Quote Options Security Id: LongOneSidedBulkQuoteOptionsSecurityID
  index, options_security_id_long_one_sided_bulk_quote_options_security_id = memx_memxoptions_memo_sbe_v1_10_a.options_security_id_long_one_sided_bulk_quote_options_security_id.dissect(buffer, index, packet, parent)

  -- Side: SideType
  index, side = memx_memxoptions_memo_sbe_v1_10_a.side.dissect(buffer, index, packet, parent)

  -- Quantity Long: uint32
  index, quantity_long = memx_memxoptions_memo_sbe_v1_10_a.quantity_long.dissect(buffer, index, packet, parent)

  -- Price: PriceType
  index, price = memx_memxoptions_memo_sbe_v1_10_a.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long One Sided Quotes Group
memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_quotes_group.dissect = function(buffer, offset, packet, parent, long_one_sided_quotes_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.long_one_sided_quotes_group, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_quotes_group.fields(buffer, offset, packet, parent, long_one_sided_quotes_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_quotes_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_quotes_group.fields(buffer, offset, packet, parent, long_one_sided_quotes_group_index)
  end
end

-----------------------------------------------------------------------
-- Long One Sided Quotes Groups: Quotes Block

memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_quotes_groups = {}

-- Calculate size of: Long One Sided Quotes Groups
memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_quotes_groups.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.repeating_group_dimensions.size

  -- Calculate field size from count
  local long_one_sided_quotes_group_count = buffer(offset + index - 1, 1):uint()
  index = index + long_one_sided_quotes_group_count * 22

  return index
end

-- Display: Long One Sided Quotes Groups
memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_quotes_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long One Sided Quotes Groups
memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_quotes_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Repeating Group Dimensions: Struct of 2 fields
  index, repeating_group_dimensions = memx_memxoptions_memo_sbe_v1_10_a.repeating_group_dimensions.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Long One Sided Quotes Group
  for long_one_sided_quotes_group_index = 1, num_in_group do
    index, long_one_sided_quotes_group = memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_quotes_group.dissect(buffer, index, packet, parent, long_one_sided_quotes_group_index)
  end

  return index
end

-- Dissect: Long One Sided Quotes Groups
memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_quotes_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.long_one_sided_quotes_groups, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_quotes_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_quotes_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_quotes_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Long One Sided Bulk Quote Message

memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_bulk_quote_message = {}

-- Calculate size of: Long One Sided Bulk Quote Message
memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_bulk_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.sending_time.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.clordid.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.time_in_force.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.exec_inst.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.trading_capacity.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.mtp_group_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.match_trade_prevention.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.risk_group_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.parties_groups.size(buffer, offset + index)

  index = index + memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_quotes_groups.size(buffer, offset + index)

  return index
end

-- Display: Long One Sided Bulk Quote Message
memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_bulk_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long One Sided Bulk Quote Message
memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_bulk_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- Time In Force: TimeInForceType
  index, time_in_force = memx_memxoptions_memo_sbe_v1_10_a.time_in_force.dissect(buffer, index, packet, parent)

  -- Exec Inst: Struct of 4 fields
  index, exec_inst = memx_memxoptions_memo_sbe_v1_10_a.exec_inst.dissect(buffer, index, packet, parent)

  -- Trading Capacity: TradingCapacityType
  index, trading_capacity = memx_memxoptions_memo_sbe_v1_10_a.trading_capacity.dissect(buffer, index, packet, parent)

  -- Mtp Group Id: uint16
  index, mtp_group_id = memx_memxoptions_memo_sbe_v1_10_a.mtp_group_id.dissect(buffer, index, packet, parent)

  -- Match Trade Prevention: MatchTradePreventionType
  index, match_trade_prevention = memx_memxoptions_memo_sbe_v1_10_a.match_trade_prevention.dissect(buffer, index, packet, parent)

  -- Cancel Group Id: uint16
  index, cancel_group_id = memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.dissect(buffer, index, packet, parent)

  -- Risk Group Id: uint16
  index, risk_group_id = memx_memxoptions_memo_sbe_v1_10_a.risk_group_id.dissect(buffer, index, packet, parent)

  -- Parties Groups: Struct of 2 fields
  index, parties_groups = memx_memxoptions_memo_sbe_v1_10_a.parties_groups.dissect(buffer, index, packet, parent)

  -- Long One Sided Quotes Groups: Struct of 2 fields
  index, long_one_sided_quotes_groups = memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_quotes_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long One Sided Bulk Quote Message
memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_bulk_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.long_one_sided_bulk_quote_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_bulk_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_bulk_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_bulk_quote_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- One Sided Quotes Group: Quotes

memx_memxoptions_memo_sbe_v1_10_a.one_sided_quotes_group = {}

-- Size: One Sided Quotes Group
memx_memxoptions_memo_sbe_v1_10_a.one_sided_quotes_group.size =
  memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.size + 
  memx_memxoptions_memo_sbe_v1_10_a.security_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.side.size + 
  memx_memxoptions_memo_sbe_v1_10_a.quantity.size + 
  memx_memxoptions_memo_sbe_v1_10_a.price_short.size

-- Display: One Sided Quotes Group
memx_memxoptions_memo_sbe_v1_10_a.one_sided_quotes_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: One Sided Quotes Group
memx_memxoptions_memo_sbe_v1_10_a.one_sided_quotes_group.fields = function(buffer, offset, packet, parent, one_sided_quotes_group_index)
  local index = offset

  -- Implicit One Sided Quotes Group Index
  if one_sided_quotes_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.one_sided_quotes_group_index, one_sided_quotes_group_index)
    tree.set_generated(iteration)
  end

  -- List Seq No: uint8
  index, list_seq_no = memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.dissect(buffer, index, packet, parent)

  -- Security Id: AllocationInstructionOptionsSecurityID
  index, security_id = memx_memxoptions_memo_sbe_v1_10_a.security_id.dissect(buffer, index, packet, parent)

  -- Side: SideType
  index, side = memx_memxoptions_memo_sbe_v1_10_a.side.dissect(buffer, index, packet, parent)

  -- Quantity: uint16
  index, quantity = memx_memxoptions_memo_sbe_v1_10_a.quantity.dissect(buffer, index, packet, parent)

  -- Price Short: ShortPriceType
  index, price_short = memx_memxoptions_memo_sbe_v1_10_a.price_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: One Sided Quotes Group
memx_memxoptions_memo_sbe_v1_10_a.one_sided_quotes_group.dissect = function(buffer, offset, packet, parent, one_sided_quotes_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.one_sided_quotes_group, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.one_sided_quotes_group.fields(buffer, offset, packet, parent, one_sided_quotes_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.one_sided_quotes_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.one_sided_quotes_group.fields(buffer, offset, packet, parent, one_sided_quotes_group_index)
  end
end

-----------------------------------------------------------------------
-- One Sided Quotes Groups: Quotes Block

memx_memxoptions_memo_sbe_v1_10_a.one_sided_quotes_groups = {}

-- Calculate size of: One Sided Quotes Groups
memx_memxoptions_memo_sbe_v1_10_a.one_sided_quotes_groups.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.repeating_group_dimensions.size

  -- Calculate field size from count
  local one_sided_quotes_group_count = buffer(offset + index - 1, 1):uint()
  index = index + one_sided_quotes_group_count * 14

  return index
end

-- Display: One Sided Quotes Groups
memx_memxoptions_memo_sbe_v1_10_a.one_sided_quotes_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: One Sided Quotes Groups
memx_memxoptions_memo_sbe_v1_10_a.one_sided_quotes_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Repeating Group Dimensions: Struct of 2 fields
  index, repeating_group_dimensions = memx_memxoptions_memo_sbe_v1_10_a.repeating_group_dimensions.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: One Sided Quotes Group
  for one_sided_quotes_group_index = 1, num_in_group do
    index, one_sided_quotes_group = memx_memxoptions_memo_sbe_v1_10_a.one_sided_quotes_group.dissect(buffer, index, packet, parent, one_sided_quotes_group_index)
  end

  return index
end

-- Dissect: One Sided Quotes Groups
memx_memxoptions_memo_sbe_v1_10_a.one_sided_quotes_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.one_sided_quotes_groups, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.one_sided_quotes_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.one_sided_quotes_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.one_sided_quotes_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Short One Sided Bulk Quote Message

memx_memxoptions_memo_sbe_v1_10_a.short_one_sided_bulk_quote_message = {}

-- Calculate size of: Short One Sided Bulk Quote Message
memx_memxoptions_memo_sbe_v1_10_a.short_one_sided_bulk_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.sending_time.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.clordid.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.time_in_force.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.exec_inst.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.trading_capacity.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.mtp_group_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.match_trade_prevention.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.risk_group_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.parties_groups.size(buffer, offset + index)

  index = index + memx_memxoptions_memo_sbe_v1_10_a.one_sided_quotes_groups.size(buffer, offset + index)

  return index
end

-- Display: Short One Sided Bulk Quote Message
memx_memxoptions_memo_sbe_v1_10_a.short_one_sided_bulk_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Short One Sided Bulk Quote Message
memx_memxoptions_memo_sbe_v1_10_a.short_one_sided_bulk_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- Time In Force: TimeInForceType
  index, time_in_force = memx_memxoptions_memo_sbe_v1_10_a.time_in_force.dissect(buffer, index, packet, parent)

  -- Exec Inst: Struct of 4 fields
  index, exec_inst = memx_memxoptions_memo_sbe_v1_10_a.exec_inst.dissect(buffer, index, packet, parent)

  -- Trading Capacity: TradingCapacityType
  index, trading_capacity = memx_memxoptions_memo_sbe_v1_10_a.trading_capacity.dissect(buffer, index, packet, parent)

  -- Mtp Group Id: uint16
  index, mtp_group_id = memx_memxoptions_memo_sbe_v1_10_a.mtp_group_id.dissect(buffer, index, packet, parent)

  -- Match Trade Prevention: MatchTradePreventionType
  index, match_trade_prevention = memx_memxoptions_memo_sbe_v1_10_a.match_trade_prevention.dissect(buffer, index, packet, parent)

  -- Cancel Group Id: uint16
  index, cancel_group_id = memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.dissect(buffer, index, packet, parent)

  -- Risk Group Id: uint16
  index, risk_group_id = memx_memxoptions_memo_sbe_v1_10_a.risk_group_id.dissect(buffer, index, packet, parent)

  -- Parties Groups: Struct of 2 fields
  index, parties_groups = memx_memxoptions_memo_sbe_v1_10_a.parties_groups.dissect(buffer, index, packet, parent)

  -- One Sided Quotes Groups: Struct of 2 fields
  index, one_sided_quotes_groups = memx_memxoptions_memo_sbe_v1_10_a.one_sided_quotes_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Short One Sided Bulk Quote Message
memx_memxoptions_memo_sbe_v1_10_a.short_one_sided_bulk_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.short_one_sided_bulk_quote_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.short_one_sided_bulk_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.short_one_sided_bulk_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.short_one_sided_bulk_quote_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Long Two Sided Quotes Group: Quotes

memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_quotes_group = {}

-- Size: Long Two Sided Quotes Group
memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_quotes_group.size =
  memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.size + 
  memx_memxoptions_memo_sbe_v1_10_a.options_security_id_long_two_sided_bulk_quote_options_security_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.bid_size_uint_32.size + 
  memx_memxoptions_memo_sbe_v1_10_a.bid_px_price_type.size + 
  memx_memxoptions_memo_sbe_v1_10_a.offer_size_uint_32.size + 
  memx_memxoptions_memo_sbe_v1_10_a.offer_px_price_type.size

-- Display: Long Two Sided Quotes Group
memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_quotes_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Two Sided Quotes Group
memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_quotes_group.fields = function(buffer, offset, packet, parent, long_two_sided_quotes_group_index)
  local index = offset

  -- Implicit Long Two Sided Quotes Group Index
  if long_two_sided_quotes_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.long_two_sided_quotes_group_index, long_two_sided_quotes_group_index)
    tree.set_generated(iteration)
  end

  -- List Seq No: uint8
  index, list_seq_no = memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.dissect(buffer, index, packet, parent)

  -- Options Security Id Long Two Sided Bulk Quote Options Security Id: LongTwoSidedBulkQuoteOptionsSecurityID
  index, options_security_id_long_two_sided_bulk_quote_options_security_id = memx_memxoptions_memo_sbe_v1_10_a.options_security_id_long_two_sided_bulk_quote_options_security_id.dissect(buffer, index, packet, parent)

  -- Bid Size Uint 32: uint32
  index, bid_size_uint_32 = memx_memxoptions_memo_sbe_v1_10_a.bid_size_uint_32.dissect(buffer, index, packet, parent)

  -- Bid Px Price Type: PriceType
  index, bid_px_price_type = memx_memxoptions_memo_sbe_v1_10_a.bid_px_price_type.dissect(buffer, index, packet, parent)

  -- Offer Size Uint 32: uint32
  index, offer_size_uint_32 = memx_memxoptions_memo_sbe_v1_10_a.offer_size_uint_32.dissect(buffer, index, packet, parent)

  -- Offer Px Price Type: PriceType
  index, offer_px_price_type = memx_memxoptions_memo_sbe_v1_10_a.offer_px_price_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Two Sided Quotes Group
memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_quotes_group.dissect = function(buffer, offset, packet, parent, long_two_sided_quotes_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.long_two_sided_quotes_group, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_quotes_group.fields(buffer, offset, packet, parent, long_two_sided_quotes_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_quotes_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_quotes_group.fields(buffer, offset, packet, parent, long_two_sided_quotes_group_index)
  end
end

-----------------------------------------------------------------------
-- Long Two Sided Quotes Groups: Quotes Block

memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_quotes_groups = {}

-- Calculate size of: Long Two Sided Quotes Groups
memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_quotes_groups.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.repeating_group_dimensions.size

  -- Calculate field size from count
  local long_two_sided_quotes_group_count = buffer(offset + index - 1, 1):uint()
  index = index + long_two_sided_quotes_group_count * 33

  return index
end

-- Display: Long Two Sided Quotes Groups
memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_quotes_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Two Sided Quotes Groups
memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_quotes_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Repeating Group Dimensions: Struct of 2 fields
  index, repeating_group_dimensions = memx_memxoptions_memo_sbe_v1_10_a.repeating_group_dimensions.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Long Two Sided Quotes Group
  for long_two_sided_quotes_group_index = 1, num_in_group do
    index, long_two_sided_quotes_group = memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_quotes_group.dissect(buffer, index, packet, parent, long_two_sided_quotes_group_index)
  end

  return index
end

-- Dissect: Long Two Sided Quotes Groups
memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_quotes_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.long_two_sided_quotes_groups, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_quotes_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_quotes_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_quotes_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Long Two Sided Bulk Quote Message

memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_bulk_quote_message = {}

-- Calculate size of: Long Two Sided Bulk Quote Message
memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_bulk_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.sending_time.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.clordid.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.time_in_force.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.exec_inst.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.trading_capacity.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.mtp_group_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.match_trade_prevention.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.risk_group_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.parties_groups.size(buffer, offset + index)

  index = index + memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_quotes_groups.size(buffer, offset + index)

  return index
end

-- Display: Long Two Sided Bulk Quote Message
memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_bulk_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Long Two Sided Bulk Quote Message
memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_bulk_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- Time In Force: TimeInForceType
  index, time_in_force = memx_memxoptions_memo_sbe_v1_10_a.time_in_force.dissect(buffer, index, packet, parent)

  -- Exec Inst: Struct of 4 fields
  index, exec_inst = memx_memxoptions_memo_sbe_v1_10_a.exec_inst.dissect(buffer, index, packet, parent)

  -- Trading Capacity: TradingCapacityType
  index, trading_capacity = memx_memxoptions_memo_sbe_v1_10_a.trading_capacity.dissect(buffer, index, packet, parent)

  -- Mtp Group Id: uint16
  index, mtp_group_id = memx_memxoptions_memo_sbe_v1_10_a.mtp_group_id.dissect(buffer, index, packet, parent)

  -- Match Trade Prevention: MatchTradePreventionType
  index, match_trade_prevention = memx_memxoptions_memo_sbe_v1_10_a.match_trade_prevention.dissect(buffer, index, packet, parent)

  -- Cancel Group Id: uint16
  index, cancel_group_id = memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.dissect(buffer, index, packet, parent)

  -- Risk Group Id: uint16
  index, risk_group_id = memx_memxoptions_memo_sbe_v1_10_a.risk_group_id.dissect(buffer, index, packet, parent)

  -- Parties Groups: Struct of 2 fields
  index, parties_groups = memx_memxoptions_memo_sbe_v1_10_a.parties_groups.dissect(buffer, index, packet, parent)

  -- Long Two Sided Quotes Groups: Struct of 2 fields
  index, long_two_sided_quotes_groups = memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_quotes_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Long Two Sided Bulk Quote Message
memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_bulk_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.long_two_sided_bulk_quote_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_bulk_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_bulk_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_bulk_quote_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Two Sided Quotes Group: Quotes

memx_memxoptions_memo_sbe_v1_10_a.two_sided_quotes_group = {}

-- Size: Two Sided Quotes Group
memx_memxoptions_memo_sbe_v1_10_a.two_sided_quotes_group.size =
  memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.size + 
  memx_memxoptions_memo_sbe_v1_10_a.security_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.bid_size.size + 
  memx_memxoptions_memo_sbe_v1_10_a.bid_px.size + 
  memx_memxoptions_memo_sbe_v1_10_a.offer_size.size + 
  memx_memxoptions_memo_sbe_v1_10_a.offer_px.size

-- Display: Two Sided Quotes Group
memx_memxoptions_memo_sbe_v1_10_a.two_sided_quotes_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Two Sided Quotes Group
memx_memxoptions_memo_sbe_v1_10_a.two_sided_quotes_group.fields = function(buffer, offset, packet, parent, two_sided_quotes_group_index)
  local index = offset

  -- Implicit Two Sided Quotes Group Index
  if two_sided_quotes_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.two_sided_quotes_group_index, two_sided_quotes_group_index)
    tree.set_generated(iteration)
  end

  -- List Seq No: uint8
  index, list_seq_no = memx_memxoptions_memo_sbe_v1_10_a.list_seq_no.dissect(buffer, index, packet, parent)

  -- Security Id: AllocationInstructionOptionsSecurityID
  index, security_id = memx_memxoptions_memo_sbe_v1_10_a.security_id.dissect(buffer, index, packet, parent)

  -- Bid Size: uint16
  index, bid_size = memx_memxoptions_memo_sbe_v1_10_a.bid_size.dissect(buffer, index, packet, parent)

  -- Bid Px: ShortPriceType
  index, bid_px = memx_memxoptions_memo_sbe_v1_10_a.bid_px.dissect(buffer, index, packet, parent)

  -- Offer Size: uint16
  index, offer_size = memx_memxoptions_memo_sbe_v1_10_a.offer_size.dissect(buffer, index, packet, parent)

  -- Offer Px: ShortPriceType
  index, offer_px = memx_memxoptions_memo_sbe_v1_10_a.offer_px.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Two Sided Quotes Group
memx_memxoptions_memo_sbe_v1_10_a.two_sided_quotes_group.dissect = function(buffer, offset, packet, parent, two_sided_quotes_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.two_sided_quotes_group, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.two_sided_quotes_group.fields(buffer, offset, packet, parent, two_sided_quotes_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.two_sided_quotes_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.two_sided_quotes_group.fields(buffer, offset, packet, parent, two_sided_quotes_group_index)
  end
end

-----------------------------------------------------------------------
-- Two Sided Quotes Groups: Quotes Block

memx_memxoptions_memo_sbe_v1_10_a.two_sided_quotes_groups = {}

-- Calculate size of: Two Sided Quotes Groups
memx_memxoptions_memo_sbe_v1_10_a.two_sided_quotes_groups.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.repeating_group_dimensions.size

  -- Calculate field size from count
  local two_sided_quotes_group_count = buffer(offset + index - 1, 1):uint()
  index = index + two_sided_quotes_group_count * 17

  return index
end

-- Display: Two Sided Quotes Groups
memx_memxoptions_memo_sbe_v1_10_a.two_sided_quotes_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Two Sided Quotes Groups
memx_memxoptions_memo_sbe_v1_10_a.two_sided_quotes_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Repeating Group Dimensions: Struct of 2 fields
  index, repeating_group_dimensions = memx_memxoptions_memo_sbe_v1_10_a.repeating_group_dimensions.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Two Sided Quotes Group
  for two_sided_quotes_group_index = 1, num_in_group do
    index, two_sided_quotes_group = memx_memxoptions_memo_sbe_v1_10_a.two_sided_quotes_group.dissect(buffer, index, packet, parent, two_sided_quotes_group_index)
  end

  return index
end

-- Dissect: Two Sided Quotes Groups
memx_memxoptions_memo_sbe_v1_10_a.two_sided_quotes_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.two_sided_quotes_groups, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.two_sided_quotes_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.two_sided_quotes_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.two_sided_quotes_groups.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Short Two Sided Bulk Quote Message

memx_memxoptions_memo_sbe_v1_10_a.short_two_sided_bulk_quote_message = {}

-- Calculate size of: Short Two Sided Bulk Quote Message
memx_memxoptions_memo_sbe_v1_10_a.short_two_sided_bulk_quote_message.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.sending_time.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.clordid.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.time_in_force.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.exec_inst.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.trading_capacity.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.mtp_group_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.match_trade_prevention.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.risk_group_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.parties_groups.size(buffer, offset + index)

  index = index + memx_memxoptions_memo_sbe_v1_10_a.two_sided_quotes_groups.size(buffer, offset + index)

  return index
end

-- Display: Short Two Sided Bulk Quote Message
memx_memxoptions_memo_sbe_v1_10_a.short_two_sided_bulk_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Short Two Sided Bulk Quote Message
memx_memxoptions_memo_sbe_v1_10_a.short_two_sided_bulk_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- Time In Force: TimeInForceType
  index, time_in_force = memx_memxoptions_memo_sbe_v1_10_a.time_in_force.dissect(buffer, index, packet, parent)

  -- Exec Inst: Struct of 4 fields
  index, exec_inst = memx_memxoptions_memo_sbe_v1_10_a.exec_inst.dissect(buffer, index, packet, parent)

  -- Trading Capacity: TradingCapacityType
  index, trading_capacity = memx_memxoptions_memo_sbe_v1_10_a.trading_capacity.dissect(buffer, index, packet, parent)

  -- Mtp Group Id: uint16
  index, mtp_group_id = memx_memxoptions_memo_sbe_v1_10_a.mtp_group_id.dissect(buffer, index, packet, parent)

  -- Match Trade Prevention: MatchTradePreventionType
  index, match_trade_prevention = memx_memxoptions_memo_sbe_v1_10_a.match_trade_prevention.dissect(buffer, index, packet, parent)

  -- Cancel Group Id: uint16
  index, cancel_group_id = memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.dissect(buffer, index, packet, parent)

  -- Risk Group Id: uint16
  index, risk_group_id = memx_memxoptions_memo_sbe_v1_10_a.risk_group_id.dissect(buffer, index, packet, parent)

  -- Parties Groups: Struct of 2 fields
  index, parties_groups = memx_memxoptions_memo_sbe_v1_10_a.parties_groups.dissect(buffer, index, packet, parent)

  -- Two Sided Quotes Groups: Struct of 2 fields
  index, two_sided_quotes_groups = memx_memxoptions_memo_sbe_v1_10_a.two_sided_quotes_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Short Two Sided Bulk Quote Message
memx_memxoptions_memo_sbe_v1_10_a.short_two_sided_bulk_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.short_two_sided_bulk_quote_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.short_two_sided_bulk_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.short_two_sided_bulk_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.short_two_sided_bulk_quote_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Order Single Message

memx_memxoptions_memo_sbe_v1_10_a.new_order_single_message = {}

-- Calculate size of: New Order Single Message
memx_memxoptions_memo_sbe_v1_10_a.new_order_single_message.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.sending_time.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.clordid.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.security_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.side.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.order_qty.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.ord_type.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.price_optional.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.time_in_force.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.position_effect_optional.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.exec_inst.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.trading_capacity.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.reprice_frequency.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.reprice_behavior.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.mtp_group_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.match_trade_prevention.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.risk_group_id.size

  index = index + memx_memxoptions_memo_sbe_v1_10_a.parties_groups.size(buffer, offset + index)

  return index
end

-- Display: New Order Single Message
memx_memxoptions_memo_sbe_v1_10_a.new_order_single_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Single Message
memx_memxoptions_memo_sbe_v1_10_a.new_order_single_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestampNanos
  index, sending_time = memx_memxoptions_memo_sbe_v1_10_a.sending_time.dissect(buffer, index, packet, parent)

  -- ClOrdId: ExecutionReport_BulkQuote_ComponentNewClOrdID
  index, clordid = memx_memxoptions_memo_sbe_v1_10_a.clordid.dissect(buffer, index, packet, parent)

  -- Security Id: AllocationInstructionOptionsSecurityID
  index, security_id = memx_memxoptions_memo_sbe_v1_10_a.security_id.dissect(buffer, index, packet, parent)

  -- Side: SideType
  index, side = memx_memxoptions_memo_sbe_v1_10_a.side.dissect(buffer, index, packet, parent)

  -- Order Qty: uint32
  index, order_qty = memx_memxoptions_memo_sbe_v1_10_a.order_qty.dissect(buffer, index, packet, parent)

  -- Ord Type: OrdType
  index, ord_type = memx_memxoptions_memo_sbe_v1_10_a.ord_type.dissect(buffer, index, packet, parent)

  -- Price Optional: PriceType
  index, price_optional = memx_memxoptions_memo_sbe_v1_10_a.price_optional.dissect(buffer, index, packet, parent)

  -- Time In Force: TimeInForceType
  index, time_in_force = memx_memxoptions_memo_sbe_v1_10_a.time_in_force.dissect(buffer, index, packet, parent)

  -- Position Effect Optional: PositionEffectType
  index, position_effect_optional = memx_memxoptions_memo_sbe_v1_10_a.position_effect_optional.dissect(buffer, index, packet, parent)

  -- Exec Inst: Struct of 4 fields
  index, exec_inst = memx_memxoptions_memo_sbe_v1_10_a.exec_inst.dissect(buffer, index, packet, parent)

  -- Trading Capacity: TradingCapacityType
  index, trading_capacity = memx_memxoptions_memo_sbe_v1_10_a.trading_capacity.dissect(buffer, index, packet, parent)

  -- Reprice Frequency: RepriceFrequencyType
  index, reprice_frequency = memx_memxoptions_memo_sbe_v1_10_a.reprice_frequency.dissect(buffer, index, packet, parent)

  -- Reprice Behavior: RepriceBehaviorType
  index, reprice_behavior = memx_memxoptions_memo_sbe_v1_10_a.reprice_behavior.dissect(buffer, index, packet, parent)

  -- Mtp Group Id: uint16
  index, mtp_group_id = memx_memxoptions_memo_sbe_v1_10_a.mtp_group_id.dissect(buffer, index, packet, parent)

  -- Match Trade Prevention: MatchTradePreventionType
  index, match_trade_prevention = memx_memxoptions_memo_sbe_v1_10_a.match_trade_prevention.dissect(buffer, index, packet, parent)

  -- Cancel Group Id: uint16
  index, cancel_group_id = memx_memxoptions_memo_sbe_v1_10_a.cancel_group_id.dissect(buffer, index, packet, parent)

  -- Risk Group Id: uint16
  index, risk_group_id = memx_memxoptions_memo_sbe_v1_10_a.risk_group_id.dissect(buffer, index, packet, parent)

  -- Parties Groups: Struct of 2 fields
  index, parties_groups = memx_memxoptions_memo_sbe_v1_10_a.parties_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Order Single Message
memx_memxoptions_memo_sbe_v1_10_a.new_order_single_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.new_order_single_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.new_order_single_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.new_order_single_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.new_order_single_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Payload: Memo message body sent by the firm to Memx

memx_memxoptions_memo_sbe_v1_10_a.client_payload = {}

-- Dispatch: Client Payload
memx_memxoptions_memo_sbe_v1_10_a.client_payload.dispatch = {
  [1] = memx_memxoptions_memo_sbe_v1_10_a.new_order_single_message.dissect,
  [2] = memx_memxoptions_memo_sbe_v1_10_a.short_two_sided_bulk_quote_message.dissect,
  [3] = memx_memxoptions_memo_sbe_v1_10_a.long_two_sided_bulk_quote_message.dissect,
  [4] = memx_memxoptions_memo_sbe_v1_10_a.short_one_sided_bulk_quote_message.dissect,
  [5] = memx_memxoptions_memo_sbe_v1_10_a.long_one_sided_bulk_quote_message.dissect,
  [6] = memx_memxoptions_memo_sbe_v1_10_a.order_cancel_replace_request_message.dissect,
  [7] = memx_memxoptions_memo_sbe_v1_10_a.order_cancel_request_message.dissect,
  [8] = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_request_message.dissect,
  [9] = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_clear_lockout_request_message.dissect,
  [32] = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_all_lockouts_request_message.dissect,
  [33] = memx_memxoptions_memo_sbe_v1_10_a.mass_cancel_bulk_clear_lockouts_by_efid_or_underlier_request_message.dissect,
  [10] = memx_memxoptions_memo_sbe_v1_10_a.allocation_instruction_message.dissect,
}

-- Dissect: Client Payload
memx_memxoptions_memo_sbe_v1_10_a.client_payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = memx_memxoptions_memo_sbe_v1_10_a.client_payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Client Sbe Message: Sbe message sent by the firm to Memx

memx_memxoptions_memo_sbe_v1_10_a.client_sbe_message = {}

-- Calculate size of: Client Sbe Message
memx_memxoptions_memo_sbe_v1_10_a.client_sbe_message.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.sbe_header.size

  -- Calculate runtime size of Client Payload field
  local client_payload_offset = offset + index
  local client_payload_type = buffer(client_payload_offset - 5, 1):uint()
  index = index + memx_memxoptions_memo_sbe_v1_10_a.client_payload.size(buffer, client_payload_offset, client_payload_type)

  return index
end

-- Display: Client Sbe Message
memx_memxoptions_memo_sbe_v1_10_a.client_sbe_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Sbe Message
memx_memxoptions_memo_sbe_v1_10_a.client_sbe_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sbe Header: Struct of 5 fields
  index, sbe_header = memx_memxoptions_memo_sbe_v1_10_a.sbe_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 5, 1):uint()

  -- Client Payload: Runtime Type with 12 branches
  index = memx_memxoptions_memo_sbe_v1_10_a.client_payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Client Sbe Message
memx_memxoptions_memo_sbe_v1_10_a.client_sbe_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.client_sbe_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.client_sbe_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.client_sbe_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.client_sbe_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Unsequenced Message: Memx Tcp unsequenced message

memx_memxoptions_memo_sbe_v1_10_a.unsequenced_message = {}

-- Calculate size of: Unsequenced Message
memx_memxoptions_memo_sbe_v1_10_a.unsequenced_message.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.client_sbe_message.size(buffer, offset + index)

  return index
end

-- Display: Unsequenced Message
memx_memxoptions_memo_sbe_v1_10_a.unsequenced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Message
memx_memxoptions_memo_sbe_v1_10_a.unsequenced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Sbe Message: Struct of 2 fields
  index, client_sbe_message = memx_memxoptions_memo_sbe_v1_10_a.client_sbe_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unsequenced Message
memx_memxoptions_memo_sbe_v1_10_a.unsequenced_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.unsequenced_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.unsequenced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.unsequenced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.unsequenced_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Stream Request Message: Memx Tcp Stream Request message

memx_memxoptions_memo_sbe_v1_10_a.stream_request_message = {}

-- Size: Stream Request Message
memx_memxoptions_memo_sbe_v1_10_a.stream_request_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.session_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.next_sequence_number.size

-- Display: Stream Request Message
memx_memxoptions_memo_sbe_v1_10_a.stream_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Stream Request Message
memx_memxoptions_memo_sbe_v1_10_a.stream_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: 8 Byte Unsigned Fixed Width Integer
  index, session_id = memx_memxoptions_memo_sbe_v1_10_a.session_id.dissect(buffer, index, packet, parent)

  -- Next Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, next_sequence_number = memx_memxoptions_memo_sbe_v1_10_a.next_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Stream Request Message
memx_memxoptions_memo_sbe_v1_10_a.stream_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.stream_request_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.stream_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.stream_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.stream_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replay All Request Message: Memx Tcp Replay All Request message

memx_memxoptions_memo_sbe_v1_10_a.replay_all_request_message = {}

-- Size: Replay All Request Message
memx_memxoptions_memo_sbe_v1_10_a.replay_all_request_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.session_id.size

-- Display: Replay All Request Message
memx_memxoptions_memo_sbe_v1_10_a.replay_all_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay All Request Message
memx_memxoptions_memo_sbe_v1_10_a.replay_all_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: 8 Byte Unsigned Fixed Width Integer
  index, session_id = memx_memxoptions_memo_sbe_v1_10_a.session_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay All Request Message
memx_memxoptions_memo_sbe_v1_10_a.replay_all_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.replay_all_request_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.replay_all_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.replay_all_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.replay_all_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replay Request Message: Memx Tcp Replay Request message

memx_memxoptions_memo_sbe_v1_10_a.replay_request_message = {}

-- Size: Replay Request Message
memx_memxoptions_memo_sbe_v1_10_a.replay_request_message.size =
  memx_memxoptions_memo_sbe_v1_10_a.session_id.size + 
  memx_memxoptions_memo_sbe_v1_10_a.next_sequence_number.size + 
  memx_memxoptions_memo_sbe_v1_10_a.count.size

-- Display: Replay Request Message
memx_memxoptions_memo_sbe_v1_10_a.replay_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replay Request Message
memx_memxoptions_memo_sbe_v1_10_a.replay_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session Id: 8 Byte Unsigned Fixed Width Integer
  index, session_id = memx_memxoptions_memo_sbe_v1_10_a.session_id.dissect(buffer, index, packet, parent)

  -- Next Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, next_sequence_number = memx_memxoptions_memo_sbe_v1_10_a.next_sequence_number.dissect(buffer, index, packet, parent)

  -- Count: 4 Byte Unsigned Fixed Width Integer
  index, count = memx_memxoptions_memo_sbe_v1_10_a.count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Replay Request Message
memx_memxoptions_memo_sbe_v1_10_a.replay_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.replay_request_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.replay_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.replay_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.replay_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Request Message: Memx Tcp Login message

memx_memxoptions_memo_sbe_v1_10_a.login_request_message = {}

-- Calculate size of: Login Request Message
memx_memxoptions_memo_sbe_v1_10_a.login_request_message.size = function(buffer, offset)
  local index = 0

  index = index + memx_memxoptions_memo_sbe_v1_10_a.token_type.size

  -- Parse runtime size of: Token
  local message_length = buffer(offset + index - 3, 2):uint()
  index = index + message_length - 1

  return index
end

-- Display: Login Request Message
memx_memxoptions_memo_sbe_v1_10_a.login_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Message
memx_memxoptions_memo_sbe_v1_10_a.login_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Token Type: 1 Byte Ascii String
  index, token_type = memx_memxoptions_memo_sbe_v1_10_a.token_type.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Length
  local message_length = buffer(offset - 2, 2):uint()

  -- Runtime Size Of: Token
  local size_of_token = message_length - 1

  -- Token: 0 Byte Ascii String
  index, token = memx_memxoptions_memo_sbe_v1_10_a.token.dissect(buffer, index, packet, parent, size_of_token)

  return index
end

-- Dissect: Login Request Message
memx_memxoptions_memo_sbe_v1_10_a.login_request_message.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a.fields.login_request_message, buffer(offset, 0))
    local index = memx_memxoptions_memo_sbe_v1_10_a.login_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = memx_memxoptions_memo_sbe_v1_10_a.login_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return memx_memxoptions_memo_sbe_v1_10_a.login_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Data: Session message body sent by the firm to Memx, dispatched on the message type

memx_memxoptions_memo_sbe_v1_10_a.client_data = {}

-- Dispatch: Client Data
memx_memxoptions_memo_sbe_v1_10_a.client_data.dispatch = {
  [0] = memx_memxoptions_memo_sbe_v1_10_a.heartbeat_message.dissect,
  [100] = memx_memxoptions_memo_sbe_v1_10_a.login_request_message.dissect,
  [101] = memx_memxoptions_memo_sbe_v1_10_a.replay_request_message.dissect,
  [102] = memx_memxoptions_memo_sbe_v1_10_a.replay_all_request_message.dissect,
  [103] = memx_memxoptions_memo_sbe_v1_10_a.stream_request_message.dissect,
  [104] = memx_memxoptions_memo_sbe_v1_10_a.unsequenced_message.dissect,
}

-- Dissect: Client Data
memx_memxoptions_memo_sbe_v1_10_a.client_data.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = memx_memxoptions_memo_sbe_v1_10_a.client_data.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Client Packet: Memx Tcp packet sent by the firm to Memx

memx_memxoptions_memo_sbe_v1_10_a.client_packet = {}

-- Verify required size of Tcp packet
memx_memxoptions_memo_sbe_v1_10_a.client_packet.requiredsize = function(buffer)
  return buffer:len() >= memx_memxoptions_memo_sbe_v1_10_a.common_header.size
end

-- Dissect Client Packet
memx_memxoptions_memo_sbe_v1_10_a.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Common Header: Struct of 2 fields
  index, common_header = memx_memxoptions_memo_sbe_v1_10_a.common_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 3, 1):uint()

  -- Client Data: Runtime Type with 6 branches
  index = memx_memxoptions_memo_sbe_v1_10_a.client_data.dissect(buffer, index, packet, parent, message_type)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_memx_memxoptions_memo_sbe_v1_10_a.init()
end

-- Connection roles for Memx MemxOptions Memo Sbe 1.10.a: Client is the initiator, Server is the acceptor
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
memx_memxoptions_memo_sbe_v1_10_a.role = function(packet, buffer)
  if omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.acceptor_port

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
    if buffer ~= nil and not memx_memxoptions_memo_sbe_v1_10_a.client_packet.fingerprint(buffer) and memx_memxoptions_memo_sbe_v1_10_a.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_memx_memxoptions_memo_sbe_v1_10_a.prefs.swap_sides then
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
memx_memxoptions_memo_sbe_v1_10_a.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Memx MemxOptions Memo Sbe 1.10.a
function omi_memx_memxoptions_memo_sbe_v1_10_a.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_memx_memxoptions_memo_sbe_v1_10_a.name

  local role = memx_memxoptions_memo_sbe_v1_10_a.role(packet, buffer)

  if role == "initiator" then
    local length = buffer:len()
    local index = 0

    -- Dissect each message the segment carries
    while index < length do
      local remaining = length - index

      -- The message length lives in the header: wait for the header before reading it
      if remaining < memx_memxoptions_memo_sbe_v1_10_a.common_header.size then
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

      local protocol = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a, buffer(index, size), omi_memx_memxoptions_memo_sbe_v1_10_a.description, "("..size.." Bytes)")
      memx_memxoptions_memo_sbe_v1_10_a.client_packet.dissect(buffer(index, size):tvb(), packet, protocol)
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
    if remaining < memx_memxoptions_memo_sbe_v1_10_a.common_header.size then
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

    local protocol = tree.add(parent, omi_memx_memxoptions_memo_sbe_v1_10_a, buffer(index, size), omi_memx_memxoptions_memo_sbe_v1_10_a.description, "("..size.." Bytes)")
    memx_memxoptions_memo_sbe_v1_10_a.server_packet.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
memx_memxoptions_memo_sbe_v1_10_a.client_packet.fingerprint = function(buffer)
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
memx_memxoptions_memo_sbe_v1_10_a.server_packet.fingerprint = function(buffer)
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

    -- Execution Report New Message
    if template_id == 11 then
      return true
    end

    -- Execution Report Bulk Quote Pending New Message
    if template_id == 12 then
      return true
    end

    -- Execution Report Bulk Quote Component New Message
    if template_id == 13 then
      return true
    end

    -- Execution Report Rejected Message
    if template_id == 14 then
      return true
    end

    -- Execution Report Trade Message
    if template_id == 15 then
      return true
    end

    -- Execution Report Pending Cancel Message
    if template_id == 16 then
      return true
    end

    -- Execution Report Canceled Message
    if template_id == 17 then
      return true
    end

    -- Execution Report Pending Replace Message
    if template_id == 18 then
      return true
    end

    -- Execution Report Replaced Message
    if template_id == 19 then
      return true
    end

    -- Execution Report Trade Correction Message
    if template_id == 20 then
      return true
    end

    -- Execution Report Trade Break Message
    if template_id == 21 then
      return true
    end

    -- Execution Report Restatement Message
    if template_id == 22 then
      return true
    end

    -- Pending Mass Cancel Message
    if template_id == 23 then
      return true
    end

    -- Mass Cancel Reject Message
    if template_id == 24 then
      return true
    end

    -- Mass Cancel Done Message
    if template_id == 25 then
      return true
    end

    -- Order Cancel Reject Message
    if template_id == 26 then
      return true
    end

    -- Allocation Instruction Ack Message
    if template_id == 27 then
      return true
    end

    -- Allocation Instruction Alert Message
    if template_id == 28 then
      return true
    end

    -- User Notification Message
    if template_id == 29 then
      return true
    end

    -- Mass Cancel Clear Lockout Reject Message
    if template_id == 30 then
      return true
    end

    -- Mass Cancel Clear Lockout Done Message
    if template_id == 31 then
      return true
    end

    -- Mass Cancel Bulk Clear Lockout Reject Message
    if template_id == 35 then
      return true
    end

    -- Mass Cancel Bulk Clear Lockout Accepted Message
    if template_id == 36 then
      return true
    end

    return false
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Memx MemxOptions Memo Sbe 1.10.a (Tcp)
local function omi_memx_memxoptions_memo_sbe_v1_10_a_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not memx_memxoptions_memo_sbe_v1_10_a.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not memx_memxoptions_memo_sbe_v1_10_a.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_memx_memxoptions_memo_sbe_v1_10_a
  omi_memx_memxoptions_memo_sbe_v1_10_a.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Memx MemxOptions Memo Sbe 1.10.a (Tcp)
local function omi_memx_memxoptions_memo_sbe_v1_10_a_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not memx_memxoptions_memo_sbe_v1_10_a.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not memx_memxoptions_memo_sbe_v1_10_a.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_memx_memxoptions_memo_sbe_v1_10_a
  omi_memx_memxoptions_memo_sbe_v1_10_a.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Memx MemxOptions Memo Sbe 1.10.a (Tcp): apply the heuristic of the sender's connection role
local function omi_memx_memxoptions_memo_sbe_v1_10_a_tcp_heuristic(buffer, packet, parent)
  local role = memx_memxoptions_memo_sbe_v1_10_a.role(packet)
  local initiator = omi_memx_memxoptions_memo_sbe_v1_10_a_tcp_initiator_heuristic
  local acceptor = omi_memx_memxoptions_memo_sbe_v1_10_a_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  memx_memxoptions_memo_sbe_v1_10_a.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  memx_memxoptions_memo_sbe_v1_10_a.swap(packet)

  return false
end

-- Register Heuristics for Memx MemxOptions Memo Sbe 1.10.a
omi_memx_memxoptions_memo_sbe_v1_10_a:register_heuristic("tcp", omi_memx_memxoptions_memo_sbe_v1_10_a_tcp_heuristic)

-- Register Memx MemxOptions Memo Sbe 1.10.a for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_memx_memxoptions_memo_sbe_v1_10_a)
