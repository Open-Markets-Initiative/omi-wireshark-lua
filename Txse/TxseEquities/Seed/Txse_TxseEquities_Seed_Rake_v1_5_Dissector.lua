-----------------------------------------------------------------------
-- Txse TxseEquities Seed Rake v1.5 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Texas Stock Exchange
--   Version: 1.5
--   Publication: Wednesday, December 9, 2026
--   Model: Txse.TxseEquities.Seed.Rake.v1.5
--   Specification: SEED.pdf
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

-- Txse TxseEquities Seed Rake 1.5 Protocol
local omi_txse_txseequities_seed_rake_v1_5 = Proto("Omi.Txse.TxseEquities.Seed.Rake.v1.5", "Txse TxseEquities Seed Rake 1.5")

-- Protocol table
local txse_txseequities_seed_rake_v1_5 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Txse TxseEquities Seed Rake 1.5 Fields
omi_txse_txseequities_seed_rake_v1_5.fields.cancel_at_entry_if_crossed = ProtoField.new("Cancel At Entry If Crossed", "txse.txseequities.seed.rake.v1.5.cancelatentryifcrossed", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00004000, "True to cancel the order at entry if market conditions are crossed.")
omi_txse_txseequities_seed_rake_v1_5.fields.cancel_reason = ProtoField.new("Cancel Reason", "txse.txseequities.seed.rake.v1.5.cancelreason", ftypes.INT8, nil, nil, nil, "Enum CancelReason.")
omi_txse_txseequities_seed_rake_v1_5.fields.cancel_rejected_reason = ProtoField.new("Cancel Rejected Reason", "txse.txseequities.seed.rake.v1.5.cancelrejectedreason", ftypes.INT8, nil, nil, nil, "Enum CancelRejectedReason.")
omi_txse_txseequities_seed_rake_v1_5.fields.canceled_count = ProtoField.new("Canceled Count", "txse.txseequities.seed.rake.v1.5.canceledcount", ftypes.INT32, nil, nil, nil, "The number of orders canceled from the request.")
omi_txse_txseequities_seed_rake_v1_5.fields.canceled_qty = ProtoField.new("Canceled Qty", "txse.txseequities.seed.rake.v1.5.canceledqty", ftypes.INT32, nil, nil, nil, "The quantity that was decremented or canceled from this order as a result of the self-match prevention instruction.")
omi_txse_txseequities_seed_rake_v1_5.fields.cl_ord_id = ProtoField.new("Cl Ord Id", "txse.txseequities.seed.rake.v1.5.clordid", ftypes.INT64, nil, nil, nil, "Client-specified order identifier that must increase with each new order.")
omi_txse_txseequities_seed_rake_v1_5.fields.debug_message = ProtoField.new("Debug Message", "txse.txseequities.seed.rake.v1.5.debugmessage", ftypes.STRING, nil, nil, nil, "human readable debug message")
omi_txse_txseequities_seed_rake_v1_5.fields.define_symbol_bit_fields = ProtoField.new("Define Symbol Bit Fields", "txse.txseequities.seed.rake.v1.5.definesymbolbitfields", ftypes.STRING, nil, nil, nil, "Bitfield used in DefineSymbol message.")
omi_txse_txseequities_seed_rake_v1_5.fields.display_qty = ProtoField.new("Display Qty", "txse.txseequities.seed.rake.v1.5.displayqty", ftypes.INT32, nil, nil, nil, "The quantity of the displayed replenished reserve order. Only present on reserve orders.")
omi_txse_txseequities_seed_rake_v1_5.fields.exclude_auction_orders = ProtoField.new("Exclude Auction Orders", "txse.txseequities.seed.rake.v1.5.excludeauctionorders", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "When set, auction orders are excluded from the mass cancel scope.")
omi_txse_txseequities_seed_rake_v1_5.fields.exec_id = ProtoField.new("Exec Id", "txse.txseequities.seed.rake.v1.5.execid", ftypes.INT64, nil, nil, nil, "Execution identifier.")
omi_txse_txseequities_seed_rake_v1_5.fields.exec_price = ProtoField.new("Exec Price", "txse.txseequities.seed.rake.v1.5.execprice", ftypes.DOUBLE, nil, nil, nil, "The price at which these shares were executed.")
omi_txse_txseequities_seed_rake_v1_5.fields.exec_qty = ProtoField.new("Exec Qty", "txse.txseequities.seed.rake.v1.5.execqty", ftypes.INT32, nil, nil, nil, "Number of shares that were executed.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_display_qty = ProtoField.new("Has Display Qty", "txse.txseequities.seed.rake.v1.5.hasdisplayqty", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Set when displayQty is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_display_price = ProtoField.new("Has Limit Order Accepted Display Price", "txse.txseequities.seed.rake.v1.5.haslimitorderaccepteddisplayprice", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00004000, "Set when limitOrderAcceptedDisplayPrice is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_expire_time = ProtoField.new("Has Limit Order Accepted Expire Time", "txse.txseequities.seed.rake.v1.5.haslimitorderacceptedexpiretime", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000100, "Set when limitOrderAcceptedExpireTime is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_locate_broker = ProtoField.new("Has Limit Order Accepted Locate Broker", "txse.txseequities.seed.rake.v1.5.haslimitorderacceptedlocatebroker", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00001000, "Set when limitOrderAcceptedLocateBroker is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_max_floor_qty = ProtoField.new("Has Limit Order Accepted Max Floor Qty", "txse.txseequities.seed.rake.v1.5.haslimitorderacceptedmaxfloorqty", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000010, "Set when limitOrderAcceptedMaxFloorQty is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_max_replenish_qty_range = ProtoField.new("Has Limit Order Accepted Max Replenish Qty Range", "txse.txseequities.seed.rake.v1.5.haslimitorderacceptedmaxreplenishqtyrange", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000020, "Set when limitOrderAcceptedMaxReplenishQtyRange is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_max_replenish_time_range = ProtoField.new("Has Limit Order Accepted Max Replenish Time Range", "txse.txseequities.seed.rake.v1.5.haslimitorderacceptedmaxreplenishtimerange", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000040, "Set when limitOrderAcceptedMaxReplenishTimeRange is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_member_group = ProtoField.new("Has Limit Order Accepted Member Group", "txse.txseequities.seed.rake.v1.5.haslimitorderacceptedmembergroup", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000800, "Set when limitOrderAcceptedMemberGroup is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_min_qty = ProtoField.new("Has Limit Order Accepted Min Qty", "txse.txseequities.seed.rake.v1.5.haslimitorderacceptedminqty", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000008, "Set when limitOrderAcceptedMinQty is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_min_qty_instruction = ProtoField.new("Has Limit Order Accepted Min Qty Instruction", "txse.txseequities.seed.rake.v1.5.haslimitorderacceptedminqtyinstruction", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00008000, "Set when limitOrderAcceptedMinQtyInstruction is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_mpid = ProtoField.new("Has Limit Order Accepted Mpid", "txse.txseequities.seed.rake.v1.5.haslimitorderacceptedmpid", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000400, "Set when limitOrderAcceptedMpid is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_price_slide_instruction = ProtoField.new("Has Limit Order Accepted Price Slide Instruction", "txse.txseequities.seed.rake.v1.5.haslimitorderacceptedpriceslideinstruction", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000004, "Set when limitOrderAcceptedPriceSlideInstruction is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_rank_price = ProtoField.new("Has Limit Order Accepted Rank Price", "txse.txseequities.seed.rake.v1.5.haslimitorderacceptedrankprice", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00002000, "Set when limitOrderAcceptedRankPrice is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_reference_price_target = ProtoField.new("Has Limit Order Accepted Reference Price Target", "txse.txseequities.seed.rake.v1.5.haslimitorderacceptedreferencepricetarget", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000080, "Set when limitOrderAcceptedReferencePriceTarget is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_self_match_instruction = ProtoField.new("Has Limit Order Accepted Self Match Instruction", "txse.txseequities.seed.rake.v1.5.haslimitorderacceptedselfmatchinstruction", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000002, "Set when limitOrderAcceptedSelfMatchInstruction is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_self_match_scope = ProtoField.new("Has Limit Order Accepted Self Match Scope", "txse.txseequities.seed.rake.v1.5.haslimitorderacceptedselfmatchscope", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000001, "Set when limitOrderAcceptedSelfMatchScope is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_user_data = ProtoField.new("Has Limit Order Accepted User Data", "txse.txseequities.seed.rake.v1.5.haslimitorderaccepteduserdata", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000200, "Set when limitOrderAcceptedUserData is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_expire_time = ProtoField.new("Has Limit Order Expire Time", "txse.txseequities.seed.rake.v1.5.haslimitorderexpiretime", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000100, "Set when limitOrderExpireTime is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_locate_broker = ProtoField.new("Has Limit Order Locate Broker", "txse.txseequities.seed.rake.v1.5.haslimitorderlocatebroker", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00001000, "Set when limitOrderLocateBroker is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_max_floor_qty = ProtoField.new("Has Limit Order Max Floor Qty", "txse.txseequities.seed.rake.v1.5.haslimitordermaxfloorqty", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000010, "Set when limitOrderMaxFloorQty is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_max_replenish_qty_range = ProtoField.new("Has Limit Order Max Replenish Qty Range", "txse.txseequities.seed.rake.v1.5.haslimitordermaxreplenishqtyrange", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000020, "Set when limitOrderMaxReplenishQtyRange is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_max_replenish_time_range = ProtoField.new("Has Limit Order Max Replenish Time Range", "txse.txseequities.seed.rake.v1.5.haslimitordermaxreplenishtimerange", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000040, "Set when limitOrderMaxReplenishTimeRange is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_member_group = ProtoField.new("Has Limit Order Member Group", "txse.txseequities.seed.rake.v1.5.haslimitordermembergroup", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000800, "Set when limitOrderMemberGroup is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_min_qty = ProtoField.new("Has Limit Order Min Qty", "txse.txseequities.seed.rake.v1.5.haslimitorderminqty", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000008, "Set when limitOrderMinQty is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_min_qty_instruction = ProtoField.new("Has Limit Order Min Qty Instruction", "txse.txseequities.seed.rake.v1.5.haslimitorderminqtyinstruction", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00002000, "Set when limitOrderMinQtyInstruction is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_mpid = ProtoField.new("Has Limit Order Mpid", "txse.txseequities.seed.rake.v1.5.haslimitordermpid", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000400, "Set when limitOrderMpid is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_price_slide_instruction = ProtoField.new("Has Limit Order Price Slide Instruction", "txse.txseequities.seed.rake.v1.5.haslimitorderpriceslideinstruction", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000004, "Set when limitOrderPriceSlideInstruction is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_reference_price_target = ProtoField.new("Has Limit Order Reference Price Target", "txse.txseequities.seed.rake.v1.5.haslimitorderreferencepricetarget", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000080, "Set when limitOrderReferencePriceTarget is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_expire_time = ProtoField.new("Has Limit Order Rejected Expire Time", "txse.txseequities.seed.rake.v1.5.haslimitorderrejectedexpiretime", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000100, "Set when limitOrderRejectedExpireTime is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_locate_broker = ProtoField.new("Has Limit Order Rejected Locate Broker", "txse.txseequities.seed.rake.v1.5.haslimitorderrejectedlocatebroker", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00001000, "Set when limitOrderRejectedLocateBroker is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_max_floor_qty = ProtoField.new("Has Limit Order Rejected Max Floor Qty", "txse.txseequities.seed.rake.v1.5.haslimitorderrejectedmaxfloorqty", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000010, "Set when limitOrderRejectedMaxFloorQty is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_max_replenish_qty_range = ProtoField.new("Has Limit Order Rejected Max Replenish Qty Range", "txse.txseequities.seed.rake.v1.5.haslimitorderrejectedmaxreplenishqtyrange", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000020, "Set when limitOrderRejectedMaxReplenishQtyRange is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_max_replenish_time_range = ProtoField.new("Has Limit Order Rejected Max Replenish Time Range", "txse.txseequities.seed.rake.v1.5.haslimitorderrejectedmaxreplenishtimerange", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000040, "Set when limitOrderRejectedMaxReplenishTimeRange is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_member_group = ProtoField.new("Has Limit Order Rejected Member Group", "txse.txseequities.seed.rake.v1.5.haslimitorderrejectedmembergroup", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000800, "Set when limitOrderRejectedMemberGroup is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_min_qty = ProtoField.new("Has Limit Order Rejected Min Qty", "txse.txseequities.seed.rake.v1.5.haslimitorderrejectedminqty", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000008, "Set when limitOrderRejectedMinQty is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_min_qty_instruction = ProtoField.new("Has Limit Order Rejected Min Qty Instruction", "txse.txseequities.seed.rake.v1.5.haslimitorderrejectedminqtyinstruction", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00002000, "Set when limitOrderRejectedMinQtyInstruction is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_mpid = ProtoField.new("Has Limit Order Rejected Mpid", "txse.txseequities.seed.rake.v1.5.haslimitorderrejectedmpid", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000400, "Set when limitOrderRejectedMpid is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_price_slide_instruction = ProtoField.new("Has Limit Order Rejected Price Slide Instruction", "txse.txseequities.seed.rake.v1.5.haslimitorderrejectedpriceslideinstruction", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000004, "Set when limitOrderRejectedPriceSlideInstruction is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_reference_price_target = ProtoField.new("Has Limit Order Rejected Reference Price Target", "txse.txseequities.seed.rake.v1.5.haslimitorderrejectedreferencepricetarget", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000080, "Set when limitOrderRejectedReferencePriceTarget is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_self_match_instruction = ProtoField.new("Has Limit Order Rejected Self Match Instruction", "txse.txseequities.seed.rake.v1.5.haslimitorderrejectedselfmatchinstruction", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000002, "Set when limitOrderRejectedSelfMatchInstruction is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_self_match_scope = ProtoField.new("Has Limit Order Rejected Self Match Scope", "txse.txseequities.seed.rake.v1.5.haslimitorderrejectedselfmatchscope", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000001, "Set when limitOrderRejectedSelfMatchScope is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_user_data = ProtoField.new("Has Limit Order Rejected User Data", "txse.txseequities.seed.rake.v1.5.haslimitorderrejecteduserdata", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000200, "Set when limitOrderRejectedUserData is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_self_match_instruction = ProtoField.new("Has Limit Order Self Match Instruction", "txse.txseequities.seed.rake.v1.5.haslimitorderselfmatchinstruction", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000002, "Set when limitOrderSelfMatchInstruction is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_self_match_scope = ProtoField.new("Has Limit Order Self Match Scope", "txse.txseequities.seed.rake.v1.5.haslimitorderselfmatchscope", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000001, "Set when limitOrderSelfMatchScope is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_user_data = ProtoField.new("Has Limit Order User Data", "txse.txseequities.seed.rake.v1.5.haslimitorderuserdata", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000200, "Set when limitOrderUserData is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_accepted_locate_broker = ProtoField.new("Has Market Order Accepted Locate Broker", "txse.txseequities.seed.rake.v1.5.hasmarketorderacceptedlocatebroker", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "Set when marketOrderAcceptedLocateBroker is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_accepted_member_group = ProtoField.new("Has Market Order Accepted Member Group", "txse.txseequities.seed.rake.v1.5.hasmarketorderacceptedmembergroup", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "Set when marketOrderAcceptedMemberGroup is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_accepted_mpid = ProtoField.new("Has Market Order Accepted Mpid", "txse.txseequities.seed.rake.v1.5.hasmarketorderacceptedmpid", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "Set when marketOrderAcceptedMpid is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_accepted_self_match_instruction = ProtoField.new("Has Market Order Accepted Self Match Instruction", "txse.txseequities.seed.rake.v1.5.hasmarketorderacceptedselfmatchinstruction", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "Set when marketOrderAcceptedSelfMatchInstruction is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_accepted_self_match_scope = ProtoField.new("Has Market Order Accepted Self Match Scope", "txse.txseequities.seed.rake.v1.5.hasmarketorderacceptedselfmatchscope", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "Set when marketOrderAcceptedSelfMatchScope is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_accepted_user_data = ProtoField.new("Has Market Order Accepted User Data", "txse.txseequities.seed.rake.v1.5.hasmarketorderaccepteduserdata", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "Set when marketOrderAcceptedUserData is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_locate_broker = ProtoField.new("Has Market Order Locate Broker", "txse.txseequities.seed.rake.v1.5.hasmarketorderlocatebroker", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "Set when marketOrderLocateBroker is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_member_group = ProtoField.new("Has Market Order Member Group", "txse.txseequities.seed.rake.v1.5.hasmarketordermembergroup", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "Set when marketOrderMemberGroup is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_mpid = ProtoField.new("Has Market Order Mpid", "txse.txseequities.seed.rake.v1.5.hasmarketordermpid", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "Set when marketOrderMpid is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_rejected_locate_broker = ProtoField.new("Has Market Order Rejected Locate Broker", "txse.txseequities.seed.rake.v1.5.hasmarketorderrejectedlocatebroker", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "Set when marketOrderRejectedLocateBroker is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_rejected_member_group = ProtoField.new("Has Market Order Rejected Member Group", "txse.txseequities.seed.rake.v1.5.hasmarketorderrejectedmembergroup", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "Set when marketOrderRejectedMemberGroup is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_rejected_mpid = ProtoField.new("Has Market Order Rejected Mpid", "txse.txseequities.seed.rake.v1.5.hasmarketorderrejectedmpid", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "Set when marketOrderRejectedMpid is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_rejected_self_match_instruction = ProtoField.new("Has Market Order Rejected Self Match Instruction", "txse.txseequities.seed.rake.v1.5.hasmarketorderrejectedselfmatchinstruction", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "Set when marketOrderRejectedSelfMatchInstruction is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_rejected_self_match_scope = ProtoField.new("Has Market Order Rejected Self Match Scope", "txse.txseequities.seed.rake.v1.5.hasmarketorderrejectedselfmatchscope", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "Set when marketOrderRejectedSelfMatchScope is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_rejected_user_data = ProtoField.new("Has Market Order Rejected User Data", "txse.txseequities.seed.rake.v1.5.hasmarketorderrejecteduserdata", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "Set when marketOrderRejectedUserData is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_self_match_instruction = ProtoField.new("Has Market Order Self Match Instruction", "txse.txseequities.seed.rake.v1.5.hasmarketorderselfmatchinstruction", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "Set when marketOrderSelfMatchInstruction is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_self_match_scope = ProtoField.new("Has Market Order Self Match Scope", "txse.txseequities.seed.rake.v1.5.hasmarketorderselfmatchscope", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "Set when marketOrderSelfMatchScope is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_user_data = ProtoField.new("Has Market Order User Data", "txse.txseequities.seed.rake.v1.5.hasmarketorderuserdata", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "Set when marketOrderUserData is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_mass_cancel_accepted_cl_ord_id = ProtoField.new("Has Mass Cancel Accepted Cl Ord Id", "txse.txseequities.seed.rake.v1.5.hasmasscancelacceptedclordid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Set when massCancelAcceptedClOrdId is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_mass_cancel_accepted_member_group = ProtoField.new("Has Mass Cancel Accepted Member Group", "txse.txseequities.seed.rake.v1.5.hasmasscancelacceptedmembergroup", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Set when massCancelAcceptedMemberGroup is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_mass_cancel_accepted_mpid = ProtoField.new("Has Mass Cancel Accepted Mpid", "txse.txseequities.seed.rake.v1.5.hasmasscancelacceptedmpid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Set when massCancelAcceptedMpid is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_mass_cancel_accepted_sender_comp = ProtoField.new("Has Mass Cancel Accepted Sender Comp", "txse.txseequities.seed.rake.v1.5.hasmasscancelacceptedsendercomp", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Set when massCancelAcceptedSenderComp is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_mass_cancel_cl_ord_id = ProtoField.new("Has Mass Cancel Cl Ord Id", "txse.txseequities.seed.rake.v1.5.hasmasscancelclordid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Set when massCancelClOrdId is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_mass_cancel_member_group = ProtoField.new("Has Mass Cancel Member Group", "txse.txseequities.seed.rake.v1.5.hasmasscancelmembergroup", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Set when massCancelMemberGroup is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_mass_cancel_mpid = ProtoField.new("Has Mass Cancel Mpid", "txse.txseequities.seed.rake.v1.5.hasmasscancelmpid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Set when massCancelMpid is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_mass_cancel_rejected_cl_ord_id = ProtoField.new("Has Mass Cancel Rejected Cl Ord Id", "txse.txseequities.seed.rake.v1.5.hasmasscancelrejectedclordid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Set when massCancelRejectedClOrdId is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_mass_cancel_rejected_member_group = ProtoField.new("Has Mass Cancel Rejected Member Group", "txse.txseequities.seed.rake.v1.5.hasmasscancelrejectedmembergroup", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Set when massCancelRejectedMemberGroup is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_mass_cancel_rejected_mpid = ProtoField.new("Has Mass Cancel Rejected Mpid", "txse.txseequities.seed.rake.v1.5.hasmasscancelrejectedmpid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Set when massCancelRejectedMpid is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_mass_cancel_rejected_sender_comp = ProtoField.new("Has Mass Cancel Rejected Sender Comp", "txse.txseequities.seed.rake.v1.5.hasmasscancelrejectedsendercomp", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Set when massCancelRejectedSenderComp is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_mass_cancel_sender_comp = ProtoField.new("Has Mass Cancel Sender Comp", "txse.txseequities.seed.rake.v1.5.hasmasscancelsendercomp", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Set when massCancelSenderComp is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_modify_order_bit_fields = ProtoField.new("Has Modify Order Bit Fields", "txse.txseequities.seed.rake.v1.5.hasmodifyorderbitfields", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Set when modifyOrderBitFields is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_modify_order_locate_broker = ProtoField.new("Has Modify Order Locate Broker", "txse.txseequities.seed.rake.v1.5.hasmodifyorderlocatebroker", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Set when modifyOrderLocateBroker is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_modify_order_order_qty = ProtoField.new("Has Modify Order Order Qty", "txse.txseequities.seed.rake.v1.5.hasmodifyorderorderqty", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Set when modifyOrderOrderQty is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_modify_rejected_bit_fields = ProtoField.new("Has Modify Rejected Bit Fields", "txse.txseequities.seed.rake.v1.5.hasmodifyrejectedbitfields", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Set when modifyRejectedBitFields is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_modify_rejected_locate_broker = ProtoField.new("Has Modify Rejected Locate Broker", "txse.txseequities.seed.rake.v1.5.hasmodifyrejectedlocatebroker", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Set when modifyRejectedLocateBroker is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_modify_rejected_order_qty = ProtoField.new("Has Modify Rejected Order Qty", "txse.txseequities.seed.rake.v1.5.hasmodifyrejectedorderqty", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Set when modifyRejectedOrderQty is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_order_modified_bit_fields = ProtoField.new("Has Order Modified Bit Fields", "txse.txseequities.seed.rake.v1.5.hasordermodifiedbitfields", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Set when orderModifiedBitFields is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_order_modified_locate_broker = ProtoField.new("Has Order Modified Locate Broker", "txse.txseequities.seed.rake.v1.5.hasordermodifiedlocatebroker", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Set when orderModifiedLocateBroker is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_order_modified_min_qty = ProtoField.new("Has Order Modified Min Qty", "txse.txseequities.seed.rake.v1.5.hasordermodifiedminqty", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Set when orderModifiedMinQty is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_order_modified_order_qty = ProtoField.new("Has Order Modified Order Qty", "txse.txseequities.seed.rake.v1.5.hasordermodifiedorderqty", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Set when orderModifiedOrderQty is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_order_replaced_display_price = ProtoField.new("Has Order Replaced Display Price", "txse.txseequities.seed.rake.v1.5.hasorderreplaceddisplayprice", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0200, "Set when orderReplacedDisplayPrice is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_order_replaced_locate_broker = ProtoField.new("Has Order Replaced Locate Broker", "txse.txseequities.seed.rake.v1.5.hasorderreplacedlocatebroker", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0080, "Set when orderReplacedLocateBroker is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_order_replaced_max_floor_qty = ProtoField.new("Has Order Replaced Max Floor Qty", "txse.txseequities.seed.rake.v1.5.hasorderreplacedmaxfloorqty", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "Set when orderReplacedMaxFloorQty is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_order_replaced_min_qty = ProtoField.new("Has Order Replaced Min Qty", "txse.txseequities.seed.rake.v1.5.hasorderreplacedminqty", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0400, "Set when orderReplacedMinQty is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_order_replaced_order_qty = ProtoField.new("Has Order Replaced Order Qty", "txse.txseequities.seed.rake.v1.5.hasorderreplacedorderqty", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "Set when orderReplacedOrderQty is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_order_replaced_price = ProtoField.new("Has Order Replaced Price", "txse.txseequities.seed.rake.v1.5.hasorderreplacedprice", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "Set when orderReplacedPrice is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_order_replaced_price_slide_instruction = ProtoField.new("Has Order Replaced Price Slide Instruction", "txse.txseequities.seed.rake.v1.5.hasorderreplacedpriceslideinstruction", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "Set when orderReplacedPriceSlideInstruction is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_order_replaced_rank_price = ProtoField.new("Has Order Replaced Rank Price", "txse.txseequities.seed.rake.v1.5.hasorderreplacedrankprice", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0100, "Set when orderReplacedRankPrice is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_order_replaced_reference_price_target = ProtoField.new("Has Order Replaced Reference Price Target", "txse.txseequities.seed.rake.v1.5.hasorderreplacedreferencepricetarget", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0040, "Set when orderReplacedReferencePriceTarget is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_order_replaced_self_match_instruction = ProtoField.new("Has Order Replaced Self Match Instruction", "txse.txseequities.seed.rake.v1.5.hasorderreplacedselfmatchinstruction", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "Set when orderReplacedSelfMatchInstruction is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_order_replaced_self_match_scope = ProtoField.new("Has Order Replaced Self Match Scope", "txse.txseequities.seed.rake.v1.5.hasorderreplacedselfmatchscope", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "Set when orderReplacedSelfMatchScope is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_order_restated_display_price = ProtoField.new("Has Order Restated Display Price", "txse.txseequities.seed.rake.v1.5.hasorderrestateddisplayprice", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Set when orderRestatedDisplayPrice is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_order_restated_rank_price = ProtoField.new("Has Order Restated Rank Price", "txse.txseequities.seed.rake.v1.5.hasorderrestatedrankprice", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Set when orderRestatedRankPrice is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_order_locate_broker = ProtoField.new("Has Replace Order Locate Broker", "txse.txseequities.seed.rake.v1.5.hasreplaceorderlocatebroker", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0080, "Set when replaceOrderLocateBroker is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_order_max_floor_qty = ProtoField.new("Has Replace Order Max Floor Qty", "txse.txseequities.seed.rake.v1.5.hasreplaceordermaxfloorqty", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "Set when replaceOrderMaxFloorQty is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_order_min_qty = ProtoField.new("Has Replace Order Min Qty", "txse.txseequities.seed.rake.v1.5.hasreplaceorderminqty", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0100, "Set when replaceOrderMinQty is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_order_order_qty = ProtoField.new("Has Replace Order Order Qty", "txse.txseequities.seed.rake.v1.5.hasreplaceorderorderqty", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "Set when replaceOrderOrderQty is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_order_price = ProtoField.new("Has Replace Order Price", "txse.txseequities.seed.rake.v1.5.hasreplaceorderprice", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "Set when replaceOrderPrice is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_order_price_slide_instruction = ProtoField.new("Has Replace Order Price Slide Instruction", "txse.txseequities.seed.rake.v1.5.hasreplaceorderpriceslideinstruction", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "Set when replaceOrderPriceSlideInstruction is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_order_reference_price_target = ProtoField.new("Has Replace Order Reference Price Target", "txse.txseequities.seed.rake.v1.5.hasreplaceorderreferencepricetarget", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0040, "Set when replaceOrderReferencePriceTarget is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_order_self_match_instruction = ProtoField.new("Has Replace Order Self Match Instruction", "txse.txseequities.seed.rake.v1.5.hasreplaceorderselfmatchinstruction", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "Set when replaceOrderSelfMatchInstruction is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_order_self_match_scope = ProtoField.new("Has Replace Order Self Match Scope", "txse.txseequities.seed.rake.v1.5.hasreplaceorderselfmatchscope", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "Set when replaceOrderSelfMatchScope is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_rejected_locate_broker = ProtoField.new("Has Replace Rejected Locate Broker", "txse.txseequities.seed.rake.v1.5.hasreplacerejectedlocatebroker", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0080, "Set when replaceRejectedLocateBroker is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_rejected_max_floor_qty = ProtoField.new("Has Replace Rejected Max Floor Qty", "txse.txseequities.seed.rake.v1.5.hasreplacerejectedmaxfloorqty", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "Set when replaceRejectedMaxFloorQty is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_rejected_min_qty = ProtoField.new("Has Replace Rejected Min Qty", "txse.txseequities.seed.rake.v1.5.hasreplacerejectedminqty", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0100, "Set when replaceRejectedMinQty is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_rejected_order_qty = ProtoField.new("Has Replace Rejected Order Qty", "txse.txseequities.seed.rake.v1.5.hasreplacerejectedorderqty", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "Set when replaceRejectedOrderQty is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_rejected_price = ProtoField.new("Has Replace Rejected Price", "txse.txseequities.seed.rake.v1.5.hasreplacerejectedprice", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "Set when replaceRejectedPrice is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_rejected_price_slide_instruction = ProtoField.new("Has Replace Rejected Price Slide Instruction", "txse.txseequities.seed.rake.v1.5.hasreplacerejectedpriceslideinstruction", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "Set when replaceRejectedPriceSlideInstruction is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_rejected_reference_price_target = ProtoField.new("Has Replace Rejected Reference Price Target", "txse.txseequities.seed.rake.v1.5.hasreplacerejectedreferencepricetarget", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0040, "Set when replaceRejectedReferencePriceTarget is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_rejected_self_match_instruction = ProtoField.new("Has Replace Rejected Self Match Instruction", "txse.txseequities.seed.rake.v1.5.hasreplacerejectedselfmatchinstruction", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "Set when replaceRejectedSelfMatchInstruction is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_rejected_self_match_scope = ProtoField.new("Has Replace Rejected Self Match Scope", "txse.txseequities.seed.rake.v1.5.hasreplacerejectedselfmatchscope", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "Set when replaceRejectedSelfMatchScope is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_symbol_status_operational_halt_reason = ProtoField.new("Has Symbol Status Operational Halt Reason", "txse.txseequities.seed.rake.v1.5.hassymbolstatusoperationalhaltreason", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Set when symbolStatusOperationalHaltReason is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_symbol_status_regulatory_halt_reason = ProtoField.new("Has Symbol Status Regulatory Halt Reason", "txse.txseequities.seed.rake.v1.5.hassymbolstatusregulatoryhaltreason", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Set when symbolStatusRegulatoryHaltReason is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_trading_session_status_operational_halt_reason = ProtoField.new("Has Trading Session Status Operational Halt Reason", "txse.txseequities.seed.rake.v1.5.hastradingsessionstatusoperationalhaltreason", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Set when tradingSessionStatusOperationalHaltReason is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.has_trading_session_status_regulatory_halt_reason = ProtoField.new("Has Trading Session Status Regulatory Halt Reason", "txse.txseequities.seed.rake.v1.5.hastradingsessionstatusregulatoryhaltreason", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Set when tradingSessionStatusRegulatoryHaltReason is present.")
omi_txse_txseequities_seed_rake_v1_5.fields.highest_known_sequence_number = ProtoField.new("Highest Known Sequence Number", "txse.txseequities.seed.rake.v1.5.highestknownsequencenumber", ftypes.INT64, nil, nil, nil, "The highest sequence number the server knows at the time of logon")
omi_txse_txseequities_seed_rake_v1_5.fields.instance = ProtoField.new("Instance", "txse.txseequities.seed.rake.v1.5.instance", ftypes.INT32, nil, nil, nil, "Informational only. A unique ID for this RAKE server instance. Differs between primary and backup; a change on successive intra-day connections indicates the server has been restarted.")
omi_txse_txseequities_seed_rake_v1_5.fields.is_hidden = ProtoField.new("Is Hidden", "txse.txseequities.seed.rake.v1.5.ishidden", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00001000, "True if any of the order quantity is hidden, false for order quantity to be displayed.")
omi_txse_txseequities_seed_rake_v1_5.fields.is_iso = ProtoField.new("Is Iso", "txse.txseequities.seed.rake.v1.5.isiso", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000800, "True for Reg NMS Intermarket sweep orders, false otherwise.")
omi_txse_txseequities_seed_rake_v1_5.fields.is_locate_required = ProtoField.new("Is Locate Required", "txse.txseequities.seed.rake.v1.5.islocaterequired", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00000008, "True if a locate is required for short-sale, false otherwise.")
omi_txse_txseequities_seed_rake_v1_5.fields.is_post_only = ProtoField.new("Is Post Only", "txse.txseequities.seed.rake.v1.5.ispostonly", ftypes.UINT32, {[0]="No", [1]="Yes"}, base.DEC, 0x00002000, "True to only add the order to the book if it would be added as a resting order with no quantity executed.")
omi_txse_txseequities_seed_rake_v1_5.fields.is_test = ProtoField.new("Is Test", "txse.txseequities.seed.rake.v1.5.istest", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Test symbol flag.")
omi_txse_txseequities_seed_rake_v1_5.fields.leaves_qty = ProtoField.new("Leaves Qty", "txse.txseequities.seed.rake.v1.5.leavesqty", ftypes.INT32, nil, nil, nil, "Number of shares that were still available to execute after the modify.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_bit_fields = ProtoField.new("Limit Order Accepted Bit Fields", "txse.txseequities.seed.rake.v1.5.limitorderacceptedbitfields", ftypes.STRING, nil, nil, nil, "Bitfield used in LimitOrder, LimitOrderAccepted, and LimitOrderRejected messages.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_display_price = ProtoField.new("Limit Order Accepted Display Price", "txse.txseequities.seed.rake.v1.5.limitorderaccepteddisplayprice", ftypes.DOUBLE, nil, nil, nil, "Optional display price, when different from limit price.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_expire_time_utc = ProtoField.new("Limit Order Accepted Expire Time", "txse.txseequities.seed.rake.v1.5.limitorderacceptedexpiretime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Timestamp at which the order's open quantity will be canceled, valid only with GTT time in force.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_expire_time = ProtoField.new("Limit Order Accepted Expire Time", "txse.txseequities.seed.rake.v1.5.limitorderacceptedexpiretime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Timestamp at which the order's open quantity will be canceled, valid only with GTT time in force.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_locate_broker = ProtoField.new("Limit Order Accepted Locate Broker", "txse.txseequities.seed.rake.v1.5.limitorderacceptedlocatebroker", ftypes.STRING, nil, nil, nil, "Identifies the broker that has loaned the stock to settle the short sale.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_max_floor_qty = ProtoField.new("Limit Order Accepted Max Floor Qty", "txse.txseequities.seed.rake.v1.5.limitorderacceptedmaxfloorqty", ftypes.INT32, nil, nil, nil, "Quantity to be displayed at one time with remaining quantity not displayed on the book.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_max_replenish_qty_range = ProtoField.new("Limit Order Accepted Max Replenish Qty Range", "txse.txseequities.seed.rake.v1.5.limitorderacceptedmaxreplenishqtyrange", ftypes.INT32, nil, nil, nil, "Defines the maximum range to be used when calculating a random refresh quantity.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_max_replenish_time_range = ProtoField.new("Limit Order Accepted Max Replenish Time Range", "txse.txseequities.seed.rake.v1.5.limitorderacceptedmaxreplenishtimerange", ftypes.INT64, nil, nil, nil, "Defines the maximum range to be used when calculating a random refresh time, in nanoseconds.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_member_group = ProtoField.new("Limit Order Accepted Member Group", "txse.txseequities.seed.rake.v1.5.limitorderacceptedmembergroup", ftypes.STRING, nil, nil, nil, "Member supplied grouping.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_min_qty = ProtoField.new("Limit Order Accepted Min Qty", "txse.txseequities.seed.rake.v1.5.limitorderacceptedminqty", ftypes.INT32, nil, nil, nil, "Smallest number of shares the order will execute.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_min_qty_instruction = ProtoField.new("Limit Order Accepted Min Qty Instruction", "txse.txseequities.seed.rake.v1.5.limitorderacceptedminqtyinstruction", ftypes.INT8, nil, nil, nil, "Enum LimitOrderAcceptedMinQtyInstruction. The MinQtyInstruction applied to the order.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_mpid = ProtoField.new("Limit Order Accepted Mpid", "txse.txseequities.seed.rake.v1.5.limitorderacceptedmpid", ftypes.STRING, nil, nil, nil, "Market Participant Identifier.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_presence_bits = ProtoField.new("Limit Order Accepted Presence Bits", "txse.txseequities.seed.rake.v1.5.limitorderacceptedpresencebits", ftypes.STRING, nil, nil, nil, "Presence bit flags for optional fields in the enclosing message.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_price_slide_instruction = ProtoField.new("Limit Order Accepted Price Slide Instruction", "txse.txseequities.seed.rake.v1.5.limitorderacceptedpriceslideinstruction", ftypes.INT8, nil, nil, nil, "Enum LimitOrderAcceptedPriceSlideInstruction.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_rank_price = ProtoField.new("Limit Order Accepted Rank Price", "txse.txseequities.seed.rake.v1.5.limitorderacceptedrankprice", ftypes.DOUBLE, nil, nil, nil, "Optional rank price, when different from limit price.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_reference_price_target = ProtoField.new("Limit Order Accepted Reference Price Target", "txse.txseequities.seed.rake.v1.5.limitorderacceptedreferencepricetarget", ftypes.INT16, nil, nil, nil, "The target relative to the reference base price in basis points of the NBBO spread.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_self_match_instruction = ProtoField.new("Limit Order Accepted Self Match Instruction", "txse.txseequities.seed.rake.v1.5.limitorderacceptedselfmatchinstruction", ftypes.INT8, nil, nil, nil, "Enum LimitOrderAcceptedSelfMatchInstruction.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_self_match_scope = ProtoField.new("Limit Order Accepted Self Match Scope", "txse.txseequities.seed.rake.v1.5.limitorderacceptedselfmatchscope", ftypes.INT8, nil, nil, nil, "Enum LimitOrderAcceptedSelfMatchScope.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_user_data = ProtoField.new("Limit Order Accepted User Data", "txse.txseequities.seed.rake.v1.5.limitorderaccepteduserdata", ftypes.INT64, nil, nil, nil, "Pass-through field for use by clients, not used by the Exchange.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_bit_fields = ProtoField.new("Limit Order Bit Fields", "txse.txseequities.seed.rake.v1.5.limitorderbitfields", ftypes.STRING, nil, nil, nil, "Bitfield used in LimitOrder, LimitOrderAccepted, and LimitOrderRejected messages.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_expire_time_utc = ProtoField.new("Limit Order Expire Time", "txse.txseequities.seed.rake.v1.5.limitorderexpiretime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Timestamp at which the order's open quantity will be canceled, valid only with GTT time in force.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_expire_time = ProtoField.new("Limit Order Expire Time", "txse.txseequities.seed.rake.v1.5.limitorderexpiretime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Timestamp at which the order's open quantity will be canceled, valid only with GTT time in force.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_locate_broker = ProtoField.new("Limit Order Locate Broker", "txse.txseequities.seed.rake.v1.5.limitorderlocatebroker", ftypes.STRING, nil, nil, nil, "Identifies the broker that has loaned the stock to settle the short sale.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_max_floor_qty = ProtoField.new("Limit Order Max Floor Qty", "txse.txseequities.seed.rake.v1.5.limitordermaxfloorqty", ftypes.INT32, nil, nil, nil, "Quantity to be displayed at one time with remaining quantity not displayed on the book.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_max_replenish_qty_range = ProtoField.new("Limit Order Max Replenish Qty Range", "txse.txseequities.seed.rake.v1.5.limitordermaxreplenishqtyrange", ftypes.INT32, nil, nil, nil, "Defines the maximum range to be used when calculating a random refresh quantity.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_max_replenish_time_range = ProtoField.new("Limit Order Max Replenish Time Range", "txse.txseequities.seed.rake.v1.5.limitordermaxreplenishtimerange", ftypes.INT64, nil, nil, nil, "Defines the maximum range to be used when calculating a random refresh time, in nanoseconds.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_member_group = ProtoField.new("Limit Order Member Group", "txse.txseequities.seed.rake.v1.5.limitordermembergroup", ftypes.STRING, nil, nil, nil, "Member supplied grouping.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_min_qty = ProtoField.new("Limit Order Min Qty", "txse.txseequities.seed.rake.v1.5.limitorderminqty", ftypes.INT32, nil, nil, nil, "Smallest number of shares the order will execute.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_min_qty_instruction = ProtoField.new("Limit Order Min Qty Instruction", "txse.txseequities.seed.rake.v1.5.limitorderminqtyinstruction", ftypes.INT8, nil, nil, nil, "Enum LimitOrderMinQtyInstruction. Overrides the MinQtyInstruction in Port Settings.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_mpid = ProtoField.new("Limit Order Mpid", "txse.txseequities.seed.rake.v1.5.limitordermpid", ftypes.STRING, nil, nil, nil, "Market Participant Identifier. Upper-case alpha only.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_presence_bits = ProtoField.new("Limit Order Presence Bits", "txse.txseequities.seed.rake.v1.5.limitorderpresencebits", ftypes.STRING, nil, nil, nil, "Presence bit flags for optional fields in the enclosing message.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_price_slide_instruction = ProtoField.new("Limit Order Price Slide Instruction", "txse.txseequities.seed.rake.v1.5.limitorderpriceslideinstruction", ftypes.INT8, nil, nil, nil, "Enum LimitOrderPriceSlideInstruction.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_reference_price_target = ProtoField.new("Limit Order Reference Price Target", "txse.txseequities.seed.rake.v1.5.limitorderreferencepricetarget", ftypes.INT16, nil, nil, nil, "The target relative to the reference base price in basis points of the NBBO spread.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_bit_fields = ProtoField.new("Limit Order Rejected Bit Fields", "txse.txseequities.seed.rake.v1.5.limitorderrejectedbitfields", ftypes.STRING, nil, nil, nil, "Bitfield used in LimitOrder, LimitOrderAccepted, and LimitOrderRejected messages.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_expire_time_utc = ProtoField.new("Limit Order Rejected Expire Time", "txse.txseequities.seed.rake.v1.5.limitorderrejectedexpiretime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Timestamp at which the order will be canceled.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_expire_time = ProtoField.new("Limit Order Rejected Expire Time", "txse.txseequities.seed.rake.v1.5.limitorderrejectedexpiretime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Timestamp at which the order will be canceled.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_locate_broker = ProtoField.new("Limit Order Rejected Locate Broker", "txse.txseequities.seed.rake.v1.5.limitorderrejectedlocatebroker", ftypes.STRING, nil, nil, nil, "Locate broker.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_max_floor_qty = ProtoField.new("Limit Order Rejected Max Floor Qty", "txse.txseequities.seed.rake.v1.5.limitorderrejectedmaxfloorqty", ftypes.INT32, nil, nil, nil, "Quantity to be displayed at one time.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_max_replenish_qty_range = ProtoField.new("Limit Order Rejected Max Replenish Qty Range", "txse.txseequities.seed.rake.v1.5.limitorderrejectedmaxreplenishqtyrange", ftypes.INT32, nil, nil, nil, "Maximum range for random refresh quantity.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_max_replenish_time_range = ProtoField.new("Limit Order Rejected Max Replenish Time Range", "txse.txseequities.seed.rake.v1.5.limitorderrejectedmaxreplenishtimerange", ftypes.INT64, nil, nil, nil, "Maximum range for random refresh time.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_member_group = ProtoField.new("Limit Order Rejected Member Group", "txse.txseequities.seed.rake.v1.5.limitorderrejectedmembergroup", ftypes.STRING, nil, nil, nil, "Member supplied grouping.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_min_qty = ProtoField.new("Limit Order Rejected Min Qty", "txse.txseequities.seed.rake.v1.5.limitorderrejectedminqty", ftypes.INT32, nil, nil, nil, "Smallest number of shares the order will execute.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_min_qty_instruction = ProtoField.new("Limit Order Rejected Min Qty Instruction", "txse.txseequities.seed.rake.v1.5.limitorderrejectedminqtyinstruction", ftypes.INT8, nil, nil, nil, "Enum LimitOrderRejectedMinQtyInstruction. Determines the behavior of a resting order with a minimum quantity.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_mpid = ProtoField.new("Limit Order Rejected Mpid", "txse.txseequities.seed.rake.v1.5.limitorderrejectedmpid", ftypes.STRING, nil, nil, nil, "Market Participant Identifier.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_presence_bits = ProtoField.new("Limit Order Rejected Presence Bits", "txse.txseequities.seed.rake.v1.5.limitorderrejectedpresencebits", ftypes.STRING, nil, nil, nil, "Presence bit flags for optional fields in the enclosing message.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_price_slide_instruction = ProtoField.new("Limit Order Rejected Price Slide Instruction", "txse.txseequities.seed.rake.v1.5.limitorderrejectedpriceslideinstruction", ftypes.INT8, nil, nil, nil, "Enum LimitOrderRejectedPriceSlideInstruction.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_reason = ProtoField.new("Limit Order Rejected Reason", "txse.txseequities.seed.rake.v1.5.limitorderrejectedreason", ftypes.INT8, nil, nil, nil, "Enum LimitOrderRejectedReason.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_reference_price_target = ProtoField.new("Limit Order Rejected Reference Price Target", "txse.txseequities.seed.rake.v1.5.limitorderrejectedreferencepricetarget", ftypes.INT16, nil, nil, nil, "Basis points relative to the NBBO spread.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_self_match_instruction = ProtoField.new("Limit Order Rejected Self Match Instruction", "txse.txseequities.seed.rake.v1.5.limitorderrejectedselfmatchinstruction", ftypes.INT8, nil, nil, nil, "Enum LimitOrderRejectedSelfMatchInstruction.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_self_match_scope = ProtoField.new("Limit Order Rejected Self Match Scope", "txse.txseequities.seed.rake.v1.5.limitorderrejectedselfmatchscope", ftypes.INT8, nil, nil, nil, "Enum LimitOrderRejectedSelfMatchScope.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_user_data = ProtoField.new("Limit Order Rejected User Data", "txse.txseequities.seed.rake.v1.5.limitorderrejecteduserdata", ftypes.INT64, nil, nil, nil, "Pass-through field.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_self_match_instruction = ProtoField.new("Limit Order Self Match Instruction", "txse.txseequities.seed.rake.v1.5.limitorderselfmatchinstruction", ftypes.INT8, nil, nil, nil, "Enum LimitOrderSelfMatchInstruction. Determines the behavior when orders from the same entity would match.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_self_match_scope = ProtoField.new("Limit Order Self Match Scope", "txse.txseequities.seed.rake.v1.5.limitorderselfmatchscope", ftypes.INT8, nil, nil, nil, "Enum LimitOrderSelfMatchScope. Determines the scope for self-match prevention.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_user_data = ProtoField.new("Limit Order User Data", "txse.txseequities.seed.rake.v1.5.limitorderuserdata", ftypes.INT64, nil, nil, nil, "Pass-through field for use by clients, not used by the Exchange.")
omi_txse_txseequities_seed_rake_v1_5.fields.liquidity_indicator = ProtoField.new("Liquidity Indicator", "txse.txseequities.seed.rake.v1.5.liquidityindicator", ftypes.INT8, nil, nil, nil, "Enum LiquidityIndicator.")
omi_txse_txseequities_seed_rake_v1_5.fields.listing_market = ProtoField.new("Listing Market", "txse.txseequities.seed.rake.v1.5.listingmarket", ftypes.INT8, nil, nil, nil, "Enum ListingMarket.")
omi_txse_txseequities_seed_rake_v1_5.fields.logon_request_packet = ProtoField.new("Logon Request Packet", "txse.txseequities.seed.rake.v1.5.logonrequestpacket", ftypes.STRING, nil, nil, nil, "Must be the first message a Member sends to the Exchange after establishing a TCP/IP connection")
omi_txse_txseequities_seed_rake_v1_5.fields.logon_response_code = ProtoField.new("Logon Response Code", "txse.txseequities.seed.rake.v1.5.logonresponsecode", ftypes.INT8, nil, nil, nil, "Success or failure code from a Logon Request")
omi_txse_txseequities_seed_rake_v1_5.fields.logon_response_message = ProtoField.new("Logon Response Message", "txse.txseequities.seed.rake.v1.5.logonresponsemessage", ftypes.STRING, nil, nil, nil, "Response to a logon request")
omi_txse_txseequities_seed_rake_v1_5.fields.lot_size = ProtoField.new("Lot Size", "txse.txseequities.seed.rake.v1.5.lotsize", ftypes.INT32, nil, nil, nil, "The number of shares constituting one round lot.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_hours_state = ProtoField.new("Market Hours State", "txse.txseequities.seed.rake.v1.5.markethoursstate", ftypes.INT8, nil, nil, nil, "Enum MarketHoursState.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_accepted_bit_fields = ProtoField.new("Market Order Accepted Bit Fields", "txse.txseequities.seed.rake.v1.5.marketorderacceptedbitfields", ftypes.STRING, nil, nil, nil, "Bitfield used in MarketOrder, MarketOrderAccepted, and MarketOrderRejected messages.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_accepted_locate_broker = ProtoField.new("Market Order Accepted Locate Broker", "txse.txseequities.seed.rake.v1.5.marketorderacceptedlocatebroker", ftypes.STRING, nil, nil, nil, "Locate broker.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_accepted_member_group = ProtoField.new("Market Order Accepted Member Group", "txse.txseequities.seed.rake.v1.5.marketorderacceptedmembergroup", ftypes.STRING, nil, nil, nil, "Member supplied grouping.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_accepted_mpid = ProtoField.new("Market Order Accepted Mpid", "txse.txseequities.seed.rake.v1.5.marketorderacceptedmpid", ftypes.STRING, nil, nil, nil, "Market Participant Identifier.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_accepted_presence_bits = ProtoField.new("Market Order Accepted Presence Bits", "txse.txseequities.seed.rake.v1.5.marketorderacceptedpresencebits", ftypes.STRING, nil, nil, nil, "Presence bit flags for optional fields in the enclosing message.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_accepted_self_match_instruction = ProtoField.new("Market Order Accepted Self Match Instruction", "txse.txseequities.seed.rake.v1.5.marketorderacceptedselfmatchinstruction", ftypes.INT8, nil, nil, nil, "Enum MarketOrderAcceptedSelfMatchInstruction.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_accepted_self_match_scope = ProtoField.new("Market Order Accepted Self Match Scope", "txse.txseequities.seed.rake.v1.5.marketorderacceptedselfmatchscope", ftypes.INT8, nil, nil, nil, "Enum MarketOrderAcceptedSelfMatchScope.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_accepted_user_data = ProtoField.new("Market Order Accepted User Data", "txse.txseequities.seed.rake.v1.5.marketorderaccepteduserdata", ftypes.INT64, nil, nil, nil, "Pass-through field.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_bit_fields = ProtoField.new("Market Order Bit Fields", "txse.txseequities.seed.rake.v1.5.marketorderbitfields", ftypes.STRING, nil, nil, nil, "Bitfield used in MarketOrder, MarketOrderAccepted, and MarketOrderRejected messages.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_locate_broker = ProtoField.new("Market Order Locate Broker", "txse.txseequities.seed.rake.v1.5.marketorderlocatebroker", ftypes.STRING, nil, nil, nil, "Identifies the broker that has loaned the stock to settle the short sale.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_member_group = ProtoField.new("Market Order Member Group", "txse.txseequities.seed.rake.v1.5.marketordermembergroup", ftypes.STRING, nil, nil, nil, "Member supplied grouping.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_mpid = ProtoField.new("Market Order Mpid", "txse.txseequities.seed.rake.v1.5.marketordermpid", ftypes.STRING, nil, nil, nil, "Market Participant Identifier.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_presence_bits = ProtoField.new("Market Order Presence Bits", "txse.txseequities.seed.rake.v1.5.marketorderpresencebits", ftypes.STRING, nil, nil, nil, "Presence bit flags for optional fields in the enclosing message.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_rejected_bit_fields = ProtoField.new("Market Order Rejected Bit Fields", "txse.txseequities.seed.rake.v1.5.marketorderrejectedbitfields", ftypes.STRING, nil, nil, nil, "Bitfield used in MarketOrder, MarketOrderAccepted, and MarketOrderRejected messages.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_rejected_locate_broker = ProtoField.new("Market Order Rejected Locate Broker", "txse.txseequities.seed.rake.v1.5.marketorderrejectedlocatebroker", ftypes.STRING, nil, nil, nil, "Locate broker.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_rejected_member_group = ProtoField.new("Market Order Rejected Member Group", "txse.txseequities.seed.rake.v1.5.marketorderrejectedmembergroup", ftypes.STRING, nil, nil, nil, "Member supplied grouping.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_rejected_mpid = ProtoField.new("Market Order Rejected Mpid", "txse.txseequities.seed.rake.v1.5.marketorderrejectedmpid", ftypes.STRING, nil, nil, nil, "Market Participant Identifier.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_rejected_presence_bits = ProtoField.new("Market Order Rejected Presence Bits", "txse.txseequities.seed.rake.v1.5.marketorderrejectedpresencebits", ftypes.STRING, nil, nil, nil, "Presence bit flags for optional fields in the enclosing message.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_rejected_reason = ProtoField.new("Market Order Rejected Reason", "txse.txseequities.seed.rake.v1.5.marketorderrejectedreason", ftypes.INT8, nil, nil, nil, "Enum MarketOrderRejectedReason.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_rejected_self_match_instruction = ProtoField.new("Market Order Rejected Self Match Instruction", "txse.txseequities.seed.rake.v1.5.marketorderrejectedselfmatchinstruction", ftypes.INT8, nil, nil, nil, "Enum MarketOrderRejectedSelfMatchInstruction.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_rejected_self_match_scope = ProtoField.new("Market Order Rejected Self Match Scope", "txse.txseequities.seed.rake.v1.5.marketorderrejectedselfmatchscope", ftypes.INT8, nil, nil, nil, "Enum MarketOrderRejectedSelfMatchScope.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_rejected_user_data = ProtoField.new("Market Order Rejected User Data", "txse.txseequities.seed.rake.v1.5.marketorderrejecteduserdata", ftypes.INT64, nil, nil, nil, "Pass-through field.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_self_match_instruction = ProtoField.new("Market Order Self Match Instruction", "txse.txseequities.seed.rake.v1.5.marketorderselfmatchinstruction", ftypes.INT8, nil, nil, nil, "Enum MarketOrderSelfMatchInstruction.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_self_match_scope = ProtoField.new("Market Order Self Match Scope", "txse.txseequities.seed.rake.v1.5.marketorderselfmatchscope", ftypes.INT8, nil, nil, nil, "Enum MarketOrderSelfMatchScope.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_user_data = ProtoField.new("Market Order User Data", "txse.txseequities.seed.rake.v1.5.marketorderuserdata", ftypes.INT64, nil, nil, nil, "Pass-through field for use by clients, not used by the Exchange.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_accepted_bit_fields = ProtoField.new("Mass Cancel Accepted Bit Fields", "txse.txseequities.seed.rake.v1.5.masscancelacceptedbitfields", ftypes.STRING, nil, nil, nil, "Bitfield used in MassCancel, MassCancelAccepted, and MassCancelRejected messages.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_accepted_cl_ord_id = ProtoField.new("Mass Cancel Accepted Cl Ord Id", "txse.txseequities.seed.rake.v1.5.masscancelacceptedclordid", ftypes.INT64, nil, nil, nil, "Scopes the mass cancel to this specific order.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_accepted_member_group = ProtoField.new("Mass Cancel Accepted Member Group", "txse.txseequities.seed.rake.v1.5.masscancelacceptedmembergroup", ftypes.STRING, nil, nil, nil, "Member supplied grouping.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_accepted_mpid = ProtoField.new("Mass Cancel Accepted Mpid", "txse.txseequities.seed.rake.v1.5.masscancelacceptedmpid", ftypes.STRING, nil, nil, nil, "Market Participant Identifier.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_accepted_presence_bits = ProtoField.new("Mass Cancel Accepted Presence Bits", "txse.txseequities.seed.rake.v1.5.masscancelacceptedpresencebits", ftypes.STRING, nil, nil, nil, "Presence bit flags for optional fields in the enclosing message.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_accepted_scope = ProtoField.new("Mass Cancel Accepted Scope", "txse.txseequities.seed.rake.v1.5.masscancelacceptedscope", ftypes.INT8, nil, nil, nil, "Enum MassCancelAcceptedScope.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_accepted_sender_comp = ProtoField.new("Mass Cancel Accepted Sender Comp", "txse.txseequities.seed.rake.v1.5.masscancelacceptedsendercomp", ftypes.STRING, nil, nil, nil, "Narrows the cancel to orders entered on the specified order entry port.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_bit_fields = ProtoField.new("Mass Cancel Bit Fields", "txse.txseequities.seed.rake.v1.5.masscancelbitfields", ftypes.STRING, nil, nil, nil, "Bitfield used in MassCancel, MassCancelAccepted, and MassCancelRejected messages.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_cl_ord_id = ProtoField.new("Mass Cancel Cl Ord Id", "txse.txseequities.seed.rake.v1.5.masscancelclordid", ftypes.INT64, nil, nil, nil, "Scopes the mass cancel to this specific order. SenderComp is required when ClOrdId is supplied.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_id = ProtoField.new("Mass Cancel Id", "txse.txseequities.seed.rake.v1.5.masscancelid", ftypes.INT64, nil, nil, nil, "An identifier assigned by the Exchange for this Mass Cancel request.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_member_group = ProtoField.new("Mass Cancel Member Group", "txse.txseequities.seed.rake.v1.5.masscancelmembergroup", ftypes.STRING, nil, nil, nil, "Member supplied grouping.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_mpid = ProtoField.new("Mass Cancel Mpid", "txse.txseequities.seed.rake.v1.5.masscancelmpid", ftypes.STRING, nil, nil, nil, "Market Participant Identifier.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_presence_bits = ProtoField.new("Mass Cancel Presence Bits", "txse.txseequities.seed.rake.v1.5.masscancelpresencebits", ftypes.STRING, nil, nil, nil, "Presence bit flags for optional fields in the enclosing message.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_rejected_bit_fields = ProtoField.new("Mass Cancel Rejected Bit Fields", "txse.txseequities.seed.rake.v1.5.masscancelrejectedbitfields", ftypes.STRING, nil, nil, nil, "Bitfield used in MassCancel, MassCancelAccepted, and MassCancelRejected messages.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_rejected_cl_ord_id = ProtoField.new("Mass Cancel Rejected Cl Ord Id", "txse.txseequities.seed.rake.v1.5.masscancelrejectedclordid", ftypes.INT64, nil, nil, nil, "Scopes the mass cancel to this specific order.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_rejected_member_group = ProtoField.new("Mass Cancel Rejected Member Group", "txse.txseequities.seed.rake.v1.5.masscancelrejectedmembergroup", ftypes.STRING, nil, nil, nil, "Member supplied grouping.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_rejected_mpid = ProtoField.new("Mass Cancel Rejected Mpid", "txse.txseequities.seed.rake.v1.5.masscancelrejectedmpid", ftypes.STRING, nil, nil, nil, "Market Participant Identifier.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_rejected_presence_bits = ProtoField.new("Mass Cancel Rejected Presence Bits", "txse.txseequities.seed.rake.v1.5.masscancelrejectedpresencebits", ftypes.STRING, nil, nil, nil, "Presence bit flags for optional fields in the enclosing message.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_rejected_reason = ProtoField.new("Mass Cancel Rejected Reason", "txse.txseequities.seed.rake.v1.5.masscancelrejectedreason", ftypes.INT8, nil, nil, nil, "Enum MassCancelRejectedReason.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_rejected_scope = ProtoField.new("Mass Cancel Rejected Scope", "txse.txseequities.seed.rake.v1.5.masscancelrejectedscope", ftypes.INT8, nil, nil, nil, "Enum MassCancelRejectedScope.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_rejected_sender_comp = ProtoField.new("Mass Cancel Rejected Sender Comp", "txse.txseequities.seed.rake.v1.5.masscancelrejectedsendercomp", ftypes.STRING, nil, nil, nil, "Narrows the cancel to orders entered on the specified order entry port.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_request_id = ProtoField.new("Mass Cancel Request Id", "txse.txseequities.seed.rake.v1.5.masscancelrequestid", ftypes.INT64, nil, nil, nil, "Unique identifier assigned by the Member for this mass cancel request.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_scope = ProtoField.new("Mass Cancel Scope", "txse.txseequities.seed.rake.v1.5.masscancelscope", ftypes.INT8, nil, nil, nil, "Enum MassCancelScope.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_sender_comp = ProtoField.new("Mass Cancel Sender Comp", "txse.txseequities.seed.rake.v1.5.masscancelsendercomp", ftypes.STRING, nil, nil, nil, "Narrows the cancel to orders entered on the specified order entry port (SenderComp).")
omi_txse_txseequities_seed_rake_v1_5.fields.matching_engine_id = ProtoField.new("Matching Engine Id", "txse.txseequities.seed.rake.v1.5.matchingengineid", ftypes.INT8, nil, nil, nil, "The matching engine to which this symbol is assigned for the trading session.")
omi_txse_txseequities_seed_rake_v1_5.fields.message_length = ProtoField.new("Message Length", "txse.txseequities.seed.rake.v1.5.messagelength", ftypes.INT16, nil, nil, nil, "Length of rake message not including this field")
omi_txse_txseequities_seed_rake_v1_5.fields.message_type = ProtoField.new("Message Type", "txse.txseequities.seed.rake.v1.5.messagetype", ftypes.INT8, nil, nil, nil, "Higher-level protocol message type code identifying the payload that follows. Interpretation is protocol-specific.")
omi_txse_txseequities_seed_rake_v1_5.fields.modify_order_bit_fields = ProtoField.new("Modify Order Bit Fields", "txse.txseequities.seed.rake.v1.5.modifyorderbitfields", ftypes.STRING, nil, nil, nil, "Bitfield used in ModifyOrder, OrderModified, and ModifyRejected messages.")
omi_txse_txseequities_seed_rake_v1_5.fields.modify_order_locate_broker = ProtoField.new("Modify Order Locate Broker", "txse.txseequities.seed.rake.v1.5.modifyorderlocatebroker", ftypes.STRING, nil, nil, nil, "Identifies the broker that has loaned the stock to settle the short sale.")
omi_txse_txseequities_seed_rake_v1_5.fields.modify_order_order_qty = ProtoField.new("Modify Order Order Qty", "txse.txseequities.seed.rake.v1.5.modifyorderorderqty", ftypes.INT32, nil, nil, nil, "Quantity can remain the same or decrease. Quantity cannot increase.")
omi_txse_txseequities_seed_rake_v1_5.fields.modify_order_presence_bits = ProtoField.new("Modify Order Presence Bits", "txse.txseequities.seed.rake.v1.5.modifyorderpresencebits", ftypes.STRING, nil, nil, nil, "Presence bit flags for optional fields in the enclosing message.")
omi_txse_txseequities_seed_rake_v1_5.fields.modify_rejected_bit_fields = ProtoField.new("Modify Rejected Bit Fields", "txse.txseequities.seed.rake.v1.5.modifyrejectedbitfields", ftypes.STRING, nil, nil, nil, "Bitfield used in ModifyOrder, OrderModified, and ModifyRejected messages.")
omi_txse_txseequities_seed_rake_v1_5.fields.modify_rejected_locate_broker = ProtoField.new("Modify Rejected Locate Broker", "txse.txseequities.seed.rake.v1.5.modifyrejectedlocatebroker", ftypes.STRING, nil, nil, nil, "Locate broker.")
omi_txse_txseequities_seed_rake_v1_5.fields.modify_rejected_order_qty = ProtoField.new("Modify Rejected Order Qty", "txse.txseequities.seed.rake.v1.5.modifyrejectedorderqty", ftypes.INT32, nil, nil, nil, "Quantity can remain the same or decrease.")
omi_txse_txseequities_seed_rake_v1_5.fields.modify_rejected_presence_bits = ProtoField.new("Modify Rejected Presence Bits", "txse.txseequities.seed.rake.v1.5.modifyrejectedpresencebits", ftypes.STRING, nil, nil, nil, "Presence bit flags for optional fields in the enclosing message.")
omi_txse_txseequities_seed_rake_v1_5.fields.modify_rejected_reason = ProtoField.new("Modify Rejected Reason", "txse.txseequities.seed.rake.v1.5.modifyrejectedreason", ftypes.INT8, nil, nil, nil, "Enum ModifyRejectedReason.")
omi_txse_txseequities_seed_rake_v1_5.fields.next_sequence_number = ProtoField.new("Next Sequence Number", "txse.txseequities.seed.rake.v1.5.nextsequencenumber", ftypes.INT64, nil, nil, nil, "1-based numbering. Use 0 to skip currently stored messages; use 1 to replay all messages; otherwise send the next sequence number expected to receive from the Exchange to recover from a disconnection")
omi_txse_txseequities_seed_rake_v1_5.fields.number_stream_ids = ProtoField.new("Number Stream Ids", "txse.txseequities.seed.rake.v1.5.numberstreamids", ftypes.INT8, nil, nil, nil, "The total number of stream ids that will be used in this trading session")
omi_txse_txseequities_seed_rake_v1_5.fields.order_capacity = ProtoField.new("Order Capacity", "txse.txseequities.seed.rake.v1.5.ordercapacity", ftypes.UINT32, {[1]="Agency", [2]="Principal", [3]="Riskless Principal"}, base.DEC, 0x00000700, "Enum OrderCapacity.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_id = ProtoField.new("Order Id", "txse.txseequities.seed.rake.v1.5.orderid", ftypes.INT64, nil, nil, nil, "Exchange-assigned order identifier.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_modified_bit_fields = ProtoField.new("Order Modified Bit Fields", "txse.txseequities.seed.rake.v1.5.ordermodifiedbitfields", ftypes.STRING, nil, nil, nil, "Bitfield used in ModifyOrder, OrderModified, and ModifyRejected messages.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_modified_locate_broker = ProtoField.new("Order Modified Locate Broker", "txse.txseequities.seed.rake.v1.5.ordermodifiedlocatebroker", ftypes.STRING, nil, nil, nil, "Locate broker.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_modified_min_qty = ProtoField.new("Order Modified Min Qty", "txse.txseequities.seed.rake.v1.5.ordermodifiedminqty", ftypes.INT32, nil, nil, nil, "Smallest number of shares the order will execute.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_modified_order_qty = ProtoField.new("Order Modified Order Qty", "txse.txseequities.seed.rake.v1.5.ordermodifiedorderqty", ftypes.INT32, nil, nil, nil, "Quantity can remain the same or decrease.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_modified_presence_bits = ProtoField.new("Order Modified Presence Bits", "txse.txseequities.seed.rake.v1.5.ordermodifiedpresencebits", ftypes.STRING, nil, nil, nil, "Presence bit flags for optional fields in the enclosing message.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_qty = ProtoField.new("Order Qty", "txse.txseequities.seed.rake.v1.5.orderqty", ftypes.INT32, nil, nil, nil, "Order quantity.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_bit_fields = ProtoField.new("Order Replaced Bit Fields", "txse.txseequities.seed.rake.v1.5.orderreplacedbitfields", ftypes.STRING, nil, nil, nil, "Bitfield used in ReplaceOrder, OrderReplaced, and ReplaceRejected messages.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_cancel_at_entry_if_crossed = ProtoField.new("Order Replaced Cancel At Entry If Crossed", "txse.txseequities.seed.rake.v1.5.orderreplacedcancelatentryifcrossed", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0040, "True to cancel the order at entry if market conditions are crossed.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_display_price = ProtoField.new("Order Replaced Display Price", "txse.txseequities.seed.rake.v1.5.orderreplaceddisplayprice", ftypes.DOUBLE, nil, nil, nil, "Optional display price, when different from limit price.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_is_iso = ProtoField.new("Order Replaced Is Iso", "txse.txseequities.seed.rake.v1.5.orderreplacedisiso", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "True for Reg NMS Intermarket sweep orders, false otherwise.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_is_post_only = ProtoField.new("Order Replaced Is Post Only", "txse.txseequities.seed.rake.v1.5.orderreplacedispostonly", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "True to only add the order to the book if it would be added as a resting order with no quantity executed.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_locate_broker = ProtoField.new("Order Replaced Locate Broker", "txse.txseequities.seed.rake.v1.5.orderreplacedlocatebroker", ftypes.STRING, nil, nil, nil, "Locate broker.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_max_floor_qty = ProtoField.new("Order Replaced Max Floor Qty", "txse.txseequities.seed.rake.v1.5.orderreplacedmaxfloorqty", ftypes.INT32, nil, nil, nil, "Quantity to be displayed at one time.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_min_qty = ProtoField.new("Order Replaced Min Qty", "txse.txseequities.seed.rake.v1.5.orderreplacedminqty", ftypes.INT32, nil, nil, nil, "Smallest number of shares the order will execute.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_order_qty = ProtoField.new("Order Replaced Order Qty", "txse.txseequities.seed.rake.v1.5.orderreplacedorderqty", ftypes.INT32, nil, nil, nil, "Quantity can remain the same, decrease or increase.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_presence_bits = ProtoField.new("Order Replaced Presence Bits", "txse.txseequities.seed.rake.v1.5.orderreplacedpresencebits", ftypes.STRING, nil, nil, nil, "Presence bit flags for optional fields in the enclosing message.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_price = ProtoField.new("Order Replaced Price", "txse.txseequities.seed.rake.v1.5.orderreplacedprice", ftypes.DOUBLE, nil, nil, nil, "Limit price. Must be greater than 0. Maximum price is $999,999.99.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_price_slide_instruction = ProtoField.new("Order Replaced Price Slide Instruction", "txse.txseequities.seed.rake.v1.5.orderreplacedpriceslideinstruction", ftypes.INT8, nil, nil, nil, "Enum OrderReplacedPriceSlideInstruction.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_rank_price = ProtoField.new("Order Replaced Rank Price", "txse.txseequities.seed.rake.v1.5.orderreplacedrankprice", ftypes.DOUBLE, nil, nil, nil, "Optional rank price, when different from limit price.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_reference_price_target = ProtoField.new("Order Replaced Reference Price Target", "txse.txseequities.seed.rake.v1.5.orderreplacedreferencepricetarget", ftypes.INT16, nil, nil, nil, "Basis points relative to the NBBO spread.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_self_match_instruction = ProtoField.new("Order Replaced Self Match Instruction", "txse.txseequities.seed.rake.v1.5.orderreplacedselfmatchinstruction", ftypes.INT8, nil, nil, nil, "Enum OrderReplacedSelfMatchInstruction.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_self_match_scope = ProtoField.new("Order Replaced Self Match Scope", "txse.txseequities.seed.rake.v1.5.orderreplacedselfmatchscope", ftypes.INT8, nil, nil, nil, "Enum OrderReplacedSelfMatchScope.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_restated_display_price = ProtoField.new("Order Restated Display Price", "txse.txseequities.seed.rake.v1.5.orderrestateddisplayprice", ftypes.DOUBLE, nil, nil, nil, "The display price, when different from rank price. Only present on re-priced orders.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_restated_presence_bits = ProtoField.new("Order Restated Presence Bits", "txse.txseequities.seed.rake.v1.5.orderrestatedpresencebits", ftypes.STRING, nil, nil, nil, "Presence bit flags for optional fields in the enclosing message.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_restated_rank_price = ProtoField.new("Order Restated Rank Price", "txse.txseequities.seed.rake.v1.5.orderrestatedrankprice", ftypes.DOUBLE, nil, nil, nil, "The rank price. Only present on re-priced orders.")
omi_txse_txseequities_seed_rake_v1_5.fields.orig_cl_ord_id = ProtoField.new("Orig Cl Ord Id", "txse.txseequities.seed.rake.v1.5.origclordid", ftypes.INT64, nil, nil, nil, "The ClOrdId of the order to be canceled.")
omi_txse_txseequities_seed_rake_v1_5.fields.packet_type = ProtoField.new("Packet Type", "txse.txseequities.seed.rake.v1.5.packettype", ftypes.INT8, nil, nil, nil, "Code identifying this packet type")
omi_txse_txseequities_seed_rake_v1_5.fields.price = ProtoField.new("Price", "txse.txseequities.seed.rake.v1.5.price", ftypes.DOUBLE, nil, nil, nil, "Limit price. Must be greater than 0. Maximum price is $999,999.99.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_bit_fields = ProtoField.new("Replace Order Bit Fields", "txse.txseequities.seed.rake.v1.5.replaceorderbitfields", ftypes.STRING, nil, nil, nil, "Bitfield used in ReplaceOrder, OrderReplaced, and ReplaceRejected messages.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_cancel_at_entry_if_crossed = ProtoField.new("Replace Order Cancel At Entry If Crossed", "txse.txseequities.seed.rake.v1.5.replaceordercancelatentryifcrossed", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0040, "True to cancel the order at entry if market conditions are crossed.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_is_iso = ProtoField.new("Replace Order Is Iso", "txse.txseequities.seed.rake.v1.5.replaceorderisiso", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "True for Reg NMS Intermarket sweep orders, false otherwise.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_is_post_only = ProtoField.new("Replace Order Is Post Only", "txse.txseequities.seed.rake.v1.5.replaceorderispostonly", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "True to only add the order to the book if it would be added as a resting order with no quantity executed.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_locate_broker = ProtoField.new("Replace Order Locate Broker", "txse.txseequities.seed.rake.v1.5.replaceorderlocatebroker", ftypes.STRING, nil, nil, nil, "Identifies the broker that has loaned the stock to settle the short sale.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_max_floor_qty = ProtoField.new("Replace Order Max Floor Qty", "txse.txseequities.seed.rake.v1.5.replaceordermaxfloorqty", ftypes.INT32, nil, nil, nil, "Quantity to be displayed at one time with remaining quantity not displayed on the book.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_min_qty = ProtoField.new("Replace Order Min Qty", "txse.txseequities.seed.rake.v1.5.replaceorderminqty", ftypes.INT32, nil, nil, nil, "Smallest number of shares the order will execute.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_order_qty = ProtoField.new("Replace Order Order Qty", "txse.txseequities.seed.rake.v1.5.replaceorderorderqty", ftypes.INT32, nil, nil, nil, "Quantity can remain the same, decrease or increase.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_presence_bits = ProtoField.new("Replace Order Presence Bits", "txse.txseequities.seed.rake.v1.5.replaceorderpresencebits", ftypes.STRING, nil, nil, nil, "Presence bit flags for optional fields in the enclosing message.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_price = ProtoField.new("Replace Order Price", "txse.txseequities.seed.rake.v1.5.replaceorderprice", ftypes.DOUBLE, nil, nil, nil, "Limit price. Must be greater than 0. Maximum price is $999,999.99.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_price_slide_instruction = ProtoField.new("Replace Order Price Slide Instruction", "txse.txseequities.seed.rake.v1.5.replaceorderpriceslideinstruction", ftypes.INT8, nil, nil, nil, "Enum ReplaceOrderPriceSlideInstruction.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_reference_price_target = ProtoField.new("Replace Order Reference Price Target", "txse.txseequities.seed.rake.v1.5.replaceorderreferencepricetarget", ftypes.INT16, nil, nil, nil, "The target relative to the reference base price in basis points of the NBBO spread.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_self_match_instruction = ProtoField.new("Replace Order Self Match Instruction", "txse.txseequities.seed.rake.v1.5.replaceorderselfmatchinstruction", ftypes.INT8, nil, nil, nil, "Enum ReplaceOrderSelfMatchInstruction.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_self_match_scope = ProtoField.new("Replace Order Self Match Scope", "txse.txseequities.seed.rake.v1.5.replaceorderselfmatchscope", ftypes.INT8, nil, nil, nil, "Enum ReplaceOrderSelfMatchScope.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_bit_fields = ProtoField.new("Replace Rejected Bit Fields", "txse.txseequities.seed.rake.v1.5.replacerejectedbitfields", ftypes.STRING, nil, nil, nil, "Bitfield used in ReplaceOrder, OrderReplaced, and ReplaceRejected messages.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_cancel_at_entry_if_crossed = ProtoField.new("Replace Rejected Cancel At Entry If Crossed", "txse.txseequities.seed.rake.v1.5.replacerejectedcancelatentryifcrossed", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0040, "True to cancel the order at entry if market conditions are crossed.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_is_iso = ProtoField.new("Replace Rejected Is Iso", "txse.txseequities.seed.rake.v1.5.replacerejectedisiso", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "True for Reg NMS Intermarket sweep orders, false otherwise.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_is_post_only = ProtoField.new("Replace Rejected Is Post Only", "txse.txseequities.seed.rake.v1.5.replacerejectedispostonly", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "True to only add the order to the book if it would be added as a resting order with no quantity executed.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_locate_broker = ProtoField.new("Replace Rejected Locate Broker", "txse.txseequities.seed.rake.v1.5.replacerejectedlocatebroker", ftypes.STRING, nil, nil, nil, "Locate broker.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_max_floor_qty = ProtoField.new("Replace Rejected Max Floor Qty", "txse.txseequities.seed.rake.v1.5.replacerejectedmaxfloorqty", ftypes.INT32, nil, nil, nil, "Quantity to be displayed at one time.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_min_qty = ProtoField.new("Replace Rejected Min Qty", "txse.txseequities.seed.rake.v1.5.replacerejectedminqty", ftypes.INT32, nil, nil, nil, "Smallest number of shares the order will execute.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_order_qty = ProtoField.new("Replace Rejected Order Qty", "txse.txseequities.seed.rake.v1.5.replacerejectedorderqty", ftypes.INT32, nil, nil, nil, "Quantity.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_presence_bits = ProtoField.new("Replace Rejected Presence Bits", "txse.txseequities.seed.rake.v1.5.replacerejectedpresencebits", ftypes.STRING, nil, nil, nil, "Presence bit flags for optional fields in the enclosing message.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_price = ProtoField.new("Replace Rejected Price", "txse.txseequities.seed.rake.v1.5.replacerejectedprice", ftypes.DOUBLE, nil, nil, nil, "Limit price. Must be greater than 0. Maximum price is $999,999.99.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_price_slide_instruction = ProtoField.new("Replace Rejected Price Slide Instruction", "txse.txseequities.seed.rake.v1.5.replacerejectedpriceslideinstruction", ftypes.INT8, nil, nil, nil, "Enum ReplaceRejectedPriceSlideInstruction.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_reason = ProtoField.new("Replace Rejected Reason", "txse.txseequities.seed.rake.v1.5.replacerejectedreason", ftypes.INT8, nil, nil, nil, "Enum ReplaceRejectedReason.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_reference_price_target = ProtoField.new("Replace Rejected Reference Price Target", "txse.txseequities.seed.rake.v1.5.replacerejectedreferencepricetarget", ftypes.INT16, nil, nil, nil, "Basis points relative to the NBBO spread.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_self_match_instruction = ProtoField.new("Replace Rejected Self Match Instruction", "txse.txseequities.seed.rake.v1.5.replacerejectedselfmatchinstruction", ftypes.INT8, nil, nil, nil, "Enum ReplaceRejectedSelfMatchInstruction.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_self_match_scope = ProtoField.new("Replace Rejected Self Match Scope", "txse.txseequities.seed.rake.v1.5.replacerejectedselfmatchscope", ftypes.INT8, nil, nil, nil, "Enum ReplaceRejectedSelfMatchScope.")
omi_txse_txseequities_seed_rake_v1_5.fields.reserved_10 = ProtoField.new("Reserved 10", "txse.txseequities.seed.rake.v1.5.reserved10", ftypes.UINT16, nil, base.DEC, 0xFFC0, "Reserved for future use.")
omi_txse_txseequities_seed_rake_v1_5.fields.reserved_16 = ProtoField.new("Reserved 16", "txse.txseequities.seed.rake.v1.5.reserved16", ftypes.UINT32, nil, base.DEC, 0xFFFF0000, "Reserved for future use.")
omi_txse_txseequities_seed_rake_v1_5.fields.reserved_17 = ProtoField.new("Reserved 17", "txse.txseequities.seed.rake.v1.5.reserved17", ftypes.UINT32, nil, base.DEC, 0xFFFF8000, "Reserved for the future.")
omi_txse_txseequities_seed_rake_v1_5.fields.reserved_18 = ProtoField.new("Reserved 18", "txse.txseequities.seed.rake.v1.5.reserved18", ftypes.UINT32, nil, base.DEC, 0xFFFFC000, "Reserved for future use.")
omi_txse_txseequities_seed_rake_v1_5.fields.reserved_4 = ProtoField.new("Reserved 4", "txse.txseequities.seed.rake.v1.5.reserved4", ftypes.UINT8, nil, base.DEC, 0xF0, "Reserved for the future.")
omi_txse_txseequities_seed_rake_v1_5.fields.reserved_5 = ProtoField.new("Reserved 5", "txse.txseequities.seed.rake.v1.5.reserved5", ftypes.UINT16, nil, base.DEC, 0xF800, "Reserved for the future.")
omi_txse_txseequities_seed_rake_v1_5.fields.reserved_6 = ProtoField.new("Reserved 6", "txse.txseequities.seed.rake.v1.5.reserved6", ftypes.UINT8, nil, base.DEC, 0xFC, "Reserved for future use.")
omi_txse_txseequities_seed_rake_v1_5.fields.reserved_7 = ProtoField.new("Reserved 7", "txse.txseequities.seed.rake.v1.5.reserved7", ftypes.UINT16, nil, base.DEC, 0xFE00, "Reserved for future use.")
omi_txse_txseequities_seed_rake_v1_5.fields.reserved_9 = ProtoField.new("Reserved 9", "txse.txseequities.seed.rake.v1.5.reserved9", ftypes.UINT16, nil, base.DEC, 0xFF80, "Reserved for future use.")
omi_txse_txseequities_seed_rake_v1_5.fields.restatement_reason = ProtoField.new("Restatement Reason", "txse.txseequities.seed.rake.v1.5.restatementreason", ftypes.INT8, nil, nil, nil, "Enum RestatementReason.")
omi_txse_txseequities_seed_rake_v1_5.fields.self_match_instruction = ProtoField.new("Self Match Instruction", "txse.txseequities.seed.rake.v1.5.selfmatchinstruction", ftypes.INT8, nil, nil, nil, "Enum SelfMatchInstruction. The aggressing order's self-match prevention instruction, echoed on both sides' notifications.")
omi_txse_txseequities_seed_rake_v1_5.fields.sender_comp = ProtoField.new("Sender Comp", "txse.txseequities.seed.rake.v1.5.sendercomp", ftypes.STRING, nil, nil, nil, "Unique id of the sender, assigned by exchange")
omi_txse_txseequities_seed_rake_v1_5.fields.session = ProtoField.new("Session", "txse.txseequities.seed.rake.v1.5.session", ftypes.INT64, nil, nil, nil, "The currently active trading session")
omi_txse_txseequities_seed_rake_v1_5.fields.session_trading_state = ProtoField.new("Session Trading State", "txse.txseequities.seed.rake.v1.5.sessiontradingstate", ftypes.INT8, nil, nil, nil, "Enum SessionTradingState.")
omi_txse_txseequities_seed_rake_v1_5.fields.short_sale_restriction_state = ProtoField.new("Short Sale Restriction State", "txse.txseequities.seed.rake.v1.5.shortsalerestrictionstate", ftypes.INT8, nil, nil, nil, "Enum ShortSaleRestrictionState.")
omi_txse_txseequities_seed_rake_v1_5.fields.side = ProtoField.new("Side", "txse.txseequities.seed.rake.v1.5.side", ftypes.UINT32, {[0]="Buy", [1]="Long Sell", [2]="Short Sell", [3]="Short Exempt"}, base.DEC, 0x00000007, "Enum Side.")
omi_txse_txseequities_seed_rake_v1_5.fields.stream_id = ProtoField.new("Stream Id", "txse.txseequities.seed.rake.v1.5.streamid", ftypes.INT8, nil, nil, nil, "The internal exchange stream id that created this message")
omi_txse_txseequities_seed_rake_v1_5.fields.suffix = ProtoField.new("Suffix", "txse.txseequities.seed.rake.v1.5.suffix", ftypes.STRING, nil, nil, nil, "Security identifier suffix represented in CMS format.")
omi_txse_txseequities_seed_rake_v1_5.fields.symbol = ProtoField.new("Symbol", "txse.txseequities.seed.rake.v1.5.symbol", ftypes.STRING, nil, nil, nil, "Security identifier root represented in CMS format.")
omi_txse_txseequities_seed_rake_v1_5.fields.symbol_id = ProtoField.new("Symbol Id", "txse.txseequities.seed.rake.v1.5.symbolid", ftypes.INT16, nil, nil, nil, "Symbol identifier.")
omi_txse_txseequities_seed_rake_v1_5.fields.symbol_status_operational_halt_reason = ProtoField.new("Symbol Status Operational Halt Reason", "txse.txseequities.seed.rake.v1.5.symbolstatusoperationalhaltreason", ftypes.INT8, nil, nil, nil, "Enum SymbolStatusOperationalHaltReason.")
omi_txse_txseequities_seed_rake_v1_5.fields.symbol_status_presence_bits = ProtoField.new("Symbol Status Presence Bits", "txse.txseequities.seed.rake.v1.5.symbolstatuspresencebits", ftypes.STRING, nil, nil, nil, "Presence bit flags for optional fields in the enclosing message.")
omi_txse_txseequities_seed_rake_v1_5.fields.symbol_status_regulatory_halt_reason = ProtoField.new("Symbol Status Regulatory Halt Reason", "txse.txseequities.seed.rake.v1.5.symbolstatusregulatoryhaltreason", ftypes.INT8, nil, nil, nil, "Enum SymbolStatusRegulatoryHaltReason.")
omi_txse_txseequities_seed_rake_v1_5.fields.symbol_trading_state = ProtoField.new("Symbol Trading State", "txse.txseequities.seed.rake.v1.5.symboltradingstate", ftypes.INT8, nil, nil, nil, "Enum SymbolTradingState.")
omi_txse_txseequities_seed_rake_v1_5.fields.tcp_sequenced_message = ProtoField.new("Tcp Sequenced Message", "txse.txseequities.seed.rake.v1.5.tcpsequencedmessage", ftypes.STRING, nil, nil, nil, "A sequenced message from the exchange")
omi_txse_txseequities_seed_rake_v1_5.fields.tcp_unsequenced_message = ProtoField.new("Tcp Unsequenced Message", "txse.txseequities.seed.rake.v1.5.tcpunsequencedmessage", ftypes.STRING, nil, nil, nil, "Send message from member to higher level protocol at exchange")
omi_txse_txseequities_seed_rake_v1_5.fields.text = ProtoField.new("Text", "txse.txseequities.seed.rake.v1.5.text", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_txse_txseequities_seed_rake_v1_5.fields.time_in_force = ProtoField.new("Time In Force", "txse.txseequities.seed.rake.v1.5.timeinforce", ftypes.UINT32, {[1]="Sys", [2]="Ioc", [3]="Gtt", [4]="Day", [5]="Rho", [6]="At The Open", [7]="At The Close"}, base.DEC, 0x000000F0, "Enum TimeInForce.")
omi_txse_txseequities_seed_rake_v1_5.fields.token = ProtoField.new("Token", "txse.txseequities.seed.rake.v1.5.token", ftypes.STRING, nil, nil, nil, "Assigned by exchange")
omi_txse_txseequities_seed_rake_v1_5.fields.trading_session_status_operational_halt_reason = ProtoField.new("Trading Session Status Operational Halt Reason", "txse.txseequities.seed.rake.v1.5.tradingsessionstatusoperationalhaltreason", ftypes.INT8, nil, nil, nil, "Enum TradingSessionStatusOperationalHaltReason.")
omi_txse_txseequities_seed_rake_v1_5.fields.trading_session_status_presence_bits = ProtoField.new("Trading Session Status Presence Bits", "txse.txseequities.seed.rake.v1.5.tradingsessionstatuspresencebits", ftypes.STRING, nil, nil, nil, "Presence bit flags for optional fields in the enclosing message.")
omi_txse_txseequities_seed_rake_v1_5.fields.trading_session_status_regulatory_halt_reason = ProtoField.new("Trading Session Status Regulatory Halt Reason", "txse.txseequities.seed.rake.v1.5.tradingsessionstatusregulatoryhaltreason", ftypes.INT8, nil, nil, nil, "Enum TradingSessionStatusRegulatoryHaltReason.")
omi_txse_txseequities_seed_rake_v1_5.fields.transact_time_utc = ProtoField.new("Transact Time", "txse.txseequities.seed.rake.v1.5.transacttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Transaction time.")
omi_txse_txseequities_seed_rake_v1_5.fields.transact_time = ProtoField.new("Transact Time", "txse.txseequities.seed.rake.v1.5.transacttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Transaction time.")

-- Txse TxseEquities Seed Rake 1.5 Framing
omi_txse_txseequities_seed_rake_v1_5.fields.client_packet = ProtoField.new("Client Packet", "txse.txseequities.seed.rake.v1.5.clientpacket", ftypes.STRING, nil, nil, nil, "Rake Packet sent by the Member")
omi_txse_txseequities_seed_rake_v1_5.fields.client_rake_tcp_message = ProtoField.new("Client Rake Tcp Message", "txse.txseequities.seed.rake.v1.5.clientraketcpmessage", ftypes.STRING, nil, nil, nil, "Rake Tcp Message sent by the Member to the Exchange")
omi_txse_txseequities_seed_rake_v1_5.fields.rake_message_header = ProtoField.new("Rake Message Header", "txse.txseequities.seed.rake.v1.5.rakemessageheader", ftypes.STRING, nil, nil, nil, "Rake Tcp per-message header carrying the frame length and packet-level dispatch byte")
omi_txse_txseequities_seed_rake_v1_5.fields.server_packet = ProtoField.new("Server Packet", "txse.txseequities.seed.rake.v1.5.serverpacket", ftypes.STRING, nil, nil, nil, "Rake Packet sent by the Exchange")
omi_txse_txseequities_seed_rake_v1_5.fields.server_rake_tcp_message = ProtoField.new("Server Rake Tcp Message", "txse.txseequities.seed.rake.v1.5.serverraketcpmessage", ftypes.STRING, nil, nil, nil, "Rake Tcp Message sent by the Exchange to the Member")

-- Txse TxseEquities Seed 1.5 Application Messages
omi_txse_txseequities_seed_rake_v1_5.fields.cancel_order_message = ProtoField.new("Cancel Order Message", "txse.txseequities.seed.rake.v1.5.cancelordermessage", ftypes.STRING, nil, nil, nil, "Cancel all outstanding shares of an order.")
omi_txse_txseequities_seed_rake_v1_5.fields.cancel_rejected_message = ProtoField.new("Cancel Rejected Message", "txse.txseequities.seed.rake.v1.5.cancelrejectedmessage", ftypes.STRING, nil, nil, nil, "The requested CancelOrder has been rejected.")
omi_txse_txseequities_seed_rake_v1_5.fields.define_symbol_message = ProtoField.new("Define Symbol Message", "txse.txseequities.seed.rake.v1.5.definesymbolmessage", ftypes.STRING, nil, nil, nil, "Symbol definition containing instrument details and trading parameters. A DefineSymbol will be followed by a SymbolStatus message establishing the initial trading state for the symbol. Clients must treat a symbol as operationally HALTED while awaiting the accompanying SymbolStatus.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_message = ProtoField.new("Limit Order Accepted Message", "txse.txseequities.seed.rake.v1.5.limitorderacceptedmessage", ftypes.STRING, nil, nil, nil, "Acknowledges acceptance of a submitted LimitOrder.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_message = ProtoField.new("Limit Order Message", "txse.txseequities.seed.rake.v1.5.limitordermessage", ftypes.STRING, nil, nil, nil, "Client-specified limit order.")
omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_message = ProtoField.new("Limit Order Rejected Message", "txse.txseequities.seed.rake.v1.5.limitorderrejectedmessage", ftypes.STRING, nil, nil, nil, "The submitted limit order has been rejected by the Exchange.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_accepted_message = ProtoField.new("Market Order Accepted Message", "txse.txseequities.seed.rake.v1.5.marketorderacceptedmessage", ftypes.STRING, nil, nil, nil, "Acknowledges acceptance of a submitted MarketOrder.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_message = ProtoField.new("Market Order Message", "txse.txseequities.seed.rake.v1.5.marketordermessage", ftypes.STRING, nil, nil, nil, "Client-specified market order.")
omi_txse_txseequities_seed_rake_v1_5.fields.market_order_rejected_message = ProtoField.new("Market Order Rejected Message", "txse.txseequities.seed.rake.v1.5.marketorderrejectedmessage", ftypes.STRING, nil, nil, nil, "The submitted market order has been rejected by the Exchange.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_accepted_message = ProtoField.new("Mass Cancel Accepted Message", "txse.txseequities.seed.rake.v1.5.masscancelacceptedmessage", ftypes.STRING, nil, nil, nil, "The Mass Cancel has been accepted and is being processed.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_message = ProtoField.new("Mass Cancel Message", "txse.txseequities.seed.rake.v1.5.masscancelmessage", ftypes.STRING, nil, nil, nil, "Cancels all resting orders matching the specified scope and optional filters.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_rejected_message = ProtoField.new("Mass Cancel Rejected Message", "txse.txseequities.seed.rake.v1.5.masscancelrejectedmessage", ftypes.STRING, nil, nil, nil, "The Mass Cancel has been rejected.")
omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_result_message = ProtoField.new("Mass Cancel Result Message", "txse.txseequities.seed.rake.v1.5.masscancelresultmessage", ftypes.STRING, nil, nil, nil, "Confirms sweep completion. Sent after all affected orders have been canceled.")
omi_txse_txseequities_seed_rake_v1_5.fields.modify_order_message = ProtoField.new("Modify Order Message", "txse.txseequities.seed.rake.v1.5.modifyordermessage", ftypes.STRING, nil, nil, nil, "Request to modify an existing order without losing book priority.")
omi_txse_txseequities_seed_rake_v1_5.fields.modify_rejected_message = ProtoField.new("Modify Rejected Message", "txse.txseequities.seed.rake.v1.5.modifyrejectedmessage", ftypes.STRING, nil, nil, nil, "The requested ModifyOrder has been rejected.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_canceled_message = ProtoField.new("Order Canceled Message", "txse.txseequities.seed.rake.v1.5.ordercanceledmessage", ftypes.STRING, nil, nil, nil, "This order has been canceled. No shares are left on the Exchange. The Member will receive this message in response to a CancelOrder message, as well as unsolicited messages from the Exchange for various reasons.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_executed_message = ProtoField.new("Order Executed Message", "txse.txseequities.seed.rake.v1.5.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "An order has executed.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_modified_message = ProtoField.new("Order Modified Message", "txse.txseequities.seed.rake.v1.5.ordermodifiedmessage", ftypes.STRING, nil, nil, nil, "An order has been modified.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_message = ProtoField.new("Order Replaced Message", "txse.txseequities.seed.rake.v1.5.orderreplacedmessage", ftypes.STRING, nil, nil, nil, "Replace an existing order with a new order.")
omi_txse_txseequities_seed_rake_v1_5.fields.order_restated_message = ProtoField.new("Order Restated Message", "txse.txseequities.seed.rake.v1.5.orderrestatedmessage", ftypes.STRING, nil, nil, nil, "Informational message from the Exchange. Sent when the Exchange performs work on the Member's order, such as repricing after entry or a reserve replenishment. For a replenishment, the OrderId refers to the new displayed portion of the order. For a repricing, the OrderId is the new OrderId for the entire order. This message is informational.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_message = ProtoField.new("Replace Order Message", "txse.txseequities.seed.rake.v1.5.replaceordermessage", ftypes.STRING, nil, nil, nil, "Replace an existing order with a new order, always losing priority.")
omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_message = ProtoField.new("Replace Rejected Message", "txse.txseequities.seed.rake.v1.5.replacerejectedmessage", ftypes.STRING, nil, nil, nil, "The requested ReplaceOrder has been rejected.")
omi_txse_txseequities_seed_rake_v1_5.fields.self_match_prevented_message = ProtoField.new("Self Match Prevented Message", "txse.txseequities.seed.rake.v1.5.selfmatchpreventedmessage", ftypes.STRING, nil, nil, nil, "Notification that a self-match was detected and prevented according to the order's self-match prevention instructions. The message reports the quantity that would have executed, the quantity that was canceled, and the remaining quantity still active on the book.")
omi_txse_txseequities_seed_rake_v1_5.fields.symbol_status_message = ProtoField.new("Symbol Status Message", "txse.txseequities.seed.rake.v1.5.symbolstatusmessage", ftypes.STRING, nil, nil, nil, "Symbol-specific trading status representing the current state and restrictions for an individual security. A SymbolStatus is sent for every symbol, including those that open in the TRADING state. Clients must treat a symbol as operationally HALTED while awaiting the first SymbolStatus. Subsequent SymbolStatus messages are sent whenever the trading state or short-sale restriction changes.")
omi_txse_txseequities_seed_rake_v1_5.fields.trading_session_status_message = ProtoField.new("Trading Session Status Message", "txse.txseequities.seed.rake.v1.5.tradingsessionstatusmessage", ftypes.STRING, nil, nil, nil, "Market-wide status representing the overall state of the trading session.")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_txse_txseequities_seed_rake_v1_5.experts.undecoded = ProtoExpert.new("txse.txseequities.seed.rake.v1.5.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_txse_txseequities_seed_rake_v1_5.experts.trailing_bytes = ProtoExpert.new("txse.txseequities.seed.rake.v1.5.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_txse_txseequities_seed_rake_v1_5.experts.message_length_too_small = ProtoExpert.new("txse.txseequities.seed.rake.v1.5.messagelengthtoosmall", "Message Length too small to reach the end of its Rake Message Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Txse TxseEquities Seed Rake 1.5 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
txse_txseequities_seed_rake_v1_5.timestamp_format = 3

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

-- Txse TxseEquities Seed Rake 1.5 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true

-- Register Txse TxseEquities Seed Rake 1.5 Show Options
omi_txse_txseequities_seed_rake_v1_5.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_txse_txseequities_seed_rake_v1_5.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_txse_txseequities_seed_rake_v1_5.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_txse_txseequities_seed_rake_v1_5.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_txse_txseequities_seed_rake_v1_5.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_txse_txseequities_seed_rake_v1_5.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")

omi_txse_txseequities_seed_rake_v1_5.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_txse_txseequities_seed_rake_v1_5.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_txse_txseequities_seed_rake_v1_5.prefs.show_application_messages then
    show.application_messages = omi_txse_txseequities_seed_rake_v1_5.prefs.show_application_messages
  end
  if show.headers ~= omi_txse_txseequities_seed_rake_v1_5.prefs.show_headers then
    show.headers = omi_txse_txseequities_seed_rake_v1_5.prefs.show_headers
  end
  if show.structs ~= omi_txse_txseequities_seed_rake_v1_5.prefs.show_structs then
    show.structs = omi_txse_txseequities_seed_rake_v1_5.prefs.show_structs
  end
  if txse_txseequities_seed_rake_v1_5.timestamp_format ~= omi_txse_txseequities_seed_rake_v1_5.prefs.timestamp_format then
    txse_txseequities_seed_rake_v1_5.timestamp_format = omi_txse_txseequities_seed_rake_v1_5.prefs.timestamp_format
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


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Txse TxseEquities Seed Rake 1.5 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Cancel Reason: Enum CancelReason.

txse_txseequities_seed_rake_v1_5.cancel_reason = {}

-- Size: Cancel Reason
txse_txseequities_seed_rake_v1_5.cancel_reason.size = 1

-- Parse: Cancel Reason
txse_txseequities_seed_rake_v1_5.cancel_reason.parse = TvbRange.int

-- Display: Cancel Reason
txse_txseequities_seed_rake_v1_5.cancel_reason.labels = {
  [1] = "Cancel Reason: Requested By User (1)",
  [2] = "Cancel Reason: Related To Time In Force (2)",
  [3] = "Cancel Reason: Related To Min Qty (3)",
  [4] = "Cancel Reason: Reg Nms Violation No Slide (4)",
  [5] = "Cancel Reason: Marketable Reserve (5)",
  [6] = "Cancel Reason: Self Match Prevention (6)",
  [7] = "Cancel Reason: Replenishment Canceled Due To Reserve (7)",
  [8] = "Cancel Reason: Related To Order Type (8)",
  [9] = "Cancel Reason: Canceled Due To Crossed Markets (9)",
  [10] = "Cancel Reason: Canceled Due To Mass Cancel Request (10)",
  [11] = "Cancel Reason: Exchange Locked Or Crossed No Slide (11)",
  [12] = "Cancel Reason: Reg Sho Violation No Slide (12)",
  [13] = "Cancel Reason: Luld Breached No Slide (13)",
  [14] = "Cancel Reason: Canceled As Price Breached Luld (14)",
  [15] = "Cancel Reason: Canceled On Disconnect (15)",
  [16] = "Cancel Reason: Auction Order Post Cross (16)",
  [17] = "Cancel Reason: Peg Reference Price Breaches Limit Price (17)",
  [18] = "Cancel Reason: Odd Lot Not Executable (18)",
}

txse_txseequities_seed_rake_v1_5.cancel_reason.display = function(value)
  return txse_txseequities_seed_rake_v1_5.cancel_reason.labels[value] or "Cancel Reason: Unknown("..value..")"
end

-- Dissect: Cancel Reason
txse_txseequities_seed_rake_v1_5.cancel_reason.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.cancel_reason.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.cancel_reason.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.cancel_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.cancel_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Rejected Reason: Enum CancelRejectedReason.

txse_txseequities_seed_rake_v1_5.cancel_rejected_reason = {}

-- Size: Cancel Rejected Reason
txse_txseequities_seed_rake_v1_5.cancel_rejected_reason.size = 1

-- Parse: Cancel Rejected Reason
txse_txseequities_seed_rake_v1_5.cancel_rejected_reason.parse = TvbRange.int

-- Display: Cancel Rejected Reason
txse_txseequities_seed_rake_v1_5.cancel_rejected_reason.labels = {
  [1] = "Cancel Rejected Reason: Invalid Client Order Id (1)",
  [2] = "Cancel Rejected Reason: Duplicate Client Order Id (2)",
  [3] = "Cancel Rejected Reason: Unknown Original Client Order Id (3)",
  [4] = "Cancel Rejected Reason: No Longer On Book (4)",
  [5] = "Cancel Rejected Reason: Invalid Symbol (5)",
  [6] = "Cancel Rejected Reason: Invalid Price (6)",
  [7] = "Cancel Rejected Reason: Invalid Order Quantity (7)",
  [8] = "Cancel Rejected Reason: Invalid Reference Price Target (8)",
  [9] = "Cancel Rejected Reason: Invalid Is Hidden Flag (9)",
  [10] = "Cancel Rejected Reason: Invalid Order Type (10)",
  [11] = "Cancel Rejected Reason: Invalid Side (11)",
  [12] = "Cancel Rejected Reason: Invalid Max Floor Quantity (12)",
  [13] = "Cancel Rejected Reason: Invalid Max Replenish Quantity Range (13)",
  [14] = "Cancel Rejected Reason: Invalid Max Replenish Time Range (14)",
  [15] = "Cancel Rejected Reason: Invalid Minimum Quantity (15)",
  [16] = "Cancel Rejected Reason: Invalid Locate Required Flag (16)",
  [17] = "Cancel Rejected Reason: Invalid Time In Force (17)",
  [18] = "Cancel Rejected Reason: Modification Not Permitted (18)",
  [19] = "Cancel Rejected Reason: Invalid Mpid (19)",
  [20] = "Cancel Rejected Reason: Invalid Sender Comp (20)",
  [21] = "Cancel Rejected Reason: Invalid Is Post Only Flag (21)",
  [22] = "Cancel Rejected Reason: Invalid Expire Time (22)",
  [23] = "Cancel Rejected Reason: Invalid For Trading Session (23)",
  [24] = "Cancel Rejected Reason: Invalid For Trading Status (24)",
  [25] = "Cancel Rejected Reason: Invalid For Symbol Status (25)",
  [26] = "Cancel Rejected Reason: Invalid Is Iso Flag (26)",
  [27] = "Cancel Rejected Reason: Trading Disabled For Mpid On Port (27)",
  [28] = "Cancel Rejected Reason: Trading Disabled For Non Test Symbols (28)",
  [29] = "Cancel Rejected Reason: Trading Disabled For Order Capacity (29)",
  [30] = "Cancel Rejected Reason: Trading Disabled For Iso (30)",
  [31] = "Cancel Rejected Reason: Maximum Order Quantity Breached (31)",
  [32] = "Cancel Rejected Reason: Maximum Price Breached (32)",
  [33] = "Cancel Rejected Reason: Maximum Notional Breached (33)",
  [34] = "Cancel Rejected Reason: Invalid Mass Cancel Request Id (34)",
  [35] = "Cancel Rejected Reason: Symbol On Restricted List (35)",
  [36] = "Cancel Rejected Reason: Luld Band Breached (36)",
  [37] = "Cancel Rejected Reason: Invalid Price Increment (37)",
  [38] = "Cancel Rejected Reason: Auction Order Not Cancelable (38)",
  [39] = "Cancel Rejected Reason: Invalid For Auction Order (39)",
  [40] = "Cancel Rejected Reason: Invalid Luld (40)",
}

txse_txseequities_seed_rake_v1_5.cancel_rejected_reason.display = function(value)
  return txse_txseequities_seed_rake_v1_5.cancel_rejected_reason.labels[value] or "Cancel Rejected Reason: Unknown("..value..")"
end

-- Dissect: Cancel Rejected Reason
txse_txseequities_seed_rake_v1_5.cancel_rejected_reason.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.cancel_rejected_reason.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.cancel_rejected_reason.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.cancel_rejected_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.cancel_rejected_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Canceled Count: The number of orders canceled from the request.

txse_txseequities_seed_rake_v1_5.canceled_count = {}

-- Size: Canceled Count
txse_txseequities_seed_rake_v1_5.canceled_count.size = 4

-- Parse: Canceled Count
txse_txseequities_seed_rake_v1_5.canceled_count.parse = TvbRange.le_int

-- Display: Canceled Count
txse_txseequities_seed_rake_v1_5.canceled_count.display = function(value)
  return "Canceled Count: "..value
end

-- Dissect: Canceled Count
txse_txseequities_seed_rake_v1_5.canceled_count.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.canceled_count.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.canceled_count.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.canceled_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.canceled_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Canceled Qty: The quantity that was decremented or canceled from this order as a result of the
-- self-match prevention instruction.

txse_txseequities_seed_rake_v1_5.canceled_qty = {}

-- Size: Canceled Qty
txse_txseequities_seed_rake_v1_5.canceled_qty.size = 4

-- Parse: Canceled Qty
txse_txseequities_seed_rake_v1_5.canceled_qty.parse = TvbRange.le_int

-- Display: Canceled Qty
txse_txseequities_seed_rake_v1_5.canceled_qty.display = function(value)
  return "Canceled Qty: "..value
end

-- Dissect: Canceled Qty
txse_txseequities_seed_rake_v1_5.canceled_qty.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.canceled_qty.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.canceled_qty.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.canceled_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.canceled_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cl Ord Id: Client-specified order identifier that must increase with each new order.

txse_txseequities_seed_rake_v1_5.cl_ord_id = {}

-- Size: Cl Ord Id
txse_txseequities_seed_rake_v1_5.cl_ord_id.size = 8

-- Parse: Cl Ord Id
txse_txseequities_seed_rake_v1_5.cl_ord_id.parse = TvbRange.le_int64

-- Display: Cl Ord Id
txse_txseequities_seed_rake_v1_5.cl_ord_id.display = function(value)
  return "Cl Ord Id: "..value
end

-- Dissect: Cl Ord Id
txse_txseequities_seed_rake_v1_5.cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.cl_ord_id.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.cl_ord_id.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.cl_ord_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.cl_ord_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Display Qty: The quantity of the displayed replenished reserve order. Only present on reserve
-- orders.

txse_txseequities_seed_rake_v1_5.display_qty = {}

-- Size: Display Qty
txse_txseequities_seed_rake_v1_5.display_qty.size = 4

-- Parse: Display Qty
txse_txseequities_seed_rake_v1_5.display_qty.parse = TvbRange.le_int

-- Display: Display Qty
txse_txseequities_seed_rake_v1_5.display_qty.display = function(value)
  return "Display Qty: "..value
end

-- Dissect: Display Qty
txse_txseequities_seed_rake_v1_5.display_qty.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.display_qty.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.display_qty.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.display_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.display_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Id: Execution identifier.

txse_txseequities_seed_rake_v1_5.exec_id = {}

-- Size: Exec Id
txse_txseequities_seed_rake_v1_5.exec_id.size = 8

-- Parse: Exec Id
txse_txseequities_seed_rake_v1_5.exec_id.parse = TvbRange.le_int64

-- Display: Exec Id
txse_txseequities_seed_rake_v1_5.exec_id.display = function(value)
  return "Exec Id: "..value
end

-- Dissect: Exec Id
txse_txseequities_seed_rake_v1_5.exec_id.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.exec_id.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.exec_id.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.exec_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Price: The price at which these shares were executed.

txse_txseequities_seed_rake_v1_5.exec_price = {}

-- Size: Exec Price
txse_txseequities_seed_rake_v1_5.exec_price.size = 8

-- Parse: Exec Price
txse_txseequities_seed_rake_v1_5.exec_price.parse = TvbRange.le_int64

-- Display: Exec Price
txse_txseequities_seed_rake_v1_5.exec_price.display = function(value)
  return "Exec Price: "..value
end

-- Translate: Exec Price
txse_txseequities_seed_rake_v1_5.exec_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Exec Price
txse_txseequities_seed_rake_v1_5.exec_price.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.exec_price.size
  local range = buffer(offset, length)
  local raw = txse_txseequities_seed_rake_v1_5.exec_price.parse(range)
  local value = txse_txseequities_seed_rake_v1_5.exec_price.translate(raw)
  local display = txse_txseequities_seed_rake_v1_5.exec_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.exec_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Qty: Number of shares that were executed.

txse_txseequities_seed_rake_v1_5.exec_qty = {}

-- Size: Exec Qty
txse_txseequities_seed_rake_v1_5.exec_qty.size = 4

-- Parse: Exec Qty
txse_txseequities_seed_rake_v1_5.exec_qty.parse = TvbRange.le_int

-- Display: Exec Qty
txse_txseequities_seed_rake_v1_5.exec_qty.display = function(value)
  return "Exec Qty: "..value
end

-- Dissect: Exec Qty
txse_txseequities_seed_rake_v1_5.exec_qty.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.exec_qty.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.exec_qty.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.exec_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.exec_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Highest Known Sequence Number: The highest sequence number the server knows at the time of logon

txse_txseequities_seed_rake_v1_5.highest_known_sequence_number = {}

-- Size: Highest Known Sequence Number
txse_txseequities_seed_rake_v1_5.highest_known_sequence_number.size = 8

-- Parse: Highest Known Sequence Number
txse_txseequities_seed_rake_v1_5.highest_known_sequence_number.parse = TvbRange.le_int64

-- Display: Highest Known Sequence Number
txse_txseequities_seed_rake_v1_5.highest_known_sequence_number.display = function(value)
  return "Highest Known Sequence Number: "..value
end

-- Dissect: Highest Known Sequence Number
txse_txseequities_seed_rake_v1_5.highest_known_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.highest_known_sequence_number.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.highest_known_sequence_number.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.highest_known_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.highest_known_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instance: Informational only. A unique ID for this RAKE server instance. Differs between primary
-- and backup; a change on successive intra-day connections indicates the server has been restarted.

txse_txseequities_seed_rake_v1_5.instance = {}

-- Size: Instance
txse_txseequities_seed_rake_v1_5.instance.size = 4

-- Parse: Instance
txse_txseequities_seed_rake_v1_5.instance.parse = TvbRange.le_int

-- Display: Instance
txse_txseequities_seed_rake_v1_5.instance.display = function(value)
  return "Instance: "..value
end

-- Dissect: Instance
txse_txseequities_seed_rake_v1_5.instance.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.instance.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.instance.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.instance.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.instance, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leaves Qty: Number of shares that were still available to execute after the modify.

txse_txseequities_seed_rake_v1_5.leaves_qty = {}

-- Size: Leaves Qty
txse_txseequities_seed_rake_v1_5.leaves_qty.size = 4

-- Parse: Leaves Qty
txse_txseequities_seed_rake_v1_5.leaves_qty.parse = TvbRange.le_int

-- Display: Leaves Qty
txse_txseequities_seed_rake_v1_5.leaves_qty.display = function(value)
  return "Leaves Qty: "..value
end

-- Dissect: Leaves Qty
txse_txseequities_seed_rake_v1_5.leaves_qty.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.leaves_qty.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.leaves_qty.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.leaves_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.leaves_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Accepted Display Price: Optional display price, when different from limit price.

txse_txseequities_seed_rake_v1_5.limit_order_accepted_display_price = {}

-- Size: Limit Order Accepted Display Price
txse_txseequities_seed_rake_v1_5.limit_order_accepted_display_price.size = 8

-- Parse: Limit Order Accepted Display Price
txse_txseequities_seed_rake_v1_5.limit_order_accepted_display_price.parse = TvbRange.le_int64

-- Display: Limit Order Accepted Display Price
txse_txseequities_seed_rake_v1_5.limit_order_accepted_display_price.display = function(value)
  return "Limit Order Accepted Display Price: "..value
end

-- Translate: Limit Order Accepted Display Price
txse_txseequities_seed_rake_v1_5.limit_order_accepted_display_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Limit Order Accepted Display Price
txse_txseequities_seed_rake_v1_5.limit_order_accepted_display_price.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_accepted_display_price.size
  local range = buffer(offset, length)
  local raw = txse_txseequities_seed_rake_v1_5.limit_order_accepted_display_price.parse(range)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_accepted_display_price.translate(raw)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_accepted_display_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_display_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Accepted Expire Time: Timestamp at which the order's open quantity will be canceled,
-- valid only with GTT time in force.

txse_txseequities_seed_rake_v1_5.limit_order_accepted_expire_time = {}

-- Size: Limit Order Accepted Expire Time
txse_txseequities_seed_rake_v1_5.limit_order_accepted_expire_time.size = 8

-- Parse: Limit Order Accepted Expire Time
txse_txseequities_seed_rake_v1_5.limit_order_accepted_expire_time.parse = TvbRange.le_int64

-- Dissect: Limit Order Accepted Expire Time
txse_txseequities_seed_rake_v1_5.limit_order_accepted_expire_time.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_accepted_expire_time.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_accepted_expire_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_expire_time
  if txse_txseequities_seed_rake_v1_5.timestamp_format == 3 then field = omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_expire_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Accepted Locate Broker: Identifies the broker that has loaned the stock to settle the
-- short sale.

txse_txseequities_seed_rake_v1_5.limit_order_accepted_locate_broker = {}

-- Size: Limit Order Accepted Locate Broker
txse_txseequities_seed_rake_v1_5.limit_order_accepted_locate_broker.size = 4

-- Display: Limit Order Accepted Locate Broker
txse_txseequities_seed_rake_v1_5.limit_order_accepted_locate_broker.display = function(value)
  return "Limit Order Accepted Locate Broker: "..value
end

-- Dissect: Limit Order Accepted Locate Broker
txse_txseequities_seed_rake_v1_5.limit_order_accepted_locate_broker.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_accepted_locate_broker.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.limit_order_accepted_locate_broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_locate_broker, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Accepted Max Floor Qty: Quantity to be displayed at one time with remaining quantity
-- not displayed on the book.

txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_floor_qty = {}

-- Size: Limit Order Accepted Max Floor Qty
txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_floor_qty.size = 4

-- Parse: Limit Order Accepted Max Floor Qty
txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_floor_qty.parse = TvbRange.le_int

-- Display: Limit Order Accepted Max Floor Qty
txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_floor_qty.display = function(value)
  return "Limit Order Accepted Max Floor Qty: "..value
end

-- Dissect: Limit Order Accepted Max Floor Qty
txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_floor_qty.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_floor_qty.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_floor_qty.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_floor_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_max_floor_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Accepted Max Replenish Qty Range: Defines the maximum range to be used when
-- calculating a random refresh quantity.

txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_replenish_qty_range = {}

-- Size: Limit Order Accepted Max Replenish Qty Range
txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_replenish_qty_range.size = 4

-- Parse: Limit Order Accepted Max Replenish Qty Range
txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_replenish_qty_range.parse = TvbRange.le_int

-- Display: Limit Order Accepted Max Replenish Qty Range
txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_replenish_qty_range.display = function(value)
  return "Limit Order Accepted Max Replenish Qty Range: "..value
end

-- Dissect: Limit Order Accepted Max Replenish Qty Range
txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_replenish_qty_range.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_replenish_qty_range.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_replenish_qty_range.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_replenish_qty_range.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_max_replenish_qty_range, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Accepted Max Replenish Time Range: Defines the maximum range to be used when
-- calculating a random refresh time, in nanoseconds.

txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_replenish_time_range = {}

-- Size: Limit Order Accepted Max Replenish Time Range
txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_replenish_time_range.size = 8

-- Parse: Limit Order Accepted Max Replenish Time Range
txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_replenish_time_range.parse = TvbRange.le_int64

-- Display: Limit Order Accepted Max Replenish Time Range
txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_replenish_time_range.display = function(value)
  return "Limit Order Accepted Max Replenish Time Range: "..value
end

-- Dissect: Limit Order Accepted Max Replenish Time Range
txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_replenish_time_range.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_replenish_time_range.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_replenish_time_range.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_replenish_time_range.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_max_replenish_time_range, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Accepted Member Group: Member supplied grouping.

txse_txseequities_seed_rake_v1_5.limit_order_accepted_member_group = {}

-- Size: Limit Order Accepted Member Group
txse_txseequities_seed_rake_v1_5.limit_order_accepted_member_group.size = 2

-- Display: Limit Order Accepted Member Group
txse_txseequities_seed_rake_v1_5.limit_order_accepted_member_group.display = function(value)
  return "Limit Order Accepted Member Group: "..value
end

-- Dissect: Limit Order Accepted Member Group
txse_txseequities_seed_rake_v1_5.limit_order_accepted_member_group.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_accepted_member_group.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.limit_order_accepted_member_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_member_group, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Accepted Min Qty: Smallest number of shares the order will execute.

txse_txseequities_seed_rake_v1_5.limit_order_accepted_min_qty = {}

-- Size: Limit Order Accepted Min Qty
txse_txseequities_seed_rake_v1_5.limit_order_accepted_min_qty.size = 4

-- Parse: Limit Order Accepted Min Qty
txse_txseequities_seed_rake_v1_5.limit_order_accepted_min_qty.parse = TvbRange.le_int

-- Display: Limit Order Accepted Min Qty
txse_txseequities_seed_rake_v1_5.limit_order_accepted_min_qty.display = function(value)
  return "Limit Order Accepted Min Qty: "..value
end

-- Dissect: Limit Order Accepted Min Qty
txse_txseequities_seed_rake_v1_5.limit_order_accepted_min_qty.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_accepted_min_qty.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_accepted_min_qty.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_accepted_min_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_min_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Accepted Min Qty Instruction: Enum LimitOrderAcceptedMinQtyInstruction. The
-- MinQtyInstruction applied to the order.

txse_txseequities_seed_rake_v1_5.limit_order_accepted_min_qty_instruction = {}

-- Size: Limit Order Accepted Min Qty Instruction
txse_txseequities_seed_rake_v1_5.limit_order_accepted_min_qty_instruction.size = 1

-- Parse: Limit Order Accepted Min Qty Instruction
txse_txseequities_seed_rake_v1_5.limit_order_accepted_min_qty_instruction.parse = TvbRange.int

-- Display: Limit Order Accepted Min Qty Instruction
txse_txseequities_seed_rake_v1_5.limit_order_accepted_min_qty_instruction.labels = {
  [0] = "Limit Order Accepted Min Qty Instruction: No Resting Min Qty (0)",
  [1] = "Limit Order Accepted Min Qty Instruction: Reduce Min Qty To Leaves (1)",
  [2] = "Limit Order Accepted Min Qty Instruction: Cancel Leaves Below Min Qty (2)",
}

txse_txseequities_seed_rake_v1_5.limit_order_accepted_min_qty_instruction.display = function(value)
  return txse_txseequities_seed_rake_v1_5.limit_order_accepted_min_qty_instruction.labels[value] or "Limit Order Accepted Min Qty Instruction: Unknown("..value..")"
end

-- Dissect: Limit Order Accepted Min Qty Instruction
txse_txseequities_seed_rake_v1_5.limit_order_accepted_min_qty_instruction.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_accepted_min_qty_instruction.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_accepted_min_qty_instruction.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_accepted_min_qty_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_min_qty_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Accepted Mpid: Market Participant Identifier.

txse_txseequities_seed_rake_v1_5.limit_order_accepted_mpid = {}

-- Size: Limit Order Accepted Mpid
txse_txseequities_seed_rake_v1_5.limit_order_accepted_mpid.size = 4

-- Display: Limit Order Accepted Mpid
txse_txseequities_seed_rake_v1_5.limit_order_accepted_mpid.display = function(value)
  return "Limit Order Accepted Mpid: "..value
end

-- Dissect: Limit Order Accepted Mpid
txse_txseequities_seed_rake_v1_5.limit_order_accepted_mpid.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_accepted_mpid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.limit_order_accepted_mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_mpid, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Accepted Price Slide Instruction: Enum LimitOrderAcceptedPriceSlideInstruction.

txse_txseequities_seed_rake_v1_5.limit_order_accepted_price_slide_instruction = {}

-- Size: Limit Order Accepted Price Slide Instruction
txse_txseequities_seed_rake_v1_5.limit_order_accepted_price_slide_instruction.size = 1

-- Parse: Limit Order Accepted Price Slide Instruction
txse_txseequities_seed_rake_v1_5.limit_order_accepted_price_slide_instruction.parse = TvbRange.int

-- Display: Limit Order Accepted Price Slide Instruction
txse_txseequities_seed_rake_v1_5.limit_order_accepted_price_slide_instruction.labels = {
  [0] = "Limit Order Accepted Price Slide Instruction: No Price Slide (0)",
  [1] = "Limit Order Accepted Price Slide Instruction: Single Price Slide On Lock And Cross (1)",
  [2] = "Limit Order Accepted Price Slide Instruction: Multiple Price Slides On Lock And Cross (2)",
  [3] = "Limit Order Accepted Price Slide Instruction: Single Price Slide Lock Only (3)",
}

txse_txseequities_seed_rake_v1_5.limit_order_accepted_price_slide_instruction.display = function(value)
  return txse_txseequities_seed_rake_v1_5.limit_order_accepted_price_slide_instruction.labels[value] or "Limit Order Accepted Price Slide Instruction: Unknown("..value..")"
end

-- Dissect: Limit Order Accepted Price Slide Instruction
txse_txseequities_seed_rake_v1_5.limit_order_accepted_price_slide_instruction.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_accepted_price_slide_instruction.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_accepted_price_slide_instruction.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_accepted_price_slide_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_price_slide_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Accepted Rank Price: Optional rank price, when different from limit price.

txse_txseequities_seed_rake_v1_5.limit_order_accepted_rank_price = {}

-- Size: Limit Order Accepted Rank Price
txse_txseequities_seed_rake_v1_5.limit_order_accepted_rank_price.size = 8

-- Parse: Limit Order Accepted Rank Price
txse_txseequities_seed_rake_v1_5.limit_order_accepted_rank_price.parse = TvbRange.le_int64

-- Display: Limit Order Accepted Rank Price
txse_txseequities_seed_rake_v1_5.limit_order_accepted_rank_price.display = function(value)
  return "Limit Order Accepted Rank Price: "..value
end

-- Translate: Limit Order Accepted Rank Price
txse_txseequities_seed_rake_v1_5.limit_order_accepted_rank_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Limit Order Accepted Rank Price
txse_txseequities_seed_rake_v1_5.limit_order_accepted_rank_price.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_accepted_rank_price.size
  local range = buffer(offset, length)
  local raw = txse_txseequities_seed_rake_v1_5.limit_order_accepted_rank_price.parse(range)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_accepted_rank_price.translate(raw)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_accepted_rank_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_rank_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Accepted Reference Price Target: The target relative to the reference base price in
-- basis points of the NBBO spread.

txse_txseequities_seed_rake_v1_5.limit_order_accepted_reference_price_target = {}

-- Size: Limit Order Accepted Reference Price Target
txse_txseequities_seed_rake_v1_5.limit_order_accepted_reference_price_target.size = 2

-- Parse: Limit Order Accepted Reference Price Target
txse_txseequities_seed_rake_v1_5.limit_order_accepted_reference_price_target.parse = TvbRange.le_int

-- Display: Limit Order Accepted Reference Price Target
txse_txseequities_seed_rake_v1_5.limit_order_accepted_reference_price_target.display = function(value)
  return "Limit Order Accepted Reference Price Target: "..value
end

-- Dissect: Limit Order Accepted Reference Price Target
txse_txseequities_seed_rake_v1_5.limit_order_accepted_reference_price_target.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_accepted_reference_price_target.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_accepted_reference_price_target.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_accepted_reference_price_target.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_reference_price_target, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Accepted Self Match Instruction: Enum LimitOrderAcceptedSelfMatchInstruction.

txse_txseequities_seed_rake_v1_5.limit_order_accepted_self_match_instruction = {}

-- Size: Limit Order Accepted Self Match Instruction
txse_txseequities_seed_rake_v1_5.limit_order_accepted_self_match_instruction.size = 1

-- Parse: Limit Order Accepted Self Match Instruction
txse_txseequities_seed_rake_v1_5.limit_order_accepted_self_match_instruction.parse = TvbRange.int

-- Display: Limit Order Accepted Self Match Instruction
txse_txseequities_seed_rake_v1_5.limit_order_accepted_self_match_instruction.labels = {
  [0] = "Limit Order Accepted Self Match Instruction: No Self Match Prevention (0)",
  [1] = "Limit Order Accepted Self Match Instruction: Cancel Newest (1)",
  [2] = "Limit Order Accepted Self Match Instruction: Cancel Oldest (2)",
  [3] = "Limit Order Accepted Self Match Instruction: Cancel Both (3)",
  [4] = "Limit Order Accepted Self Match Instruction: Cancel Smallest (4)",
  [5] = "Limit Order Accepted Self Match Instruction: Decrement And Cancel (5)",
}

txse_txseequities_seed_rake_v1_5.limit_order_accepted_self_match_instruction.display = function(value)
  return txse_txseequities_seed_rake_v1_5.limit_order_accepted_self_match_instruction.labels[value] or "Limit Order Accepted Self Match Instruction: Unknown("..value..")"
end

-- Dissect: Limit Order Accepted Self Match Instruction
txse_txseequities_seed_rake_v1_5.limit_order_accepted_self_match_instruction.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_accepted_self_match_instruction.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_accepted_self_match_instruction.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_accepted_self_match_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_self_match_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Accepted Self Match Scope: Enum LimitOrderAcceptedSelfMatchScope.

txse_txseequities_seed_rake_v1_5.limit_order_accepted_self_match_scope = {}

-- Size: Limit Order Accepted Self Match Scope
txse_txseequities_seed_rake_v1_5.limit_order_accepted_self_match_scope.size = 1

-- Parse: Limit Order Accepted Self Match Scope
txse_txseequities_seed_rake_v1_5.limit_order_accepted_self_match_scope.parse = TvbRange.int

-- Display: Limit Order Accepted Self Match Scope
txse_txseequities_seed_rake_v1_5.limit_order_accepted_self_match_scope.labels = {
  [0] = "Limit Order Accepted Self Match Scope: By Member (0)",
  [1] = "Limit Order Accepted Self Match Scope: By Mpid (1)",
  [2] = "Limit Order Accepted Self Match Scope: By Member Group (2)",
  [3] = "Limit Order Accepted Self Match Scope: By Mpid And Member Group (3)",
}

txse_txseequities_seed_rake_v1_5.limit_order_accepted_self_match_scope.display = function(value)
  return txse_txseequities_seed_rake_v1_5.limit_order_accepted_self_match_scope.labels[value] or "Limit Order Accepted Self Match Scope: Unknown("..value..")"
end

-- Dissect: Limit Order Accepted Self Match Scope
txse_txseequities_seed_rake_v1_5.limit_order_accepted_self_match_scope.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_accepted_self_match_scope.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_accepted_self_match_scope.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_accepted_self_match_scope.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_self_match_scope, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Accepted User Data: Pass-through field for use by clients, not used by the Exchange.

txse_txseequities_seed_rake_v1_5.limit_order_accepted_user_data = {}

-- Size: Limit Order Accepted User Data
txse_txseequities_seed_rake_v1_5.limit_order_accepted_user_data.size = 8

-- Parse: Limit Order Accepted User Data
txse_txseequities_seed_rake_v1_5.limit_order_accepted_user_data.parse = TvbRange.le_int64

-- Display: Limit Order Accepted User Data
txse_txseequities_seed_rake_v1_5.limit_order_accepted_user_data.display = function(value)
  return "Limit Order Accepted User Data: "..value
end

-- Dissect: Limit Order Accepted User Data
txse_txseequities_seed_rake_v1_5.limit_order_accepted_user_data.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_accepted_user_data.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_accepted_user_data.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_accepted_user_data.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_user_data, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Expire Time: Timestamp at which the order's open quantity will be canceled, valid
-- only with GTT time in force.

txse_txseequities_seed_rake_v1_5.limit_order_expire_time = {}

-- Size: Limit Order Expire Time
txse_txseequities_seed_rake_v1_5.limit_order_expire_time.size = 8

-- Parse: Limit Order Expire Time
txse_txseequities_seed_rake_v1_5.limit_order_expire_time.parse = TvbRange.le_int64

-- Dissect: Limit Order Expire Time
txse_txseequities_seed_rake_v1_5.limit_order_expire_time.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_expire_time.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_expire_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_expire_time
  if txse_txseequities_seed_rake_v1_5.timestamp_format == 3 then field = omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_expire_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Locate Broker: Identifies the broker that has loaned the stock to settle the short
-- sale.

txse_txseequities_seed_rake_v1_5.limit_order_locate_broker = {}

-- Size: Limit Order Locate Broker
txse_txseequities_seed_rake_v1_5.limit_order_locate_broker.size = 4

-- Display: Limit Order Locate Broker
txse_txseequities_seed_rake_v1_5.limit_order_locate_broker.display = function(value)
  return "Limit Order Locate Broker: "..value
end

-- Dissect: Limit Order Locate Broker
txse_txseequities_seed_rake_v1_5.limit_order_locate_broker.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_locate_broker.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.limit_order_locate_broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_locate_broker, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Max Floor Qty: Quantity to be displayed at one time with remaining quantity not
-- displayed on the book.

txse_txseequities_seed_rake_v1_5.limit_order_max_floor_qty = {}

-- Size: Limit Order Max Floor Qty
txse_txseequities_seed_rake_v1_5.limit_order_max_floor_qty.size = 4

-- Parse: Limit Order Max Floor Qty
txse_txseequities_seed_rake_v1_5.limit_order_max_floor_qty.parse = TvbRange.le_int

-- Display: Limit Order Max Floor Qty
txse_txseequities_seed_rake_v1_5.limit_order_max_floor_qty.display = function(value)
  return "Limit Order Max Floor Qty: "..value
end

-- Dissect: Limit Order Max Floor Qty
txse_txseequities_seed_rake_v1_5.limit_order_max_floor_qty.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_max_floor_qty.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_max_floor_qty.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_max_floor_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_max_floor_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Max Replenish Qty Range: Defines the maximum range to be used when calculating a
-- random refresh quantity.

txse_txseequities_seed_rake_v1_5.limit_order_max_replenish_qty_range = {}

-- Size: Limit Order Max Replenish Qty Range
txse_txseequities_seed_rake_v1_5.limit_order_max_replenish_qty_range.size = 4

-- Parse: Limit Order Max Replenish Qty Range
txse_txseequities_seed_rake_v1_5.limit_order_max_replenish_qty_range.parse = TvbRange.le_int

-- Display: Limit Order Max Replenish Qty Range
txse_txseequities_seed_rake_v1_5.limit_order_max_replenish_qty_range.display = function(value)
  return "Limit Order Max Replenish Qty Range: "..value
end

-- Dissect: Limit Order Max Replenish Qty Range
txse_txseequities_seed_rake_v1_5.limit_order_max_replenish_qty_range.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_max_replenish_qty_range.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_max_replenish_qty_range.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_max_replenish_qty_range.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_max_replenish_qty_range, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Max Replenish Time Range: Defines the maximum range to be used when calculating a
-- random refresh time, in nanoseconds.

txse_txseequities_seed_rake_v1_5.limit_order_max_replenish_time_range = {}

-- Size: Limit Order Max Replenish Time Range
txse_txseequities_seed_rake_v1_5.limit_order_max_replenish_time_range.size = 8

-- Parse: Limit Order Max Replenish Time Range
txse_txseequities_seed_rake_v1_5.limit_order_max_replenish_time_range.parse = TvbRange.le_int64

-- Display: Limit Order Max Replenish Time Range
txse_txseequities_seed_rake_v1_5.limit_order_max_replenish_time_range.display = function(value)
  return "Limit Order Max Replenish Time Range: "..value
end

-- Dissect: Limit Order Max Replenish Time Range
txse_txseequities_seed_rake_v1_5.limit_order_max_replenish_time_range.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_max_replenish_time_range.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_max_replenish_time_range.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_max_replenish_time_range.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_max_replenish_time_range, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Member Group: Member supplied grouping.

txse_txseequities_seed_rake_v1_5.limit_order_member_group = {}

-- Size: Limit Order Member Group
txse_txseequities_seed_rake_v1_5.limit_order_member_group.size = 2

-- Display: Limit Order Member Group
txse_txseequities_seed_rake_v1_5.limit_order_member_group.display = function(value)
  return "Limit Order Member Group: "..value
end

-- Dissect: Limit Order Member Group
txse_txseequities_seed_rake_v1_5.limit_order_member_group.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_member_group.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.limit_order_member_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_member_group, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Min Qty: Smallest number of shares the order will execute.

txse_txseequities_seed_rake_v1_5.limit_order_min_qty = {}

-- Size: Limit Order Min Qty
txse_txseequities_seed_rake_v1_5.limit_order_min_qty.size = 4

-- Parse: Limit Order Min Qty
txse_txseequities_seed_rake_v1_5.limit_order_min_qty.parse = TvbRange.le_int

-- Display: Limit Order Min Qty
txse_txseequities_seed_rake_v1_5.limit_order_min_qty.display = function(value)
  return "Limit Order Min Qty: "..value
end

-- Dissect: Limit Order Min Qty
txse_txseequities_seed_rake_v1_5.limit_order_min_qty.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_min_qty.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_min_qty.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_min_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_min_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Min Qty Instruction: Enum LimitOrderMinQtyInstruction. Overrides the
-- MinQtyInstruction in Port Settings.

txse_txseequities_seed_rake_v1_5.limit_order_min_qty_instruction = {}

-- Size: Limit Order Min Qty Instruction
txse_txseequities_seed_rake_v1_5.limit_order_min_qty_instruction.size = 1

-- Parse: Limit Order Min Qty Instruction
txse_txseequities_seed_rake_v1_5.limit_order_min_qty_instruction.parse = TvbRange.int

-- Display: Limit Order Min Qty Instruction
txse_txseequities_seed_rake_v1_5.limit_order_min_qty_instruction.labels = {
  [0] = "Limit Order Min Qty Instruction: No Resting Min Qty (0)",
  [1] = "Limit Order Min Qty Instruction: Reduce Min Qty To Leaves (1)",
  [2] = "Limit Order Min Qty Instruction: Cancel Leaves Below Min Qty (2)",
}

txse_txseequities_seed_rake_v1_5.limit_order_min_qty_instruction.display = function(value)
  return txse_txseequities_seed_rake_v1_5.limit_order_min_qty_instruction.labels[value] or "Limit Order Min Qty Instruction: Unknown("..value..")"
end

-- Dissect: Limit Order Min Qty Instruction
txse_txseequities_seed_rake_v1_5.limit_order_min_qty_instruction.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_min_qty_instruction.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_min_qty_instruction.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_min_qty_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_min_qty_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Mpid: Market Participant Identifier. Upper-case alpha only.

txse_txseequities_seed_rake_v1_5.limit_order_mpid = {}

-- Size: Limit Order Mpid
txse_txseequities_seed_rake_v1_5.limit_order_mpid.size = 4

-- Display: Limit Order Mpid
txse_txseequities_seed_rake_v1_5.limit_order_mpid.display = function(value)
  return "Limit Order Mpid: "..value
end

-- Dissect: Limit Order Mpid
txse_txseequities_seed_rake_v1_5.limit_order_mpid.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_mpid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.limit_order_mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_mpid, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Price Slide Instruction: Enum LimitOrderPriceSlideInstruction.

txse_txseequities_seed_rake_v1_5.limit_order_price_slide_instruction = {}

-- Size: Limit Order Price Slide Instruction
txse_txseequities_seed_rake_v1_5.limit_order_price_slide_instruction.size = 1

-- Parse: Limit Order Price Slide Instruction
txse_txseequities_seed_rake_v1_5.limit_order_price_slide_instruction.parse = TvbRange.int

-- Display: Limit Order Price Slide Instruction
txse_txseequities_seed_rake_v1_5.limit_order_price_slide_instruction.labels = {
  [0] = "Limit Order Price Slide Instruction: No Price Slide (0)",
  [1] = "Limit Order Price Slide Instruction: Single Price Slide On Lock And Cross (1)",
  [2] = "Limit Order Price Slide Instruction: Multiple Price Slides On Lock And Cross (2)",
  [3] = "Limit Order Price Slide Instruction: Single Price Slide Lock Only (3)",
}

txse_txseequities_seed_rake_v1_5.limit_order_price_slide_instruction.display = function(value)
  return txse_txseequities_seed_rake_v1_5.limit_order_price_slide_instruction.labels[value] or "Limit Order Price Slide Instruction: Unknown("..value..")"
end

-- Dissect: Limit Order Price Slide Instruction
txse_txseequities_seed_rake_v1_5.limit_order_price_slide_instruction.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_price_slide_instruction.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_price_slide_instruction.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_price_slide_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_price_slide_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Reference Price Target: The target relative to the reference base price in basis
-- points of the NBBO spread.

txse_txseequities_seed_rake_v1_5.limit_order_reference_price_target = {}

-- Size: Limit Order Reference Price Target
txse_txseequities_seed_rake_v1_5.limit_order_reference_price_target.size = 2

-- Parse: Limit Order Reference Price Target
txse_txseequities_seed_rake_v1_5.limit_order_reference_price_target.parse = TvbRange.le_int

-- Display: Limit Order Reference Price Target
txse_txseequities_seed_rake_v1_5.limit_order_reference_price_target.display = function(value)
  return "Limit Order Reference Price Target: "..value
end

-- Dissect: Limit Order Reference Price Target
txse_txseequities_seed_rake_v1_5.limit_order_reference_price_target.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_reference_price_target.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_reference_price_target.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_reference_price_target.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_reference_price_target, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Rejected Expire Time: Timestamp at which the order will be canceled.

txse_txseequities_seed_rake_v1_5.limit_order_rejected_expire_time = {}

-- Size: Limit Order Rejected Expire Time
txse_txseequities_seed_rake_v1_5.limit_order_rejected_expire_time.size = 8

-- Parse: Limit Order Rejected Expire Time
txse_txseequities_seed_rake_v1_5.limit_order_rejected_expire_time.parse = TvbRange.le_int64

-- Dissect: Limit Order Rejected Expire Time
txse_txseequities_seed_rake_v1_5.limit_order_rejected_expire_time.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_rejected_expire_time.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_rejected_expire_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_expire_time
  if txse_txseequities_seed_rake_v1_5.timestamp_format == 3 then field = omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_expire_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Rejected Locate Broker: Locate broker.

txse_txseequities_seed_rake_v1_5.limit_order_rejected_locate_broker = {}

-- Size: Limit Order Rejected Locate Broker
txse_txseequities_seed_rake_v1_5.limit_order_rejected_locate_broker.size = 4

-- Display: Limit Order Rejected Locate Broker
txse_txseequities_seed_rake_v1_5.limit_order_rejected_locate_broker.display = function(value)
  return "Limit Order Rejected Locate Broker: "..value
end

-- Dissect: Limit Order Rejected Locate Broker
txse_txseequities_seed_rake_v1_5.limit_order_rejected_locate_broker.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_rejected_locate_broker.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.limit_order_rejected_locate_broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_locate_broker, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Rejected Max Floor Qty: Quantity to be displayed at one time.

txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_floor_qty = {}

-- Size: Limit Order Rejected Max Floor Qty
txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_floor_qty.size = 4

-- Parse: Limit Order Rejected Max Floor Qty
txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_floor_qty.parse = TvbRange.le_int

-- Display: Limit Order Rejected Max Floor Qty
txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_floor_qty.display = function(value)
  return "Limit Order Rejected Max Floor Qty: "..value
end

-- Dissect: Limit Order Rejected Max Floor Qty
txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_floor_qty.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_floor_qty.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_floor_qty.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_floor_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_max_floor_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Rejected Max Replenish Qty Range: Maximum range for random refresh quantity.

txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_replenish_qty_range = {}

-- Size: Limit Order Rejected Max Replenish Qty Range
txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_replenish_qty_range.size = 4

-- Parse: Limit Order Rejected Max Replenish Qty Range
txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_replenish_qty_range.parse = TvbRange.le_int

-- Display: Limit Order Rejected Max Replenish Qty Range
txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_replenish_qty_range.display = function(value)
  return "Limit Order Rejected Max Replenish Qty Range: "..value
end

-- Dissect: Limit Order Rejected Max Replenish Qty Range
txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_replenish_qty_range.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_replenish_qty_range.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_replenish_qty_range.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_replenish_qty_range.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_max_replenish_qty_range, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Rejected Max Replenish Time Range: Maximum range for random refresh time.

txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_replenish_time_range = {}

-- Size: Limit Order Rejected Max Replenish Time Range
txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_replenish_time_range.size = 8

-- Parse: Limit Order Rejected Max Replenish Time Range
txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_replenish_time_range.parse = TvbRange.le_int64

-- Display: Limit Order Rejected Max Replenish Time Range
txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_replenish_time_range.display = function(value)
  return "Limit Order Rejected Max Replenish Time Range: "..value
end

-- Dissect: Limit Order Rejected Max Replenish Time Range
txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_replenish_time_range.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_replenish_time_range.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_replenish_time_range.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_replenish_time_range.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_max_replenish_time_range, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Rejected Member Group: Member supplied grouping.

txse_txseequities_seed_rake_v1_5.limit_order_rejected_member_group = {}

-- Size: Limit Order Rejected Member Group
txse_txseequities_seed_rake_v1_5.limit_order_rejected_member_group.size = 2

-- Display: Limit Order Rejected Member Group
txse_txseequities_seed_rake_v1_5.limit_order_rejected_member_group.display = function(value)
  return "Limit Order Rejected Member Group: "..value
end

-- Dissect: Limit Order Rejected Member Group
txse_txseequities_seed_rake_v1_5.limit_order_rejected_member_group.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_rejected_member_group.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.limit_order_rejected_member_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_member_group, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Rejected Min Qty: Smallest number of shares the order will execute.

txse_txseequities_seed_rake_v1_5.limit_order_rejected_min_qty = {}

-- Size: Limit Order Rejected Min Qty
txse_txseequities_seed_rake_v1_5.limit_order_rejected_min_qty.size = 4

-- Parse: Limit Order Rejected Min Qty
txse_txseequities_seed_rake_v1_5.limit_order_rejected_min_qty.parse = TvbRange.le_int

-- Display: Limit Order Rejected Min Qty
txse_txseequities_seed_rake_v1_5.limit_order_rejected_min_qty.display = function(value)
  return "Limit Order Rejected Min Qty: "..value
end

-- Dissect: Limit Order Rejected Min Qty
txse_txseequities_seed_rake_v1_5.limit_order_rejected_min_qty.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_rejected_min_qty.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_rejected_min_qty.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_rejected_min_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_min_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Rejected Min Qty Instruction: Enum LimitOrderRejectedMinQtyInstruction. Determines
-- the behavior of a resting order with a minimum quantity.

txse_txseequities_seed_rake_v1_5.limit_order_rejected_min_qty_instruction = {}

-- Size: Limit Order Rejected Min Qty Instruction
txse_txseequities_seed_rake_v1_5.limit_order_rejected_min_qty_instruction.size = 1

-- Parse: Limit Order Rejected Min Qty Instruction
txse_txseequities_seed_rake_v1_5.limit_order_rejected_min_qty_instruction.parse = TvbRange.int

-- Display: Limit Order Rejected Min Qty Instruction
txse_txseequities_seed_rake_v1_5.limit_order_rejected_min_qty_instruction.labels = {
  [0] = "Limit Order Rejected Min Qty Instruction: No Resting Min Qty (0)",
  [1] = "Limit Order Rejected Min Qty Instruction: Reduce Min Qty To Leaves (1)",
  [2] = "Limit Order Rejected Min Qty Instruction: Cancel Leaves Below Min Qty (2)",
}

txse_txseequities_seed_rake_v1_5.limit_order_rejected_min_qty_instruction.display = function(value)
  return txse_txseequities_seed_rake_v1_5.limit_order_rejected_min_qty_instruction.labels[value] or "Limit Order Rejected Min Qty Instruction: Unknown("..value..")"
end

-- Dissect: Limit Order Rejected Min Qty Instruction
txse_txseequities_seed_rake_v1_5.limit_order_rejected_min_qty_instruction.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_rejected_min_qty_instruction.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_rejected_min_qty_instruction.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_rejected_min_qty_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_min_qty_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Rejected Mpid: Market Participant Identifier.

txse_txseequities_seed_rake_v1_5.limit_order_rejected_mpid = {}

-- Size: Limit Order Rejected Mpid
txse_txseequities_seed_rake_v1_5.limit_order_rejected_mpid.size = 4

-- Display: Limit Order Rejected Mpid
txse_txseequities_seed_rake_v1_5.limit_order_rejected_mpid.display = function(value)
  return "Limit Order Rejected Mpid: "..value
end

-- Dissect: Limit Order Rejected Mpid
txse_txseequities_seed_rake_v1_5.limit_order_rejected_mpid.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_rejected_mpid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.limit_order_rejected_mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_mpid, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Rejected Price Slide Instruction: Enum LimitOrderRejectedPriceSlideInstruction.

txse_txseequities_seed_rake_v1_5.limit_order_rejected_price_slide_instruction = {}

-- Size: Limit Order Rejected Price Slide Instruction
txse_txseequities_seed_rake_v1_5.limit_order_rejected_price_slide_instruction.size = 1

-- Parse: Limit Order Rejected Price Slide Instruction
txse_txseequities_seed_rake_v1_5.limit_order_rejected_price_slide_instruction.parse = TvbRange.int

-- Display: Limit Order Rejected Price Slide Instruction
txse_txseequities_seed_rake_v1_5.limit_order_rejected_price_slide_instruction.labels = {
  [0] = "Limit Order Rejected Price Slide Instruction: No Price Slide (0)",
  [1] = "Limit Order Rejected Price Slide Instruction: Single Price Slide On Lock And Cross (1)",
  [2] = "Limit Order Rejected Price Slide Instruction: Multiple Price Slides On Lock And Cross (2)",
  [3] = "Limit Order Rejected Price Slide Instruction: Single Price Slide Lock Only (3)",
}

txse_txseequities_seed_rake_v1_5.limit_order_rejected_price_slide_instruction.display = function(value)
  return txse_txseequities_seed_rake_v1_5.limit_order_rejected_price_slide_instruction.labels[value] or "Limit Order Rejected Price Slide Instruction: Unknown("..value..")"
end

-- Dissect: Limit Order Rejected Price Slide Instruction
txse_txseequities_seed_rake_v1_5.limit_order_rejected_price_slide_instruction.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_rejected_price_slide_instruction.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_rejected_price_slide_instruction.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_rejected_price_slide_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_price_slide_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Rejected Reason: Enum LimitOrderRejectedReason.

txse_txseequities_seed_rake_v1_5.limit_order_rejected_reason = {}

-- Size: Limit Order Rejected Reason
txse_txseequities_seed_rake_v1_5.limit_order_rejected_reason.size = 1

-- Parse: Limit Order Rejected Reason
txse_txseequities_seed_rake_v1_5.limit_order_rejected_reason.parse = TvbRange.int

-- Display: Limit Order Rejected Reason
txse_txseequities_seed_rake_v1_5.limit_order_rejected_reason.labels = {
  [1] = "Limit Order Rejected Reason: Invalid Client Order Id (1)",
  [2] = "Limit Order Rejected Reason: Duplicate Client Order Id (2)",
  [3] = "Limit Order Rejected Reason: Unknown Original Client Order Id (3)",
  [4] = "Limit Order Rejected Reason: No Longer On Book (4)",
  [5] = "Limit Order Rejected Reason: Invalid Symbol (5)",
  [6] = "Limit Order Rejected Reason: Invalid Price (6)",
  [7] = "Limit Order Rejected Reason: Invalid Order Quantity (7)",
  [8] = "Limit Order Rejected Reason: Invalid Reference Price Target (8)",
  [9] = "Limit Order Rejected Reason: Invalid Is Hidden Flag (9)",
  [10] = "Limit Order Rejected Reason: Invalid Order Type (10)",
  [11] = "Limit Order Rejected Reason: Invalid Side (11)",
  [12] = "Limit Order Rejected Reason: Invalid Max Floor Quantity (12)",
  [13] = "Limit Order Rejected Reason: Invalid Max Replenish Quantity Range (13)",
  [14] = "Limit Order Rejected Reason: Invalid Max Replenish Time Range (14)",
  [15] = "Limit Order Rejected Reason: Invalid Minimum Quantity (15)",
  [16] = "Limit Order Rejected Reason: Invalid Locate Required Flag (16)",
  [17] = "Limit Order Rejected Reason: Invalid Time In Force (17)",
  [18] = "Limit Order Rejected Reason: Modification Not Permitted (18)",
  [19] = "Limit Order Rejected Reason: Invalid Mpid (19)",
  [20] = "Limit Order Rejected Reason: Invalid Sender Comp (20)",
  [21] = "Limit Order Rejected Reason: Invalid Is Post Only Flag (21)",
  [22] = "Limit Order Rejected Reason: Invalid Expire Time (22)",
  [23] = "Limit Order Rejected Reason: Invalid For Trading Session (23)",
  [24] = "Limit Order Rejected Reason: Invalid For Trading Status (24)",
  [25] = "Limit Order Rejected Reason: Invalid For Symbol Status (25)",
  [26] = "Limit Order Rejected Reason: Invalid Is Iso Flag (26)",
  [27] = "Limit Order Rejected Reason: Trading Disabled For Mpid On Port (27)",
  [28] = "Limit Order Rejected Reason: Trading Disabled For Non Test Symbols (28)",
  [29] = "Limit Order Rejected Reason: Trading Disabled For Order Capacity (29)",
  [30] = "Limit Order Rejected Reason: Trading Disabled For Iso (30)",
  [31] = "Limit Order Rejected Reason: Maximum Order Quantity Breached (31)",
  [32] = "Limit Order Rejected Reason: Maximum Price Breached (32)",
  [33] = "Limit Order Rejected Reason: Maximum Notional Breached (33)",
  [34] = "Limit Order Rejected Reason: Invalid Mass Cancel Request Id (34)",
  [35] = "Limit Order Rejected Reason: Symbol On Restricted List (35)",
  [36] = "Limit Order Rejected Reason: Luld Band Breached (36)",
  [37] = "Limit Order Rejected Reason: Invalid Price Increment (37)",
  [38] = "Limit Order Rejected Reason: Auction Order Not Cancelable (38)",
  [39] = "Limit Order Rejected Reason: Invalid For Auction Order (39)",
  [40] = "Limit Order Rejected Reason: Invalid Luld (40)",
}

txse_txseequities_seed_rake_v1_5.limit_order_rejected_reason.display = function(value)
  return txse_txseequities_seed_rake_v1_5.limit_order_rejected_reason.labels[value] or "Limit Order Rejected Reason: Unknown("..value..")"
end

-- Dissect: Limit Order Rejected Reason
txse_txseequities_seed_rake_v1_5.limit_order_rejected_reason.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_rejected_reason.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_rejected_reason.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_rejected_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Rejected Reference Price Target: Basis points relative to the NBBO spread.

txse_txseequities_seed_rake_v1_5.limit_order_rejected_reference_price_target = {}

-- Size: Limit Order Rejected Reference Price Target
txse_txseequities_seed_rake_v1_5.limit_order_rejected_reference_price_target.size = 2

-- Parse: Limit Order Rejected Reference Price Target
txse_txseequities_seed_rake_v1_5.limit_order_rejected_reference_price_target.parse = TvbRange.le_int

-- Display: Limit Order Rejected Reference Price Target
txse_txseequities_seed_rake_v1_5.limit_order_rejected_reference_price_target.display = function(value)
  return "Limit Order Rejected Reference Price Target: "..value
end

-- Dissect: Limit Order Rejected Reference Price Target
txse_txseequities_seed_rake_v1_5.limit_order_rejected_reference_price_target.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_rejected_reference_price_target.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_rejected_reference_price_target.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_rejected_reference_price_target.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_reference_price_target, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Rejected Self Match Instruction: Enum LimitOrderRejectedSelfMatchInstruction.

txse_txseequities_seed_rake_v1_5.limit_order_rejected_self_match_instruction = {}

-- Size: Limit Order Rejected Self Match Instruction
txse_txseequities_seed_rake_v1_5.limit_order_rejected_self_match_instruction.size = 1

-- Parse: Limit Order Rejected Self Match Instruction
txse_txseequities_seed_rake_v1_5.limit_order_rejected_self_match_instruction.parse = TvbRange.int

-- Display: Limit Order Rejected Self Match Instruction
txse_txseequities_seed_rake_v1_5.limit_order_rejected_self_match_instruction.labels = {
  [0] = "Limit Order Rejected Self Match Instruction: No Self Match Prevention (0)",
  [1] = "Limit Order Rejected Self Match Instruction: Cancel Newest (1)",
  [2] = "Limit Order Rejected Self Match Instruction: Cancel Oldest (2)",
  [3] = "Limit Order Rejected Self Match Instruction: Cancel Both (3)",
  [4] = "Limit Order Rejected Self Match Instruction: Cancel Smallest (4)",
  [5] = "Limit Order Rejected Self Match Instruction: Decrement And Cancel (5)",
}

txse_txseequities_seed_rake_v1_5.limit_order_rejected_self_match_instruction.display = function(value)
  return txse_txseequities_seed_rake_v1_5.limit_order_rejected_self_match_instruction.labels[value] or "Limit Order Rejected Self Match Instruction: Unknown("..value..")"
end

-- Dissect: Limit Order Rejected Self Match Instruction
txse_txseequities_seed_rake_v1_5.limit_order_rejected_self_match_instruction.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_rejected_self_match_instruction.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_rejected_self_match_instruction.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_rejected_self_match_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_self_match_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Rejected Self Match Scope: Enum LimitOrderRejectedSelfMatchScope.

txse_txseequities_seed_rake_v1_5.limit_order_rejected_self_match_scope = {}

-- Size: Limit Order Rejected Self Match Scope
txse_txseequities_seed_rake_v1_5.limit_order_rejected_self_match_scope.size = 1

-- Parse: Limit Order Rejected Self Match Scope
txse_txseequities_seed_rake_v1_5.limit_order_rejected_self_match_scope.parse = TvbRange.int

-- Display: Limit Order Rejected Self Match Scope
txse_txseequities_seed_rake_v1_5.limit_order_rejected_self_match_scope.labels = {
  [0] = "Limit Order Rejected Self Match Scope: By Member (0)",
  [1] = "Limit Order Rejected Self Match Scope: By Mpid (1)",
  [2] = "Limit Order Rejected Self Match Scope: By Member Group (2)",
  [3] = "Limit Order Rejected Self Match Scope: By Mpid And Member Group (3)",
}

txse_txseequities_seed_rake_v1_5.limit_order_rejected_self_match_scope.display = function(value)
  return txse_txseequities_seed_rake_v1_5.limit_order_rejected_self_match_scope.labels[value] or "Limit Order Rejected Self Match Scope: Unknown("..value..")"
end

-- Dissect: Limit Order Rejected Self Match Scope
txse_txseequities_seed_rake_v1_5.limit_order_rejected_self_match_scope.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_rejected_self_match_scope.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_rejected_self_match_scope.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_rejected_self_match_scope.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_self_match_scope, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Rejected User Data: Pass-through field.

txse_txseequities_seed_rake_v1_5.limit_order_rejected_user_data = {}

-- Size: Limit Order Rejected User Data
txse_txseequities_seed_rake_v1_5.limit_order_rejected_user_data.size = 8

-- Parse: Limit Order Rejected User Data
txse_txseequities_seed_rake_v1_5.limit_order_rejected_user_data.parse = TvbRange.le_int64

-- Display: Limit Order Rejected User Data
txse_txseequities_seed_rake_v1_5.limit_order_rejected_user_data.display = function(value)
  return "Limit Order Rejected User Data: "..value
end

-- Dissect: Limit Order Rejected User Data
txse_txseequities_seed_rake_v1_5.limit_order_rejected_user_data.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_rejected_user_data.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_rejected_user_data.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_rejected_user_data.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_user_data, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Self Match Instruction: Enum LimitOrderSelfMatchInstruction. Determines the behavior
-- when orders from the same entity would match.

txse_txseequities_seed_rake_v1_5.limit_order_self_match_instruction = {}

-- Size: Limit Order Self Match Instruction
txse_txseequities_seed_rake_v1_5.limit_order_self_match_instruction.size = 1

-- Parse: Limit Order Self Match Instruction
txse_txseequities_seed_rake_v1_5.limit_order_self_match_instruction.parse = TvbRange.int

-- Display: Limit Order Self Match Instruction
txse_txseequities_seed_rake_v1_5.limit_order_self_match_instruction.labels = {
  [0] = "Limit Order Self Match Instruction: No Self Match Prevention (0)",
  [1] = "Limit Order Self Match Instruction: Cancel Newest (1)",
  [2] = "Limit Order Self Match Instruction: Cancel Oldest (2)",
  [3] = "Limit Order Self Match Instruction: Cancel Both (3)",
  [4] = "Limit Order Self Match Instruction: Cancel Smallest (4)",
  [5] = "Limit Order Self Match Instruction: Decrement And Cancel (5)",
}

txse_txseequities_seed_rake_v1_5.limit_order_self_match_instruction.display = function(value)
  return txse_txseequities_seed_rake_v1_5.limit_order_self_match_instruction.labels[value] or "Limit Order Self Match Instruction: Unknown("..value..")"
end

-- Dissect: Limit Order Self Match Instruction
txse_txseequities_seed_rake_v1_5.limit_order_self_match_instruction.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_self_match_instruction.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_self_match_instruction.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_self_match_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_self_match_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order Self Match Scope: Enum LimitOrderSelfMatchScope. Determines the scope for self-match
-- prevention.

txse_txseequities_seed_rake_v1_5.limit_order_self_match_scope = {}

-- Size: Limit Order Self Match Scope
txse_txseequities_seed_rake_v1_5.limit_order_self_match_scope.size = 1

-- Parse: Limit Order Self Match Scope
txse_txseequities_seed_rake_v1_5.limit_order_self_match_scope.parse = TvbRange.int

-- Display: Limit Order Self Match Scope
txse_txseequities_seed_rake_v1_5.limit_order_self_match_scope.labels = {
  [0] = "Limit Order Self Match Scope: By Member (0)",
  [1] = "Limit Order Self Match Scope: By Mpid (1)",
  [2] = "Limit Order Self Match Scope: By Member Group (2)",
  [3] = "Limit Order Self Match Scope: By Mpid And Member Group (3)",
}

txse_txseequities_seed_rake_v1_5.limit_order_self_match_scope.display = function(value)
  return txse_txseequities_seed_rake_v1_5.limit_order_self_match_scope.labels[value] or "Limit Order Self Match Scope: Unknown("..value..")"
end

-- Dissect: Limit Order Self Match Scope
txse_txseequities_seed_rake_v1_5.limit_order_self_match_scope.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_self_match_scope.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_self_match_scope.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_self_match_scope.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_self_match_scope, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Order User Data: Pass-through field for use by clients, not used by the Exchange.

txse_txseequities_seed_rake_v1_5.limit_order_user_data = {}

-- Size: Limit Order User Data
txse_txseequities_seed_rake_v1_5.limit_order_user_data.size = 8

-- Parse: Limit Order User Data
txse_txseequities_seed_rake_v1_5.limit_order_user_data.parse = TvbRange.le_int64

-- Display: Limit Order User Data
txse_txseequities_seed_rake_v1_5.limit_order_user_data.display = function(value)
  return "Limit Order User Data: "..value
end

-- Dissect: Limit Order User Data
txse_txseequities_seed_rake_v1_5.limit_order_user_data.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.limit_order_user_data.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_user_data.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_user_data.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_user_data, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Liquidity Indicator: Enum LiquidityIndicator.

txse_txseequities_seed_rake_v1_5.liquidity_indicator = {}

-- Size: Liquidity Indicator
txse_txseequities_seed_rake_v1_5.liquidity_indicator.size = 1

-- Parse: Liquidity Indicator
txse_txseequities_seed_rake_v1_5.liquidity_indicator.parse = TvbRange.int

-- Display: Liquidity Indicator
txse_txseequities_seed_rake_v1_5.liquidity_indicator.labels = {
  [0] = "Liquidity Indicator: Removed Hidden Liquidity (0)",
  [1] = "Liquidity Indicator: Removed Displayed Liquidity (1)",
  [2] = "Liquidity Indicator: Added Hidden Liquidity (2)",
  [3] = "Liquidity Indicator: Added Displayed Liquidity (3)",
  [4] = "Liquidity Indicator: Auction (4)",
}

txse_txseequities_seed_rake_v1_5.liquidity_indicator.display = function(value)
  return txse_txseequities_seed_rake_v1_5.liquidity_indicator.labels[value] or "Liquidity Indicator: Unknown("..value..")"
end

-- Dissect: Liquidity Indicator
txse_txseequities_seed_rake_v1_5.liquidity_indicator.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.liquidity_indicator.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.liquidity_indicator.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.liquidity_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.liquidity_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Listing Market: Enum ListingMarket.

txse_txseequities_seed_rake_v1_5.listing_market = {}

-- Size: Listing Market
txse_txseequities_seed_rake_v1_5.listing_market.size = 1

-- Parse: Listing Market
txse_txseequities_seed_rake_v1_5.listing_market.parse = TvbRange.int

-- Display: Listing Market
txse_txseequities_seed_rake_v1_5.listing_market.labels = {
  [0] = "Listing Market: Not Available (0)",
  [70] = "Listing Market: Txse (70)",
}

txse_txseequities_seed_rake_v1_5.listing_market.display = function(value)
  return txse_txseequities_seed_rake_v1_5.listing_market.labels[value] or "Listing Market: Unknown("..value..")"
end

-- Dissect: Listing Market
txse_txseequities_seed_rake_v1_5.listing_market.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.listing_market.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.listing_market.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.listing_market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.listing_market, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Logon Response Code: Success or failure code from a Logon Request

txse_txseequities_seed_rake_v1_5.logon_response_code = {}

-- Size: Logon Response Code
txse_txseequities_seed_rake_v1_5.logon_response_code.size = 1

-- Parse: Logon Response Code
txse_txseequities_seed_rake_v1_5.logon_response_code.parse = TvbRange.int

-- Display: Logon Response Code
txse_txseequities_seed_rake_v1_5.logon_response_code.labels = {
  [0] = "Logon Response Code: Success (0)",
  [1] = "Logon Response Code: Incorrect Sender Comp (1)",
  [2] = "Logon Response Code: Incorrect Session (2)",
  [3] = "Logon Response Code: Invalid Next Sequence (3)",
  [4] = "Logon Response Code: Invalid Configuration (4)",
  [5] = "Logon Response Code: Incorrect Token (5)",
}

txse_txseequities_seed_rake_v1_5.logon_response_code.display = function(value)
  return txse_txseequities_seed_rake_v1_5.logon_response_code.labels[value] or "Logon Response Code: Unknown("..value..")"
end

-- Dissect: Logon Response Code
txse_txseequities_seed_rake_v1_5.logon_response_code.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.logon_response_code.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.logon_response_code.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.logon_response_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.logon_response_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Lot Size: The number of shares constituting one round lot.

txse_txseequities_seed_rake_v1_5.lot_size = {}

-- Size: Lot Size
txse_txseequities_seed_rake_v1_5.lot_size.size = 4

-- Parse: Lot Size
txse_txseequities_seed_rake_v1_5.lot_size.parse = TvbRange.le_int

-- Display: Lot Size
txse_txseequities_seed_rake_v1_5.lot_size.display = function(value)
  return "Lot Size: "..value
end

-- Dissect: Lot Size
txse_txseequities_seed_rake_v1_5.lot_size.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.lot_size.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.lot_size.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.lot_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Hours State: Enum MarketHoursState.

txse_txseequities_seed_rake_v1_5.market_hours_state = {}

-- Size: Market Hours State
txse_txseequities_seed_rake_v1_5.market_hours_state.size = 1

-- Parse: Market Hours State
txse_txseequities_seed_rake_v1_5.market_hours_state.parse = TvbRange.int

-- Display: Market Hours State
txse_txseequities_seed_rake_v1_5.market_hours_state.labels = {
  [0] = "Market Hours State: Closed Before Hours (0)",
  [1] = "Market Hours State: Early Session (1)",
  [2] = "Market Hours State: Regular Session (2)",
  [3] = "Market Hours State: After Hours Session (3)",
  [4] = "Market Hours State: Closed After Hours (4)",
}

txse_txseequities_seed_rake_v1_5.market_hours_state.display = function(value)
  return txse_txseequities_seed_rake_v1_5.market_hours_state.labels[value] or "Market Hours State: Unknown("..value..")"
end

-- Dissect: Market Hours State
txse_txseequities_seed_rake_v1_5.market_hours_state.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.market_hours_state.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.market_hours_state.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.market_hours_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_hours_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Order Accepted Locate Broker: Locate broker.

txse_txseequities_seed_rake_v1_5.market_order_accepted_locate_broker = {}

-- Size: Market Order Accepted Locate Broker
txse_txseequities_seed_rake_v1_5.market_order_accepted_locate_broker.size = 4

-- Display: Market Order Accepted Locate Broker
txse_txseequities_seed_rake_v1_5.market_order_accepted_locate_broker.display = function(value)
  return "Market Order Accepted Locate Broker: "..value
end

-- Dissect: Market Order Accepted Locate Broker
txse_txseequities_seed_rake_v1_5.market_order_accepted_locate_broker.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.market_order_accepted_locate_broker.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.market_order_accepted_locate_broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_accepted_locate_broker, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Order Accepted Member Group: Member supplied grouping.

txse_txseequities_seed_rake_v1_5.market_order_accepted_member_group = {}

-- Size: Market Order Accepted Member Group
txse_txseequities_seed_rake_v1_5.market_order_accepted_member_group.size = 2

-- Display: Market Order Accepted Member Group
txse_txseequities_seed_rake_v1_5.market_order_accepted_member_group.display = function(value)
  return "Market Order Accepted Member Group: "..value
end

-- Dissect: Market Order Accepted Member Group
txse_txseequities_seed_rake_v1_5.market_order_accepted_member_group.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.market_order_accepted_member_group.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.market_order_accepted_member_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_accepted_member_group, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Order Accepted Mpid: Market Participant Identifier.

txse_txseequities_seed_rake_v1_5.market_order_accepted_mpid = {}

-- Size: Market Order Accepted Mpid
txse_txseequities_seed_rake_v1_5.market_order_accepted_mpid.size = 4

-- Display: Market Order Accepted Mpid
txse_txseequities_seed_rake_v1_5.market_order_accepted_mpid.display = function(value)
  return "Market Order Accepted Mpid: "..value
end

-- Dissect: Market Order Accepted Mpid
txse_txseequities_seed_rake_v1_5.market_order_accepted_mpid.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.market_order_accepted_mpid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.market_order_accepted_mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_accepted_mpid, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Order Accepted Self Match Instruction: Enum MarketOrderAcceptedSelfMatchInstruction.

txse_txseequities_seed_rake_v1_5.market_order_accepted_self_match_instruction = {}

-- Size: Market Order Accepted Self Match Instruction
txse_txseequities_seed_rake_v1_5.market_order_accepted_self_match_instruction.size = 1

-- Parse: Market Order Accepted Self Match Instruction
txse_txseequities_seed_rake_v1_5.market_order_accepted_self_match_instruction.parse = TvbRange.int

-- Display: Market Order Accepted Self Match Instruction
txse_txseequities_seed_rake_v1_5.market_order_accepted_self_match_instruction.labels = {
  [0] = "Market Order Accepted Self Match Instruction: No Self Match Prevention (0)",
  [1] = "Market Order Accepted Self Match Instruction: Cancel Newest (1)",
  [2] = "Market Order Accepted Self Match Instruction: Cancel Oldest (2)",
  [3] = "Market Order Accepted Self Match Instruction: Cancel Both (3)",
  [4] = "Market Order Accepted Self Match Instruction: Cancel Smallest (4)",
  [5] = "Market Order Accepted Self Match Instruction: Decrement And Cancel (5)",
}

txse_txseequities_seed_rake_v1_5.market_order_accepted_self_match_instruction.display = function(value)
  return txse_txseequities_seed_rake_v1_5.market_order_accepted_self_match_instruction.labels[value] or "Market Order Accepted Self Match Instruction: Unknown("..value..")"
end

-- Dissect: Market Order Accepted Self Match Instruction
txse_txseequities_seed_rake_v1_5.market_order_accepted_self_match_instruction.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.market_order_accepted_self_match_instruction.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.market_order_accepted_self_match_instruction.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.market_order_accepted_self_match_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_accepted_self_match_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Order Accepted Self Match Scope: Enum MarketOrderAcceptedSelfMatchScope.

txse_txseequities_seed_rake_v1_5.market_order_accepted_self_match_scope = {}

-- Size: Market Order Accepted Self Match Scope
txse_txseequities_seed_rake_v1_5.market_order_accepted_self_match_scope.size = 1

-- Parse: Market Order Accepted Self Match Scope
txse_txseequities_seed_rake_v1_5.market_order_accepted_self_match_scope.parse = TvbRange.int

-- Display: Market Order Accepted Self Match Scope
txse_txseequities_seed_rake_v1_5.market_order_accepted_self_match_scope.labels = {
  [0] = "Market Order Accepted Self Match Scope: By Member (0)",
  [1] = "Market Order Accepted Self Match Scope: By Mpid (1)",
  [2] = "Market Order Accepted Self Match Scope: By Member Group (2)",
  [3] = "Market Order Accepted Self Match Scope: By Mpid And Member Group (3)",
}

txse_txseequities_seed_rake_v1_5.market_order_accepted_self_match_scope.display = function(value)
  return txse_txseequities_seed_rake_v1_5.market_order_accepted_self_match_scope.labels[value] or "Market Order Accepted Self Match Scope: Unknown("..value..")"
end

-- Dissect: Market Order Accepted Self Match Scope
txse_txseequities_seed_rake_v1_5.market_order_accepted_self_match_scope.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.market_order_accepted_self_match_scope.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.market_order_accepted_self_match_scope.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.market_order_accepted_self_match_scope.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_accepted_self_match_scope, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Order Accepted User Data: Pass-through field.

txse_txseequities_seed_rake_v1_5.market_order_accepted_user_data = {}

-- Size: Market Order Accepted User Data
txse_txseequities_seed_rake_v1_5.market_order_accepted_user_data.size = 8

-- Parse: Market Order Accepted User Data
txse_txseequities_seed_rake_v1_5.market_order_accepted_user_data.parse = TvbRange.le_int64

-- Display: Market Order Accepted User Data
txse_txseequities_seed_rake_v1_5.market_order_accepted_user_data.display = function(value)
  return "Market Order Accepted User Data: "..value
end

-- Dissect: Market Order Accepted User Data
txse_txseequities_seed_rake_v1_5.market_order_accepted_user_data.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.market_order_accepted_user_data.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.market_order_accepted_user_data.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.market_order_accepted_user_data.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_accepted_user_data, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Order Locate Broker: Identifies the broker that has loaned the stock to settle the short
-- sale.

txse_txseequities_seed_rake_v1_5.market_order_locate_broker = {}

-- Size: Market Order Locate Broker
txse_txseequities_seed_rake_v1_5.market_order_locate_broker.size = 4

-- Display: Market Order Locate Broker
txse_txseequities_seed_rake_v1_5.market_order_locate_broker.display = function(value)
  return "Market Order Locate Broker: "..value
end

-- Dissect: Market Order Locate Broker
txse_txseequities_seed_rake_v1_5.market_order_locate_broker.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.market_order_locate_broker.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.market_order_locate_broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_locate_broker, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Order Member Group: Member supplied grouping.

txse_txseequities_seed_rake_v1_5.market_order_member_group = {}

-- Size: Market Order Member Group
txse_txseequities_seed_rake_v1_5.market_order_member_group.size = 2

-- Display: Market Order Member Group
txse_txseequities_seed_rake_v1_5.market_order_member_group.display = function(value)
  return "Market Order Member Group: "..value
end

-- Dissect: Market Order Member Group
txse_txseequities_seed_rake_v1_5.market_order_member_group.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.market_order_member_group.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.market_order_member_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_member_group, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Order Mpid: Market Participant Identifier.

txse_txseequities_seed_rake_v1_5.market_order_mpid = {}

-- Size: Market Order Mpid
txse_txseequities_seed_rake_v1_5.market_order_mpid.size = 4

-- Display: Market Order Mpid
txse_txseequities_seed_rake_v1_5.market_order_mpid.display = function(value)
  return "Market Order Mpid: "..value
end

-- Dissect: Market Order Mpid
txse_txseequities_seed_rake_v1_5.market_order_mpid.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.market_order_mpid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.market_order_mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_mpid, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Order Rejected Locate Broker: Locate broker.

txse_txseequities_seed_rake_v1_5.market_order_rejected_locate_broker = {}

-- Size: Market Order Rejected Locate Broker
txse_txseequities_seed_rake_v1_5.market_order_rejected_locate_broker.size = 4

-- Display: Market Order Rejected Locate Broker
txse_txseequities_seed_rake_v1_5.market_order_rejected_locate_broker.display = function(value)
  return "Market Order Rejected Locate Broker: "..value
end

-- Dissect: Market Order Rejected Locate Broker
txse_txseequities_seed_rake_v1_5.market_order_rejected_locate_broker.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.market_order_rejected_locate_broker.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.market_order_rejected_locate_broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_rejected_locate_broker, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Order Rejected Member Group: Member supplied grouping.

txse_txseequities_seed_rake_v1_5.market_order_rejected_member_group = {}

-- Size: Market Order Rejected Member Group
txse_txseequities_seed_rake_v1_5.market_order_rejected_member_group.size = 2

-- Display: Market Order Rejected Member Group
txse_txseequities_seed_rake_v1_5.market_order_rejected_member_group.display = function(value)
  return "Market Order Rejected Member Group: "..value
end

-- Dissect: Market Order Rejected Member Group
txse_txseequities_seed_rake_v1_5.market_order_rejected_member_group.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.market_order_rejected_member_group.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.market_order_rejected_member_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_rejected_member_group, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Order Rejected Mpid: Market Participant Identifier.

txse_txseequities_seed_rake_v1_5.market_order_rejected_mpid = {}

-- Size: Market Order Rejected Mpid
txse_txseequities_seed_rake_v1_5.market_order_rejected_mpid.size = 4

-- Display: Market Order Rejected Mpid
txse_txseequities_seed_rake_v1_5.market_order_rejected_mpid.display = function(value)
  return "Market Order Rejected Mpid: "..value
end

-- Dissect: Market Order Rejected Mpid
txse_txseequities_seed_rake_v1_5.market_order_rejected_mpid.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.market_order_rejected_mpid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.market_order_rejected_mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_rejected_mpid, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Order Rejected Reason: Enum MarketOrderRejectedReason.

txse_txseequities_seed_rake_v1_5.market_order_rejected_reason = {}

-- Size: Market Order Rejected Reason
txse_txseequities_seed_rake_v1_5.market_order_rejected_reason.size = 1

-- Parse: Market Order Rejected Reason
txse_txseequities_seed_rake_v1_5.market_order_rejected_reason.parse = TvbRange.int

-- Display: Market Order Rejected Reason
txse_txseequities_seed_rake_v1_5.market_order_rejected_reason.labels = {
  [1] = "Market Order Rejected Reason: Invalid Client Order Id (1)",
  [2] = "Market Order Rejected Reason: Duplicate Client Order Id (2)",
  [3] = "Market Order Rejected Reason: Unknown Original Client Order Id (3)",
  [4] = "Market Order Rejected Reason: No Longer On Book (4)",
  [5] = "Market Order Rejected Reason: Invalid Symbol (5)",
  [6] = "Market Order Rejected Reason: Invalid Price (6)",
  [7] = "Market Order Rejected Reason: Invalid Order Quantity (7)",
  [8] = "Market Order Rejected Reason: Invalid Reference Price Target (8)",
  [9] = "Market Order Rejected Reason: Invalid Is Hidden Flag (9)",
  [10] = "Market Order Rejected Reason: Invalid Order Type (10)",
  [11] = "Market Order Rejected Reason: Invalid Side (11)",
  [12] = "Market Order Rejected Reason: Invalid Max Floor Quantity (12)",
  [13] = "Market Order Rejected Reason: Invalid Max Replenish Quantity Range (13)",
  [14] = "Market Order Rejected Reason: Invalid Max Replenish Time Range (14)",
  [15] = "Market Order Rejected Reason: Invalid Minimum Quantity (15)",
  [16] = "Market Order Rejected Reason: Invalid Locate Required Flag (16)",
  [17] = "Market Order Rejected Reason: Invalid Time In Force (17)",
  [18] = "Market Order Rejected Reason: Modification Not Permitted (18)",
  [19] = "Market Order Rejected Reason: Invalid Mpid (19)",
  [20] = "Market Order Rejected Reason: Invalid Sender Comp (20)",
  [21] = "Market Order Rejected Reason: Invalid Is Post Only Flag (21)",
  [22] = "Market Order Rejected Reason: Invalid Expire Time (22)",
  [23] = "Market Order Rejected Reason: Invalid For Trading Session (23)",
  [24] = "Market Order Rejected Reason: Invalid For Trading Status (24)",
  [25] = "Market Order Rejected Reason: Invalid For Symbol Status (25)",
  [26] = "Market Order Rejected Reason: Invalid Is Iso Flag (26)",
  [27] = "Market Order Rejected Reason: Trading Disabled For Mpid On Port (27)",
  [28] = "Market Order Rejected Reason: Trading Disabled For Non Test Symbols (28)",
  [29] = "Market Order Rejected Reason: Trading Disabled For Order Capacity (29)",
  [30] = "Market Order Rejected Reason: Trading Disabled For Iso (30)",
  [31] = "Market Order Rejected Reason: Maximum Order Quantity Breached (31)",
  [32] = "Market Order Rejected Reason: Maximum Price Breached (32)",
  [33] = "Market Order Rejected Reason: Maximum Notional Breached (33)",
  [34] = "Market Order Rejected Reason: Invalid Mass Cancel Request Id (34)",
  [35] = "Market Order Rejected Reason: Symbol On Restricted List (35)",
  [36] = "Market Order Rejected Reason: Luld Band Breached (36)",
  [37] = "Market Order Rejected Reason: Invalid Price Increment (37)",
  [38] = "Market Order Rejected Reason: Auction Order Not Cancelable (38)",
  [39] = "Market Order Rejected Reason: Invalid For Auction Order (39)",
  [40] = "Market Order Rejected Reason: Invalid Luld (40)",
}

txse_txseequities_seed_rake_v1_5.market_order_rejected_reason.display = function(value)
  return txse_txseequities_seed_rake_v1_5.market_order_rejected_reason.labels[value] or "Market Order Rejected Reason: Unknown("..value..")"
end

-- Dissect: Market Order Rejected Reason
txse_txseequities_seed_rake_v1_5.market_order_rejected_reason.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.market_order_rejected_reason.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.market_order_rejected_reason.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.market_order_rejected_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_rejected_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Order Rejected Self Match Instruction: Enum MarketOrderRejectedSelfMatchInstruction.

txse_txseequities_seed_rake_v1_5.market_order_rejected_self_match_instruction = {}

-- Size: Market Order Rejected Self Match Instruction
txse_txseequities_seed_rake_v1_5.market_order_rejected_self_match_instruction.size = 1

-- Parse: Market Order Rejected Self Match Instruction
txse_txseequities_seed_rake_v1_5.market_order_rejected_self_match_instruction.parse = TvbRange.int

-- Display: Market Order Rejected Self Match Instruction
txse_txseequities_seed_rake_v1_5.market_order_rejected_self_match_instruction.labels = {
  [0] = "Market Order Rejected Self Match Instruction: No Self Match Prevention (0)",
  [1] = "Market Order Rejected Self Match Instruction: Cancel Newest (1)",
  [2] = "Market Order Rejected Self Match Instruction: Cancel Oldest (2)",
  [3] = "Market Order Rejected Self Match Instruction: Cancel Both (3)",
  [4] = "Market Order Rejected Self Match Instruction: Cancel Smallest (4)",
  [5] = "Market Order Rejected Self Match Instruction: Decrement And Cancel (5)",
}

txse_txseequities_seed_rake_v1_5.market_order_rejected_self_match_instruction.display = function(value)
  return txse_txseequities_seed_rake_v1_5.market_order_rejected_self_match_instruction.labels[value] or "Market Order Rejected Self Match Instruction: Unknown("..value..")"
end

-- Dissect: Market Order Rejected Self Match Instruction
txse_txseequities_seed_rake_v1_5.market_order_rejected_self_match_instruction.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.market_order_rejected_self_match_instruction.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.market_order_rejected_self_match_instruction.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.market_order_rejected_self_match_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_rejected_self_match_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Order Rejected Self Match Scope: Enum MarketOrderRejectedSelfMatchScope.

txse_txseequities_seed_rake_v1_5.market_order_rejected_self_match_scope = {}

-- Size: Market Order Rejected Self Match Scope
txse_txseequities_seed_rake_v1_5.market_order_rejected_self_match_scope.size = 1

-- Parse: Market Order Rejected Self Match Scope
txse_txseequities_seed_rake_v1_5.market_order_rejected_self_match_scope.parse = TvbRange.int

-- Display: Market Order Rejected Self Match Scope
txse_txseequities_seed_rake_v1_5.market_order_rejected_self_match_scope.labels = {
  [0] = "Market Order Rejected Self Match Scope: By Member (0)",
  [1] = "Market Order Rejected Self Match Scope: By Mpid (1)",
  [2] = "Market Order Rejected Self Match Scope: By Member Group (2)",
  [3] = "Market Order Rejected Self Match Scope: By Mpid And Member Group (3)",
}

txse_txseequities_seed_rake_v1_5.market_order_rejected_self_match_scope.display = function(value)
  return txse_txseequities_seed_rake_v1_5.market_order_rejected_self_match_scope.labels[value] or "Market Order Rejected Self Match Scope: Unknown("..value..")"
end

-- Dissect: Market Order Rejected Self Match Scope
txse_txseequities_seed_rake_v1_5.market_order_rejected_self_match_scope.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.market_order_rejected_self_match_scope.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.market_order_rejected_self_match_scope.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.market_order_rejected_self_match_scope.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_rejected_self_match_scope, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Order Rejected User Data: Pass-through field.

txse_txseequities_seed_rake_v1_5.market_order_rejected_user_data = {}

-- Size: Market Order Rejected User Data
txse_txseequities_seed_rake_v1_5.market_order_rejected_user_data.size = 8

-- Parse: Market Order Rejected User Data
txse_txseequities_seed_rake_v1_5.market_order_rejected_user_data.parse = TvbRange.le_int64

-- Display: Market Order Rejected User Data
txse_txseequities_seed_rake_v1_5.market_order_rejected_user_data.display = function(value)
  return "Market Order Rejected User Data: "..value
end

-- Dissect: Market Order Rejected User Data
txse_txseequities_seed_rake_v1_5.market_order_rejected_user_data.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.market_order_rejected_user_data.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.market_order_rejected_user_data.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.market_order_rejected_user_data.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_rejected_user_data, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Order Self Match Instruction: Enum MarketOrderSelfMatchInstruction.

txse_txseequities_seed_rake_v1_5.market_order_self_match_instruction = {}

-- Size: Market Order Self Match Instruction
txse_txseequities_seed_rake_v1_5.market_order_self_match_instruction.size = 1

-- Parse: Market Order Self Match Instruction
txse_txseequities_seed_rake_v1_5.market_order_self_match_instruction.parse = TvbRange.int

-- Display: Market Order Self Match Instruction
txse_txseequities_seed_rake_v1_5.market_order_self_match_instruction.labels = {
  [0] = "Market Order Self Match Instruction: No Self Match Prevention (0)",
  [1] = "Market Order Self Match Instruction: Cancel Newest (1)",
  [2] = "Market Order Self Match Instruction: Cancel Oldest (2)",
  [3] = "Market Order Self Match Instruction: Cancel Both (3)",
  [4] = "Market Order Self Match Instruction: Cancel Smallest (4)",
  [5] = "Market Order Self Match Instruction: Decrement And Cancel (5)",
}

txse_txseequities_seed_rake_v1_5.market_order_self_match_instruction.display = function(value)
  return txse_txseequities_seed_rake_v1_5.market_order_self_match_instruction.labels[value] or "Market Order Self Match Instruction: Unknown("..value..")"
end

-- Dissect: Market Order Self Match Instruction
txse_txseequities_seed_rake_v1_5.market_order_self_match_instruction.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.market_order_self_match_instruction.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.market_order_self_match_instruction.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.market_order_self_match_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_self_match_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Order Self Match Scope: Enum MarketOrderSelfMatchScope.

txse_txseequities_seed_rake_v1_5.market_order_self_match_scope = {}

-- Size: Market Order Self Match Scope
txse_txseequities_seed_rake_v1_5.market_order_self_match_scope.size = 1

-- Parse: Market Order Self Match Scope
txse_txseequities_seed_rake_v1_5.market_order_self_match_scope.parse = TvbRange.int

-- Display: Market Order Self Match Scope
txse_txseequities_seed_rake_v1_5.market_order_self_match_scope.labels = {
  [0] = "Market Order Self Match Scope: By Member (0)",
  [1] = "Market Order Self Match Scope: By Mpid (1)",
  [2] = "Market Order Self Match Scope: By Member Group (2)",
  [3] = "Market Order Self Match Scope: By Mpid And Member Group (3)",
}

txse_txseequities_seed_rake_v1_5.market_order_self_match_scope.display = function(value)
  return txse_txseequities_seed_rake_v1_5.market_order_self_match_scope.labels[value] or "Market Order Self Match Scope: Unknown("..value..")"
end

-- Dissect: Market Order Self Match Scope
txse_txseequities_seed_rake_v1_5.market_order_self_match_scope.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.market_order_self_match_scope.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.market_order_self_match_scope.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.market_order_self_match_scope.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_self_match_scope, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Order User Data: Pass-through field for use by clients, not used by the Exchange.

txse_txseequities_seed_rake_v1_5.market_order_user_data = {}

-- Size: Market Order User Data
txse_txseequities_seed_rake_v1_5.market_order_user_data.size = 8

-- Parse: Market Order User Data
txse_txseequities_seed_rake_v1_5.market_order_user_data.parse = TvbRange.le_int64

-- Display: Market Order User Data
txse_txseequities_seed_rake_v1_5.market_order_user_data.display = function(value)
  return "Market Order User Data: "..value
end

-- Dissect: Market Order User Data
txse_txseequities_seed_rake_v1_5.market_order_user_data.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.market_order_user_data.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.market_order_user_data.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.market_order_user_data.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_user_data, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Accepted Cl Ord Id: Scopes the mass cancel to this specific order.

txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_cl_ord_id = {}

-- Size: Mass Cancel Accepted Cl Ord Id
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_cl_ord_id.size = 8

-- Parse: Mass Cancel Accepted Cl Ord Id
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_cl_ord_id.parse = TvbRange.le_int64

-- Display: Mass Cancel Accepted Cl Ord Id
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_cl_ord_id.display = function(value)
  return "Mass Cancel Accepted Cl Ord Id: "..value
end

-- Dissect: Mass Cancel Accepted Cl Ord Id
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_cl_ord_id.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_cl_ord_id.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_cl_ord_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_accepted_cl_ord_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Accepted Member Group: Member supplied grouping.

txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_member_group = {}

-- Size: Mass Cancel Accepted Member Group
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_member_group.size = 2

-- Display: Mass Cancel Accepted Member Group
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_member_group.display = function(value)
  return "Mass Cancel Accepted Member Group: "..value
end

-- Dissect: Mass Cancel Accepted Member Group
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_member_group.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_member_group.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_member_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_accepted_member_group, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Accepted Mpid: Market Participant Identifier.

txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_mpid = {}

-- Size: Mass Cancel Accepted Mpid
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_mpid.size = 4

-- Display: Mass Cancel Accepted Mpid
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_mpid.display = function(value)
  return "Mass Cancel Accepted Mpid: "..value
end

-- Dissect: Mass Cancel Accepted Mpid
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_mpid.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_mpid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_accepted_mpid, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Accepted Scope: Enum MassCancelAcceptedScope.

txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_scope = {}

-- Size: Mass Cancel Accepted Scope
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_scope.size = 1

-- Parse: Mass Cancel Accepted Scope
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_scope.parse = TvbRange.int

-- Display: Mass Cancel Accepted Scope
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_scope.labels = {
  [0] = "Mass Cancel Accepted Scope: By Member Owned Sender Comps (0)",
  [1] = "Mass Cancel Accepted Scope: By Member Owned Mpids (1)",
}

txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_scope.display = function(value)
  return txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_scope.labels[value] or "Mass Cancel Accepted Scope: Unknown("..value..")"
end

-- Dissect: Mass Cancel Accepted Scope
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_scope.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_scope.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_scope.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_scope.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_accepted_scope, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Accepted Sender Comp: Narrows the cancel to orders entered on the specified order
-- entry port.

txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_sender_comp = {}

-- Size: Mass Cancel Accepted Sender Comp
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_sender_comp.size = 8

-- Display: Mass Cancel Accepted Sender Comp
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_sender_comp.display = function(value)
  return "Mass Cancel Accepted Sender Comp: "..value
end

-- Dissect: Mass Cancel Accepted Sender Comp
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_sender_comp.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_sender_comp.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_sender_comp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_accepted_sender_comp, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Cl Ord Id: Scopes the mass cancel to this specific order. SenderComp is required when
-- ClOrdId is supplied.

txse_txseequities_seed_rake_v1_5.mass_cancel_cl_ord_id = {}

-- Size: Mass Cancel Cl Ord Id
txse_txseequities_seed_rake_v1_5.mass_cancel_cl_ord_id.size = 8

-- Parse: Mass Cancel Cl Ord Id
txse_txseequities_seed_rake_v1_5.mass_cancel_cl_ord_id.parse = TvbRange.le_int64

-- Display: Mass Cancel Cl Ord Id
txse_txseequities_seed_rake_v1_5.mass_cancel_cl_ord_id.display = function(value)
  return "Mass Cancel Cl Ord Id: "..value
end

-- Dissect: Mass Cancel Cl Ord Id
txse_txseequities_seed_rake_v1_5.mass_cancel_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.mass_cancel_cl_ord_id.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.mass_cancel_cl_ord_id.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.mass_cancel_cl_ord_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_cl_ord_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Id: An identifier assigned by the Exchange for this Mass Cancel request.

txse_txseequities_seed_rake_v1_5.mass_cancel_id = {}

-- Size: Mass Cancel Id
txse_txseequities_seed_rake_v1_5.mass_cancel_id.size = 8

-- Parse: Mass Cancel Id
txse_txseequities_seed_rake_v1_5.mass_cancel_id.parse = TvbRange.le_int64

-- Display: Mass Cancel Id
txse_txseequities_seed_rake_v1_5.mass_cancel_id.display = function(value)
  return "Mass Cancel Id: "..value
end

-- Dissect: Mass Cancel Id
txse_txseequities_seed_rake_v1_5.mass_cancel_id.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.mass_cancel_id.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.mass_cancel_id.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.mass_cancel_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Member Group: Member supplied grouping.

txse_txseequities_seed_rake_v1_5.mass_cancel_member_group = {}

-- Size: Mass Cancel Member Group
txse_txseequities_seed_rake_v1_5.mass_cancel_member_group.size = 2

-- Display: Mass Cancel Member Group
txse_txseequities_seed_rake_v1_5.mass_cancel_member_group.display = function(value)
  return "Mass Cancel Member Group: "..value
end

-- Dissect: Mass Cancel Member Group
txse_txseequities_seed_rake_v1_5.mass_cancel_member_group.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.mass_cancel_member_group.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.mass_cancel_member_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_member_group, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Mpid: Market Participant Identifier.

txse_txseequities_seed_rake_v1_5.mass_cancel_mpid = {}

-- Size: Mass Cancel Mpid
txse_txseequities_seed_rake_v1_5.mass_cancel_mpid.size = 4

-- Display: Mass Cancel Mpid
txse_txseequities_seed_rake_v1_5.mass_cancel_mpid.display = function(value)
  return "Mass Cancel Mpid: "..value
end

-- Dissect: Mass Cancel Mpid
txse_txseequities_seed_rake_v1_5.mass_cancel_mpid.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.mass_cancel_mpid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.mass_cancel_mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_mpid, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Rejected Cl Ord Id: Scopes the mass cancel to this specific order.

txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_cl_ord_id = {}

-- Size: Mass Cancel Rejected Cl Ord Id
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_cl_ord_id.size = 8

-- Parse: Mass Cancel Rejected Cl Ord Id
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_cl_ord_id.parse = TvbRange.le_int64

-- Display: Mass Cancel Rejected Cl Ord Id
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_cl_ord_id.display = function(value)
  return "Mass Cancel Rejected Cl Ord Id: "..value
end

-- Dissect: Mass Cancel Rejected Cl Ord Id
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_cl_ord_id.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_cl_ord_id.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_cl_ord_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_rejected_cl_ord_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Rejected Member Group: Member supplied grouping.

txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_member_group = {}

-- Size: Mass Cancel Rejected Member Group
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_member_group.size = 2

-- Display: Mass Cancel Rejected Member Group
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_member_group.display = function(value)
  return "Mass Cancel Rejected Member Group: "..value
end

-- Dissect: Mass Cancel Rejected Member Group
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_member_group.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_member_group.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_member_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_rejected_member_group, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Rejected Mpid: Market Participant Identifier.

txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_mpid = {}

-- Size: Mass Cancel Rejected Mpid
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_mpid.size = 4

-- Display: Mass Cancel Rejected Mpid
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_mpid.display = function(value)
  return "Mass Cancel Rejected Mpid: "..value
end

-- Dissect: Mass Cancel Rejected Mpid
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_mpid.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_mpid.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_rejected_mpid, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Rejected Reason: Enum MassCancelRejectedReason.

txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_reason = {}

-- Size: Mass Cancel Rejected Reason
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_reason.size = 1

-- Parse: Mass Cancel Rejected Reason
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_reason.parse = TvbRange.int

-- Display: Mass Cancel Rejected Reason
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_reason.labels = {
  [1] = "Mass Cancel Rejected Reason: Invalid Client Order Id (1)",
  [2] = "Mass Cancel Rejected Reason: Duplicate Client Order Id (2)",
  [3] = "Mass Cancel Rejected Reason: Unknown Original Client Order Id (3)",
  [4] = "Mass Cancel Rejected Reason: No Longer On Book (4)",
  [5] = "Mass Cancel Rejected Reason: Invalid Symbol (5)",
  [6] = "Mass Cancel Rejected Reason: Invalid Price (6)",
  [7] = "Mass Cancel Rejected Reason: Invalid Order Quantity (7)",
  [8] = "Mass Cancel Rejected Reason: Invalid Reference Price Target (8)",
  [9] = "Mass Cancel Rejected Reason: Invalid Is Hidden Flag (9)",
  [10] = "Mass Cancel Rejected Reason: Invalid Order Type (10)",
  [11] = "Mass Cancel Rejected Reason: Invalid Side (11)",
  [12] = "Mass Cancel Rejected Reason: Invalid Max Floor Quantity (12)",
  [13] = "Mass Cancel Rejected Reason: Invalid Max Replenish Quantity Range (13)",
  [14] = "Mass Cancel Rejected Reason: Invalid Max Replenish Time Range (14)",
  [15] = "Mass Cancel Rejected Reason: Invalid Minimum Quantity (15)",
  [16] = "Mass Cancel Rejected Reason: Invalid Locate Required Flag (16)",
  [17] = "Mass Cancel Rejected Reason: Invalid Time In Force (17)",
  [18] = "Mass Cancel Rejected Reason: Modification Not Permitted (18)",
  [19] = "Mass Cancel Rejected Reason: Invalid Mpid (19)",
  [20] = "Mass Cancel Rejected Reason: Invalid Sender Comp (20)",
  [21] = "Mass Cancel Rejected Reason: Invalid Is Post Only Flag (21)",
  [22] = "Mass Cancel Rejected Reason: Invalid Expire Time (22)",
  [23] = "Mass Cancel Rejected Reason: Invalid For Trading Session (23)",
  [24] = "Mass Cancel Rejected Reason: Invalid For Trading Status (24)",
  [25] = "Mass Cancel Rejected Reason: Invalid For Symbol Status (25)",
  [26] = "Mass Cancel Rejected Reason: Invalid Is Iso Flag (26)",
  [27] = "Mass Cancel Rejected Reason: Trading Disabled For Mpid On Port (27)",
  [28] = "Mass Cancel Rejected Reason: Trading Disabled For Non Test Symbols (28)",
  [29] = "Mass Cancel Rejected Reason: Trading Disabled For Order Capacity (29)",
  [30] = "Mass Cancel Rejected Reason: Trading Disabled For Iso (30)",
  [31] = "Mass Cancel Rejected Reason: Maximum Order Quantity Breached (31)",
  [32] = "Mass Cancel Rejected Reason: Maximum Price Breached (32)",
  [33] = "Mass Cancel Rejected Reason: Maximum Notional Breached (33)",
  [34] = "Mass Cancel Rejected Reason: Invalid Mass Cancel Request Id (34)",
  [35] = "Mass Cancel Rejected Reason: Symbol On Restricted List (35)",
  [36] = "Mass Cancel Rejected Reason: Luld Band Breached (36)",
  [37] = "Mass Cancel Rejected Reason: Invalid Price Increment (37)",
  [38] = "Mass Cancel Rejected Reason: Auction Order Not Cancelable (38)",
  [39] = "Mass Cancel Rejected Reason: Invalid For Auction Order (39)",
  [40] = "Mass Cancel Rejected Reason: Invalid Luld (40)",
}

txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_reason.display = function(value)
  return txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_reason.labels[value] or "Mass Cancel Rejected Reason: Unknown("..value..")"
end

-- Dissect: Mass Cancel Rejected Reason
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_reason.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_reason.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_reason.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_rejected_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Rejected Scope: Enum MassCancelRejectedScope.

txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_scope = {}

-- Size: Mass Cancel Rejected Scope
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_scope.size = 1

-- Parse: Mass Cancel Rejected Scope
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_scope.parse = TvbRange.int

-- Display: Mass Cancel Rejected Scope
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_scope.labels = {
  [0] = "Mass Cancel Rejected Scope: By Member Owned Sender Comps (0)",
  [1] = "Mass Cancel Rejected Scope: By Member Owned Mpids (1)",
}

txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_scope.display = function(value)
  return txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_scope.labels[value] or "Mass Cancel Rejected Scope: Unknown("..value..")"
end

-- Dissect: Mass Cancel Rejected Scope
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_scope.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_scope.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_scope.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_scope.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_rejected_scope, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Rejected Sender Comp: Narrows the cancel to orders entered on the specified order
-- entry port.

txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_sender_comp = {}

-- Size: Mass Cancel Rejected Sender Comp
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_sender_comp.size = 8

-- Display: Mass Cancel Rejected Sender Comp
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_sender_comp.display = function(value)
  return "Mass Cancel Rejected Sender Comp: "..value
end

-- Dissect: Mass Cancel Rejected Sender Comp
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_sender_comp.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_sender_comp.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_sender_comp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_rejected_sender_comp, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Request Id: Unique identifier assigned by the Member for this mass cancel request.

txse_txseequities_seed_rake_v1_5.mass_cancel_request_id = {}

-- Size: Mass Cancel Request Id
txse_txseequities_seed_rake_v1_5.mass_cancel_request_id.size = 8

-- Parse: Mass Cancel Request Id
txse_txseequities_seed_rake_v1_5.mass_cancel_request_id.parse = TvbRange.le_int64

-- Display: Mass Cancel Request Id
txse_txseequities_seed_rake_v1_5.mass_cancel_request_id.display = function(value)
  return "Mass Cancel Request Id: "..value
end

-- Dissect: Mass Cancel Request Id
txse_txseequities_seed_rake_v1_5.mass_cancel_request_id.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.mass_cancel_request_id.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.mass_cancel_request_id.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.mass_cancel_request_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_request_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Scope: Enum MassCancelScope.

txse_txseequities_seed_rake_v1_5.mass_cancel_scope = {}

-- Size: Mass Cancel Scope
txse_txseequities_seed_rake_v1_5.mass_cancel_scope.size = 1

-- Parse: Mass Cancel Scope
txse_txseequities_seed_rake_v1_5.mass_cancel_scope.parse = TvbRange.int

-- Display: Mass Cancel Scope
txse_txseequities_seed_rake_v1_5.mass_cancel_scope.labels = {
  [0] = "Mass Cancel Scope: By Member Owned Sender Comps (0)",
  [1] = "Mass Cancel Scope: By Member Owned Mpids (1)",
}

txse_txseequities_seed_rake_v1_5.mass_cancel_scope.display = function(value)
  return txse_txseequities_seed_rake_v1_5.mass_cancel_scope.labels[value] or "Mass Cancel Scope: Unknown("..value..")"
end

-- Dissect: Mass Cancel Scope
txse_txseequities_seed_rake_v1_5.mass_cancel_scope.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.mass_cancel_scope.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.mass_cancel_scope.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.mass_cancel_scope.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_scope, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Sender Comp: Narrows the cancel to orders entered on the specified order entry port
-- (SenderComp).

txse_txseequities_seed_rake_v1_5.mass_cancel_sender_comp = {}

-- Size: Mass Cancel Sender Comp
txse_txseequities_seed_rake_v1_5.mass_cancel_sender_comp.size = 8

-- Display: Mass Cancel Sender Comp
txse_txseequities_seed_rake_v1_5.mass_cancel_sender_comp.display = function(value)
  return "Mass Cancel Sender Comp: "..value
end

-- Dissect: Mass Cancel Sender Comp
txse_txseequities_seed_rake_v1_5.mass_cancel_sender_comp.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.mass_cancel_sender_comp.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.mass_cancel_sender_comp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_sender_comp, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Matching Engine Id: The matching engine to which this symbol is assigned for the trading session.

txse_txseequities_seed_rake_v1_5.matching_engine_id = {}

-- Size: Matching Engine Id
txse_txseequities_seed_rake_v1_5.matching_engine_id.size = 1

-- Parse: Matching Engine Id
txse_txseequities_seed_rake_v1_5.matching_engine_id.parse = TvbRange.int

-- Display: Matching Engine Id
txse_txseequities_seed_rake_v1_5.matching_engine_id.display = function(value)
  return "Matching Engine Id: "..value
end

-- Dissect: Matching Engine Id
txse_txseequities_seed_rake_v1_5.matching_engine_id.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.matching_engine_id.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.matching_engine_id.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.matching_engine_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.matching_engine_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Length: Length of rake message not including this field

txse_txseequities_seed_rake_v1_5.message_length = {}

-- Size: Message Length
txse_txseequities_seed_rake_v1_5.message_length.size = 2

-- Parse: Message Length
txse_txseequities_seed_rake_v1_5.message_length.parse = TvbRange.le_int

-- Display: Message Length
txse_txseequities_seed_rake_v1_5.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
txse_txseequities_seed_rake_v1_5.message_length.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.message_length.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.message_length.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: Higher-level protocol message type code identifying the payload that follows.
-- Interpretation is protocol-specific.

txse_txseequities_seed_rake_v1_5.message_type = {}

-- Size: Message Type
txse_txseequities_seed_rake_v1_5.message_type.size = 1

-- Parse: Message Type
txse_txseequities_seed_rake_v1_5.message_type.parse = TvbRange.int

-- Display: Message Type
txse_txseequities_seed_rake_v1_5.message_type.labels = {
  [76] = "Message Type: Limit Order Message (76)",
  [65] = "Message Type: Market Order Message (65)",
  [67] = "Message Type: Cancel Order Message (67)",
  [77] = "Message Type: Modify Order Message (77)",
  [82] = "Message Type: Replace Order Message (82)",
  [86] = "Message Type: Mass Cancel Message (86)",
  [105] = "Message Type: Trading Session Status Message (105)",
  [115] = "Message Type: Define Symbol Message (115)",
  [121] = "Message Type: Symbol Status Message (121)",
  [73] = "Message Type: Limit Order Accepted Message (73)",
  [85] = "Message Type: Limit Order Rejected Message (85)",
  [68] = "Message Type: Market Order Accepted Message (68)",
  [84] = "Message Type: Market Order Rejected Message (84)",
  [88] = "Message Type: Order Canceled Message (88)",
  [87] = "Message Type: Cancel Rejected Message (87)",
  [89] = "Message Type: Order Modified Message (89)",
  [78] = "Message Type: Modify Rejected Message (78)",
  [74] = "Message Type: Order Replaced Message (74)",
  [75] = "Message Type: Replace Rejected Message (75)",
  [69] = "Message Type: Order Executed Message (69)",
  [70] = "Message Type: Order Restated Message (70)",
  [90] = "Message Type: Self Match Prevented Message (90)",
  [79] = "Message Type: Mass Cancel Accepted Message (79)",
  [80] = "Message Type: Mass Cancel Rejected Message (80)",
  [81] = "Message Type: Mass Cancel Result Message (81)",
}

txse_txseequities_seed_rake_v1_5.message_type.display = function(value)
  return txse_txseequities_seed_rake_v1_5.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
txse_txseequities_seed_rake_v1_5.message_type.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.message_type.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.message_type.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Modify Order Locate Broker: Identifies the broker that has loaned the stock to settle the short
-- sale.

txse_txseequities_seed_rake_v1_5.modify_order_locate_broker = {}

-- Size: Modify Order Locate Broker
txse_txseequities_seed_rake_v1_5.modify_order_locate_broker.size = 4

-- Display: Modify Order Locate Broker
txse_txseequities_seed_rake_v1_5.modify_order_locate_broker.display = function(value)
  return "Modify Order Locate Broker: "..value
end

-- Dissect: Modify Order Locate Broker
txse_txseequities_seed_rake_v1_5.modify_order_locate_broker.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.modify_order_locate_broker.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.modify_order_locate_broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.modify_order_locate_broker, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Modify Order Order Qty: Quantity can remain the same or decrease. Quantity cannot increase.

txse_txseequities_seed_rake_v1_5.modify_order_order_qty = {}

-- Size: Modify Order Order Qty
txse_txseequities_seed_rake_v1_5.modify_order_order_qty.size = 4

-- Parse: Modify Order Order Qty
txse_txseequities_seed_rake_v1_5.modify_order_order_qty.parse = TvbRange.le_int

-- Display: Modify Order Order Qty
txse_txseequities_seed_rake_v1_5.modify_order_order_qty.display = function(value)
  return "Modify Order Order Qty: "..value
end

-- Dissect: Modify Order Order Qty
txse_txseequities_seed_rake_v1_5.modify_order_order_qty.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.modify_order_order_qty.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.modify_order_order_qty.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.modify_order_order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.modify_order_order_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Modify Rejected Locate Broker: Locate broker.

txse_txseequities_seed_rake_v1_5.modify_rejected_locate_broker = {}

-- Size: Modify Rejected Locate Broker
txse_txseequities_seed_rake_v1_5.modify_rejected_locate_broker.size = 4

-- Display: Modify Rejected Locate Broker
txse_txseequities_seed_rake_v1_5.modify_rejected_locate_broker.display = function(value)
  return "Modify Rejected Locate Broker: "..value
end

-- Dissect: Modify Rejected Locate Broker
txse_txseequities_seed_rake_v1_5.modify_rejected_locate_broker.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.modify_rejected_locate_broker.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.modify_rejected_locate_broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.modify_rejected_locate_broker, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Modify Rejected Order Qty: Quantity can remain the same or decrease.

txse_txseequities_seed_rake_v1_5.modify_rejected_order_qty = {}

-- Size: Modify Rejected Order Qty
txse_txseequities_seed_rake_v1_5.modify_rejected_order_qty.size = 4

-- Parse: Modify Rejected Order Qty
txse_txseequities_seed_rake_v1_5.modify_rejected_order_qty.parse = TvbRange.le_int

-- Display: Modify Rejected Order Qty
txse_txseequities_seed_rake_v1_5.modify_rejected_order_qty.display = function(value)
  return "Modify Rejected Order Qty: "..value
end

-- Dissect: Modify Rejected Order Qty
txse_txseequities_seed_rake_v1_5.modify_rejected_order_qty.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.modify_rejected_order_qty.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.modify_rejected_order_qty.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.modify_rejected_order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.modify_rejected_order_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Modify Rejected Reason: Enum ModifyRejectedReason.

txse_txseequities_seed_rake_v1_5.modify_rejected_reason = {}

-- Size: Modify Rejected Reason
txse_txseequities_seed_rake_v1_5.modify_rejected_reason.size = 1

-- Parse: Modify Rejected Reason
txse_txseequities_seed_rake_v1_5.modify_rejected_reason.parse = TvbRange.int

-- Display: Modify Rejected Reason
txse_txseequities_seed_rake_v1_5.modify_rejected_reason.labels = {
  [1] = "Modify Rejected Reason: Invalid Client Order Id (1)",
  [2] = "Modify Rejected Reason: Duplicate Client Order Id (2)",
  [3] = "Modify Rejected Reason: Unknown Original Client Order Id (3)",
  [4] = "Modify Rejected Reason: No Longer On Book (4)",
  [5] = "Modify Rejected Reason: Invalid Symbol (5)",
  [6] = "Modify Rejected Reason: Invalid Price (6)",
  [7] = "Modify Rejected Reason: Invalid Order Quantity (7)",
  [8] = "Modify Rejected Reason: Invalid Reference Price Target (8)",
  [9] = "Modify Rejected Reason: Invalid Is Hidden Flag (9)",
  [10] = "Modify Rejected Reason: Invalid Order Type (10)",
  [11] = "Modify Rejected Reason: Invalid Side (11)",
  [12] = "Modify Rejected Reason: Invalid Max Floor Quantity (12)",
  [13] = "Modify Rejected Reason: Invalid Max Replenish Quantity Range (13)",
  [14] = "Modify Rejected Reason: Invalid Max Replenish Time Range (14)",
  [15] = "Modify Rejected Reason: Invalid Minimum Quantity (15)",
  [16] = "Modify Rejected Reason: Invalid Locate Required Flag (16)",
  [17] = "Modify Rejected Reason: Invalid Time In Force (17)",
  [18] = "Modify Rejected Reason: Modification Not Permitted (18)",
  [19] = "Modify Rejected Reason: Invalid Mpid (19)",
  [20] = "Modify Rejected Reason: Invalid Sender Comp (20)",
  [21] = "Modify Rejected Reason: Invalid Is Post Only Flag (21)",
  [22] = "Modify Rejected Reason: Invalid Expire Time (22)",
  [23] = "Modify Rejected Reason: Invalid For Trading Session (23)",
  [24] = "Modify Rejected Reason: Invalid For Trading Status (24)",
  [25] = "Modify Rejected Reason: Invalid For Symbol Status (25)",
  [26] = "Modify Rejected Reason: Invalid Is Iso Flag (26)",
  [27] = "Modify Rejected Reason: Trading Disabled For Mpid On Port (27)",
  [28] = "Modify Rejected Reason: Trading Disabled For Non Test Symbols (28)",
  [29] = "Modify Rejected Reason: Trading Disabled For Order Capacity (29)",
  [30] = "Modify Rejected Reason: Trading Disabled For Iso (30)",
  [31] = "Modify Rejected Reason: Maximum Order Quantity Breached (31)",
  [32] = "Modify Rejected Reason: Maximum Price Breached (32)",
  [33] = "Modify Rejected Reason: Maximum Notional Breached (33)",
  [34] = "Modify Rejected Reason: Invalid Mass Cancel Request Id (34)",
  [35] = "Modify Rejected Reason: Symbol On Restricted List (35)",
  [36] = "Modify Rejected Reason: Luld Band Breached (36)",
  [37] = "Modify Rejected Reason: Invalid Price Increment (37)",
  [38] = "Modify Rejected Reason: Auction Order Not Cancelable (38)",
  [39] = "Modify Rejected Reason: Invalid For Auction Order (39)",
  [40] = "Modify Rejected Reason: Invalid Luld (40)",
}

txse_txseequities_seed_rake_v1_5.modify_rejected_reason.display = function(value)
  return txse_txseequities_seed_rake_v1_5.modify_rejected_reason.labels[value] or "Modify Rejected Reason: Unknown("..value..")"
end

-- Dissect: Modify Rejected Reason
txse_txseequities_seed_rake_v1_5.modify_rejected_reason.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.modify_rejected_reason.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.modify_rejected_reason.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.modify_rejected_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.modify_rejected_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Next Sequence Number: 1-based numbering. Use 0 to skip currently stored messages; use 1 to replay
-- all messages; otherwise send the next sequence number expected to receive from the Exchange to
-- recover from a disconnection

txse_txseequities_seed_rake_v1_5.next_sequence_number = {}

-- Size: Next Sequence Number
txse_txseequities_seed_rake_v1_5.next_sequence_number.size = 8

-- Parse: Next Sequence Number
txse_txseequities_seed_rake_v1_5.next_sequence_number.parse = TvbRange.le_int64

-- Display: Next Sequence Number
txse_txseequities_seed_rake_v1_5.next_sequence_number.display = function(value)
  return "Next Sequence Number: "..value
end

-- Dissect: Next Sequence Number
txse_txseequities_seed_rake_v1_5.next_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.next_sequence_number.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.next_sequence_number.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.next_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.next_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Stream Ids: The total number of stream ids that will be used in this trading session

txse_txseequities_seed_rake_v1_5.number_stream_ids = {}

-- Size: Number Stream Ids
txse_txseequities_seed_rake_v1_5.number_stream_ids.size = 1

-- Parse: Number Stream Ids
txse_txseequities_seed_rake_v1_5.number_stream_ids.parse = TvbRange.int

-- Display: Number Stream Ids
txse_txseequities_seed_rake_v1_5.number_stream_ids.display = function(value)
  return "Number Stream Ids: "..value
end

-- Dissect: Number Stream Ids
txse_txseequities_seed_rake_v1_5.number_stream_ids.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.number_stream_ids.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.number_stream_ids.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.number_stream_ids.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.number_stream_ids, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id: Exchange-assigned order identifier.

txse_txseequities_seed_rake_v1_5.order_id = {}

-- Size: Order Id
txse_txseequities_seed_rake_v1_5.order_id.size = 8

-- Parse: Order Id
txse_txseequities_seed_rake_v1_5.order_id.parse = TvbRange.le_int64

-- Display: Order Id
txse_txseequities_seed_rake_v1_5.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
txse_txseequities_seed_rake_v1_5.order_id.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.order_id.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.order_id.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Modified Locate Broker: Locate broker.

txse_txseequities_seed_rake_v1_5.order_modified_locate_broker = {}

-- Size: Order Modified Locate Broker
txse_txseequities_seed_rake_v1_5.order_modified_locate_broker.size = 4

-- Display: Order Modified Locate Broker
txse_txseequities_seed_rake_v1_5.order_modified_locate_broker.display = function(value)
  return "Order Modified Locate Broker: "..value
end

-- Dissect: Order Modified Locate Broker
txse_txseequities_seed_rake_v1_5.order_modified_locate_broker.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.order_modified_locate_broker.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.order_modified_locate_broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_modified_locate_broker, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Modified Min Qty: Smallest number of shares the order will execute.

txse_txseequities_seed_rake_v1_5.order_modified_min_qty = {}

-- Size: Order Modified Min Qty
txse_txseequities_seed_rake_v1_5.order_modified_min_qty.size = 4

-- Parse: Order Modified Min Qty
txse_txseequities_seed_rake_v1_5.order_modified_min_qty.parse = TvbRange.le_int

-- Display: Order Modified Min Qty
txse_txseequities_seed_rake_v1_5.order_modified_min_qty.display = function(value)
  return "Order Modified Min Qty: "..value
end

-- Dissect: Order Modified Min Qty
txse_txseequities_seed_rake_v1_5.order_modified_min_qty.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.order_modified_min_qty.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.order_modified_min_qty.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.order_modified_min_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_modified_min_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Modified Order Qty: Quantity can remain the same or decrease.

txse_txseequities_seed_rake_v1_5.order_modified_order_qty = {}

-- Size: Order Modified Order Qty
txse_txseequities_seed_rake_v1_5.order_modified_order_qty.size = 4

-- Parse: Order Modified Order Qty
txse_txseequities_seed_rake_v1_5.order_modified_order_qty.parse = TvbRange.le_int

-- Display: Order Modified Order Qty
txse_txseequities_seed_rake_v1_5.order_modified_order_qty.display = function(value)
  return "Order Modified Order Qty: "..value
end

-- Dissect: Order Modified Order Qty
txse_txseequities_seed_rake_v1_5.order_modified_order_qty.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.order_modified_order_qty.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.order_modified_order_qty.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.order_modified_order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_modified_order_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Qty: Order quantity.

txse_txseequities_seed_rake_v1_5.order_qty = {}

-- Size: Order Qty
txse_txseequities_seed_rake_v1_5.order_qty.size = 4

-- Parse: Order Qty
txse_txseequities_seed_rake_v1_5.order_qty.parse = TvbRange.le_int

-- Display: Order Qty
txse_txseequities_seed_rake_v1_5.order_qty.display = function(value)
  return "Order Qty: "..value
end

-- Dissect: Order Qty
txse_txseequities_seed_rake_v1_5.order_qty.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.order_qty.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.order_qty.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Replaced Display Price: Optional display price, when different from limit price.

txse_txseequities_seed_rake_v1_5.order_replaced_display_price = {}

-- Size: Order Replaced Display Price
txse_txseequities_seed_rake_v1_5.order_replaced_display_price.size = 8

-- Parse: Order Replaced Display Price
txse_txseequities_seed_rake_v1_5.order_replaced_display_price.parse = TvbRange.le_int64

-- Display: Order Replaced Display Price
txse_txseequities_seed_rake_v1_5.order_replaced_display_price.display = function(value)
  return "Order Replaced Display Price: "..value
end

-- Translate: Order Replaced Display Price
txse_txseequities_seed_rake_v1_5.order_replaced_display_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Order Replaced Display Price
txse_txseequities_seed_rake_v1_5.order_replaced_display_price.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.order_replaced_display_price.size
  local range = buffer(offset, length)
  local raw = txse_txseequities_seed_rake_v1_5.order_replaced_display_price.parse(range)
  local value = txse_txseequities_seed_rake_v1_5.order_replaced_display_price.translate(raw)
  local display = txse_txseequities_seed_rake_v1_5.order_replaced_display_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_display_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Replaced Locate Broker: Locate broker.

txse_txseequities_seed_rake_v1_5.order_replaced_locate_broker = {}

-- Size: Order Replaced Locate Broker
txse_txseequities_seed_rake_v1_5.order_replaced_locate_broker.size = 4

-- Display: Order Replaced Locate Broker
txse_txseequities_seed_rake_v1_5.order_replaced_locate_broker.display = function(value)
  return "Order Replaced Locate Broker: "..value
end

-- Dissect: Order Replaced Locate Broker
txse_txseequities_seed_rake_v1_5.order_replaced_locate_broker.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.order_replaced_locate_broker.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.order_replaced_locate_broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_locate_broker, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Replaced Max Floor Qty: Quantity to be displayed at one time.

txse_txseequities_seed_rake_v1_5.order_replaced_max_floor_qty = {}

-- Size: Order Replaced Max Floor Qty
txse_txseequities_seed_rake_v1_5.order_replaced_max_floor_qty.size = 4

-- Parse: Order Replaced Max Floor Qty
txse_txseequities_seed_rake_v1_5.order_replaced_max_floor_qty.parse = TvbRange.le_int

-- Display: Order Replaced Max Floor Qty
txse_txseequities_seed_rake_v1_5.order_replaced_max_floor_qty.display = function(value)
  return "Order Replaced Max Floor Qty: "..value
end

-- Dissect: Order Replaced Max Floor Qty
txse_txseequities_seed_rake_v1_5.order_replaced_max_floor_qty.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.order_replaced_max_floor_qty.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.order_replaced_max_floor_qty.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.order_replaced_max_floor_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_max_floor_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Replaced Min Qty: Smallest number of shares the order will execute.

txse_txseequities_seed_rake_v1_5.order_replaced_min_qty = {}

-- Size: Order Replaced Min Qty
txse_txseequities_seed_rake_v1_5.order_replaced_min_qty.size = 4

-- Parse: Order Replaced Min Qty
txse_txseequities_seed_rake_v1_5.order_replaced_min_qty.parse = TvbRange.le_int

-- Display: Order Replaced Min Qty
txse_txseequities_seed_rake_v1_5.order_replaced_min_qty.display = function(value)
  return "Order Replaced Min Qty: "..value
end

-- Dissect: Order Replaced Min Qty
txse_txseequities_seed_rake_v1_5.order_replaced_min_qty.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.order_replaced_min_qty.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.order_replaced_min_qty.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.order_replaced_min_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_min_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Replaced Order Qty: Quantity can remain the same, decrease or increase.

txse_txseequities_seed_rake_v1_5.order_replaced_order_qty = {}

-- Size: Order Replaced Order Qty
txse_txseequities_seed_rake_v1_5.order_replaced_order_qty.size = 4

-- Parse: Order Replaced Order Qty
txse_txseequities_seed_rake_v1_5.order_replaced_order_qty.parse = TvbRange.le_int

-- Display: Order Replaced Order Qty
txse_txseequities_seed_rake_v1_5.order_replaced_order_qty.display = function(value)
  return "Order Replaced Order Qty: "..value
end

-- Dissect: Order Replaced Order Qty
txse_txseequities_seed_rake_v1_5.order_replaced_order_qty.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.order_replaced_order_qty.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.order_replaced_order_qty.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.order_replaced_order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_order_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Replaced Price: Limit price. Must be greater than 0. Maximum price is $999,999.99.

txse_txseequities_seed_rake_v1_5.order_replaced_price = {}

-- Size: Order Replaced Price
txse_txseequities_seed_rake_v1_5.order_replaced_price.size = 8

-- Parse: Order Replaced Price
txse_txseequities_seed_rake_v1_5.order_replaced_price.parse = TvbRange.le_int64

-- Display: Order Replaced Price
txse_txseequities_seed_rake_v1_5.order_replaced_price.display = function(value)
  return "Order Replaced Price: "..value
end

-- Translate: Order Replaced Price
txse_txseequities_seed_rake_v1_5.order_replaced_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Order Replaced Price
txse_txseequities_seed_rake_v1_5.order_replaced_price.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.order_replaced_price.size
  local range = buffer(offset, length)
  local raw = txse_txseequities_seed_rake_v1_5.order_replaced_price.parse(range)
  local value = txse_txseequities_seed_rake_v1_5.order_replaced_price.translate(raw)
  local display = txse_txseequities_seed_rake_v1_5.order_replaced_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Replaced Price Slide Instruction: Enum OrderReplacedPriceSlideInstruction.

txse_txseequities_seed_rake_v1_5.order_replaced_price_slide_instruction = {}

-- Size: Order Replaced Price Slide Instruction
txse_txseequities_seed_rake_v1_5.order_replaced_price_slide_instruction.size = 1

-- Parse: Order Replaced Price Slide Instruction
txse_txseequities_seed_rake_v1_5.order_replaced_price_slide_instruction.parse = TvbRange.int

-- Display: Order Replaced Price Slide Instruction
txse_txseequities_seed_rake_v1_5.order_replaced_price_slide_instruction.labels = {
  [0] = "Order Replaced Price Slide Instruction: No Price Slide (0)",
  [1] = "Order Replaced Price Slide Instruction: Single Price Slide On Lock And Cross (1)",
  [2] = "Order Replaced Price Slide Instruction: Multiple Price Slides On Lock And Cross (2)",
  [3] = "Order Replaced Price Slide Instruction: Single Price Slide Lock Only (3)",
}

txse_txseequities_seed_rake_v1_5.order_replaced_price_slide_instruction.display = function(value)
  return txse_txseequities_seed_rake_v1_5.order_replaced_price_slide_instruction.labels[value] or "Order Replaced Price Slide Instruction: Unknown("..value..")"
end

-- Dissect: Order Replaced Price Slide Instruction
txse_txseequities_seed_rake_v1_5.order_replaced_price_slide_instruction.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.order_replaced_price_slide_instruction.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.order_replaced_price_slide_instruction.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.order_replaced_price_slide_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_price_slide_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Replaced Rank Price: Optional rank price, when different from limit price.

txse_txseequities_seed_rake_v1_5.order_replaced_rank_price = {}

-- Size: Order Replaced Rank Price
txse_txseequities_seed_rake_v1_5.order_replaced_rank_price.size = 8

-- Parse: Order Replaced Rank Price
txse_txseequities_seed_rake_v1_5.order_replaced_rank_price.parse = TvbRange.le_int64

-- Display: Order Replaced Rank Price
txse_txseequities_seed_rake_v1_5.order_replaced_rank_price.display = function(value)
  return "Order Replaced Rank Price: "..value
end

-- Translate: Order Replaced Rank Price
txse_txseequities_seed_rake_v1_5.order_replaced_rank_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Order Replaced Rank Price
txse_txseequities_seed_rake_v1_5.order_replaced_rank_price.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.order_replaced_rank_price.size
  local range = buffer(offset, length)
  local raw = txse_txseequities_seed_rake_v1_5.order_replaced_rank_price.parse(range)
  local value = txse_txseequities_seed_rake_v1_5.order_replaced_rank_price.translate(raw)
  local display = txse_txseequities_seed_rake_v1_5.order_replaced_rank_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_rank_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Replaced Reference Price Target: Basis points relative to the NBBO spread.

txse_txseequities_seed_rake_v1_5.order_replaced_reference_price_target = {}

-- Size: Order Replaced Reference Price Target
txse_txseequities_seed_rake_v1_5.order_replaced_reference_price_target.size = 2

-- Parse: Order Replaced Reference Price Target
txse_txseequities_seed_rake_v1_5.order_replaced_reference_price_target.parse = TvbRange.le_int

-- Display: Order Replaced Reference Price Target
txse_txseequities_seed_rake_v1_5.order_replaced_reference_price_target.display = function(value)
  return "Order Replaced Reference Price Target: "..value
end

-- Dissect: Order Replaced Reference Price Target
txse_txseequities_seed_rake_v1_5.order_replaced_reference_price_target.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.order_replaced_reference_price_target.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.order_replaced_reference_price_target.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.order_replaced_reference_price_target.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_reference_price_target, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Replaced Self Match Instruction: Enum OrderReplacedSelfMatchInstruction.

txse_txseequities_seed_rake_v1_5.order_replaced_self_match_instruction = {}

-- Size: Order Replaced Self Match Instruction
txse_txseequities_seed_rake_v1_5.order_replaced_self_match_instruction.size = 1

-- Parse: Order Replaced Self Match Instruction
txse_txseequities_seed_rake_v1_5.order_replaced_self_match_instruction.parse = TvbRange.int

-- Display: Order Replaced Self Match Instruction
txse_txseequities_seed_rake_v1_5.order_replaced_self_match_instruction.labels = {
  [0] = "Order Replaced Self Match Instruction: No Self Match Prevention (0)",
  [1] = "Order Replaced Self Match Instruction: Cancel Newest (1)",
  [2] = "Order Replaced Self Match Instruction: Cancel Oldest (2)",
  [3] = "Order Replaced Self Match Instruction: Cancel Both (3)",
  [4] = "Order Replaced Self Match Instruction: Cancel Smallest (4)",
  [5] = "Order Replaced Self Match Instruction: Decrement And Cancel (5)",
}

txse_txseequities_seed_rake_v1_5.order_replaced_self_match_instruction.display = function(value)
  return txse_txseequities_seed_rake_v1_5.order_replaced_self_match_instruction.labels[value] or "Order Replaced Self Match Instruction: Unknown("..value..")"
end

-- Dissect: Order Replaced Self Match Instruction
txse_txseequities_seed_rake_v1_5.order_replaced_self_match_instruction.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.order_replaced_self_match_instruction.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.order_replaced_self_match_instruction.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.order_replaced_self_match_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_self_match_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Replaced Self Match Scope: Enum OrderReplacedSelfMatchScope.

txse_txseequities_seed_rake_v1_5.order_replaced_self_match_scope = {}

-- Size: Order Replaced Self Match Scope
txse_txseequities_seed_rake_v1_5.order_replaced_self_match_scope.size = 1

-- Parse: Order Replaced Self Match Scope
txse_txseequities_seed_rake_v1_5.order_replaced_self_match_scope.parse = TvbRange.int

-- Display: Order Replaced Self Match Scope
txse_txseequities_seed_rake_v1_5.order_replaced_self_match_scope.labels = {
  [0] = "Order Replaced Self Match Scope: By Member (0)",
  [1] = "Order Replaced Self Match Scope: By Mpid (1)",
  [2] = "Order Replaced Self Match Scope: By Member Group (2)",
  [3] = "Order Replaced Self Match Scope: By Mpid And Member Group (3)",
}

txse_txseequities_seed_rake_v1_5.order_replaced_self_match_scope.display = function(value)
  return txse_txseequities_seed_rake_v1_5.order_replaced_self_match_scope.labels[value] or "Order Replaced Self Match Scope: Unknown("..value..")"
end

-- Dissect: Order Replaced Self Match Scope
txse_txseequities_seed_rake_v1_5.order_replaced_self_match_scope.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.order_replaced_self_match_scope.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.order_replaced_self_match_scope.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.order_replaced_self_match_scope.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_self_match_scope, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Restated Display Price: The display price, when different from rank price. Only present on
-- re-priced orders.

txse_txseequities_seed_rake_v1_5.order_restated_display_price = {}

-- Size: Order Restated Display Price
txse_txseequities_seed_rake_v1_5.order_restated_display_price.size = 8

-- Parse: Order Restated Display Price
txse_txseequities_seed_rake_v1_5.order_restated_display_price.parse = TvbRange.le_int64

-- Display: Order Restated Display Price
txse_txseequities_seed_rake_v1_5.order_restated_display_price.display = function(value)
  return "Order Restated Display Price: "..value
end

-- Translate: Order Restated Display Price
txse_txseequities_seed_rake_v1_5.order_restated_display_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Order Restated Display Price
txse_txseequities_seed_rake_v1_5.order_restated_display_price.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.order_restated_display_price.size
  local range = buffer(offset, length)
  local raw = txse_txseequities_seed_rake_v1_5.order_restated_display_price.parse(range)
  local value = txse_txseequities_seed_rake_v1_5.order_restated_display_price.translate(raw)
  local display = txse_txseequities_seed_rake_v1_5.order_restated_display_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_restated_display_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Restated Rank Price: The rank price. Only present on re-priced orders.

txse_txseequities_seed_rake_v1_5.order_restated_rank_price = {}

-- Size: Order Restated Rank Price
txse_txseequities_seed_rake_v1_5.order_restated_rank_price.size = 8

-- Parse: Order Restated Rank Price
txse_txseequities_seed_rake_v1_5.order_restated_rank_price.parse = TvbRange.le_int64

-- Display: Order Restated Rank Price
txse_txseequities_seed_rake_v1_5.order_restated_rank_price.display = function(value)
  return "Order Restated Rank Price: "..value
end

-- Translate: Order Restated Rank Price
txse_txseequities_seed_rake_v1_5.order_restated_rank_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Order Restated Rank Price
txse_txseequities_seed_rake_v1_5.order_restated_rank_price.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.order_restated_rank_price.size
  local range = buffer(offset, length)
  local raw = txse_txseequities_seed_rake_v1_5.order_restated_rank_price.parse(range)
  local value = txse_txseequities_seed_rake_v1_5.order_restated_rank_price.translate(raw)
  local display = txse_txseequities_seed_rake_v1_5.order_restated_rank_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_restated_rank_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Orig Cl Ord Id: The ClOrdId of the order to be canceled.

txse_txseequities_seed_rake_v1_5.orig_cl_ord_id = {}

-- Size: Orig Cl Ord Id
txse_txseequities_seed_rake_v1_5.orig_cl_ord_id.size = 8

-- Parse: Orig Cl Ord Id
txse_txseequities_seed_rake_v1_5.orig_cl_ord_id.parse = TvbRange.le_int64

-- Display: Orig Cl Ord Id
txse_txseequities_seed_rake_v1_5.orig_cl_ord_id.display = function(value)
  return "Orig Cl Ord Id: "..value
end

-- Dissect: Orig Cl Ord Id
txse_txseequities_seed_rake_v1_5.orig_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.orig_cl_ord_id.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.orig_cl_ord_id.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.orig_cl_ord_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.orig_cl_ord_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Type: Code identifying this packet type

txse_txseequities_seed_rake_v1_5.packet_type = {}

-- Size: Packet Type
txse_txseequities_seed_rake_v1_5.packet_type.size = 1

-- Parse: Packet Type
txse_txseequities_seed_rake_v1_5.packet_type.parse = TvbRange.int

-- Display: Packet Type
txse_txseequities_seed_rake_v1_5.packet_type.labels = {
  [53] = "Packet Type: Logon Request Packet (53)",
  [55] = "Packet Type: Member Heartbeat Packet (55)",
  [54] = "Packet Type: Tcp Unsequenced Message (54)",
  [48] = "Packet Type: Debug Message (48)",
  [52] = "Packet Type: End Of Session Message (52)",
  [49] = "Packet Type: Logon Response Message (49)",
  [51] = "Packet Type: Server Heartbeat Message (51)",
  [50] = "Packet Type: Tcp Sequenced Message (50)",
}

txse_txseequities_seed_rake_v1_5.packet_type.display = function(value)
  return txse_txseequities_seed_rake_v1_5.packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Packet Type
txse_txseequities_seed_rake_v1_5.packet_type.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.packet_type.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.packet_type.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.packet_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: Limit price. Must be greater than 0. Maximum price is $999,999.99.

txse_txseequities_seed_rake_v1_5.price = {}

-- Size: Price
txse_txseequities_seed_rake_v1_5.price.size = 8

-- Parse: Price
txse_txseequities_seed_rake_v1_5.price.parse = TvbRange.le_int64

-- Display: Price
txse_txseequities_seed_rake_v1_5.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
txse_txseequities_seed_rake_v1_5.price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Price
txse_txseequities_seed_rake_v1_5.price.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.price.size
  local range = buffer(offset, length)
  local raw = txse_txseequities_seed_rake_v1_5.price.parse(range)
  local value = txse_txseequities_seed_rake_v1_5.price.translate(raw)
  local display = txse_txseequities_seed_rake_v1_5.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replace Order Locate Broker: Identifies the broker that has loaned the stock to settle the short
-- sale.

txse_txseequities_seed_rake_v1_5.replace_order_locate_broker = {}

-- Size: Replace Order Locate Broker
txse_txseequities_seed_rake_v1_5.replace_order_locate_broker.size = 4

-- Display: Replace Order Locate Broker
txse_txseequities_seed_rake_v1_5.replace_order_locate_broker.display = function(value)
  return "Replace Order Locate Broker: "..value
end

-- Dissect: Replace Order Locate Broker
txse_txseequities_seed_rake_v1_5.replace_order_locate_broker.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.replace_order_locate_broker.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.replace_order_locate_broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_locate_broker, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replace Order Max Floor Qty: Quantity to be displayed at one time with remaining quantity not
-- displayed on the book.

txse_txseequities_seed_rake_v1_5.replace_order_max_floor_qty = {}

-- Size: Replace Order Max Floor Qty
txse_txseequities_seed_rake_v1_5.replace_order_max_floor_qty.size = 4

-- Parse: Replace Order Max Floor Qty
txse_txseequities_seed_rake_v1_5.replace_order_max_floor_qty.parse = TvbRange.le_int

-- Display: Replace Order Max Floor Qty
txse_txseequities_seed_rake_v1_5.replace_order_max_floor_qty.display = function(value)
  return "Replace Order Max Floor Qty: "..value
end

-- Dissect: Replace Order Max Floor Qty
txse_txseequities_seed_rake_v1_5.replace_order_max_floor_qty.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.replace_order_max_floor_qty.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.replace_order_max_floor_qty.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.replace_order_max_floor_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_max_floor_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replace Order Min Qty: Smallest number of shares the order will execute.

txse_txseequities_seed_rake_v1_5.replace_order_min_qty = {}

-- Size: Replace Order Min Qty
txse_txseequities_seed_rake_v1_5.replace_order_min_qty.size = 4

-- Parse: Replace Order Min Qty
txse_txseequities_seed_rake_v1_5.replace_order_min_qty.parse = TvbRange.le_int

-- Display: Replace Order Min Qty
txse_txseequities_seed_rake_v1_5.replace_order_min_qty.display = function(value)
  return "Replace Order Min Qty: "..value
end

-- Dissect: Replace Order Min Qty
txse_txseequities_seed_rake_v1_5.replace_order_min_qty.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.replace_order_min_qty.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.replace_order_min_qty.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.replace_order_min_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_min_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replace Order Order Qty: Quantity can remain the same, decrease or increase.

txse_txseequities_seed_rake_v1_5.replace_order_order_qty = {}

-- Size: Replace Order Order Qty
txse_txseequities_seed_rake_v1_5.replace_order_order_qty.size = 4

-- Parse: Replace Order Order Qty
txse_txseequities_seed_rake_v1_5.replace_order_order_qty.parse = TvbRange.le_int

-- Display: Replace Order Order Qty
txse_txseequities_seed_rake_v1_5.replace_order_order_qty.display = function(value)
  return "Replace Order Order Qty: "..value
end

-- Dissect: Replace Order Order Qty
txse_txseequities_seed_rake_v1_5.replace_order_order_qty.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.replace_order_order_qty.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.replace_order_order_qty.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.replace_order_order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_order_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replace Order Price: Limit price. Must be greater than 0. Maximum price is $999,999.99.

txse_txseequities_seed_rake_v1_5.replace_order_price = {}

-- Size: Replace Order Price
txse_txseequities_seed_rake_v1_5.replace_order_price.size = 8

-- Parse: Replace Order Price
txse_txseequities_seed_rake_v1_5.replace_order_price.parse = TvbRange.le_int64

-- Display: Replace Order Price
txse_txseequities_seed_rake_v1_5.replace_order_price.display = function(value)
  return "Replace Order Price: "..value
end

-- Translate: Replace Order Price
txse_txseequities_seed_rake_v1_5.replace_order_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Replace Order Price
txse_txseequities_seed_rake_v1_5.replace_order_price.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.replace_order_price.size
  local range = buffer(offset, length)
  local raw = txse_txseequities_seed_rake_v1_5.replace_order_price.parse(range)
  local value = txse_txseequities_seed_rake_v1_5.replace_order_price.translate(raw)
  local display = txse_txseequities_seed_rake_v1_5.replace_order_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replace Order Price Slide Instruction: Enum ReplaceOrderPriceSlideInstruction.

txse_txseequities_seed_rake_v1_5.replace_order_price_slide_instruction = {}

-- Size: Replace Order Price Slide Instruction
txse_txseequities_seed_rake_v1_5.replace_order_price_slide_instruction.size = 1

-- Parse: Replace Order Price Slide Instruction
txse_txseequities_seed_rake_v1_5.replace_order_price_slide_instruction.parse = TvbRange.int

-- Display: Replace Order Price Slide Instruction
txse_txseequities_seed_rake_v1_5.replace_order_price_slide_instruction.labels = {
  [0] = "Replace Order Price Slide Instruction: No Price Slide (0)",
  [1] = "Replace Order Price Slide Instruction: Single Price Slide On Lock And Cross (1)",
  [2] = "Replace Order Price Slide Instruction: Multiple Price Slides On Lock And Cross (2)",
  [3] = "Replace Order Price Slide Instruction: Single Price Slide Lock Only (3)",
}

txse_txseequities_seed_rake_v1_5.replace_order_price_slide_instruction.display = function(value)
  return txse_txseequities_seed_rake_v1_5.replace_order_price_slide_instruction.labels[value] or "Replace Order Price Slide Instruction: Unknown("..value..")"
end

-- Dissect: Replace Order Price Slide Instruction
txse_txseequities_seed_rake_v1_5.replace_order_price_slide_instruction.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.replace_order_price_slide_instruction.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.replace_order_price_slide_instruction.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.replace_order_price_slide_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_price_slide_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replace Order Reference Price Target: The target relative to the reference base price in basis
-- points of the NBBO spread.

txse_txseequities_seed_rake_v1_5.replace_order_reference_price_target = {}

-- Size: Replace Order Reference Price Target
txse_txseequities_seed_rake_v1_5.replace_order_reference_price_target.size = 2

-- Parse: Replace Order Reference Price Target
txse_txseequities_seed_rake_v1_5.replace_order_reference_price_target.parse = TvbRange.le_int

-- Display: Replace Order Reference Price Target
txse_txseequities_seed_rake_v1_5.replace_order_reference_price_target.display = function(value)
  return "Replace Order Reference Price Target: "..value
end

-- Dissect: Replace Order Reference Price Target
txse_txseequities_seed_rake_v1_5.replace_order_reference_price_target.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.replace_order_reference_price_target.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.replace_order_reference_price_target.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.replace_order_reference_price_target.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_reference_price_target, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replace Order Self Match Instruction: Enum ReplaceOrderSelfMatchInstruction.

txse_txseequities_seed_rake_v1_5.replace_order_self_match_instruction = {}

-- Size: Replace Order Self Match Instruction
txse_txseequities_seed_rake_v1_5.replace_order_self_match_instruction.size = 1

-- Parse: Replace Order Self Match Instruction
txse_txseequities_seed_rake_v1_5.replace_order_self_match_instruction.parse = TvbRange.int

-- Display: Replace Order Self Match Instruction
txse_txseequities_seed_rake_v1_5.replace_order_self_match_instruction.labels = {
  [0] = "Replace Order Self Match Instruction: No Self Match Prevention (0)",
  [1] = "Replace Order Self Match Instruction: Cancel Newest (1)",
  [2] = "Replace Order Self Match Instruction: Cancel Oldest (2)",
  [3] = "Replace Order Self Match Instruction: Cancel Both (3)",
  [4] = "Replace Order Self Match Instruction: Cancel Smallest (4)",
  [5] = "Replace Order Self Match Instruction: Decrement And Cancel (5)",
}

txse_txseequities_seed_rake_v1_5.replace_order_self_match_instruction.display = function(value)
  return txse_txseequities_seed_rake_v1_5.replace_order_self_match_instruction.labels[value] or "Replace Order Self Match Instruction: Unknown("..value..")"
end

-- Dissect: Replace Order Self Match Instruction
txse_txseequities_seed_rake_v1_5.replace_order_self_match_instruction.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.replace_order_self_match_instruction.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.replace_order_self_match_instruction.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.replace_order_self_match_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_self_match_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replace Order Self Match Scope: Enum ReplaceOrderSelfMatchScope.

txse_txseequities_seed_rake_v1_5.replace_order_self_match_scope = {}

-- Size: Replace Order Self Match Scope
txse_txseequities_seed_rake_v1_5.replace_order_self_match_scope.size = 1

-- Parse: Replace Order Self Match Scope
txse_txseequities_seed_rake_v1_5.replace_order_self_match_scope.parse = TvbRange.int

-- Display: Replace Order Self Match Scope
txse_txseequities_seed_rake_v1_5.replace_order_self_match_scope.labels = {
  [0] = "Replace Order Self Match Scope: By Member (0)",
  [1] = "Replace Order Self Match Scope: By Mpid (1)",
  [2] = "Replace Order Self Match Scope: By Member Group (2)",
  [3] = "Replace Order Self Match Scope: By Mpid And Member Group (3)",
}

txse_txseequities_seed_rake_v1_5.replace_order_self_match_scope.display = function(value)
  return txse_txseequities_seed_rake_v1_5.replace_order_self_match_scope.labels[value] or "Replace Order Self Match Scope: Unknown("..value..")"
end

-- Dissect: Replace Order Self Match Scope
txse_txseequities_seed_rake_v1_5.replace_order_self_match_scope.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.replace_order_self_match_scope.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.replace_order_self_match_scope.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.replace_order_self_match_scope.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_self_match_scope, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replace Rejected Locate Broker: Locate broker.

txse_txseequities_seed_rake_v1_5.replace_rejected_locate_broker = {}

-- Size: Replace Rejected Locate Broker
txse_txseequities_seed_rake_v1_5.replace_rejected_locate_broker.size = 4

-- Display: Replace Rejected Locate Broker
txse_txseequities_seed_rake_v1_5.replace_rejected_locate_broker.display = function(value)
  return "Replace Rejected Locate Broker: "..value
end

-- Dissect: Replace Rejected Locate Broker
txse_txseequities_seed_rake_v1_5.replace_rejected_locate_broker.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.replace_rejected_locate_broker.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.replace_rejected_locate_broker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_locate_broker, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replace Rejected Max Floor Qty: Quantity to be displayed at one time.

txse_txseequities_seed_rake_v1_5.replace_rejected_max_floor_qty = {}

-- Size: Replace Rejected Max Floor Qty
txse_txseequities_seed_rake_v1_5.replace_rejected_max_floor_qty.size = 4

-- Parse: Replace Rejected Max Floor Qty
txse_txseequities_seed_rake_v1_5.replace_rejected_max_floor_qty.parse = TvbRange.le_int

-- Display: Replace Rejected Max Floor Qty
txse_txseequities_seed_rake_v1_5.replace_rejected_max_floor_qty.display = function(value)
  return "Replace Rejected Max Floor Qty: "..value
end

-- Dissect: Replace Rejected Max Floor Qty
txse_txseequities_seed_rake_v1_5.replace_rejected_max_floor_qty.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.replace_rejected_max_floor_qty.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.replace_rejected_max_floor_qty.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.replace_rejected_max_floor_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_max_floor_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replace Rejected Min Qty: Smallest number of shares the order will execute.

txse_txseequities_seed_rake_v1_5.replace_rejected_min_qty = {}

-- Size: Replace Rejected Min Qty
txse_txseequities_seed_rake_v1_5.replace_rejected_min_qty.size = 4

-- Parse: Replace Rejected Min Qty
txse_txseequities_seed_rake_v1_5.replace_rejected_min_qty.parse = TvbRange.le_int

-- Display: Replace Rejected Min Qty
txse_txseequities_seed_rake_v1_5.replace_rejected_min_qty.display = function(value)
  return "Replace Rejected Min Qty: "..value
end

-- Dissect: Replace Rejected Min Qty
txse_txseequities_seed_rake_v1_5.replace_rejected_min_qty.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.replace_rejected_min_qty.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.replace_rejected_min_qty.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.replace_rejected_min_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_min_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replace Rejected Order Qty: Quantity.

txse_txseequities_seed_rake_v1_5.replace_rejected_order_qty = {}

-- Size: Replace Rejected Order Qty
txse_txseequities_seed_rake_v1_5.replace_rejected_order_qty.size = 4

-- Parse: Replace Rejected Order Qty
txse_txseequities_seed_rake_v1_5.replace_rejected_order_qty.parse = TvbRange.le_int

-- Display: Replace Rejected Order Qty
txse_txseequities_seed_rake_v1_5.replace_rejected_order_qty.display = function(value)
  return "Replace Rejected Order Qty: "..value
end

-- Dissect: Replace Rejected Order Qty
txse_txseequities_seed_rake_v1_5.replace_rejected_order_qty.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.replace_rejected_order_qty.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.replace_rejected_order_qty.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.replace_rejected_order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_order_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replace Rejected Price: Limit price. Must be greater than 0. Maximum price is $999,999.99.

txse_txseequities_seed_rake_v1_5.replace_rejected_price = {}

-- Size: Replace Rejected Price
txse_txseequities_seed_rake_v1_5.replace_rejected_price.size = 8

-- Parse: Replace Rejected Price
txse_txseequities_seed_rake_v1_5.replace_rejected_price.parse = TvbRange.le_int64

-- Display: Replace Rejected Price
txse_txseequities_seed_rake_v1_5.replace_rejected_price.display = function(value)
  return "Replace Rejected Price: "..value
end

-- Translate: Replace Rejected Price
txse_txseequities_seed_rake_v1_5.replace_rejected_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Replace Rejected Price
txse_txseequities_seed_rake_v1_5.replace_rejected_price.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.replace_rejected_price.size
  local range = buffer(offset, length)
  local raw = txse_txseequities_seed_rake_v1_5.replace_rejected_price.parse(range)
  local value = txse_txseequities_seed_rake_v1_5.replace_rejected_price.translate(raw)
  local display = txse_txseequities_seed_rake_v1_5.replace_rejected_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replace Rejected Price Slide Instruction: Enum ReplaceRejectedPriceSlideInstruction.

txse_txseequities_seed_rake_v1_5.replace_rejected_price_slide_instruction = {}

-- Size: Replace Rejected Price Slide Instruction
txse_txseequities_seed_rake_v1_5.replace_rejected_price_slide_instruction.size = 1

-- Parse: Replace Rejected Price Slide Instruction
txse_txseequities_seed_rake_v1_5.replace_rejected_price_slide_instruction.parse = TvbRange.int

-- Display: Replace Rejected Price Slide Instruction
txse_txseequities_seed_rake_v1_5.replace_rejected_price_slide_instruction.labels = {
  [0] = "Replace Rejected Price Slide Instruction: No Price Slide (0)",
  [1] = "Replace Rejected Price Slide Instruction: Single Price Slide On Lock And Cross (1)",
  [2] = "Replace Rejected Price Slide Instruction: Multiple Price Slides On Lock And Cross (2)",
  [3] = "Replace Rejected Price Slide Instruction: Single Price Slide Lock Only (3)",
}

txse_txseequities_seed_rake_v1_5.replace_rejected_price_slide_instruction.display = function(value)
  return txse_txseequities_seed_rake_v1_5.replace_rejected_price_slide_instruction.labels[value] or "Replace Rejected Price Slide Instruction: Unknown("..value..")"
end

-- Dissect: Replace Rejected Price Slide Instruction
txse_txseequities_seed_rake_v1_5.replace_rejected_price_slide_instruction.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.replace_rejected_price_slide_instruction.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.replace_rejected_price_slide_instruction.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.replace_rejected_price_slide_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_price_slide_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replace Rejected Reason: Enum ReplaceRejectedReason.

txse_txseequities_seed_rake_v1_5.replace_rejected_reason = {}

-- Size: Replace Rejected Reason
txse_txseequities_seed_rake_v1_5.replace_rejected_reason.size = 1

-- Parse: Replace Rejected Reason
txse_txseequities_seed_rake_v1_5.replace_rejected_reason.parse = TvbRange.int

-- Display: Replace Rejected Reason
txse_txseequities_seed_rake_v1_5.replace_rejected_reason.labels = {
  [1] = "Replace Rejected Reason: Invalid Client Order Id (1)",
  [2] = "Replace Rejected Reason: Duplicate Client Order Id (2)",
  [3] = "Replace Rejected Reason: Unknown Original Client Order Id (3)",
  [4] = "Replace Rejected Reason: No Longer On Book (4)",
  [5] = "Replace Rejected Reason: Invalid Symbol (5)",
  [6] = "Replace Rejected Reason: Invalid Price (6)",
  [7] = "Replace Rejected Reason: Invalid Order Quantity (7)",
  [8] = "Replace Rejected Reason: Invalid Reference Price Target (8)",
  [9] = "Replace Rejected Reason: Invalid Is Hidden Flag (9)",
  [10] = "Replace Rejected Reason: Invalid Order Type (10)",
  [11] = "Replace Rejected Reason: Invalid Side (11)",
  [12] = "Replace Rejected Reason: Invalid Max Floor Quantity (12)",
  [13] = "Replace Rejected Reason: Invalid Max Replenish Quantity Range (13)",
  [14] = "Replace Rejected Reason: Invalid Max Replenish Time Range (14)",
  [15] = "Replace Rejected Reason: Invalid Minimum Quantity (15)",
  [16] = "Replace Rejected Reason: Invalid Locate Required Flag (16)",
  [17] = "Replace Rejected Reason: Invalid Time In Force (17)",
  [18] = "Replace Rejected Reason: Modification Not Permitted (18)",
  [19] = "Replace Rejected Reason: Invalid Mpid (19)",
  [20] = "Replace Rejected Reason: Invalid Sender Comp (20)",
  [21] = "Replace Rejected Reason: Invalid Is Post Only Flag (21)",
  [22] = "Replace Rejected Reason: Invalid Expire Time (22)",
  [23] = "Replace Rejected Reason: Invalid For Trading Session (23)",
  [24] = "Replace Rejected Reason: Invalid For Trading Status (24)",
  [25] = "Replace Rejected Reason: Invalid For Symbol Status (25)",
  [26] = "Replace Rejected Reason: Invalid Is Iso Flag (26)",
  [27] = "Replace Rejected Reason: Trading Disabled For Mpid On Port (27)",
  [28] = "Replace Rejected Reason: Trading Disabled For Non Test Symbols (28)",
  [29] = "Replace Rejected Reason: Trading Disabled For Order Capacity (29)",
  [30] = "Replace Rejected Reason: Trading Disabled For Iso (30)",
  [31] = "Replace Rejected Reason: Maximum Order Quantity Breached (31)",
  [32] = "Replace Rejected Reason: Maximum Price Breached (32)",
  [33] = "Replace Rejected Reason: Maximum Notional Breached (33)",
  [34] = "Replace Rejected Reason: Invalid Mass Cancel Request Id (34)",
  [35] = "Replace Rejected Reason: Symbol On Restricted List (35)",
  [36] = "Replace Rejected Reason: Luld Band Breached (36)",
  [37] = "Replace Rejected Reason: Invalid Price Increment (37)",
  [38] = "Replace Rejected Reason: Auction Order Not Cancelable (38)",
  [39] = "Replace Rejected Reason: Invalid For Auction Order (39)",
  [40] = "Replace Rejected Reason: Invalid Luld (40)",
}

txse_txseequities_seed_rake_v1_5.replace_rejected_reason.display = function(value)
  return txse_txseequities_seed_rake_v1_5.replace_rejected_reason.labels[value] or "Replace Rejected Reason: Unknown("..value..")"
end

-- Dissect: Replace Rejected Reason
txse_txseequities_seed_rake_v1_5.replace_rejected_reason.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.replace_rejected_reason.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.replace_rejected_reason.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.replace_rejected_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replace Rejected Reference Price Target: Basis points relative to the NBBO spread.

txse_txseequities_seed_rake_v1_5.replace_rejected_reference_price_target = {}

-- Size: Replace Rejected Reference Price Target
txse_txseequities_seed_rake_v1_5.replace_rejected_reference_price_target.size = 2

-- Parse: Replace Rejected Reference Price Target
txse_txseequities_seed_rake_v1_5.replace_rejected_reference_price_target.parse = TvbRange.le_int

-- Display: Replace Rejected Reference Price Target
txse_txseequities_seed_rake_v1_5.replace_rejected_reference_price_target.display = function(value)
  return "Replace Rejected Reference Price Target: "..value
end

-- Dissect: Replace Rejected Reference Price Target
txse_txseequities_seed_rake_v1_5.replace_rejected_reference_price_target.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.replace_rejected_reference_price_target.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.replace_rejected_reference_price_target.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.replace_rejected_reference_price_target.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_reference_price_target, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replace Rejected Self Match Instruction: Enum ReplaceRejectedSelfMatchInstruction.

txse_txseequities_seed_rake_v1_5.replace_rejected_self_match_instruction = {}

-- Size: Replace Rejected Self Match Instruction
txse_txseequities_seed_rake_v1_5.replace_rejected_self_match_instruction.size = 1

-- Parse: Replace Rejected Self Match Instruction
txse_txseequities_seed_rake_v1_5.replace_rejected_self_match_instruction.parse = TvbRange.int

-- Display: Replace Rejected Self Match Instruction
txse_txseequities_seed_rake_v1_5.replace_rejected_self_match_instruction.labels = {
  [0] = "Replace Rejected Self Match Instruction: No Self Match Prevention (0)",
  [1] = "Replace Rejected Self Match Instruction: Cancel Newest (1)",
  [2] = "Replace Rejected Self Match Instruction: Cancel Oldest (2)",
  [3] = "Replace Rejected Self Match Instruction: Cancel Both (3)",
  [4] = "Replace Rejected Self Match Instruction: Cancel Smallest (4)",
  [5] = "Replace Rejected Self Match Instruction: Decrement And Cancel (5)",
}

txse_txseequities_seed_rake_v1_5.replace_rejected_self_match_instruction.display = function(value)
  return txse_txseequities_seed_rake_v1_5.replace_rejected_self_match_instruction.labels[value] or "Replace Rejected Self Match Instruction: Unknown("..value..")"
end

-- Dissect: Replace Rejected Self Match Instruction
txse_txseequities_seed_rake_v1_5.replace_rejected_self_match_instruction.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.replace_rejected_self_match_instruction.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.replace_rejected_self_match_instruction.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.replace_rejected_self_match_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_self_match_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Replace Rejected Self Match Scope: Enum ReplaceRejectedSelfMatchScope.

txse_txseequities_seed_rake_v1_5.replace_rejected_self_match_scope = {}

-- Size: Replace Rejected Self Match Scope
txse_txseequities_seed_rake_v1_5.replace_rejected_self_match_scope.size = 1

-- Parse: Replace Rejected Self Match Scope
txse_txseequities_seed_rake_v1_5.replace_rejected_self_match_scope.parse = TvbRange.int

-- Display: Replace Rejected Self Match Scope
txse_txseequities_seed_rake_v1_5.replace_rejected_self_match_scope.labels = {
  [0] = "Replace Rejected Self Match Scope: By Member (0)",
  [1] = "Replace Rejected Self Match Scope: By Mpid (1)",
  [2] = "Replace Rejected Self Match Scope: By Member Group (2)",
  [3] = "Replace Rejected Self Match Scope: By Mpid And Member Group (3)",
}

txse_txseequities_seed_rake_v1_5.replace_rejected_self_match_scope.display = function(value)
  return txse_txseequities_seed_rake_v1_5.replace_rejected_self_match_scope.labels[value] or "Replace Rejected Self Match Scope: Unknown("..value..")"
end

-- Dissect: Replace Rejected Self Match Scope
txse_txseequities_seed_rake_v1_5.replace_rejected_self_match_scope.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.replace_rejected_self_match_scope.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.replace_rejected_self_match_scope.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.replace_rejected_self_match_scope.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_self_match_scope, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Restatement Reason: Enum RestatementReason.

txse_txseequities_seed_rake_v1_5.restatement_reason = {}

-- Size: Restatement Reason
txse_txseequities_seed_rake_v1_5.restatement_reason.size = 1

-- Parse: Restatement Reason
txse_txseequities_seed_rake_v1_5.restatement_reason.parse = TvbRange.int

-- Display: Restatement Reason
txse_txseequities_seed_rake_v1_5.restatement_reason.labels = {
  [1] = "Restatement Reason: Reserve Replenished (1)",
  [2] = "Restatement Reason: Repriced (2)",
  [3] = "Restatement Reason: Post Auction (3)",
}

txse_txseequities_seed_rake_v1_5.restatement_reason.display = function(value)
  return txse_txseequities_seed_rake_v1_5.restatement_reason.labels[value] or "Restatement Reason: Unknown("..value..")"
end

-- Dissect: Restatement Reason
txse_txseequities_seed_rake_v1_5.restatement_reason.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.restatement_reason.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.restatement_reason.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.restatement_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.restatement_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Self Match Instruction: Enum SelfMatchInstruction. The aggressing order's self-match prevention
-- instruction, echoed on both sides' notifications.

txse_txseequities_seed_rake_v1_5.self_match_instruction = {}

-- Size: Self Match Instruction
txse_txseequities_seed_rake_v1_5.self_match_instruction.size = 1

-- Parse: Self Match Instruction
txse_txseequities_seed_rake_v1_5.self_match_instruction.parse = TvbRange.int

-- Display: Self Match Instruction
txse_txseequities_seed_rake_v1_5.self_match_instruction.labels = {
  [0] = "Self Match Instruction: No Self Match Prevention (0)",
  [1] = "Self Match Instruction: Cancel Newest (1)",
  [2] = "Self Match Instruction: Cancel Oldest (2)",
  [3] = "Self Match Instruction: Cancel Both (3)",
  [4] = "Self Match Instruction: Cancel Smallest (4)",
  [5] = "Self Match Instruction: Decrement And Cancel (5)",
}

txse_txseequities_seed_rake_v1_5.self_match_instruction.display = function(value)
  return txse_txseequities_seed_rake_v1_5.self_match_instruction.labels[value] or "Self Match Instruction: Unknown("..value..")"
end

-- Dissect: Self Match Instruction
txse_txseequities_seed_rake_v1_5.self_match_instruction.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.self_match_instruction.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.self_match_instruction.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.self_match_instruction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.self_match_instruction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sender Comp: Unique id of the sender, assigned by exchange

txse_txseequities_seed_rake_v1_5.sender_comp = {}

-- Size: Sender Comp
txse_txseequities_seed_rake_v1_5.sender_comp.size = 8

-- Display: Sender Comp
txse_txseequities_seed_rake_v1_5.sender_comp.display = function(value)
  return "Sender Comp: "..value
end

-- Dissect: Sender Comp
txse_txseequities_seed_rake_v1_5.sender_comp.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.sender_comp.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.sender_comp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.sender_comp, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session: The currently active trading session

txse_txseequities_seed_rake_v1_5.session = {}

-- Size: Session
txse_txseequities_seed_rake_v1_5.session.size = 8

-- Parse: Session
txse_txseequities_seed_rake_v1_5.session.parse = TvbRange.le_int64

-- Display: Session
txse_txseequities_seed_rake_v1_5.session.display = function(value)
  return "Session: "..value
end

-- Dissect: Session
txse_txseequities_seed_rake_v1_5.session.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.session.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.session.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Trading State: Enum SessionTradingState.

txse_txseequities_seed_rake_v1_5.session_trading_state = {}

-- Size: Session Trading State
txse_txseequities_seed_rake_v1_5.session_trading_state.size = 1

-- Parse: Session Trading State
txse_txseequities_seed_rake_v1_5.session_trading_state.parse = TvbRange.int

-- Display: Session Trading State
txse_txseequities_seed_rake_v1_5.session_trading_state.labels = {
  [0] = "Session Trading State: Closed (0)",
  [1] = "Session Trading State: Trading (1)",
  [2] = "Session Trading State: Halted (2)",
}

txse_txseequities_seed_rake_v1_5.session_trading_state.display = function(value)
  return txse_txseequities_seed_rake_v1_5.session_trading_state.labels[value] or "Session Trading State: Unknown("..value..")"
end

-- Dissect: Session Trading State
txse_txseequities_seed_rake_v1_5.session_trading_state.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.session_trading_state.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.session_trading_state.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.session_trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.session_trading_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Short Sale Restriction State: Enum ShortSaleRestrictionState.

txse_txseequities_seed_rake_v1_5.short_sale_restriction_state = {}

-- Size: Short Sale Restriction State
txse_txseequities_seed_rake_v1_5.short_sale_restriction_state.size = 1

-- Parse: Short Sale Restriction State
txse_txseequities_seed_rake_v1_5.short_sale_restriction_state.parse = TvbRange.int

-- Display: Short Sale Restriction State
txse_txseequities_seed_rake_v1_5.short_sale_restriction_state.labels = {
  [0] = "Short Sale Restriction State: None (0)",
  [1] = "Short Sale Restriction State: Activated (1)",
  [2] = "Short Sale Restriction State: Continued (2)",
  [3] = "Short Sale Restriction State: Deactivated (3)",
  [4] = "Short Sale Restriction State: In Effect (4)",
}

txse_txseequities_seed_rake_v1_5.short_sale_restriction_state.display = function(value)
  return txse_txseequities_seed_rake_v1_5.short_sale_restriction_state.labels[value] or "Short Sale Restriction State: Unknown("..value..")"
end

-- Dissect: Short Sale Restriction State
txse_txseequities_seed_rake_v1_5.short_sale_restriction_state.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.short_sale_restriction_state.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.short_sale_restriction_state.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.short_sale_restriction_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.short_sale_restriction_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stream Id: The internal exchange stream id that created this message

txse_txseequities_seed_rake_v1_5.stream_id = {}

-- Size: Stream Id
txse_txseequities_seed_rake_v1_5.stream_id.size = 1

-- Parse: Stream Id
txse_txseequities_seed_rake_v1_5.stream_id.parse = TvbRange.int

-- Display: Stream Id
txse_txseequities_seed_rake_v1_5.stream_id.display = function(value)
  return "Stream Id: "..value
end

-- Dissect: Stream Id
txse_txseequities_seed_rake_v1_5.stream_id.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.stream_id.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.stream_id.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.stream_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.stream_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Suffix: Security identifier suffix represented in CMS format.

txse_txseequities_seed_rake_v1_5.suffix = {}

-- Size: Suffix
txse_txseequities_seed_rake_v1_5.suffix.size = 8

-- Display: Suffix
txse_txseequities_seed_rake_v1_5.suffix.display = function(value)
  return "Suffix: "..value
end

-- Dissect: Suffix
txse_txseequities_seed_rake_v1_5.suffix.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.suffix.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.suffix.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.suffix, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol: Security identifier root represented in CMS format.

txse_txseequities_seed_rake_v1_5.symbol = {}

-- Size: Symbol
txse_txseequities_seed_rake_v1_5.symbol.size = 8

-- Display: Symbol
txse_txseequities_seed_rake_v1_5.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
txse_txseequities_seed_rake_v1_5.symbol.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Id: Symbol identifier.

txse_txseequities_seed_rake_v1_5.symbol_id = {}

-- Size: Symbol Id
txse_txseequities_seed_rake_v1_5.symbol_id.size = 2

-- Parse: Symbol Id
txse_txseequities_seed_rake_v1_5.symbol_id.parse = TvbRange.le_int

-- Display: Symbol Id
txse_txseequities_seed_rake_v1_5.symbol_id.display = function(value)
  return "Symbol Id: "..value
end

-- Dissect: Symbol Id
txse_txseequities_seed_rake_v1_5.symbol_id.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.symbol_id.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.symbol_id.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.symbol_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.symbol_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Status Operational Halt Reason: Enum SymbolStatusOperationalHaltReason.

txse_txseequities_seed_rake_v1_5.symbol_status_operational_halt_reason = {}

-- Size: Symbol Status Operational Halt Reason
txse_txseequities_seed_rake_v1_5.symbol_status_operational_halt_reason.size = 1

-- Parse: Symbol Status Operational Halt Reason
txse_txseequities_seed_rake_v1_5.symbol_status_operational_halt_reason.parse = TvbRange.int

-- Display: Symbol Status Operational Halt Reason
txse_txseequities_seed_rake_v1_5.symbol_status_operational_halt_reason.labels = {
  [0] = "Symbol Status Operational Halt Reason: Administrative (0)",
}

txse_txseequities_seed_rake_v1_5.symbol_status_operational_halt_reason.display = function(value)
  return txse_txseequities_seed_rake_v1_5.symbol_status_operational_halt_reason.labels[value] or "Symbol Status Operational Halt Reason: Unknown("..value..")"
end

-- Dissect: Symbol Status Operational Halt Reason
txse_txseequities_seed_rake_v1_5.symbol_status_operational_halt_reason.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.symbol_status_operational_halt_reason.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.symbol_status_operational_halt_reason.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.symbol_status_operational_halt_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.symbol_status_operational_halt_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Status Regulatory Halt Reason: Enum SymbolStatusRegulatoryHaltReason.

txse_txseequities_seed_rake_v1_5.symbol_status_regulatory_halt_reason = {}

-- Size: Symbol Status Regulatory Halt Reason
txse_txseequities_seed_rake_v1_5.symbol_status_regulatory_halt_reason.size = 1

-- Parse: Symbol Status Regulatory Halt Reason
txse_txseequities_seed_rake_v1_5.symbol_status_regulatory_halt_reason.parse = TvbRange.int

-- Display: Symbol Status Regulatory Halt Reason
txse_txseequities_seed_rake_v1_5.symbol_status_regulatory_halt_reason.labels = {
  [0] = "Symbol Status Regulatory Halt Reason: Reason Not Available (0)",
  [1] = "Symbol Status Regulatory Halt Reason: News Pending (1)",
  [2] = "Symbol Status Regulatory Halt Reason: News Dissemination (2)",
  [3] = "Symbol Status Regulatory Halt Reason: Info Requested (3)",
  [4] = "Symbol Status Regulatory Halt Reason: Order Imbalance (4)",
  [5] = "Symbol Status Regulatory Halt Reason: Extraordinary Market Activity (5)",
  [6] = "Symbol Status Regulatory Halt Reason: Luld Pause (6)",
  [7] = "Symbol Status Regulatory Halt Reason: Non Compliance (7)",
  [8] = "Symbol Status Regulatory Halt Reason: Filings Not Current (8)",
  [9] = "Symbol Status Regulatory Halt Reason: Sec Suspension (9)",
  [10] = "Symbol Status Regulatory Halt Reason: Regulatory Concern (10)",
  [11] = "Symbol Status Regulatory Halt Reason: Sub Penny Trading (11)",
  [12] = "Symbol Status Regulatory Halt Reason: Etf (12)",
  [13] = "Symbol Status Regulatory Halt Reason: Ipo Not Trading (13)",
  [14] = "Symbol Status Regulatory Halt Reason: Corporate Action (14)",
  [15] = "Symbol Status Regulatory Halt Reason: Circuit Breaker L 1 (15)",
  [16] = "Symbol Status Regulatory Halt Reason: Circuit Breaker L 2 (16)",
  [17] = "Symbol Status Regulatory Halt Reason: Circuit Breaker L 3 (17)",
  [18] = "Symbol Status Regulatory Halt Reason: Circuit Breaker Carryover (18)",
  [19] = "Symbol Status Regulatory Halt Reason: Merger Effective (19)",
  [20] = "Symbol Status Regulatory Halt Reason: New Security Offering (20)",
  [21] = "Symbol Status Regulatory Halt Reason: Indicative Value Not Available (21)",
  [22] = "Symbol Status Regulatory Halt Reason: Quotation Not Available (22)",
  [23] = "Symbol Status Regulatory Halt Reason: Single Stock Trading Pause (23)",
  [24] = "Symbol Status Regulatory Halt Reason: Operational (24)",
  [25] = "Symbol Status Regulatory Halt Reason: Luld Pause Straddle (25)",
  [26] = "Symbol Status Regulatory Halt Reason: News Resumption Times (26)",
  [27] = "Symbol Status Regulatory Halt Reason: Single Stock Trading Pause Quoting (27)",
  [28] = "Symbol Status Regulatory Halt Reason: Qualifications Issues Resolved (28)",
  [29] = "Symbol Status Regulatory Halt Reason: Filing Requirements Satisfied (29)",
  [30] = "Symbol Status Regulatory Halt Reason: Issuer News Not Forthcoming (30)",
  [31] = "Symbol Status Regulatory Halt Reason: Qualifications Halt Ended (31)",
  [32] = "Symbol Status Regulatory Halt Reason: Qualifications Halt Concluded (32)",
  [33] = "Symbol Status Regulatory Halt Reason: Regulatory Authority Halt Concluded (33)",
  [34] = "Symbol Status Regulatory Halt Reason: New Issue Available (34)",
  [35] = "Symbol Status Regulatory Halt Reason: Issue Available (35)",
  [36] = "Symbol Status Regulatory Halt Reason: Ipo Quotation Released (36)",
  [37] = "Symbol Status Regulatory Halt Reason: Ipo Positioning Window Extension (37)",
  [38] = "Symbol Status Regulatory Halt Reason: Circuit Breaker Quotation Resumption (38)",
  [39] = "Symbol Status Regulatory Halt Reason: Listing Exchange Discretionary (39)",
}

txse_txseequities_seed_rake_v1_5.symbol_status_regulatory_halt_reason.display = function(value)
  return txse_txseequities_seed_rake_v1_5.symbol_status_regulatory_halt_reason.labels[value] or "Symbol Status Regulatory Halt Reason: Unknown("..value..")"
end

-- Dissect: Symbol Status Regulatory Halt Reason
txse_txseequities_seed_rake_v1_5.symbol_status_regulatory_halt_reason.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.symbol_status_regulatory_halt_reason.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.symbol_status_regulatory_halt_reason.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.symbol_status_regulatory_halt_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.symbol_status_regulatory_halt_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Trading State: Enum SymbolTradingState.

txse_txseequities_seed_rake_v1_5.symbol_trading_state = {}

-- Size: Symbol Trading State
txse_txseequities_seed_rake_v1_5.symbol_trading_state.size = 1

-- Parse: Symbol Trading State
txse_txseequities_seed_rake_v1_5.symbol_trading_state.parse = TvbRange.int

-- Display: Symbol Trading State
txse_txseequities_seed_rake_v1_5.symbol_trading_state.labels = {
  [1] = "Symbol Trading State: Trading (1)",
  [2] = "Symbol Trading State: Halted (2)",
  [3] = "Symbol Trading State: Resume Pending (3)",
}

txse_txseequities_seed_rake_v1_5.symbol_trading_state.display = function(value)
  return txse_txseequities_seed_rake_v1_5.symbol_trading_state.labels[value] or "Symbol Trading State: Unknown("..value..")"
end

-- Dissect: Symbol Trading State
txse_txseequities_seed_rake_v1_5.symbol_trading_state.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.symbol_trading_state.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.symbol_trading_state.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.symbol_trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.symbol_trading_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Text: Free form human readable text

txse_txseequities_seed_rake_v1_5.text = {}

-- Display: Text
txse_txseequities_seed_rake_v1_5.text.display = function(value)
  return "Text: "..value
end

-- Dissect runtime sized field: Text
txse_txseequities_seed_rake_v1_5.text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = txse_txseequities_seed_rake_v1_5.text.display(value, packet, parent, size)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.text, range, value, display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Token: Assigned by exchange

txse_txseequities_seed_rake_v1_5.token = {}

-- Size: Token
txse_txseequities_seed_rake_v1_5.token.size = 8

-- Display: Token
txse_txseequities_seed_rake_v1_5.token.display = function(value)
  return "Token: "..value
end

-- Dissect: Token
txse_txseequities_seed_rake_v1_5.token.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.token.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = txse_txseequities_seed_rake_v1_5.token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.token, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Session Status Operational Halt Reason: Enum TradingSessionStatusOperationalHaltReason.

txse_txseequities_seed_rake_v1_5.trading_session_status_operational_halt_reason = {}

-- Size: Trading Session Status Operational Halt Reason
txse_txseequities_seed_rake_v1_5.trading_session_status_operational_halt_reason.size = 1

-- Parse: Trading Session Status Operational Halt Reason
txse_txseequities_seed_rake_v1_5.trading_session_status_operational_halt_reason.parse = TvbRange.int

-- Display: Trading Session Status Operational Halt Reason
txse_txseequities_seed_rake_v1_5.trading_session_status_operational_halt_reason.labels = {
  [0] = "Trading Session Status Operational Halt Reason: Administrative (0)",
}

txse_txseequities_seed_rake_v1_5.trading_session_status_operational_halt_reason.display = function(value)
  return txse_txseequities_seed_rake_v1_5.trading_session_status_operational_halt_reason.labels[value] or "Trading Session Status Operational Halt Reason: Unknown("..value..")"
end

-- Dissect: Trading Session Status Operational Halt Reason
txse_txseequities_seed_rake_v1_5.trading_session_status_operational_halt_reason.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.trading_session_status_operational_halt_reason.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.trading_session_status_operational_halt_reason.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.trading_session_status_operational_halt_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.trading_session_status_operational_halt_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Session Status Regulatory Halt Reason: Enum TradingSessionStatusRegulatoryHaltReason.

txse_txseequities_seed_rake_v1_5.trading_session_status_regulatory_halt_reason = {}

-- Size: Trading Session Status Regulatory Halt Reason
txse_txseequities_seed_rake_v1_5.trading_session_status_regulatory_halt_reason.size = 1

-- Parse: Trading Session Status Regulatory Halt Reason
txse_txseequities_seed_rake_v1_5.trading_session_status_regulatory_halt_reason.parse = TvbRange.int

-- Display: Trading Session Status Regulatory Halt Reason
txse_txseequities_seed_rake_v1_5.trading_session_status_regulatory_halt_reason.labels = {
  [0] = "Trading Session Status Regulatory Halt Reason: Reason Not Available (0)",
  [1] = "Trading Session Status Regulatory Halt Reason: News Pending (1)",
  [2] = "Trading Session Status Regulatory Halt Reason: News Dissemination (2)",
  [3] = "Trading Session Status Regulatory Halt Reason: Info Requested (3)",
  [4] = "Trading Session Status Regulatory Halt Reason: Order Imbalance (4)",
  [5] = "Trading Session Status Regulatory Halt Reason: Extraordinary Market Activity (5)",
  [6] = "Trading Session Status Regulatory Halt Reason: Luld Pause (6)",
  [7] = "Trading Session Status Regulatory Halt Reason: Non Compliance (7)",
  [8] = "Trading Session Status Regulatory Halt Reason: Filings Not Current (8)",
  [9] = "Trading Session Status Regulatory Halt Reason: Sec Suspension (9)",
  [10] = "Trading Session Status Regulatory Halt Reason: Regulatory Concern (10)",
  [11] = "Trading Session Status Regulatory Halt Reason: Sub Penny Trading (11)",
  [12] = "Trading Session Status Regulatory Halt Reason: Etf (12)",
  [13] = "Trading Session Status Regulatory Halt Reason: Ipo Not Trading (13)",
  [14] = "Trading Session Status Regulatory Halt Reason: Corporate Action (14)",
  [15] = "Trading Session Status Regulatory Halt Reason: Circuit Breaker L 1 (15)",
  [16] = "Trading Session Status Regulatory Halt Reason: Circuit Breaker L 2 (16)",
  [17] = "Trading Session Status Regulatory Halt Reason: Circuit Breaker L 3 (17)",
  [18] = "Trading Session Status Regulatory Halt Reason: Circuit Breaker Carryover (18)",
  [19] = "Trading Session Status Regulatory Halt Reason: Merger Effective (19)",
  [20] = "Trading Session Status Regulatory Halt Reason: New Security Offering (20)",
  [21] = "Trading Session Status Regulatory Halt Reason: Indicative Value Not Available (21)",
  [22] = "Trading Session Status Regulatory Halt Reason: Quotation Not Available (22)",
  [23] = "Trading Session Status Regulatory Halt Reason: Single Stock Trading Pause (23)",
  [24] = "Trading Session Status Regulatory Halt Reason: Operational (24)",
  [25] = "Trading Session Status Regulatory Halt Reason: Luld Pause Straddle (25)",
  [26] = "Trading Session Status Regulatory Halt Reason: News Resumption Times (26)",
  [27] = "Trading Session Status Regulatory Halt Reason: Single Stock Trading Pause Quoting (27)",
  [28] = "Trading Session Status Regulatory Halt Reason: Qualifications Issues Resolved (28)",
  [29] = "Trading Session Status Regulatory Halt Reason: Filing Requirements Satisfied (29)",
  [30] = "Trading Session Status Regulatory Halt Reason: Issuer News Not Forthcoming (30)",
  [31] = "Trading Session Status Regulatory Halt Reason: Qualifications Halt Ended (31)",
  [32] = "Trading Session Status Regulatory Halt Reason: Qualifications Halt Concluded (32)",
  [33] = "Trading Session Status Regulatory Halt Reason: Regulatory Authority Halt Concluded (33)",
  [34] = "Trading Session Status Regulatory Halt Reason: New Issue Available (34)",
  [35] = "Trading Session Status Regulatory Halt Reason: Issue Available (35)",
  [36] = "Trading Session Status Regulatory Halt Reason: Ipo Quotation Released (36)",
  [37] = "Trading Session Status Regulatory Halt Reason: Ipo Positioning Window Extension (37)",
  [38] = "Trading Session Status Regulatory Halt Reason: Circuit Breaker Quotation Resumption (38)",
  [39] = "Trading Session Status Regulatory Halt Reason: Listing Exchange Discretionary (39)",
}

txse_txseequities_seed_rake_v1_5.trading_session_status_regulatory_halt_reason.display = function(value)
  return txse_txseequities_seed_rake_v1_5.trading_session_status_regulatory_halt_reason.labels[value] or "Trading Session Status Regulatory Halt Reason: Unknown("..value..")"
end

-- Dissect: Trading Session Status Regulatory Halt Reason
txse_txseequities_seed_rake_v1_5.trading_session_status_regulatory_halt_reason.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.trading_session_status_regulatory_halt_reason.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.trading_session_status_regulatory_halt_reason.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.trading_session_status_regulatory_halt_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.trading_session_status_regulatory_halt_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transact Time: Transaction time.

txse_txseequities_seed_rake_v1_5.transact_time = {}

-- Size: Transact Time
txse_txseequities_seed_rake_v1_5.transact_time.size = 8

-- Parse: Transact Time
txse_txseequities_seed_rake_v1_5.transact_time.parse = TvbRange.le_int64

-- Dissect: Transact Time
txse_txseequities_seed_rake_v1_5.transact_time.dissect = function(buffer, offset, packet, parent)
  local length = txse_txseequities_seed_rake_v1_5.transact_time.size
  local range = buffer(offset, length)
  local value = txse_txseequities_seed_rake_v1_5.transact_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_txse_txseequities_seed_rake_v1_5.fields.transact_time
  if txse_txseequities_seed_rake_v1_5.timestamp_format == 3 then field = omi_txse_txseequities_seed_rake_v1_5.fields.transact_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Txse TxseEquities Seed Rake 1.5
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Mass Cancel Result Message: Confirms sweep completion. Sent after all affected orders have been
-- canceled.

txse_txseequities_seed_rake_v1_5.mass_cancel_result_message = {}

-- Size: Mass Cancel Result Message
txse_txseequities_seed_rake_v1_5.mass_cancel_result_message.size =
  txse_txseequities_seed_rake_v1_5.transact_time.size + 
  txse_txseequities_seed_rake_v1_5.mass_cancel_request_id.size + 
  txse_txseequities_seed_rake_v1_5.mass_cancel_id.size + 
  txse_txseequities_seed_rake_v1_5.canceled_count.size

-- Display: Mass Cancel Result Message
txse_txseequities_seed_rake_v1_5.mass_cancel_result_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Result Message
txse_txseequities_seed_rake_v1_5.mass_cancel_result_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_seed_rake_v1_5.transact_time.dissect(buffer, index, packet, parent)

  -- Mass Cancel Request Id: Long
  index, mass_cancel_request_id = txse_txseequities_seed_rake_v1_5.mass_cancel_request_id.dissect(buffer, index, packet, parent)

  -- Mass Cancel Id: Long
  index, mass_cancel_id = txse_txseequities_seed_rake_v1_5.mass_cancel_id.dissect(buffer, index, packet, parent)

  -- Canceled Count: Int
  index, canceled_count = txse_txseequities_seed_rake_v1_5.canceled_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mass Cancel Result Message
txse_txseequities_seed_rake_v1_5.mass_cancel_result_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_result_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.mass_cancel_result_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.mass_cancel_result_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.mass_cancel_result_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Cancel Rejected Bit Fields: Bitfield used in MassCancel, MassCancelAccepted, and
-- MassCancelRejected messages.

txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_bit_fields = {}

-- Size: Mass Cancel Rejected Bit Fields
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_bit_fields.size = 1

-- Parse: Mass Cancel Rejected Bit Fields
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_bit_fields.parse = TvbRange.le_uint

-- Display: Mass Cancel Rejected Bit Fields
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_bit_fields.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Exclude Auction Orders flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Exclude Auction Orders"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Mass Cancel Rejected Bit Fields
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_bit_fields.bits = function(range, value, packet, parent)

  -- Exclude Auction Orders: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.exclude_auction_orders, range, value)

  -- Reserved 7: 7 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_7, range, value)
end

-- Dissect: Mass Cancel Rejected Bit Fields
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_bit_fields.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_bit_fields.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_bit_fields.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_bit_fields.display(range, value, packet, parent)
  local element = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_rejected_bit_fields, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_bit_fields.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Mass Cancel Rejected Presence Bits: Presence bit flags for optional fields in the enclosing
-- message.

txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_presence_bits = {}

-- Size: Mass Cancel Rejected Presence Bits
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_presence_bits.size = 1

-- Parse: Mass Cancel Rejected Presence Bits
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_presence_bits.parse = TvbRange.le_uint

-- Display: Mass Cancel Rejected Presence Bits
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_presence_bits.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Has Mass Cancel Rejected Mpid flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Has Mass Cancel Rejected Mpid"
  end
  -- Is Has Mass Cancel Rejected Sender Comp flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Has Mass Cancel Rejected Sender Comp"
  end
  -- Is Has Mass Cancel Rejected Member Group flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Has Mass Cancel Rejected Member Group"
  end
  -- Is Has Mass Cancel Rejected Cl Ord Id flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Has Mass Cancel Rejected Cl Ord Id"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Mass Cancel Rejected Presence Bits
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_presence_bits.bits = function(range, value, packet, parent)

  -- Has Mass Cancel Rejected Mpid: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_mass_cancel_rejected_mpid, range, value)

  -- Has Mass Cancel Rejected Sender Comp: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_mass_cancel_rejected_sender_comp, range, value)

  -- Has Mass Cancel Rejected Member Group: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_mass_cancel_rejected_member_group, range, value)

  -- Has Mass Cancel Rejected Cl Ord Id: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_mass_cancel_rejected_cl_ord_id, range, value)

  -- Reserved 4: 4 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_4, range, value)
end

-- Dissect: Mass Cancel Rejected Presence Bits
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_presence_bits.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_presence_bits.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_presence_bits.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_presence_bits.display(range, value, packet, parent)
  local element = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_rejected_presence_bits, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_presence_bits.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Mass Cancel Rejected Message: The Mass Cancel has been rejected.

txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_message = {}

-- Calculate size of: Mass Cancel Rejected Message
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_message.size = function(buffer, offset)
  local index = 0

  index = index + txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_presence_bits.size

  index = index + txse_txseequities_seed_rake_v1_5.transact_time.size

  index = index + txse_txseequities_seed_rake_v1_5.mass_cancel_request_id.size

  index = index + txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_scope.size

  index = index + txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_bit_fields.size

  index = index + txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_reason.size

  local mass_cancel_rejected_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.band(mass_cancel_rejected_presence_bits, 0x01) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_mpid.size

  end

  local mass_cancel_rejected_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(mass_cancel_rejected_presence_bits, 0x02), 1) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_sender_comp.size

  end

  local mass_cancel_rejected_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(mass_cancel_rejected_presence_bits, 0x04), 2) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_member_group.size

  end

  local mass_cancel_rejected_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(mass_cancel_rejected_presence_bits, 0x08), 3) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_cl_ord_id.size

  end

  return index
end

-- Display: Mass Cancel Rejected Message
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Rejected Message
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mass Cancel Rejected Presence Bits: Struct of 5 fields
  index, mass_cancel_rejected_presence_bits = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_presence_bits.dissect(buffer, index, packet, parent)

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_seed_rake_v1_5.transact_time.dissect(buffer, index, packet, parent)

  -- Mass Cancel Request Id: Long
  index, mass_cancel_request_id = txse_txseequities_seed_rake_v1_5.mass_cancel_request_id.dissect(buffer, index, packet, parent)

  -- Mass Cancel Rejected Scope: Enum
  index, mass_cancel_rejected_scope = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_scope.dissect(buffer, index, packet, parent)

  -- Mass Cancel Rejected Bit Fields: Struct of 2 fields
  index, mass_cancel_rejected_bit_fields = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_bit_fields.dissect(buffer, index, packet, parent)

  -- Mass Cancel Rejected Reason: Enum
  index, mass_cancel_rejected_reason = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_reason.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Mass Cancel Rejected Mpid
  local mass_cancel_rejected_mpid = nil

  local mass_cancel_rejected_mpid_exists = bit.band(mass_cancel_rejected_presence_bits, 0x01) == 1

  if mass_cancel_rejected_mpid_exists then
    index, mass_cancel_rejected_mpid = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_mpid.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Mass Cancel Rejected Sender Comp
  local mass_cancel_rejected_sender_comp = nil

  local mass_cancel_rejected_sender_comp_exists = bit.rshift(bit.band(mass_cancel_rejected_presence_bits, 0x02), 1) == 1

  if mass_cancel_rejected_sender_comp_exists then
    index, mass_cancel_rejected_sender_comp = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_sender_comp.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Mass Cancel Rejected Member Group
  local mass_cancel_rejected_member_group = nil

  local mass_cancel_rejected_member_group_exists = bit.rshift(bit.band(mass_cancel_rejected_presence_bits, 0x04), 2) == 1

  if mass_cancel_rejected_member_group_exists then
    index, mass_cancel_rejected_member_group = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_member_group.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Mass Cancel Rejected Cl Ord Id
  local mass_cancel_rejected_cl_ord_id = nil

  local mass_cancel_rejected_cl_ord_id_exists = bit.rshift(bit.band(mass_cancel_rejected_presence_bits, 0x08), 3) == 1

  if mass_cancel_rejected_cl_ord_id_exists then
    index, mass_cancel_rejected_cl_ord_id = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_cl_ord_id.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Mass Cancel Rejected Message
txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_rejected_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mass Cancel Accepted Bit Fields: Bitfield used in MassCancel, MassCancelAccepted, and
-- MassCancelRejected messages.

txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_bit_fields = {}

-- Size: Mass Cancel Accepted Bit Fields
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_bit_fields.size = 1

-- Parse: Mass Cancel Accepted Bit Fields
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_bit_fields.parse = TvbRange.le_uint

-- Display: Mass Cancel Accepted Bit Fields
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_bit_fields.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Exclude Auction Orders flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Exclude Auction Orders"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Mass Cancel Accepted Bit Fields
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_bit_fields.bits = function(range, value, packet, parent)

  -- Exclude Auction Orders: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.exclude_auction_orders, range, value)

  -- Reserved 7: 7 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_7, range, value)
end

-- Dissect: Mass Cancel Accepted Bit Fields
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_bit_fields.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_bit_fields.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_bit_fields.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_bit_fields.display(range, value, packet, parent)
  local element = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_accepted_bit_fields, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_bit_fields.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Mass Cancel Accepted Presence Bits: Presence bit flags for optional fields in the enclosing
-- message.

txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_presence_bits = {}

-- Size: Mass Cancel Accepted Presence Bits
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_presence_bits.size = 1

-- Parse: Mass Cancel Accepted Presence Bits
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_presence_bits.parse = TvbRange.le_uint

-- Display: Mass Cancel Accepted Presence Bits
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_presence_bits.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Has Mass Cancel Accepted Mpid flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Has Mass Cancel Accepted Mpid"
  end
  -- Is Has Mass Cancel Accepted Sender Comp flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Has Mass Cancel Accepted Sender Comp"
  end
  -- Is Has Mass Cancel Accepted Member Group flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Has Mass Cancel Accepted Member Group"
  end
  -- Is Has Mass Cancel Accepted Cl Ord Id flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Has Mass Cancel Accepted Cl Ord Id"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Mass Cancel Accepted Presence Bits
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_presence_bits.bits = function(range, value, packet, parent)

  -- Has Mass Cancel Accepted Mpid: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_mass_cancel_accepted_mpid, range, value)

  -- Has Mass Cancel Accepted Sender Comp: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_mass_cancel_accepted_sender_comp, range, value)

  -- Has Mass Cancel Accepted Member Group: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_mass_cancel_accepted_member_group, range, value)

  -- Has Mass Cancel Accepted Cl Ord Id: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_mass_cancel_accepted_cl_ord_id, range, value)

  -- Reserved 4: 4 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_4, range, value)
end

-- Dissect: Mass Cancel Accepted Presence Bits
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_presence_bits.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_presence_bits.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_presence_bits.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_presence_bits.display(range, value, packet, parent)
  local element = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_accepted_presence_bits, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_presence_bits.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Mass Cancel Accepted Message: The Mass Cancel has been accepted and is being processed.

txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_message = {}

-- Calculate size of: Mass Cancel Accepted Message
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_message.size = function(buffer, offset)
  local index = 0

  index = index + txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_presence_bits.size

  index = index + txse_txseequities_seed_rake_v1_5.transact_time.size

  index = index + txse_txseequities_seed_rake_v1_5.mass_cancel_request_id.size

  index = index + txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_scope.size

  index = index + txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_bit_fields.size

  index = index + txse_txseequities_seed_rake_v1_5.mass_cancel_id.size

  local mass_cancel_accepted_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.band(mass_cancel_accepted_presence_bits, 0x01) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_mpid.size

  end

  local mass_cancel_accepted_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(mass_cancel_accepted_presence_bits, 0x02), 1) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_sender_comp.size

  end

  local mass_cancel_accepted_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(mass_cancel_accepted_presence_bits, 0x04), 2) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_member_group.size

  end

  local mass_cancel_accepted_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(mass_cancel_accepted_presence_bits, 0x08), 3) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_cl_ord_id.size

  end

  return index
end

-- Display: Mass Cancel Accepted Message
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Accepted Message
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mass Cancel Accepted Presence Bits: Struct of 5 fields
  index, mass_cancel_accepted_presence_bits = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_presence_bits.dissect(buffer, index, packet, parent)

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_seed_rake_v1_5.transact_time.dissect(buffer, index, packet, parent)

  -- Mass Cancel Request Id: Long
  index, mass_cancel_request_id = txse_txseequities_seed_rake_v1_5.mass_cancel_request_id.dissect(buffer, index, packet, parent)

  -- Mass Cancel Accepted Scope: Enum
  index, mass_cancel_accepted_scope = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_scope.dissect(buffer, index, packet, parent)

  -- Mass Cancel Accepted Bit Fields: Struct of 2 fields
  index, mass_cancel_accepted_bit_fields = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_bit_fields.dissect(buffer, index, packet, parent)

  -- Mass Cancel Id: Long
  index, mass_cancel_id = txse_txseequities_seed_rake_v1_5.mass_cancel_id.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Mass Cancel Accepted Mpid
  local mass_cancel_accepted_mpid = nil

  local mass_cancel_accepted_mpid_exists = bit.band(mass_cancel_accepted_presence_bits, 0x01) == 1

  if mass_cancel_accepted_mpid_exists then
    index, mass_cancel_accepted_mpid = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_mpid.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Mass Cancel Accepted Sender Comp
  local mass_cancel_accepted_sender_comp = nil

  local mass_cancel_accepted_sender_comp_exists = bit.rshift(bit.band(mass_cancel_accepted_presence_bits, 0x02), 1) == 1

  if mass_cancel_accepted_sender_comp_exists then
    index, mass_cancel_accepted_sender_comp = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_sender_comp.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Mass Cancel Accepted Member Group
  local mass_cancel_accepted_member_group = nil

  local mass_cancel_accepted_member_group_exists = bit.rshift(bit.band(mass_cancel_accepted_presence_bits, 0x04), 2) == 1

  if mass_cancel_accepted_member_group_exists then
    index, mass_cancel_accepted_member_group = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_member_group.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Mass Cancel Accepted Cl Ord Id
  local mass_cancel_accepted_cl_ord_id = nil

  local mass_cancel_accepted_cl_ord_id_exists = bit.rshift(bit.band(mass_cancel_accepted_presence_bits, 0x08), 3) == 1

  if mass_cancel_accepted_cl_ord_id_exists then
    index, mass_cancel_accepted_cl_ord_id = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_cl_ord_id.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Mass Cancel Accepted Message
txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_accepted_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Self Match Prevented Message: Notification that a self-match was detected and prevented according
-- to the order's self-match prevention instructions. The message reports the quantity that would
-- have executed, the quantity that was canceled, and the remaining quantity still active on the
-- book.

txse_txseequities_seed_rake_v1_5.self_match_prevented_message = {}

-- Size: Self Match Prevented Message
txse_txseequities_seed_rake_v1_5.self_match_prevented_message.size =
  txse_txseequities_seed_rake_v1_5.transact_time.size + 
  txse_txseequities_seed_rake_v1_5.order_id.size + 
  txse_txseequities_seed_rake_v1_5.cl_ord_id.size + 
  txse_txseequities_seed_rake_v1_5.exec_price.size + 
  txse_txseequities_seed_rake_v1_5.exec_id.size + 
  txse_txseequities_seed_rake_v1_5.exec_qty.size + 
  txse_txseequities_seed_rake_v1_5.canceled_qty.size + 
  txse_txseequities_seed_rake_v1_5.leaves_qty.size + 
  txse_txseequities_seed_rake_v1_5.liquidity_indicator.size + 
  txse_txseequities_seed_rake_v1_5.self_match_instruction.size

-- Display: Self Match Prevented Message
txse_txseequities_seed_rake_v1_5.self_match_prevented_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Self Match Prevented Message
txse_txseequities_seed_rake_v1_5.self_match_prevented_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_seed_rake_v1_5.transact_time.dissect(buffer, index, packet, parent)

  -- Order Id: Long
  index, order_id = txse_txseequities_seed_rake_v1_5.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Long
  index, cl_ord_id = txse_txseequities_seed_rake_v1_5.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Exec Price: Price
  index, exec_price = txse_txseequities_seed_rake_v1_5.exec_price.dissect(buffer, index, packet, parent)

  -- Exec Id: Long
  index, exec_id = txse_txseequities_seed_rake_v1_5.exec_id.dissect(buffer, index, packet, parent)

  -- Exec Qty: Int
  index, exec_qty = txse_txseequities_seed_rake_v1_5.exec_qty.dissect(buffer, index, packet, parent)

  -- Canceled Qty: Int
  index, canceled_qty = txse_txseequities_seed_rake_v1_5.canceled_qty.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Int
  index, leaves_qty = txse_txseequities_seed_rake_v1_5.leaves_qty.dissect(buffer, index, packet, parent)

  -- Liquidity Indicator: Enum
  index, liquidity_indicator = txse_txseequities_seed_rake_v1_5.liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Self Match Instruction: Enum
  index, self_match_instruction = txse_txseequities_seed_rake_v1_5.self_match_instruction.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Self Match Prevented Message
txse_txseequities_seed_rake_v1_5.self_match_prevented_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.self_match_prevented_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.self_match_prevented_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.self_match_prevented_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.self_match_prevented_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Restated Presence Bits: Presence bit flags for optional fields in the enclosing message.

txse_txseequities_seed_rake_v1_5.order_restated_presence_bits = {}

-- Size: Order Restated Presence Bits
txse_txseequities_seed_rake_v1_5.order_restated_presence_bits.size = 1

-- Parse: Order Restated Presence Bits
txse_txseequities_seed_rake_v1_5.order_restated_presence_bits.parse = TvbRange.le_uint

-- Display: Order Restated Presence Bits
txse_txseequities_seed_rake_v1_5.order_restated_presence_bits.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Has Order Restated Rank Price flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Has Order Restated Rank Price"
  end
  -- Is Has Order Restated Display Price flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Has Order Restated Display Price"
  end
  -- Is Has Display Qty flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Has Display Qty"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Order Restated Presence Bits
txse_txseequities_seed_rake_v1_5.order_restated_presence_bits.bits = function(range, value, packet, parent)

  -- Has Order Restated Rank Price: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_order_restated_rank_price, range, value)

  -- Has Order Restated Display Price: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_order_restated_display_price, range, value)

  -- Has Display Qty: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_display_qty, range, value)

  -- Reserved 5: 5 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_5, range, value)
end

-- Dissect: Order Restated Presence Bits
txse_txseequities_seed_rake_v1_5.order_restated_presence_bits.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.order_restated_presence_bits.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.order_restated_presence_bits.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.order_restated_presence_bits.display(range, value, packet, parent)
  local element = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_restated_presence_bits, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.order_restated_presence_bits.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Order Restated Message: Informational message from the Exchange. Sent when the Exchange performs
-- work on the Member's order, such as repricing after entry or a reserve replenishment. For a
-- replenishment, the OrderId refers to the new displayed portion of the order. For a repricing, the
-- OrderId is the new OrderId for the entire order. This message is informational.

txse_txseequities_seed_rake_v1_5.order_restated_message = {}

-- Calculate size of: Order Restated Message
txse_txseequities_seed_rake_v1_5.order_restated_message.size = function(buffer, offset)
  local index = 0

  index = index + txse_txseequities_seed_rake_v1_5.order_restated_presence_bits.size

  index = index + txse_txseequities_seed_rake_v1_5.transact_time.size

  index = index + txse_txseequities_seed_rake_v1_5.order_id.size

  index = index + txse_txseequities_seed_rake_v1_5.cl_ord_id.size

  index = index + txse_txseequities_seed_rake_v1_5.restatement_reason.size

  local order_restated_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.band(order_restated_presence_bits, 0x01) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.order_restated_rank_price.size

  end

  local order_restated_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(order_restated_presence_bits, 0x02), 1) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.order_restated_display_price.size

  end

  local order_restated_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(order_restated_presence_bits, 0x04), 2) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.display_qty.size

  end

  return index
end

-- Display: Order Restated Message
txse_txseequities_seed_rake_v1_5.order_restated_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Restated Message
txse_txseequities_seed_rake_v1_5.order_restated_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Restated Presence Bits: Struct of 4 fields
  index, order_restated_presence_bits = txse_txseequities_seed_rake_v1_5.order_restated_presence_bits.dissect(buffer, index, packet, parent)

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_seed_rake_v1_5.transact_time.dissect(buffer, index, packet, parent)

  -- Order Id: Long
  index, order_id = txse_txseequities_seed_rake_v1_5.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Long
  index, cl_ord_id = txse_txseequities_seed_rake_v1_5.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Restatement Reason: Enum
  index, restatement_reason = txse_txseequities_seed_rake_v1_5.restatement_reason.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Order Restated Rank Price
  local order_restated_rank_price = nil

  local order_restated_rank_price_exists = bit.band(order_restated_presence_bits, 0x01) == 1

  if order_restated_rank_price_exists then
    index, order_restated_rank_price = txse_txseequities_seed_rake_v1_5.order_restated_rank_price.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Order Restated Display Price
  local order_restated_display_price = nil

  local order_restated_display_price_exists = bit.rshift(bit.band(order_restated_presence_bits, 0x02), 1) == 1

  if order_restated_display_price_exists then
    index, order_restated_display_price = txse_txseequities_seed_rake_v1_5.order_restated_display_price.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Display Qty
  local display_qty = nil

  local display_qty_exists = bit.rshift(bit.band(order_restated_presence_bits, 0x04), 2) == 1

  if display_qty_exists then
    index, display_qty = txse_txseequities_seed_rake_v1_5.display_qty.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Order Restated Message
txse_txseequities_seed_rake_v1_5.order_restated_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_restated_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.order_restated_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.order_restated_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.order_restated_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Executed Message: An order has executed.

txse_txseequities_seed_rake_v1_5.order_executed_message = {}

-- Size: Order Executed Message
txse_txseequities_seed_rake_v1_5.order_executed_message.size =
  txse_txseequities_seed_rake_v1_5.transact_time.size + 
  txse_txseequities_seed_rake_v1_5.order_id.size + 
  txse_txseequities_seed_rake_v1_5.cl_ord_id.size + 
  txse_txseequities_seed_rake_v1_5.exec_price.size + 
  txse_txseequities_seed_rake_v1_5.exec_id.size + 
  txse_txseequities_seed_rake_v1_5.exec_qty.size + 
  txse_txseequities_seed_rake_v1_5.leaves_qty.size + 
  txse_txseequities_seed_rake_v1_5.liquidity_indicator.size

-- Display: Order Executed Message
txse_txseequities_seed_rake_v1_5.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
txse_txseequities_seed_rake_v1_5.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_seed_rake_v1_5.transact_time.dissect(buffer, index, packet, parent)

  -- Order Id: Long
  index, order_id = txse_txseequities_seed_rake_v1_5.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Long
  index, cl_ord_id = txse_txseequities_seed_rake_v1_5.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Exec Price: Price
  index, exec_price = txse_txseequities_seed_rake_v1_5.exec_price.dissect(buffer, index, packet, parent)

  -- Exec Id: Long
  index, exec_id = txse_txseequities_seed_rake_v1_5.exec_id.dissect(buffer, index, packet, parent)

  -- Exec Qty: Int
  index, exec_qty = txse_txseequities_seed_rake_v1_5.exec_qty.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Int
  index, leaves_qty = txse_txseequities_seed_rake_v1_5.leaves_qty.dissect(buffer, index, packet, parent)

  -- Liquidity Indicator: Enum
  index, liquidity_indicator = txse_txseequities_seed_rake_v1_5.liquidity_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
txse_txseequities_seed_rake_v1_5.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_executed_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replace Rejected Bit Fields: Bitfield used in ReplaceOrder, OrderReplaced, and ReplaceRejected
-- messages.

txse_txseequities_seed_rake_v1_5.replace_rejected_bit_fields = {}

-- Size: Replace Rejected Bit Fields
txse_txseequities_seed_rake_v1_5.replace_rejected_bit_fields.size = 2

-- Parse: Replace Rejected Bit Fields
txse_txseequities_seed_rake_v1_5.replace_rejected_bit_fields.parse = TvbRange.le_uint

-- Display: Replace Rejected Bit Fields
txse_txseequities_seed_rake_v1_5.replace_rejected_bit_fields.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Locate Required flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Is Locate Required"
  end
  -- Is Replace Rejected Is Iso flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Replace Rejected Is Iso"
  end
  -- Is Replace Rejected Is Post Only flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Replace Rejected Is Post Only"
  end
  -- Is Replace Rejected Cancel At Entry If Crossed flag set?
  if bit.band(value, 0x0040) ~= 0 then
    flags[#flags + 1] = "Replace Rejected Cancel At Entry If Crossed"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Replace Rejected Bit Fields
txse_txseequities_seed_rake_v1_5.replace_rejected_bit_fields.bits = function(range, value, packet, parent)

  -- Side: 3 Bit Unsigned Fixed Width Integer Enum with 4 values
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.side, range, value)

  -- Is Locate Required: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.is_locate_required, range, value)

  -- Replace Rejected Is Iso: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_is_iso, range, value)

  -- Replace Rejected Is Post Only: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_is_post_only, range, value)

  -- Replace Rejected Cancel At Entry If Crossed: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_cancel_at_entry_if_crossed, range, value)

  -- Reserved 9: 9 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_9, range, value)
end

-- Dissect: Replace Rejected Bit Fields
txse_txseequities_seed_rake_v1_5.replace_rejected_bit_fields.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.replace_rejected_bit_fields.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.replace_rejected_bit_fields.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.replace_rejected_bit_fields.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_bit_fields, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.replace_rejected_bit_fields.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Replace Rejected Presence Bits: Presence bit flags for optional fields in the enclosing message.

txse_txseequities_seed_rake_v1_5.replace_rejected_presence_bits = {}

-- Size: Replace Rejected Presence Bits
txse_txseequities_seed_rake_v1_5.replace_rejected_presence_bits.size = 2

-- Parse: Replace Rejected Presence Bits
txse_txseequities_seed_rake_v1_5.replace_rejected_presence_bits.parse = TvbRange.le_uint

-- Display: Replace Rejected Presence Bits
txse_txseequities_seed_rake_v1_5.replace_rejected_presence_bits.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Has Replace Rejected Price flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Has Replace Rejected Price"
  end
  -- Is Has Replace Rejected Order Qty flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Has Replace Rejected Order Qty"
  end
  -- Is Has Replace Rejected Max Floor Qty flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Has Replace Rejected Max Floor Qty"
  end
  -- Is Has Replace Rejected Self Match Scope flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Has Replace Rejected Self Match Scope"
  end
  -- Is Has Replace Rejected Self Match Instruction flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Has Replace Rejected Self Match Instruction"
  end
  -- Is Has Replace Rejected Price Slide Instruction flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Has Replace Rejected Price Slide Instruction"
  end
  -- Is Has Replace Rejected Reference Price Target flag set?
  if bit.band(value, 0x0040) ~= 0 then
    flags[#flags + 1] = "Has Replace Rejected Reference Price Target"
  end
  -- Is Has Replace Rejected Locate Broker flag set?
  if bit.band(value, 0x0080) ~= 0 then
    flags[#flags + 1] = "Has Replace Rejected Locate Broker"
  end
  -- Is Has Replace Rejected Min Qty flag set?
  if bit.band(value, 0x0100) ~= 0 then
    flags[#flags + 1] = "Has Replace Rejected Min Qty"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Replace Rejected Presence Bits
txse_txseequities_seed_rake_v1_5.replace_rejected_presence_bits.bits = function(range, value, packet, parent)

  -- Has Replace Rejected Price: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_rejected_price, range, value)

  -- Has Replace Rejected Order Qty: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_rejected_order_qty, range, value)

  -- Has Replace Rejected Max Floor Qty: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_rejected_max_floor_qty, range, value)

  -- Has Replace Rejected Self Match Scope: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_rejected_self_match_scope, range, value)

  -- Has Replace Rejected Self Match Instruction: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_rejected_self_match_instruction, range, value)

  -- Has Replace Rejected Price Slide Instruction: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_rejected_price_slide_instruction, range, value)

  -- Has Replace Rejected Reference Price Target: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_rejected_reference_price_target, range, value)

  -- Has Replace Rejected Locate Broker: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_rejected_locate_broker, range, value)

  -- Has Replace Rejected Min Qty: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_rejected_min_qty, range, value)

  -- Reserved 7: 7 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_7, range, value)
end

-- Dissect: Replace Rejected Presence Bits
txse_txseequities_seed_rake_v1_5.replace_rejected_presence_bits.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.replace_rejected_presence_bits.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.replace_rejected_presence_bits.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.replace_rejected_presence_bits.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_presence_bits, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.replace_rejected_presence_bits.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Replace Rejected Message: The requested ReplaceOrder has been rejected.

txse_txseequities_seed_rake_v1_5.replace_rejected_message = {}

-- Calculate size of: Replace Rejected Message
txse_txseequities_seed_rake_v1_5.replace_rejected_message.size = function(buffer, offset)
  local index = 0

  index = index + txse_txseequities_seed_rake_v1_5.replace_rejected_presence_bits.size

  index = index + txse_txseequities_seed_rake_v1_5.transact_time.size

  index = index + txse_txseequities_seed_rake_v1_5.cl_ord_id.size

  index = index + txse_txseequities_seed_rake_v1_5.orig_cl_ord_id.size

  index = index + txse_txseequities_seed_rake_v1_5.replace_rejected_bit_fields.size

  index = index + txse_txseequities_seed_rake_v1_5.replace_rejected_reason.size

  local replace_rejected_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.band(replace_rejected_presence_bits, 0x0001) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.replace_rejected_price.size

  end

  local replace_rejected_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(replace_rejected_presence_bits, 0x0002), 1) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.replace_rejected_order_qty.size

  end

  local replace_rejected_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(replace_rejected_presence_bits, 0x0004), 2) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.replace_rejected_max_floor_qty.size

  end

  local replace_rejected_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(replace_rejected_presence_bits, 0x0008), 3) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.replace_rejected_self_match_scope.size

  end

  local replace_rejected_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(replace_rejected_presence_bits, 0x0010), 4) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.replace_rejected_self_match_instruction.size

  end

  local replace_rejected_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(replace_rejected_presence_bits, 0x0020), 5) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.replace_rejected_price_slide_instruction.size

  end

  local replace_rejected_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(replace_rejected_presence_bits, 0x0040), 6) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.replace_rejected_reference_price_target.size

  end

  local replace_rejected_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(replace_rejected_presence_bits, 0x0080), 7) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.replace_rejected_locate_broker.size

  end

  local replace_rejected_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(replace_rejected_presence_bits, 0x0100), 8) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.replace_rejected_min_qty.size

  end

  return index
end

-- Display: Replace Rejected Message
txse_txseequities_seed_rake_v1_5.replace_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replace Rejected Message
txse_txseequities_seed_rake_v1_5.replace_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Replace Rejected Presence Bits: Struct of 10 fields
  index, replace_rejected_presence_bits = txse_txseequities_seed_rake_v1_5.replace_rejected_presence_bits.dissect(buffer, index, packet, parent)

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_seed_rake_v1_5.transact_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Long
  index, cl_ord_id = txse_txseequities_seed_rake_v1_5.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Long
  index, orig_cl_ord_id = txse_txseequities_seed_rake_v1_5.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Replace Rejected Bit Fields: Struct of 6 fields
  index, replace_rejected_bit_fields = txse_txseequities_seed_rake_v1_5.replace_rejected_bit_fields.dissect(buffer, index, packet, parent)

  -- Replace Rejected Reason: Enum
  index, replace_rejected_reason = txse_txseequities_seed_rake_v1_5.replace_rejected_reason.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Replace Rejected Price
  local replace_rejected_price = nil

  local replace_rejected_price_exists = bit.band(replace_rejected_presence_bits, 0x0001) == 1

  if replace_rejected_price_exists then
    index, replace_rejected_price = txse_txseequities_seed_rake_v1_5.replace_rejected_price.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Replace Rejected Order Qty
  local replace_rejected_order_qty = nil

  local replace_rejected_order_qty_exists = bit.rshift(bit.band(replace_rejected_presence_bits, 0x0002), 1) == 1

  if replace_rejected_order_qty_exists then
    index, replace_rejected_order_qty = txse_txseequities_seed_rake_v1_5.replace_rejected_order_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Replace Rejected Max Floor Qty
  local replace_rejected_max_floor_qty = nil

  local replace_rejected_max_floor_qty_exists = bit.rshift(bit.band(replace_rejected_presence_bits, 0x0004), 2) == 1

  if replace_rejected_max_floor_qty_exists then
    index, replace_rejected_max_floor_qty = txse_txseequities_seed_rake_v1_5.replace_rejected_max_floor_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Replace Rejected Self Match Scope
  local replace_rejected_self_match_scope = nil

  local replace_rejected_self_match_scope_exists = bit.rshift(bit.band(replace_rejected_presence_bits, 0x0008), 3) == 1

  if replace_rejected_self_match_scope_exists then
    index, replace_rejected_self_match_scope = txse_txseequities_seed_rake_v1_5.replace_rejected_self_match_scope.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Replace Rejected Self Match Instruction
  local replace_rejected_self_match_instruction = nil

  local replace_rejected_self_match_instruction_exists = bit.rshift(bit.band(replace_rejected_presence_bits, 0x0010), 4) == 1

  if replace_rejected_self_match_instruction_exists then
    index, replace_rejected_self_match_instruction = txse_txseequities_seed_rake_v1_5.replace_rejected_self_match_instruction.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Replace Rejected Price Slide Instruction
  local replace_rejected_price_slide_instruction = nil

  local replace_rejected_price_slide_instruction_exists = bit.rshift(bit.band(replace_rejected_presence_bits, 0x0020), 5) == 1

  if replace_rejected_price_slide_instruction_exists then
    index, replace_rejected_price_slide_instruction = txse_txseequities_seed_rake_v1_5.replace_rejected_price_slide_instruction.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Replace Rejected Reference Price Target
  local replace_rejected_reference_price_target = nil

  local replace_rejected_reference_price_target_exists = bit.rshift(bit.band(replace_rejected_presence_bits, 0x0040), 6) == 1

  if replace_rejected_reference_price_target_exists then
    index, replace_rejected_reference_price_target = txse_txseequities_seed_rake_v1_5.replace_rejected_reference_price_target.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Replace Rejected Locate Broker
  local replace_rejected_locate_broker = nil

  local replace_rejected_locate_broker_exists = bit.rshift(bit.band(replace_rejected_presence_bits, 0x0080), 7) == 1

  if replace_rejected_locate_broker_exists then
    index, replace_rejected_locate_broker = txse_txseequities_seed_rake_v1_5.replace_rejected_locate_broker.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Replace Rejected Min Qty
  local replace_rejected_min_qty = nil

  local replace_rejected_min_qty_exists = bit.rshift(bit.band(replace_rejected_presence_bits, 0x0100), 8) == 1

  if replace_rejected_min_qty_exists then
    index, replace_rejected_min_qty = txse_txseequities_seed_rake_v1_5.replace_rejected_min_qty.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Replace Rejected Message
txse_txseequities_seed_rake_v1_5.replace_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_rejected_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.replace_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.replace_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.replace_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Replaced Bit Fields: Bitfield used in ReplaceOrder, OrderReplaced, and ReplaceRejected
-- messages.

txse_txseequities_seed_rake_v1_5.order_replaced_bit_fields = {}

-- Size: Order Replaced Bit Fields
txse_txseequities_seed_rake_v1_5.order_replaced_bit_fields.size = 2

-- Parse: Order Replaced Bit Fields
txse_txseequities_seed_rake_v1_5.order_replaced_bit_fields.parse = TvbRange.le_uint

-- Display: Order Replaced Bit Fields
txse_txseequities_seed_rake_v1_5.order_replaced_bit_fields.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Locate Required flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Is Locate Required"
  end
  -- Is Order Replaced Is Iso flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Order Replaced Is Iso"
  end
  -- Is Order Replaced Is Post Only flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Order Replaced Is Post Only"
  end
  -- Is Order Replaced Cancel At Entry If Crossed flag set?
  if bit.band(value, 0x0040) ~= 0 then
    flags[#flags + 1] = "Order Replaced Cancel At Entry If Crossed"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Order Replaced Bit Fields
txse_txseequities_seed_rake_v1_5.order_replaced_bit_fields.bits = function(range, value, packet, parent)

  -- Side: 3 Bit Unsigned Fixed Width Integer Enum with 4 values
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.side, range, value)

  -- Is Locate Required: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.is_locate_required, range, value)

  -- Order Replaced Is Iso: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_is_iso, range, value)

  -- Order Replaced Is Post Only: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_is_post_only, range, value)

  -- Order Replaced Cancel At Entry If Crossed: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_cancel_at_entry_if_crossed, range, value)

  -- Reserved 9: 9 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_9, range, value)
end

-- Dissect: Order Replaced Bit Fields
txse_txseequities_seed_rake_v1_5.order_replaced_bit_fields.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.order_replaced_bit_fields.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.order_replaced_bit_fields.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.order_replaced_bit_fields.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_bit_fields, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.order_replaced_bit_fields.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Order Replaced Presence Bits: Presence bit flags for optional fields in the enclosing message.

txse_txseequities_seed_rake_v1_5.order_replaced_presence_bits = {}

-- Size: Order Replaced Presence Bits
txse_txseequities_seed_rake_v1_5.order_replaced_presence_bits.size = 2

-- Parse: Order Replaced Presence Bits
txse_txseequities_seed_rake_v1_5.order_replaced_presence_bits.parse = TvbRange.le_uint

-- Display: Order Replaced Presence Bits
txse_txseequities_seed_rake_v1_5.order_replaced_presence_bits.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Has Order Replaced Price flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Has Order Replaced Price"
  end
  -- Is Has Order Replaced Order Qty flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Has Order Replaced Order Qty"
  end
  -- Is Has Order Replaced Max Floor Qty flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Has Order Replaced Max Floor Qty"
  end
  -- Is Has Order Replaced Self Match Scope flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Has Order Replaced Self Match Scope"
  end
  -- Is Has Order Replaced Self Match Instruction flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Has Order Replaced Self Match Instruction"
  end
  -- Is Has Order Replaced Price Slide Instruction flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Has Order Replaced Price Slide Instruction"
  end
  -- Is Has Order Replaced Reference Price Target flag set?
  if bit.band(value, 0x0040) ~= 0 then
    flags[#flags + 1] = "Has Order Replaced Reference Price Target"
  end
  -- Is Has Order Replaced Locate Broker flag set?
  if bit.band(value, 0x0080) ~= 0 then
    flags[#flags + 1] = "Has Order Replaced Locate Broker"
  end
  -- Is Has Order Replaced Rank Price flag set?
  if bit.band(value, 0x0100) ~= 0 then
    flags[#flags + 1] = "Has Order Replaced Rank Price"
  end
  -- Is Has Order Replaced Display Price flag set?
  if bit.band(value, 0x0200) ~= 0 then
    flags[#flags + 1] = "Has Order Replaced Display Price"
  end
  -- Is Has Order Replaced Min Qty flag set?
  if bit.band(value, 0x0400) ~= 0 then
    flags[#flags + 1] = "Has Order Replaced Min Qty"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Order Replaced Presence Bits
txse_txseequities_seed_rake_v1_5.order_replaced_presence_bits.bits = function(range, value, packet, parent)

  -- Has Order Replaced Price: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_order_replaced_price, range, value)

  -- Has Order Replaced Order Qty: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_order_replaced_order_qty, range, value)

  -- Has Order Replaced Max Floor Qty: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_order_replaced_max_floor_qty, range, value)

  -- Has Order Replaced Self Match Scope: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_order_replaced_self_match_scope, range, value)

  -- Has Order Replaced Self Match Instruction: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_order_replaced_self_match_instruction, range, value)

  -- Has Order Replaced Price Slide Instruction: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_order_replaced_price_slide_instruction, range, value)

  -- Has Order Replaced Reference Price Target: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_order_replaced_reference_price_target, range, value)

  -- Has Order Replaced Locate Broker: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_order_replaced_locate_broker, range, value)

  -- Has Order Replaced Rank Price: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_order_replaced_rank_price, range, value)

  -- Has Order Replaced Display Price: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_order_replaced_display_price, range, value)

  -- Has Order Replaced Min Qty: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_order_replaced_min_qty, range, value)

  -- Reserved 5: 5 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_5, range, value)
end

-- Dissect: Order Replaced Presence Bits
txse_txseequities_seed_rake_v1_5.order_replaced_presence_bits.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.order_replaced_presence_bits.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.order_replaced_presence_bits.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.order_replaced_presence_bits.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_presence_bits, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.order_replaced_presence_bits.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Order Replaced Message: Replace an existing order with a new order.

txse_txseequities_seed_rake_v1_5.order_replaced_message = {}

-- Calculate size of: Order Replaced Message
txse_txseequities_seed_rake_v1_5.order_replaced_message.size = function(buffer, offset)
  local index = 0

  index = index + txse_txseequities_seed_rake_v1_5.order_replaced_presence_bits.size

  index = index + txse_txseequities_seed_rake_v1_5.transact_time.size

  index = index + txse_txseequities_seed_rake_v1_5.order_id.size

  index = index + txse_txseequities_seed_rake_v1_5.cl_ord_id.size

  index = index + txse_txseequities_seed_rake_v1_5.orig_cl_ord_id.size

  index = index + txse_txseequities_seed_rake_v1_5.order_replaced_bit_fields.size

  index = index + txse_txseequities_seed_rake_v1_5.leaves_qty.size

  local order_replaced_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.band(order_replaced_presence_bits, 0x0001) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.order_replaced_price.size

  end

  local order_replaced_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(order_replaced_presence_bits, 0x0002), 1) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.order_replaced_order_qty.size

  end

  local order_replaced_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(order_replaced_presence_bits, 0x0004), 2) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.order_replaced_max_floor_qty.size

  end

  local order_replaced_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(order_replaced_presence_bits, 0x0008), 3) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.order_replaced_self_match_scope.size

  end

  local order_replaced_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(order_replaced_presence_bits, 0x0010), 4) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.order_replaced_self_match_instruction.size

  end

  local order_replaced_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(order_replaced_presence_bits, 0x0020), 5) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.order_replaced_price_slide_instruction.size

  end

  local order_replaced_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(order_replaced_presence_bits, 0x0040), 6) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.order_replaced_reference_price_target.size

  end

  local order_replaced_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(order_replaced_presence_bits, 0x0080), 7) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.order_replaced_locate_broker.size

  end

  local order_replaced_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(order_replaced_presence_bits, 0x0100), 8) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.order_replaced_rank_price.size

  end

  local order_replaced_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(order_replaced_presence_bits, 0x0200), 9) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.order_replaced_display_price.size

  end

  local order_replaced_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(order_replaced_presence_bits, 0x0400), 10) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.order_replaced_min_qty.size

  end

  return index
end

-- Display: Order Replaced Message
txse_txseequities_seed_rake_v1_5.order_replaced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Replaced Message
txse_txseequities_seed_rake_v1_5.order_replaced_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Replaced Presence Bits: Struct of 12 fields
  index, order_replaced_presence_bits = txse_txseequities_seed_rake_v1_5.order_replaced_presence_bits.dissect(buffer, index, packet, parent)

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_seed_rake_v1_5.transact_time.dissect(buffer, index, packet, parent)

  -- Order Id: Long
  index, order_id = txse_txseequities_seed_rake_v1_5.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Long
  index, cl_ord_id = txse_txseequities_seed_rake_v1_5.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Long
  index, orig_cl_ord_id = txse_txseequities_seed_rake_v1_5.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Replaced Bit Fields: Struct of 6 fields
  index, order_replaced_bit_fields = txse_txseequities_seed_rake_v1_5.order_replaced_bit_fields.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Int
  index, leaves_qty = txse_txseequities_seed_rake_v1_5.leaves_qty.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Order Replaced Price
  local order_replaced_price = nil

  local order_replaced_price_exists = bit.band(order_replaced_presence_bits, 0x0001) == 1

  if order_replaced_price_exists then
    index, order_replaced_price = txse_txseequities_seed_rake_v1_5.order_replaced_price.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Order Replaced Order Qty
  local order_replaced_order_qty = nil

  local order_replaced_order_qty_exists = bit.rshift(bit.band(order_replaced_presence_bits, 0x0002), 1) == 1

  if order_replaced_order_qty_exists then
    index, order_replaced_order_qty = txse_txseequities_seed_rake_v1_5.order_replaced_order_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Order Replaced Max Floor Qty
  local order_replaced_max_floor_qty = nil

  local order_replaced_max_floor_qty_exists = bit.rshift(bit.band(order_replaced_presence_bits, 0x0004), 2) == 1

  if order_replaced_max_floor_qty_exists then
    index, order_replaced_max_floor_qty = txse_txseequities_seed_rake_v1_5.order_replaced_max_floor_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Order Replaced Self Match Scope
  local order_replaced_self_match_scope = nil

  local order_replaced_self_match_scope_exists = bit.rshift(bit.band(order_replaced_presence_bits, 0x0008), 3) == 1

  if order_replaced_self_match_scope_exists then
    index, order_replaced_self_match_scope = txse_txseequities_seed_rake_v1_5.order_replaced_self_match_scope.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Order Replaced Self Match Instruction
  local order_replaced_self_match_instruction = nil

  local order_replaced_self_match_instruction_exists = bit.rshift(bit.band(order_replaced_presence_bits, 0x0010), 4) == 1

  if order_replaced_self_match_instruction_exists then
    index, order_replaced_self_match_instruction = txse_txseequities_seed_rake_v1_5.order_replaced_self_match_instruction.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Order Replaced Price Slide Instruction
  local order_replaced_price_slide_instruction = nil

  local order_replaced_price_slide_instruction_exists = bit.rshift(bit.band(order_replaced_presence_bits, 0x0020), 5) == 1

  if order_replaced_price_slide_instruction_exists then
    index, order_replaced_price_slide_instruction = txse_txseequities_seed_rake_v1_5.order_replaced_price_slide_instruction.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Order Replaced Reference Price Target
  local order_replaced_reference_price_target = nil

  local order_replaced_reference_price_target_exists = bit.rshift(bit.band(order_replaced_presence_bits, 0x0040), 6) == 1

  if order_replaced_reference_price_target_exists then
    index, order_replaced_reference_price_target = txse_txseequities_seed_rake_v1_5.order_replaced_reference_price_target.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Order Replaced Locate Broker
  local order_replaced_locate_broker = nil

  local order_replaced_locate_broker_exists = bit.rshift(bit.band(order_replaced_presence_bits, 0x0080), 7) == 1

  if order_replaced_locate_broker_exists then
    index, order_replaced_locate_broker = txse_txseequities_seed_rake_v1_5.order_replaced_locate_broker.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Order Replaced Rank Price
  local order_replaced_rank_price = nil

  local order_replaced_rank_price_exists = bit.rshift(bit.band(order_replaced_presence_bits, 0x0100), 8) == 1

  if order_replaced_rank_price_exists then
    index, order_replaced_rank_price = txse_txseequities_seed_rake_v1_5.order_replaced_rank_price.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Order Replaced Display Price
  local order_replaced_display_price = nil

  local order_replaced_display_price_exists = bit.rshift(bit.band(order_replaced_presence_bits, 0x0200), 9) == 1

  if order_replaced_display_price_exists then
    index, order_replaced_display_price = txse_txseequities_seed_rake_v1_5.order_replaced_display_price.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Order Replaced Min Qty
  local order_replaced_min_qty = nil

  local order_replaced_min_qty_exists = bit.rshift(bit.band(order_replaced_presence_bits, 0x0400), 10) == 1

  if order_replaced_min_qty_exists then
    index, order_replaced_min_qty = txse_txseequities_seed_rake_v1_5.order_replaced_min_qty.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Order Replaced Message
txse_txseequities_seed_rake_v1_5.order_replaced_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_replaced_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.order_replaced_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.order_replaced_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.order_replaced_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Modify Rejected Bit Fields: Bitfield used in ModifyOrder, OrderModified, and ModifyRejected
-- messages.

txse_txseequities_seed_rake_v1_5.modify_rejected_bit_fields = {}

-- Size: Modify Rejected Bit Fields
txse_txseequities_seed_rake_v1_5.modify_rejected_bit_fields.size = 1

-- Parse: Modify Rejected Bit Fields
txse_txseequities_seed_rake_v1_5.modify_rejected_bit_fields.parse = TvbRange.le_uint

-- Display: Modify Rejected Bit Fields
txse_txseequities_seed_rake_v1_5.modify_rejected_bit_fields.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Locate Required flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Is Locate Required"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Modify Rejected Bit Fields
txse_txseequities_seed_rake_v1_5.modify_rejected_bit_fields.bits = function(range, value, packet, parent)

  -- Side: 3 Bit Unsigned Fixed Width Integer Enum with 4 values
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.side, range, value)

  -- Is Locate Required: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.is_locate_required, range, value)

  -- Reserved 4: 4 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_4, range, value)
end

-- Dissect: Modify Rejected Bit Fields
txse_txseequities_seed_rake_v1_5.modify_rejected_bit_fields.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.modify_rejected_bit_fields.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.modify_rejected_bit_fields.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.modify_rejected_bit_fields.display(range, value, packet, parent)
  local element = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.modify_rejected_bit_fields, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.modify_rejected_bit_fields.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Modify Rejected Presence Bits: Presence bit flags for optional fields in the enclosing message.

txse_txseequities_seed_rake_v1_5.modify_rejected_presence_bits = {}

-- Size: Modify Rejected Presence Bits
txse_txseequities_seed_rake_v1_5.modify_rejected_presence_bits.size = 1

-- Parse: Modify Rejected Presence Bits
txse_txseequities_seed_rake_v1_5.modify_rejected_presence_bits.parse = TvbRange.le_uint

-- Display: Modify Rejected Presence Bits
txse_txseequities_seed_rake_v1_5.modify_rejected_presence_bits.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Has Modify Rejected Order Qty flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Has Modify Rejected Order Qty"
  end
  -- Is Has Modify Rejected Bit Fields flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Has Modify Rejected Bit Fields"
  end
  -- Is Has Modify Rejected Locate Broker flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Has Modify Rejected Locate Broker"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Modify Rejected Presence Bits
txse_txseequities_seed_rake_v1_5.modify_rejected_presence_bits.bits = function(range, value, packet, parent)

  -- Has Modify Rejected Order Qty: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_modify_rejected_order_qty, range, value)

  -- Has Modify Rejected Bit Fields: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_modify_rejected_bit_fields, range, value)

  -- Has Modify Rejected Locate Broker: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_modify_rejected_locate_broker, range, value)

  -- Reserved 5: 5 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_5, range, value)
end

-- Dissect: Modify Rejected Presence Bits
txse_txseequities_seed_rake_v1_5.modify_rejected_presence_bits.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.modify_rejected_presence_bits.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.modify_rejected_presence_bits.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.modify_rejected_presence_bits.display(range, value, packet, parent)
  local element = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.modify_rejected_presence_bits, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.modify_rejected_presence_bits.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Modify Rejected Message: The requested ModifyOrder has been rejected.

txse_txseequities_seed_rake_v1_5.modify_rejected_message = {}

-- Calculate size of: Modify Rejected Message
txse_txseequities_seed_rake_v1_5.modify_rejected_message.size = function(buffer, offset)
  local index = 0

  index = index + txse_txseequities_seed_rake_v1_5.modify_rejected_presence_bits.size

  index = index + txse_txseequities_seed_rake_v1_5.transact_time.size

  index = index + txse_txseequities_seed_rake_v1_5.cl_ord_id.size

  index = index + txse_txseequities_seed_rake_v1_5.orig_cl_ord_id.size

  index = index + txse_txseequities_seed_rake_v1_5.modify_rejected_reason.size

  local modify_rejected_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.band(modify_rejected_presence_bits, 0x01) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.modify_rejected_order_qty.size

  end

  local modify_rejected_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(modify_rejected_presence_bits, 0x02), 1) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.modify_rejected_bit_fields.size

  end

  local modify_rejected_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(modify_rejected_presence_bits, 0x04), 2) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.modify_rejected_locate_broker.size

  end

  return index
end

-- Display: Modify Rejected Message
txse_txseequities_seed_rake_v1_5.modify_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Rejected Message
txse_txseequities_seed_rake_v1_5.modify_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Modify Rejected Presence Bits: Struct of 4 fields
  index, modify_rejected_presence_bits = txse_txseequities_seed_rake_v1_5.modify_rejected_presence_bits.dissect(buffer, index, packet, parent)

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_seed_rake_v1_5.transact_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Long
  index, cl_ord_id = txse_txseequities_seed_rake_v1_5.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Long
  index, orig_cl_ord_id = txse_txseequities_seed_rake_v1_5.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Modify Rejected Reason: Enum
  index, modify_rejected_reason = txse_txseequities_seed_rake_v1_5.modify_rejected_reason.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Modify Rejected Order Qty
  local modify_rejected_order_qty = nil

  local modify_rejected_order_qty_exists = bit.band(modify_rejected_presence_bits, 0x01) == 1

  if modify_rejected_order_qty_exists then
    index, modify_rejected_order_qty = txse_txseequities_seed_rake_v1_5.modify_rejected_order_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Modify Rejected Bit Fields
  local modify_rejected_bit_fields = nil

  local modify_rejected_bit_fields_exists = bit.rshift(bit.band(modify_rejected_presence_bits, 0x02), 1) == 1

  if modify_rejected_bit_fields_exists then

    -- Modify Rejected Bit Fields: Struct of 3 fields
    index, modify_rejected_bit_fields = txse_txseequities_seed_rake_v1_5.modify_rejected_bit_fields.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Modify Rejected Locate Broker
  local modify_rejected_locate_broker = nil

  local modify_rejected_locate_broker_exists = bit.rshift(bit.band(modify_rejected_presence_bits, 0x04), 2) == 1

  if modify_rejected_locate_broker_exists then
    index, modify_rejected_locate_broker = txse_txseequities_seed_rake_v1_5.modify_rejected_locate_broker.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Modify Rejected Message
txse_txseequities_seed_rake_v1_5.modify_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.modify_rejected_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.modify_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.modify_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.modify_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Modified Bit Fields: Bitfield used in ModifyOrder, OrderModified, and ModifyRejected
-- messages.

txse_txseequities_seed_rake_v1_5.order_modified_bit_fields = {}

-- Size: Order Modified Bit Fields
txse_txseequities_seed_rake_v1_5.order_modified_bit_fields.size = 1

-- Parse: Order Modified Bit Fields
txse_txseequities_seed_rake_v1_5.order_modified_bit_fields.parse = TvbRange.le_uint

-- Display: Order Modified Bit Fields
txse_txseequities_seed_rake_v1_5.order_modified_bit_fields.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Locate Required flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Is Locate Required"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Order Modified Bit Fields
txse_txseequities_seed_rake_v1_5.order_modified_bit_fields.bits = function(range, value, packet, parent)

  -- Side: 3 Bit Unsigned Fixed Width Integer Enum with 4 values
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.side, range, value)

  -- Is Locate Required: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.is_locate_required, range, value)

  -- Reserved 4: 4 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_4, range, value)
end

-- Dissect: Order Modified Bit Fields
txse_txseequities_seed_rake_v1_5.order_modified_bit_fields.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.order_modified_bit_fields.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.order_modified_bit_fields.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.order_modified_bit_fields.display(range, value, packet, parent)
  local element = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_modified_bit_fields, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.order_modified_bit_fields.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Order Modified Presence Bits: Presence bit flags for optional fields in the enclosing message.

txse_txseequities_seed_rake_v1_5.order_modified_presence_bits = {}

-- Size: Order Modified Presence Bits
txse_txseequities_seed_rake_v1_5.order_modified_presence_bits.size = 1

-- Parse: Order Modified Presence Bits
txse_txseequities_seed_rake_v1_5.order_modified_presence_bits.parse = TvbRange.le_uint

-- Display: Order Modified Presence Bits
txse_txseequities_seed_rake_v1_5.order_modified_presence_bits.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Has Order Modified Order Qty flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Has Order Modified Order Qty"
  end
  -- Is Has Order Modified Bit Fields flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Has Order Modified Bit Fields"
  end
  -- Is Has Order Modified Locate Broker flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Has Order Modified Locate Broker"
  end
  -- Is Has Order Modified Min Qty flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Has Order Modified Min Qty"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Order Modified Presence Bits
txse_txseequities_seed_rake_v1_5.order_modified_presence_bits.bits = function(range, value, packet, parent)

  -- Has Order Modified Order Qty: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_order_modified_order_qty, range, value)

  -- Has Order Modified Bit Fields: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_order_modified_bit_fields, range, value)

  -- Has Order Modified Locate Broker: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_order_modified_locate_broker, range, value)

  -- Has Order Modified Min Qty: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_order_modified_min_qty, range, value)

  -- Reserved 4: 4 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_4, range, value)
end

-- Dissect: Order Modified Presence Bits
txse_txseequities_seed_rake_v1_5.order_modified_presence_bits.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.order_modified_presence_bits.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.order_modified_presence_bits.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.order_modified_presence_bits.display(range, value, packet, parent)
  local element = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_modified_presence_bits, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.order_modified_presence_bits.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Order Modified Message: An order has been modified.

txse_txseequities_seed_rake_v1_5.order_modified_message = {}

-- Calculate size of: Order Modified Message
txse_txseequities_seed_rake_v1_5.order_modified_message.size = function(buffer, offset)
  local index = 0

  index = index + txse_txseequities_seed_rake_v1_5.order_modified_presence_bits.size

  index = index + txse_txseequities_seed_rake_v1_5.transact_time.size

  index = index + txse_txseequities_seed_rake_v1_5.order_id.size

  index = index + txse_txseequities_seed_rake_v1_5.cl_ord_id.size

  index = index + txse_txseequities_seed_rake_v1_5.orig_cl_ord_id.size

  index = index + txse_txseequities_seed_rake_v1_5.leaves_qty.size

  local order_modified_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.band(order_modified_presence_bits, 0x01) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.order_modified_order_qty.size

  end

  local order_modified_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(order_modified_presence_bits, 0x02), 1) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.order_modified_bit_fields.size

  end

  local order_modified_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(order_modified_presence_bits, 0x04), 2) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.order_modified_locate_broker.size

  end

  local order_modified_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(order_modified_presence_bits, 0x08), 3) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.order_modified_min_qty.size

  end

  return index
end

-- Display: Order Modified Message
txse_txseequities_seed_rake_v1_5.order_modified_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modified Message
txse_txseequities_seed_rake_v1_5.order_modified_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Modified Presence Bits: Struct of 5 fields
  index, order_modified_presence_bits = txse_txseequities_seed_rake_v1_5.order_modified_presence_bits.dissect(buffer, index, packet, parent)

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_seed_rake_v1_5.transact_time.dissect(buffer, index, packet, parent)

  -- Order Id: Long
  index, order_id = txse_txseequities_seed_rake_v1_5.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Long
  index, cl_ord_id = txse_txseequities_seed_rake_v1_5.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Long
  index, orig_cl_ord_id = txse_txseequities_seed_rake_v1_5.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Int
  index, leaves_qty = txse_txseequities_seed_rake_v1_5.leaves_qty.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Order Modified Order Qty
  local order_modified_order_qty = nil

  local order_modified_order_qty_exists = bit.band(order_modified_presence_bits, 0x01) == 1

  if order_modified_order_qty_exists then
    index, order_modified_order_qty = txse_txseequities_seed_rake_v1_5.order_modified_order_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Order Modified Bit Fields
  local order_modified_bit_fields = nil

  local order_modified_bit_fields_exists = bit.rshift(bit.band(order_modified_presence_bits, 0x02), 1) == 1

  if order_modified_bit_fields_exists then

    -- Order Modified Bit Fields: Struct of 3 fields
    index, order_modified_bit_fields = txse_txseequities_seed_rake_v1_5.order_modified_bit_fields.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Order Modified Locate Broker
  local order_modified_locate_broker = nil

  local order_modified_locate_broker_exists = bit.rshift(bit.band(order_modified_presence_bits, 0x04), 2) == 1

  if order_modified_locate_broker_exists then
    index, order_modified_locate_broker = txse_txseequities_seed_rake_v1_5.order_modified_locate_broker.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Order Modified Min Qty
  local order_modified_min_qty = nil

  local order_modified_min_qty_exists = bit.rshift(bit.band(order_modified_presence_bits, 0x08), 3) == 1

  if order_modified_min_qty_exists then
    index, order_modified_min_qty = txse_txseequities_seed_rake_v1_5.order_modified_min_qty.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Order Modified Message
txse_txseequities_seed_rake_v1_5.order_modified_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_modified_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.order_modified_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.order_modified_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.order_modified_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cancel Rejected Message: The requested CancelOrder has been rejected.

txse_txseequities_seed_rake_v1_5.cancel_rejected_message = {}

-- Size: Cancel Rejected Message
txse_txseequities_seed_rake_v1_5.cancel_rejected_message.size =
  txse_txseequities_seed_rake_v1_5.transact_time.size + 
  txse_txseequities_seed_rake_v1_5.orig_cl_ord_id.size + 
  txse_txseequities_seed_rake_v1_5.cancel_rejected_reason.size

-- Display: Cancel Rejected Message
txse_txseequities_seed_rake_v1_5.cancel_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Rejected Message
txse_txseequities_seed_rake_v1_5.cancel_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_seed_rake_v1_5.transact_time.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Long
  index, orig_cl_ord_id = txse_txseequities_seed_rake_v1_5.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Cancel Rejected Reason: Enum
  index, cancel_rejected_reason = txse_txseequities_seed_rake_v1_5.cancel_rejected_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Rejected Message
txse_txseequities_seed_rake_v1_5.cancel_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.cancel_rejected_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.cancel_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.cancel_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.cancel_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Canceled Message: This order has been canceled. No shares are left on the Exchange. The
-- Member will receive this message in response to a CancelOrder message, as well as unsolicited
-- messages from the Exchange for various reasons.

txse_txseequities_seed_rake_v1_5.order_canceled_message = {}

-- Size: Order Canceled Message
txse_txseequities_seed_rake_v1_5.order_canceled_message.size =
  txse_txseequities_seed_rake_v1_5.transact_time.size + 
  txse_txseequities_seed_rake_v1_5.order_id.size + 
  txse_txseequities_seed_rake_v1_5.orig_cl_ord_id.size + 
  txse_txseequities_seed_rake_v1_5.cancel_reason.size

-- Display: Order Canceled Message
txse_txseequities_seed_rake_v1_5.order_canceled_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Canceled Message
txse_txseequities_seed_rake_v1_5.order_canceled_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_seed_rake_v1_5.transact_time.dissect(buffer, index, packet, parent)

  -- Order Id: Long
  index, order_id = txse_txseequities_seed_rake_v1_5.order_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Long
  index, orig_cl_ord_id = txse_txseequities_seed_rake_v1_5.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Cancel Reason: Enum
  index, cancel_reason = txse_txseequities_seed_rake_v1_5.cancel_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Canceled Message
txse_txseequities_seed_rake_v1_5.order_canceled_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_canceled_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.order_canceled_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.order_canceled_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.order_canceled_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Order Rejected Bit Fields: Bitfield used in MarketOrder, MarketOrderAccepted, and
-- MarketOrderRejected messages.

txse_txseequities_seed_rake_v1_5.market_order_rejected_bit_fields = {}

-- Size: Market Order Rejected Bit Fields
txse_txseequities_seed_rake_v1_5.market_order_rejected_bit_fields.size = 2

-- Parse: Market Order Rejected Bit Fields
txse_txseequities_seed_rake_v1_5.market_order_rejected_bit_fields.parse = TvbRange.le_uint

-- Display: Market Order Rejected Bit Fields
txse_txseequities_seed_rake_v1_5.market_order_rejected_bit_fields.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Locate Required flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Is Locate Required"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Market Order Rejected Bit Fields
txse_txseequities_seed_rake_v1_5.market_order_rejected_bit_fields.bits = function(range, value, packet, parent)

  -- Side: 3 Bit Unsigned Fixed Width Integer Enum with 4 values
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.side, range, value)

  -- Is Locate Required: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.is_locate_required, range, value)

  -- Time In Force: 4 Bit Unsigned Fixed Width Integer Enum with 7 values
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.time_in_force, range, value)

  -- Order Capacity: 3 Bit Unsigned Fixed Width Integer Enum with 3 values
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_capacity, range, value)

  -- Reserved 5: 5 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_5, range, value)
end

-- Dissect: Market Order Rejected Bit Fields
txse_txseequities_seed_rake_v1_5.market_order_rejected_bit_fields.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.market_order_rejected_bit_fields.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.market_order_rejected_bit_fields.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.market_order_rejected_bit_fields.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_rejected_bit_fields, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.market_order_rejected_bit_fields.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Market Order Rejected Presence Bits: Presence bit flags for optional fields in the enclosing
-- message.

txse_txseequities_seed_rake_v1_5.market_order_rejected_presence_bits = {}

-- Size: Market Order Rejected Presence Bits
txse_txseequities_seed_rake_v1_5.market_order_rejected_presence_bits.size = 2

-- Parse: Market Order Rejected Presence Bits
txse_txseequities_seed_rake_v1_5.market_order_rejected_presence_bits.parse = TvbRange.le_uint

-- Display: Market Order Rejected Presence Bits
txse_txseequities_seed_rake_v1_5.market_order_rejected_presence_bits.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Has Market Order Rejected Self Match Scope flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Has Market Order Rejected Self Match Scope"
  end
  -- Is Has Market Order Rejected Self Match Instruction flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Has Market Order Rejected Self Match Instruction"
  end
  -- Is Has Market Order Rejected User Data flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Has Market Order Rejected User Data"
  end
  -- Is Has Market Order Rejected Mpid flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Has Market Order Rejected Mpid"
  end
  -- Is Has Market Order Rejected Member Group flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Has Market Order Rejected Member Group"
  end
  -- Is Has Market Order Rejected Locate Broker flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Has Market Order Rejected Locate Broker"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Market Order Rejected Presence Bits
txse_txseequities_seed_rake_v1_5.market_order_rejected_presence_bits.bits = function(range, value, packet, parent)

  -- Has Market Order Rejected Self Match Scope: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_rejected_self_match_scope, range, value)

  -- Has Market Order Rejected Self Match Instruction: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_rejected_self_match_instruction, range, value)

  -- Has Market Order Rejected User Data: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_rejected_user_data, range, value)

  -- Has Market Order Rejected Mpid: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_rejected_mpid, range, value)

  -- Has Market Order Rejected Member Group: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_rejected_member_group, range, value)

  -- Has Market Order Rejected Locate Broker: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_rejected_locate_broker, range, value)

  -- Reserved 10: 10 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_10, range, value)
end

-- Dissect: Market Order Rejected Presence Bits
txse_txseequities_seed_rake_v1_5.market_order_rejected_presence_bits.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.market_order_rejected_presence_bits.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.market_order_rejected_presence_bits.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.market_order_rejected_presence_bits.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_rejected_presence_bits, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.market_order_rejected_presence_bits.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Market Order Rejected Message: The submitted market order has been rejected by the Exchange.

txse_txseequities_seed_rake_v1_5.market_order_rejected_message = {}

-- Calculate size of: Market Order Rejected Message
txse_txseequities_seed_rake_v1_5.market_order_rejected_message.size = function(buffer, offset)
  local index = 0

  index = index + txse_txseequities_seed_rake_v1_5.market_order_rejected_presence_bits.size

  index = index + txse_txseequities_seed_rake_v1_5.transact_time.size

  index = index + txse_txseequities_seed_rake_v1_5.cl_ord_id.size

  index = index + txse_txseequities_seed_rake_v1_5.order_qty.size

  index = index + txse_txseequities_seed_rake_v1_5.market_order_rejected_bit_fields.size

  index = index + txse_txseequities_seed_rake_v1_5.symbol_id.size

  index = index + txse_txseequities_seed_rake_v1_5.market_order_rejected_reason.size

  local market_order_rejected_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.band(market_order_rejected_presence_bits, 0x0001) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.market_order_rejected_self_match_scope.size

  end

  local market_order_rejected_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(market_order_rejected_presence_bits, 0x0002), 1) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.market_order_rejected_self_match_instruction.size

  end

  local market_order_rejected_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(market_order_rejected_presence_bits, 0x0004), 2) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.market_order_rejected_user_data.size

  end

  local market_order_rejected_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(market_order_rejected_presence_bits, 0x0008), 3) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.market_order_rejected_mpid.size

  end

  local market_order_rejected_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(market_order_rejected_presence_bits, 0x0010), 4) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.market_order_rejected_member_group.size

  end

  local market_order_rejected_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(market_order_rejected_presence_bits, 0x0020), 5) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.market_order_rejected_locate_broker.size

  end

  return index
end

-- Display: Market Order Rejected Message
txse_txseequities_seed_rake_v1_5.market_order_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Order Rejected Message
txse_txseequities_seed_rake_v1_5.market_order_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Order Rejected Presence Bits: Struct of 7 fields
  index, market_order_rejected_presence_bits = txse_txseequities_seed_rake_v1_5.market_order_rejected_presence_bits.dissect(buffer, index, packet, parent)

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_seed_rake_v1_5.transact_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Long
  index, cl_ord_id = txse_txseequities_seed_rake_v1_5.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Qty: Int
  index, order_qty = txse_txseequities_seed_rake_v1_5.order_qty.dissect(buffer, index, packet, parent)

  -- Market Order Rejected Bit Fields: Struct of 5 fields
  index, market_order_rejected_bit_fields = txse_txseequities_seed_rake_v1_5.market_order_rejected_bit_fields.dissect(buffer, index, packet, parent)

  -- Symbol Id: Short
  index, symbol_id = txse_txseequities_seed_rake_v1_5.symbol_id.dissect(buffer, index, packet, parent)

  -- Market Order Rejected Reason: Enum
  index, market_order_rejected_reason = txse_txseequities_seed_rake_v1_5.market_order_rejected_reason.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Market Order Rejected Self Match Scope
  local market_order_rejected_self_match_scope = nil

  local market_order_rejected_self_match_scope_exists = bit.band(market_order_rejected_presence_bits, 0x0001) == 1

  if market_order_rejected_self_match_scope_exists then
    index, market_order_rejected_self_match_scope = txse_txseequities_seed_rake_v1_5.market_order_rejected_self_match_scope.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Market Order Rejected Self Match Instruction
  local market_order_rejected_self_match_instruction = nil

  local market_order_rejected_self_match_instruction_exists = bit.rshift(bit.band(market_order_rejected_presence_bits, 0x0002), 1) == 1

  if market_order_rejected_self_match_instruction_exists then
    index, market_order_rejected_self_match_instruction = txse_txseequities_seed_rake_v1_5.market_order_rejected_self_match_instruction.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Market Order Rejected User Data
  local market_order_rejected_user_data = nil

  local market_order_rejected_user_data_exists = bit.rshift(bit.band(market_order_rejected_presence_bits, 0x0004), 2) == 1

  if market_order_rejected_user_data_exists then
    index, market_order_rejected_user_data = txse_txseequities_seed_rake_v1_5.market_order_rejected_user_data.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Market Order Rejected Mpid
  local market_order_rejected_mpid = nil

  local market_order_rejected_mpid_exists = bit.rshift(bit.band(market_order_rejected_presence_bits, 0x0008), 3) == 1

  if market_order_rejected_mpid_exists then
    index, market_order_rejected_mpid = txse_txseequities_seed_rake_v1_5.market_order_rejected_mpid.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Market Order Rejected Member Group
  local market_order_rejected_member_group = nil

  local market_order_rejected_member_group_exists = bit.rshift(bit.band(market_order_rejected_presence_bits, 0x0010), 4) == 1

  if market_order_rejected_member_group_exists then
    index, market_order_rejected_member_group = txse_txseequities_seed_rake_v1_5.market_order_rejected_member_group.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Market Order Rejected Locate Broker
  local market_order_rejected_locate_broker = nil

  local market_order_rejected_locate_broker_exists = bit.rshift(bit.band(market_order_rejected_presence_bits, 0x0020), 5) == 1

  if market_order_rejected_locate_broker_exists then
    index, market_order_rejected_locate_broker = txse_txseequities_seed_rake_v1_5.market_order_rejected_locate_broker.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Market Order Rejected Message
txse_txseequities_seed_rake_v1_5.market_order_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_rejected_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.market_order_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.market_order_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.market_order_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Order Accepted Bit Fields: Bitfield used in MarketOrder, MarketOrderAccepted, and
-- MarketOrderRejected messages.

txse_txseequities_seed_rake_v1_5.market_order_accepted_bit_fields = {}

-- Size: Market Order Accepted Bit Fields
txse_txseequities_seed_rake_v1_5.market_order_accepted_bit_fields.size = 2

-- Parse: Market Order Accepted Bit Fields
txse_txseequities_seed_rake_v1_5.market_order_accepted_bit_fields.parse = TvbRange.le_uint

-- Display: Market Order Accepted Bit Fields
txse_txseequities_seed_rake_v1_5.market_order_accepted_bit_fields.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Locate Required flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Is Locate Required"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Market Order Accepted Bit Fields
txse_txseequities_seed_rake_v1_5.market_order_accepted_bit_fields.bits = function(range, value, packet, parent)

  -- Side: 3 Bit Unsigned Fixed Width Integer Enum with 4 values
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.side, range, value)

  -- Is Locate Required: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.is_locate_required, range, value)

  -- Time In Force: 4 Bit Unsigned Fixed Width Integer Enum with 7 values
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.time_in_force, range, value)

  -- Order Capacity: 3 Bit Unsigned Fixed Width Integer Enum with 3 values
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_capacity, range, value)

  -- Reserved 5: 5 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_5, range, value)
end

-- Dissect: Market Order Accepted Bit Fields
txse_txseequities_seed_rake_v1_5.market_order_accepted_bit_fields.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.market_order_accepted_bit_fields.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.market_order_accepted_bit_fields.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.market_order_accepted_bit_fields.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_accepted_bit_fields, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.market_order_accepted_bit_fields.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Market Order Accepted Presence Bits: Presence bit flags for optional fields in the enclosing
-- message.

txse_txseequities_seed_rake_v1_5.market_order_accepted_presence_bits = {}

-- Size: Market Order Accepted Presence Bits
txse_txseequities_seed_rake_v1_5.market_order_accepted_presence_bits.size = 2

-- Parse: Market Order Accepted Presence Bits
txse_txseequities_seed_rake_v1_5.market_order_accepted_presence_bits.parse = TvbRange.le_uint

-- Display: Market Order Accepted Presence Bits
txse_txseequities_seed_rake_v1_5.market_order_accepted_presence_bits.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Has Market Order Accepted Self Match Scope flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Has Market Order Accepted Self Match Scope"
  end
  -- Is Has Market Order Accepted Self Match Instruction flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Has Market Order Accepted Self Match Instruction"
  end
  -- Is Has Market Order Accepted User Data flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Has Market Order Accepted User Data"
  end
  -- Is Has Market Order Accepted Mpid flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Has Market Order Accepted Mpid"
  end
  -- Is Has Market Order Accepted Member Group flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Has Market Order Accepted Member Group"
  end
  -- Is Has Market Order Accepted Locate Broker flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Has Market Order Accepted Locate Broker"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Market Order Accepted Presence Bits
txse_txseequities_seed_rake_v1_5.market_order_accepted_presence_bits.bits = function(range, value, packet, parent)

  -- Has Market Order Accepted Self Match Scope: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_accepted_self_match_scope, range, value)

  -- Has Market Order Accepted Self Match Instruction: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_accepted_self_match_instruction, range, value)

  -- Has Market Order Accepted User Data: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_accepted_user_data, range, value)

  -- Has Market Order Accepted Mpid: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_accepted_mpid, range, value)

  -- Has Market Order Accepted Member Group: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_accepted_member_group, range, value)

  -- Has Market Order Accepted Locate Broker: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_accepted_locate_broker, range, value)

  -- Reserved 10: 10 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_10, range, value)
end

-- Dissect: Market Order Accepted Presence Bits
txse_txseequities_seed_rake_v1_5.market_order_accepted_presence_bits.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.market_order_accepted_presence_bits.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.market_order_accepted_presence_bits.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.market_order_accepted_presence_bits.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_accepted_presence_bits, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.market_order_accepted_presence_bits.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Market Order Accepted Message: Acknowledges acceptance of a submitted MarketOrder.

txse_txseequities_seed_rake_v1_5.market_order_accepted_message = {}

-- Calculate size of: Market Order Accepted Message
txse_txseequities_seed_rake_v1_5.market_order_accepted_message.size = function(buffer, offset)
  local index = 0

  index = index + txse_txseequities_seed_rake_v1_5.market_order_accepted_presence_bits.size

  index = index + txse_txseequities_seed_rake_v1_5.transact_time.size

  index = index + txse_txseequities_seed_rake_v1_5.order_id.size

  index = index + txse_txseequities_seed_rake_v1_5.cl_ord_id.size

  index = index + txse_txseequities_seed_rake_v1_5.order_qty.size

  index = index + txse_txseequities_seed_rake_v1_5.market_order_accepted_bit_fields.size

  index = index + txse_txseequities_seed_rake_v1_5.symbol_id.size

  local market_order_accepted_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.band(market_order_accepted_presence_bits, 0x0001) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.market_order_accepted_self_match_scope.size

  end

  local market_order_accepted_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(market_order_accepted_presence_bits, 0x0002), 1) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.market_order_accepted_self_match_instruction.size

  end

  local market_order_accepted_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(market_order_accepted_presence_bits, 0x0004), 2) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.market_order_accepted_user_data.size

  end

  local market_order_accepted_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(market_order_accepted_presence_bits, 0x0008), 3) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.market_order_accepted_mpid.size

  end

  local market_order_accepted_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(market_order_accepted_presence_bits, 0x0010), 4) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.market_order_accepted_member_group.size

  end

  local market_order_accepted_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(market_order_accepted_presence_bits, 0x0020), 5) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.market_order_accepted_locate_broker.size

  end

  return index
end

-- Display: Market Order Accepted Message
txse_txseequities_seed_rake_v1_5.market_order_accepted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Order Accepted Message
txse_txseequities_seed_rake_v1_5.market_order_accepted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Order Accepted Presence Bits: Struct of 7 fields
  index, market_order_accepted_presence_bits = txse_txseequities_seed_rake_v1_5.market_order_accepted_presence_bits.dissect(buffer, index, packet, parent)

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_seed_rake_v1_5.transact_time.dissect(buffer, index, packet, parent)

  -- Order Id: Long
  index, order_id = txse_txseequities_seed_rake_v1_5.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Long
  index, cl_ord_id = txse_txseequities_seed_rake_v1_5.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Qty: Int
  index, order_qty = txse_txseequities_seed_rake_v1_5.order_qty.dissect(buffer, index, packet, parent)

  -- Market Order Accepted Bit Fields: Struct of 5 fields
  index, market_order_accepted_bit_fields = txse_txseequities_seed_rake_v1_5.market_order_accepted_bit_fields.dissect(buffer, index, packet, parent)

  -- Symbol Id: Short
  index, symbol_id = txse_txseequities_seed_rake_v1_5.symbol_id.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Market Order Accepted Self Match Scope
  local market_order_accepted_self_match_scope = nil

  local market_order_accepted_self_match_scope_exists = bit.band(market_order_accepted_presence_bits, 0x0001) == 1

  if market_order_accepted_self_match_scope_exists then
    index, market_order_accepted_self_match_scope = txse_txseequities_seed_rake_v1_5.market_order_accepted_self_match_scope.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Market Order Accepted Self Match Instruction
  local market_order_accepted_self_match_instruction = nil

  local market_order_accepted_self_match_instruction_exists = bit.rshift(bit.band(market_order_accepted_presence_bits, 0x0002), 1) == 1

  if market_order_accepted_self_match_instruction_exists then
    index, market_order_accepted_self_match_instruction = txse_txseequities_seed_rake_v1_5.market_order_accepted_self_match_instruction.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Market Order Accepted User Data
  local market_order_accepted_user_data = nil

  local market_order_accepted_user_data_exists = bit.rshift(bit.band(market_order_accepted_presence_bits, 0x0004), 2) == 1

  if market_order_accepted_user_data_exists then
    index, market_order_accepted_user_data = txse_txseequities_seed_rake_v1_5.market_order_accepted_user_data.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Market Order Accepted Mpid
  local market_order_accepted_mpid = nil

  local market_order_accepted_mpid_exists = bit.rshift(bit.band(market_order_accepted_presence_bits, 0x0008), 3) == 1

  if market_order_accepted_mpid_exists then
    index, market_order_accepted_mpid = txse_txseequities_seed_rake_v1_5.market_order_accepted_mpid.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Market Order Accepted Member Group
  local market_order_accepted_member_group = nil

  local market_order_accepted_member_group_exists = bit.rshift(bit.band(market_order_accepted_presence_bits, 0x0010), 4) == 1

  if market_order_accepted_member_group_exists then
    index, market_order_accepted_member_group = txse_txseequities_seed_rake_v1_5.market_order_accepted_member_group.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Market Order Accepted Locate Broker
  local market_order_accepted_locate_broker = nil

  local market_order_accepted_locate_broker_exists = bit.rshift(bit.band(market_order_accepted_presence_bits, 0x0020), 5) == 1

  if market_order_accepted_locate_broker_exists then
    index, market_order_accepted_locate_broker = txse_txseequities_seed_rake_v1_5.market_order_accepted_locate_broker.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Market Order Accepted Message
txse_txseequities_seed_rake_v1_5.market_order_accepted_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_accepted_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.market_order_accepted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.market_order_accepted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.market_order_accepted_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Limit Order Rejected Bit Fields: Bitfield used in LimitOrder, LimitOrderAccepted, and
-- LimitOrderRejected messages.

txse_txseequities_seed_rake_v1_5.limit_order_rejected_bit_fields = {}

-- Size: Limit Order Rejected Bit Fields
txse_txseequities_seed_rake_v1_5.limit_order_rejected_bit_fields.size = 4

-- Parse: Limit Order Rejected Bit Fields
txse_txseequities_seed_rake_v1_5.limit_order_rejected_bit_fields.parse = TvbRange.le_uint

-- Display: Limit Order Rejected Bit Fields
txse_txseequities_seed_rake_v1_5.limit_order_rejected_bit_fields.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Locate Required flag set?
  if bit.band(value, 0x00000008) ~= 0 then
    flags[#flags + 1] = "Is Locate Required"
  end
  -- Is Is Iso flag set?
  if bit.band(value, 0x00000800) ~= 0 then
    flags[#flags + 1] = "Is Iso"
  end
  -- Is Is Hidden flag set?
  if bit.band(value, 0x00001000) ~= 0 then
    flags[#flags + 1] = "Is Hidden"
  end
  -- Is Is Post Only flag set?
  if bit.band(value, 0x00002000) ~= 0 then
    flags[#flags + 1] = "Is Post Only"
  end
  -- Is Cancel At Entry If Crossed flag set?
  if bit.band(value, 0x00004000) ~= 0 then
    flags[#flags + 1] = "Cancel At Entry If Crossed"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Limit Order Rejected Bit Fields
txse_txseequities_seed_rake_v1_5.limit_order_rejected_bit_fields.bits = function(range, value, packet, parent)

  -- Side: 3 Bit Unsigned Fixed Width Integer Enum with 4 values
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.side, range, value)

  -- Is Locate Required: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.is_locate_required, range, value)

  -- Time In Force: 4 Bit Unsigned Fixed Width Integer Enum with 7 values
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.time_in_force, range, value)

  -- Order Capacity: 3 Bit Unsigned Fixed Width Integer Enum with 3 values
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_capacity, range, value)

  -- Is Iso: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.is_iso, range, value)

  -- Is Hidden: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.is_hidden, range, value)

  -- Is Post Only: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.is_post_only, range, value)

  -- Cancel At Entry If Crossed: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.cancel_at_entry_if_crossed, range, value)

  -- Reserved 17: 17 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_17, range, value)
end

-- Dissect: Limit Order Rejected Bit Fields
txse_txseequities_seed_rake_v1_5.limit_order_rejected_bit_fields.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.limit_order_rejected_bit_fields.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_rejected_bit_fields.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_rejected_bit_fields.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_bit_fields, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.limit_order_rejected_bit_fields.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Limit Order Rejected Presence Bits: Presence bit flags for optional fields in the enclosing
-- message.

txse_txseequities_seed_rake_v1_5.limit_order_rejected_presence_bits = {}

-- Size: Limit Order Rejected Presence Bits
txse_txseequities_seed_rake_v1_5.limit_order_rejected_presence_bits.size = 4

-- Parse: Limit Order Rejected Presence Bits
txse_txseequities_seed_rake_v1_5.limit_order_rejected_presence_bits.parse = TvbRange.le_uint

-- Display: Limit Order Rejected Presence Bits
txse_txseequities_seed_rake_v1_5.limit_order_rejected_presence_bits.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Has Limit Order Rejected Self Match Scope flag set?
  if bit.band(value, 0x00000001) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Rejected Self Match Scope"
  end
  -- Is Has Limit Order Rejected Self Match Instruction flag set?
  if bit.band(value, 0x00000002) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Rejected Self Match Instruction"
  end
  -- Is Has Limit Order Rejected Price Slide Instruction flag set?
  if bit.band(value, 0x00000004) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Rejected Price Slide Instruction"
  end
  -- Is Has Limit Order Rejected Min Qty flag set?
  if bit.band(value, 0x00000008) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Rejected Min Qty"
  end
  -- Is Has Limit Order Rejected Max Floor Qty flag set?
  if bit.band(value, 0x00000010) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Rejected Max Floor Qty"
  end
  -- Is Has Limit Order Rejected Max Replenish Qty Range flag set?
  if bit.band(value, 0x00000020) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Rejected Max Replenish Qty Range"
  end
  -- Is Has Limit Order Rejected Max Replenish Time Range flag set?
  if bit.band(value, 0x00000040) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Rejected Max Replenish Time Range"
  end
  -- Is Has Limit Order Rejected Reference Price Target flag set?
  if bit.band(value, 0x00000080) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Rejected Reference Price Target"
  end
  -- Is Has Limit Order Rejected Expire Time flag set?
  if bit.band(value, 0x00000100) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Rejected Expire Time"
  end
  -- Is Has Limit Order Rejected User Data flag set?
  if bit.band(value, 0x00000200) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Rejected User Data"
  end
  -- Is Has Limit Order Rejected Mpid flag set?
  if bit.band(value, 0x00000400) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Rejected Mpid"
  end
  -- Is Has Limit Order Rejected Member Group flag set?
  if bit.band(value, 0x00000800) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Rejected Member Group"
  end
  -- Is Has Limit Order Rejected Locate Broker flag set?
  if bit.band(value, 0x00001000) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Rejected Locate Broker"
  end
  -- Is Has Limit Order Rejected Min Qty Instruction flag set?
  if bit.band(value, 0x00002000) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Rejected Min Qty Instruction"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Limit Order Rejected Presence Bits
txse_txseequities_seed_rake_v1_5.limit_order_rejected_presence_bits.bits = function(range, value, packet, parent)

  -- Has Limit Order Rejected Self Match Scope: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_self_match_scope, range, value)

  -- Has Limit Order Rejected Self Match Instruction: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_self_match_instruction, range, value)

  -- Has Limit Order Rejected Price Slide Instruction: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_price_slide_instruction, range, value)

  -- Has Limit Order Rejected Min Qty: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_min_qty, range, value)

  -- Has Limit Order Rejected Max Floor Qty: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_max_floor_qty, range, value)

  -- Has Limit Order Rejected Max Replenish Qty Range: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_max_replenish_qty_range, range, value)

  -- Has Limit Order Rejected Max Replenish Time Range: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_max_replenish_time_range, range, value)

  -- Has Limit Order Rejected Reference Price Target: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_reference_price_target, range, value)

  -- Has Limit Order Rejected Expire Time: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_expire_time, range, value)

  -- Has Limit Order Rejected User Data: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_user_data, range, value)

  -- Has Limit Order Rejected Mpid: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_mpid, range, value)

  -- Has Limit Order Rejected Member Group: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_member_group, range, value)

  -- Has Limit Order Rejected Locate Broker: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_locate_broker, range, value)

  -- Has Limit Order Rejected Min Qty Instruction: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_rejected_min_qty_instruction, range, value)

  -- Reserved 18: 18 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_18, range, value)
end

-- Dissect: Limit Order Rejected Presence Bits
txse_txseequities_seed_rake_v1_5.limit_order_rejected_presence_bits.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.limit_order_rejected_presence_bits.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_rejected_presence_bits.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_rejected_presence_bits.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_presence_bits, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.limit_order_rejected_presence_bits.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Limit Order Rejected Message: The submitted limit order has been rejected by the Exchange.

txse_txseequities_seed_rake_v1_5.limit_order_rejected_message = {}

-- Calculate size of: Limit Order Rejected Message
txse_txseequities_seed_rake_v1_5.limit_order_rejected_message.size = function(buffer, offset)
  local index = 0

  index = index + txse_txseequities_seed_rake_v1_5.limit_order_rejected_presence_bits.size

  index = index + txse_txseequities_seed_rake_v1_5.transact_time.size

  index = index + txse_txseequities_seed_rake_v1_5.cl_ord_id.size

  index = index + txse_txseequities_seed_rake_v1_5.order_qty.size

  index = index + txse_txseequities_seed_rake_v1_5.limit_order_rejected_bit_fields.size

  index = index + txse_txseequities_seed_rake_v1_5.symbol_id.size

  index = index + txse_txseequities_seed_rake_v1_5.price.size

  index = index + txse_txseequities_seed_rake_v1_5.limit_order_rejected_reason.size

  local limit_order_rejected_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.band(limit_order_rejected_presence_bits, 0x00000001) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_rejected_self_match_scope.size

  end

  local limit_order_rejected_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_rejected_presence_bits, 0x00000002), 1) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_rejected_self_match_instruction.size

  end

  local limit_order_rejected_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_rejected_presence_bits, 0x00000004), 2) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_rejected_price_slide_instruction.size

  end

  local limit_order_rejected_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_rejected_presence_bits, 0x00000008), 3) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_rejected_min_qty.size

  end

  local limit_order_rejected_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_rejected_presence_bits, 0x00000010), 4) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_floor_qty.size

  end

  local limit_order_rejected_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_rejected_presence_bits, 0x00000020), 5) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_replenish_qty_range.size

  end

  local limit_order_rejected_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_rejected_presence_bits, 0x00000040), 6) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_replenish_time_range.size

  end

  local limit_order_rejected_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_rejected_presence_bits, 0x00000080), 7) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_rejected_reference_price_target.size

  end

  local limit_order_rejected_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_rejected_presence_bits, 0x00000100), 8) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_rejected_expire_time.size

  end

  local limit_order_rejected_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_rejected_presence_bits, 0x00000200), 9) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_rejected_user_data.size

  end

  local limit_order_rejected_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_rejected_presence_bits, 0x00000400), 10) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_rejected_mpid.size

  end

  local limit_order_rejected_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_rejected_presence_bits, 0x00000800), 11) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_rejected_member_group.size

  end

  local limit_order_rejected_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_rejected_presence_bits, 0x00001000), 12) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_rejected_locate_broker.size

  end

  local limit_order_rejected_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_rejected_presence_bits, 0x00002000), 13) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_rejected_min_qty_instruction.size

  end

  return index
end

-- Display: Limit Order Rejected Message
txse_txseequities_seed_rake_v1_5.limit_order_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Limit Order Rejected Message
txse_txseequities_seed_rake_v1_5.limit_order_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Limit Order Rejected Presence Bits: Struct of 15 fields
  index, limit_order_rejected_presence_bits = txse_txseequities_seed_rake_v1_5.limit_order_rejected_presence_bits.dissect(buffer, index, packet, parent)

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_seed_rake_v1_5.transact_time.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Long
  index, cl_ord_id = txse_txseequities_seed_rake_v1_5.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Qty: Int
  index, order_qty = txse_txseequities_seed_rake_v1_5.order_qty.dissect(buffer, index, packet, parent)

  -- Limit Order Rejected Bit Fields: Struct of 9 fields
  index, limit_order_rejected_bit_fields = txse_txseequities_seed_rake_v1_5.limit_order_rejected_bit_fields.dissect(buffer, index, packet, parent)

  -- Symbol Id: Short
  index, symbol_id = txse_txseequities_seed_rake_v1_5.symbol_id.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = txse_txseequities_seed_rake_v1_5.price.dissect(buffer, index, packet, parent)

  -- Limit Order Rejected Reason: Enum
  index, limit_order_rejected_reason = txse_txseequities_seed_rake_v1_5.limit_order_rejected_reason.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Limit Order Rejected Self Match Scope
  local limit_order_rejected_self_match_scope = nil

  local limit_order_rejected_self_match_scope_exists = bit.band(limit_order_rejected_presence_bits, 0x00000001) == 1

  if limit_order_rejected_self_match_scope_exists then
    index, limit_order_rejected_self_match_scope = txse_txseequities_seed_rake_v1_5.limit_order_rejected_self_match_scope.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Rejected Self Match Instruction
  local limit_order_rejected_self_match_instruction = nil

  local limit_order_rejected_self_match_instruction_exists = bit.rshift(bit.band(limit_order_rejected_presence_bits, 0x00000002), 1) == 1

  if limit_order_rejected_self_match_instruction_exists then
    index, limit_order_rejected_self_match_instruction = txse_txseequities_seed_rake_v1_5.limit_order_rejected_self_match_instruction.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Rejected Price Slide Instruction
  local limit_order_rejected_price_slide_instruction = nil

  local limit_order_rejected_price_slide_instruction_exists = bit.rshift(bit.band(limit_order_rejected_presence_bits, 0x00000004), 2) == 1

  if limit_order_rejected_price_slide_instruction_exists then
    index, limit_order_rejected_price_slide_instruction = txse_txseequities_seed_rake_v1_5.limit_order_rejected_price_slide_instruction.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Rejected Min Qty
  local limit_order_rejected_min_qty = nil

  local limit_order_rejected_min_qty_exists = bit.rshift(bit.band(limit_order_rejected_presence_bits, 0x00000008), 3) == 1

  if limit_order_rejected_min_qty_exists then
    index, limit_order_rejected_min_qty = txse_txseequities_seed_rake_v1_5.limit_order_rejected_min_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Rejected Max Floor Qty
  local limit_order_rejected_max_floor_qty = nil

  local limit_order_rejected_max_floor_qty_exists = bit.rshift(bit.band(limit_order_rejected_presence_bits, 0x00000010), 4) == 1

  if limit_order_rejected_max_floor_qty_exists then
    index, limit_order_rejected_max_floor_qty = txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_floor_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Rejected Max Replenish Qty Range
  local limit_order_rejected_max_replenish_qty_range = nil

  local limit_order_rejected_max_replenish_qty_range_exists = bit.rshift(bit.band(limit_order_rejected_presence_bits, 0x00000020), 5) == 1

  if limit_order_rejected_max_replenish_qty_range_exists then
    index, limit_order_rejected_max_replenish_qty_range = txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_replenish_qty_range.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Rejected Max Replenish Time Range
  local limit_order_rejected_max_replenish_time_range = nil

  local limit_order_rejected_max_replenish_time_range_exists = bit.rshift(bit.band(limit_order_rejected_presence_bits, 0x00000040), 6) == 1

  if limit_order_rejected_max_replenish_time_range_exists then
    index, limit_order_rejected_max_replenish_time_range = txse_txseequities_seed_rake_v1_5.limit_order_rejected_max_replenish_time_range.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Rejected Reference Price Target
  local limit_order_rejected_reference_price_target = nil

  local limit_order_rejected_reference_price_target_exists = bit.rshift(bit.band(limit_order_rejected_presence_bits, 0x00000080), 7) == 1

  if limit_order_rejected_reference_price_target_exists then
    index, limit_order_rejected_reference_price_target = txse_txseequities_seed_rake_v1_5.limit_order_rejected_reference_price_target.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Rejected Expire Time
  local limit_order_rejected_expire_time = nil

  local limit_order_rejected_expire_time_exists = bit.rshift(bit.band(limit_order_rejected_presence_bits, 0x00000100), 8) == 1

  if limit_order_rejected_expire_time_exists then
    index, limit_order_rejected_expire_time = txse_txseequities_seed_rake_v1_5.limit_order_rejected_expire_time.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Rejected User Data
  local limit_order_rejected_user_data = nil

  local limit_order_rejected_user_data_exists = bit.rshift(bit.band(limit_order_rejected_presence_bits, 0x00000200), 9) == 1

  if limit_order_rejected_user_data_exists then
    index, limit_order_rejected_user_data = txse_txseequities_seed_rake_v1_5.limit_order_rejected_user_data.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Rejected Mpid
  local limit_order_rejected_mpid = nil

  local limit_order_rejected_mpid_exists = bit.rshift(bit.band(limit_order_rejected_presence_bits, 0x00000400), 10) == 1

  if limit_order_rejected_mpid_exists then
    index, limit_order_rejected_mpid = txse_txseequities_seed_rake_v1_5.limit_order_rejected_mpid.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Rejected Member Group
  local limit_order_rejected_member_group = nil

  local limit_order_rejected_member_group_exists = bit.rshift(bit.band(limit_order_rejected_presence_bits, 0x00000800), 11) == 1

  if limit_order_rejected_member_group_exists then
    index, limit_order_rejected_member_group = txse_txseequities_seed_rake_v1_5.limit_order_rejected_member_group.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Rejected Locate Broker
  local limit_order_rejected_locate_broker = nil

  local limit_order_rejected_locate_broker_exists = bit.rshift(bit.band(limit_order_rejected_presence_bits, 0x00001000), 12) == 1

  if limit_order_rejected_locate_broker_exists then
    index, limit_order_rejected_locate_broker = txse_txseequities_seed_rake_v1_5.limit_order_rejected_locate_broker.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Rejected Min Qty Instruction
  local limit_order_rejected_min_qty_instruction = nil

  local limit_order_rejected_min_qty_instruction_exists = bit.rshift(bit.band(limit_order_rejected_presence_bits, 0x00002000), 13) == 1

  if limit_order_rejected_min_qty_instruction_exists then
    index, limit_order_rejected_min_qty_instruction = txse_txseequities_seed_rake_v1_5.limit_order_rejected_min_qty_instruction.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Limit Order Rejected Message
txse_txseequities_seed_rake_v1_5.limit_order_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_rejected_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.limit_order_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.limit_order_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.limit_order_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Limit Order Accepted Bit Fields: Bitfield used in LimitOrder, LimitOrderAccepted, and
-- LimitOrderRejected messages.

txse_txseequities_seed_rake_v1_5.limit_order_accepted_bit_fields = {}

-- Size: Limit Order Accepted Bit Fields
txse_txseequities_seed_rake_v1_5.limit_order_accepted_bit_fields.size = 4

-- Parse: Limit Order Accepted Bit Fields
txse_txseequities_seed_rake_v1_5.limit_order_accepted_bit_fields.parse = TvbRange.le_uint

-- Display: Limit Order Accepted Bit Fields
txse_txseequities_seed_rake_v1_5.limit_order_accepted_bit_fields.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Locate Required flag set?
  if bit.band(value, 0x00000008) ~= 0 then
    flags[#flags + 1] = "Is Locate Required"
  end
  -- Is Is Iso flag set?
  if bit.band(value, 0x00000800) ~= 0 then
    flags[#flags + 1] = "Is Iso"
  end
  -- Is Is Hidden flag set?
  if bit.band(value, 0x00001000) ~= 0 then
    flags[#flags + 1] = "Is Hidden"
  end
  -- Is Is Post Only flag set?
  if bit.band(value, 0x00002000) ~= 0 then
    flags[#flags + 1] = "Is Post Only"
  end
  -- Is Cancel At Entry If Crossed flag set?
  if bit.band(value, 0x00004000) ~= 0 then
    flags[#flags + 1] = "Cancel At Entry If Crossed"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Limit Order Accepted Bit Fields
txse_txseequities_seed_rake_v1_5.limit_order_accepted_bit_fields.bits = function(range, value, packet, parent)

  -- Side: 3 Bit Unsigned Fixed Width Integer Enum with 4 values
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.side, range, value)

  -- Is Locate Required: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.is_locate_required, range, value)

  -- Time In Force: 4 Bit Unsigned Fixed Width Integer Enum with 7 values
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.time_in_force, range, value)

  -- Order Capacity: 3 Bit Unsigned Fixed Width Integer Enum with 3 values
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_capacity, range, value)

  -- Is Iso: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.is_iso, range, value)

  -- Is Hidden: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.is_hidden, range, value)

  -- Is Post Only: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.is_post_only, range, value)

  -- Cancel At Entry If Crossed: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.cancel_at_entry_if_crossed, range, value)

  -- Reserved 17: 17 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_17, range, value)
end

-- Dissect: Limit Order Accepted Bit Fields
txse_txseequities_seed_rake_v1_5.limit_order_accepted_bit_fields.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.limit_order_accepted_bit_fields.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_accepted_bit_fields.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_accepted_bit_fields.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_bit_fields, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.limit_order_accepted_bit_fields.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Limit Order Accepted Presence Bits: Presence bit flags for optional fields in the enclosing
-- message.

txse_txseequities_seed_rake_v1_5.limit_order_accepted_presence_bits = {}

-- Size: Limit Order Accepted Presence Bits
txse_txseequities_seed_rake_v1_5.limit_order_accepted_presence_bits.size = 4

-- Parse: Limit Order Accepted Presence Bits
txse_txseequities_seed_rake_v1_5.limit_order_accepted_presence_bits.parse = TvbRange.le_uint

-- Display: Limit Order Accepted Presence Bits
txse_txseequities_seed_rake_v1_5.limit_order_accepted_presence_bits.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Has Limit Order Accepted Self Match Scope flag set?
  if bit.band(value, 0x00000001) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Accepted Self Match Scope"
  end
  -- Is Has Limit Order Accepted Self Match Instruction flag set?
  if bit.band(value, 0x00000002) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Accepted Self Match Instruction"
  end
  -- Is Has Limit Order Accepted Price Slide Instruction flag set?
  if bit.band(value, 0x00000004) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Accepted Price Slide Instruction"
  end
  -- Is Has Limit Order Accepted Min Qty flag set?
  if bit.band(value, 0x00000008) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Accepted Min Qty"
  end
  -- Is Has Limit Order Accepted Max Floor Qty flag set?
  if bit.band(value, 0x00000010) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Accepted Max Floor Qty"
  end
  -- Is Has Limit Order Accepted Max Replenish Qty Range flag set?
  if bit.band(value, 0x00000020) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Accepted Max Replenish Qty Range"
  end
  -- Is Has Limit Order Accepted Max Replenish Time Range flag set?
  if bit.band(value, 0x00000040) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Accepted Max Replenish Time Range"
  end
  -- Is Has Limit Order Accepted Reference Price Target flag set?
  if bit.band(value, 0x00000080) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Accepted Reference Price Target"
  end
  -- Is Has Limit Order Accepted Expire Time flag set?
  if bit.band(value, 0x00000100) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Accepted Expire Time"
  end
  -- Is Has Limit Order Accepted User Data flag set?
  if bit.band(value, 0x00000200) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Accepted User Data"
  end
  -- Is Has Limit Order Accepted Mpid flag set?
  if bit.band(value, 0x00000400) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Accepted Mpid"
  end
  -- Is Has Limit Order Accepted Member Group flag set?
  if bit.band(value, 0x00000800) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Accepted Member Group"
  end
  -- Is Has Limit Order Accepted Locate Broker flag set?
  if bit.band(value, 0x00001000) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Accepted Locate Broker"
  end
  -- Is Has Limit Order Accepted Rank Price flag set?
  if bit.band(value, 0x00002000) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Accepted Rank Price"
  end
  -- Is Has Limit Order Accepted Display Price flag set?
  if bit.band(value, 0x00004000) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Accepted Display Price"
  end
  -- Is Has Limit Order Accepted Min Qty Instruction flag set?
  if bit.band(value, 0x00008000) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Accepted Min Qty Instruction"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Limit Order Accepted Presence Bits
txse_txseequities_seed_rake_v1_5.limit_order_accepted_presence_bits.bits = function(range, value, packet, parent)

  -- Has Limit Order Accepted Self Match Scope: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_self_match_scope, range, value)

  -- Has Limit Order Accepted Self Match Instruction: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_self_match_instruction, range, value)

  -- Has Limit Order Accepted Price Slide Instruction: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_price_slide_instruction, range, value)

  -- Has Limit Order Accepted Min Qty: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_min_qty, range, value)

  -- Has Limit Order Accepted Max Floor Qty: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_max_floor_qty, range, value)

  -- Has Limit Order Accepted Max Replenish Qty Range: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_max_replenish_qty_range, range, value)

  -- Has Limit Order Accepted Max Replenish Time Range: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_max_replenish_time_range, range, value)

  -- Has Limit Order Accepted Reference Price Target: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_reference_price_target, range, value)

  -- Has Limit Order Accepted Expire Time: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_expire_time, range, value)

  -- Has Limit Order Accepted User Data: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_user_data, range, value)

  -- Has Limit Order Accepted Mpid: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_mpid, range, value)

  -- Has Limit Order Accepted Member Group: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_member_group, range, value)

  -- Has Limit Order Accepted Locate Broker: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_locate_broker, range, value)

  -- Has Limit Order Accepted Rank Price: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_rank_price, range, value)

  -- Has Limit Order Accepted Display Price: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_display_price, range, value)

  -- Has Limit Order Accepted Min Qty Instruction: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_accepted_min_qty_instruction, range, value)

  -- Reserved 16: 16 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_16, range, value)
end

-- Dissect: Limit Order Accepted Presence Bits
txse_txseequities_seed_rake_v1_5.limit_order_accepted_presence_bits.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.limit_order_accepted_presence_bits.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_accepted_presence_bits.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_accepted_presence_bits.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_presence_bits, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.limit_order_accepted_presence_bits.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Limit Order Accepted Message: Acknowledges acceptance of a submitted LimitOrder.

txse_txseequities_seed_rake_v1_5.limit_order_accepted_message = {}

-- Calculate size of: Limit Order Accepted Message
txse_txseequities_seed_rake_v1_5.limit_order_accepted_message.size = function(buffer, offset)
  local index = 0

  index = index + txse_txseequities_seed_rake_v1_5.limit_order_accepted_presence_bits.size

  index = index + txse_txseequities_seed_rake_v1_5.transact_time.size

  index = index + txse_txseequities_seed_rake_v1_5.order_id.size

  index = index + txse_txseequities_seed_rake_v1_5.cl_ord_id.size

  index = index + txse_txseequities_seed_rake_v1_5.order_qty.size

  index = index + txse_txseequities_seed_rake_v1_5.limit_order_accepted_bit_fields.size

  index = index + txse_txseequities_seed_rake_v1_5.symbol_id.size

  index = index + txse_txseequities_seed_rake_v1_5.price.size

  local limit_order_accepted_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.band(limit_order_accepted_presence_bits, 0x00000001) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_accepted_self_match_scope.size

  end

  local limit_order_accepted_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00000002), 1) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_accepted_self_match_instruction.size

  end

  local limit_order_accepted_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00000004), 2) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_accepted_price_slide_instruction.size

  end

  local limit_order_accepted_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00000008), 3) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_accepted_min_qty.size

  end

  local limit_order_accepted_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00000010), 4) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_floor_qty.size

  end

  local limit_order_accepted_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00000020), 5) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_replenish_qty_range.size

  end

  local limit_order_accepted_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00000040), 6) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_replenish_time_range.size

  end

  local limit_order_accepted_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00000080), 7) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_accepted_reference_price_target.size

  end

  local limit_order_accepted_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00000100), 8) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_accepted_expire_time.size

  end

  local limit_order_accepted_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00000200), 9) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_accepted_user_data.size

  end

  local limit_order_accepted_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00000400), 10) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_accepted_mpid.size

  end

  local limit_order_accepted_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00000800), 11) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_accepted_member_group.size

  end

  local limit_order_accepted_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00001000), 12) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_accepted_locate_broker.size

  end

  local limit_order_accepted_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00002000), 13) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_accepted_rank_price.size

  end

  local limit_order_accepted_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00004000), 14) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_accepted_display_price.size

  end

  local limit_order_accepted_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00008000), 15) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_accepted_min_qty_instruction.size

  end

  return index
end

-- Display: Limit Order Accepted Message
txse_txseequities_seed_rake_v1_5.limit_order_accepted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Limit Order Accepted Message
txse_txseequities_seed_rake_v1_5.limit_order_accepted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Limit Order Accepted Presence Bits: Struct of 17 fields
  index, limit_order_accepted_presence_bits = txse_txseequities_seed_rake_v1_5.limit_order_accepted_presence_bits.dissect(buffer, index, packet, parent)

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_seed_rake_v1_5.transact_time.dissect(buffer, index, packet, parent)

  -- Order Id: Long
  index, order_id = txse_txseequities_seed_rake_v1_5.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Long
  index, cl_ord_id = txse_txseequities_seed_rake_v1_5.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Qty: Int
  index, order_qty = txse_txseequities_seed_rake_v1_5.order_qty.dissect(buffer, index, packet, parent)

  -- Limit Order Accepted Bit Fields: Struct of 9 fields
  index, limit_order_accepted_bit_fields = txse_txseequities_seed_rake_v1_5.limit_order_accepted_bit_fields.dissect(buffer, index, packet, parent)

  -- Symbol Id: Short
  index, symbol_id = txse_txseequities_seed_rake_v1_5.symbol_id.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = txse_txseequities_seed_rake_v1_5.price.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Limit Order Accepted Self Match Scope
  local limit_order_accepted_self_match_scope = nil

  local limit_order_accepted_self_match_scope_exists = bit.band(limit_order_accepted_presence_bits, 0x00000001) == 1

  if limit_order_accepted_self_match_scope_exists then
    index, limit_order_accepted_self_match_scope = txse_txseequities_seed_rake_v1_5.limit_order_accepted_self_match_scope.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Accepted Self Match Instruction
  local limit_order_accepted_self_match_instruction = nil

  local limit_order_accepted_self_match_instruction_exists = bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00000002), 1) == 1

  if limit_order_accepted_self_match_instruction_exists then
    index, limit_order_accepted_self_match_instruction = txse_txseequities_seed_rake_v1_5.limit_order_accepted_self_match_instruction.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Accepted Price Slide Instruction
  local limit_order_accepted_price_slide_instruction = nil

  local limit_order_accepted_price_slide_instruction_exists = bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00000004), 2) == 1

  if limit_order_accepted_price_slide_instruction_exists then
    index, limit_order_accepted_price_slide_instruction = txse_txseequities_seed_rake_v1_5.limit_order_accepted_price_slide_instruction.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Accepted Min Qty
  local limit_order_accepted_min_qty = nil

  local limit_order_accepted_min_qty_exists = bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00000008), 3) == 1

  if limit_order_accepted_min_qty_exists then
    index, limit_order_accepted_min_qty = txse_txseequities_seed_rake_v1_5.limit_order_accepted_min_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Accepted Max Floor Qty
  local limit_order_accepted_max_floor_qty = nil

  local limit_order_accepted_max_floor_qty_exists = bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00000010), 4) == 1

  if limit_order_accepted_max_floor_qty_exists then
    index, limit_order_accepted_max_floor_qty = txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_floor_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Accepted Max Replenish Qty Range
  local limit_order_accepted_max_replenish_qty_range = nil

  local limit_order_accepted_max_replenish_qty_range_exists = bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00000020), 5) == 1

  if limit_order_accepted_max_replenish_qty_range_exists then
    index, limit_order_accepted_max_replenish_qty_range = txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_replenish_qty_range.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Accepted Max Replenish Time Range
  local limit_order_accepted_max_replenish_time_range = nil

  local limit_order_accepted_max_replenish_time_range_exists = bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00000040), 6) == 1

  if limit_order_accepted_max_replenish_time_range_exists then
    index, limit_order_accepted_max_replenish_time_range = txse_txseequities_seed_rake_v1_5.limit_order_accepted_max_replenish_time_range.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Accepted Reference Price Target
  local limit_order_accepted_reference_price_target = nil

  local limit_order_accepted_reference_price_target_exists = bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00000080), 7) == 1

  if limit_order_accepted_reference_price_target_exists then
    index, limit_order_accepted_reference_price_target = txse_txseequities_seed_rake_v1_5.limit_order_accepted_reference_price_target.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Accepted Expire Time
  local limit_order_accepted_expire_time = nil

  local limit_order_accepted_expire_time_exists = bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00000100), 8) == 1

  if limit_order_accepted_expire_time_exists then
    index, limit_order_accepted_expire_time = txse_txseequities_seed_rake_v1_5.limit_order_accepted_expire_time.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Accepted User Data
  local limit_order_accepted_user_data = nil

  local limit_order_accepted_user_data_exists = bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00000200), 9) == 1

  if limit_order_accepted_user_data_exists then
    index, limit_order_accepted_user_data = txse_txseequities_seed_rake_v1_5.limit_order_accepted_user_data.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Accepted Mpid
  local limit_order_accepted_mpid = nil

  local limit_order_accepted_mpid_exists = bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00000400), 10) == 1

  if limit_order_accepted_mpid_exists then
    index, limit_order_accepted_mpid = txse_txseequities_seed_rake_v1_5.limit_order_accepted_mpid.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Accepted Member Group
  local limit_order_accepted_member_group = nil

  local limit_order_accepted_member_group_exists = bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00000800), 11) == 1

  if limit_order_accepted_member_group_exists then
    index, limit_order_accepted_member_group = txse_txseequities_seed_rake_v1_5.limit_order_accepted_member_group.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Accepted Locate Broker
  local limit_order_accepted_locate_broker = nil

  local limit_order_accepted_locate_broker_exists = bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00001000), 12) == 1

  if limit_order_accepted_locate_broker_exists then
    index, limit_order_accepted_locate_broker = txse_txseequities_seed_rake_v1_5.limit_order_accepted_locate_broker.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Accepted Rank Price
  local limit_order_accepted_rank_price = nil

  local limit_order_accepted_rank_price_exists = bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00002000), 13) == 1

  if limit_order_accepted_rank_price_exists then
    index, limit_order_accepted_rank_price = txse_txseequities_seed_rake_v1_5.limit_order_accepted_rank_price.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Accepted Display Price
  local limit_order_accepted_display_price = nil

  local limit_order_accepted_display_price_exists = bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00004000), 14) == 1

  if limit_order_accepted_display_price_exists then
    index, limit_order_accepted_display_price = txse_txseequities_seed_rake_v1_5.limit_order_accepted_display_price.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Accepted Min Qty Instruction
  local limit_order_accepted_min_qty_instruction = nil

  local limit_order_accepted_min_qty_instruction_exists = bit.rshift(bit.band(limit_order_accepted_presence_bits, 0x00008000), 15) == 1

  if limit_order_accepted_min_qty_instruction_exists then
    index, limit_order_accepted_min_qty_instruction = txse_txseequities_seed_rake_v1_5.limit_order_accepted_min_qty_instruction.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Limit Order Accepted Message
txse_txseequities_seed_rake_v1_5.limit_order_accepted_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_accepted_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.limit_order_accepted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.limit_order_accepted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.limit_order_accepted_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Symbol Status Presence Bits: Presence bit flags for optional fields in the enclosing message.

txse_txseequities_seed_rake_v1_5.symbol_status_presence_bits = {}

-- Size: Symbol Status Presence Bits
txse_txseequities_seed_rake_v1_5.symbol_status_presence_bits.size = 1

-- Parse: Symbol Status Presence Bits
txse_txseequities_seed_rake_v1_5.symbol_status_presence_bits.parse = TvbRange.le_uint

-- Display: Symbol Status Presence Bits
txse_txseequities_seed_rake_v1_5.symbol_status_presence_bits.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Has Symbol Status Operational Halt Reason flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Has Symbol Status Operational Halt Reason"
  end
  -- Is Has Symbol Status Regulatory Halt Reason flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Has Symbol Status Regulatory Halt Reason"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Symbol Status Presence Bits
txse_txseequities_seed_rake_v1_5.symbol_status_presence_bits.bits = function(range, value, packet, parent)

  -- Has Symbol Status Operational Halt Reason: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_symbol_status_operational_halt_reason, range, value)

  -- Has Symbol Status Regulatory Halt Reason: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_symbol_status_regulatory_halt_reason, range, value)

  -- Reserved 6: 6 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_6, range, value)
end

-- Dissect: Symbol Status Presence Bits
txse_txseequities_seed_rake_v1_5.symbol_status_presence_bits.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.symbol_status_presence_bits.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.symbol_status_presence_bits.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.symbol_status_presence_bits.display(range, value, packet, parent)
  local element = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.symbol_status_presence_bits, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.symbol_status_presence_bits.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Symbol Status Message: Symbol-specific trading status representing the current state and
-- restrictions for an individual security. A SymbolStatus is sent for every symbol, including those
-- that open in the TRADING state. Clients must treat a symbol as operationally HALTED while
-- awaiting the first SymbolStatus. Subsequent SymbolStatus messages are sent whenever the trading
-- state or short-sale restriction changes.

txse_txseequities_seed_rake_v1_5.symbol_status_message = {}

-- Calculate size of: Symbol Status Message
txse_txseequities_seed_rake_v1_5.symbol_status_message.size = function(buffer, offset)
  local index = 0

  index = index + txse_txseequities_seed_rake_v1_5.symbol_status_presence_bits.size

  index = index + txse_txseequities_seed_rake_v1_5.transact_time.size

  index = index + txse_txseequities_seed_rake_v1_5.symbol_id.size

  index = index + txse_txseequities_seed_rake_v1_5.symbol_trading_state.size

  index = index + txse_txseequities_seed_rake_v1_5.short_sale_restriction_state.size

  local symbol_status_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.band(symbol_status_presence_bits, 0x01) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.symbol_status_operational_halt_reason.size

  end

  local symbol_status_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(symbol_status_presence_bits, 0x02), 1) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.symbol_status_regulatory_halt_reason.size

  end

  return index
end

-- Display: Symbol Status Message
txse_txseequities_seed_rake_v1_5.symbol_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Status Message
txse_txseequities_seed_rake_v1_5.symbol_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Status Presence Bits: Struct of 3 fields
  index, symbol_status_presence_bits = txse_txseequities_seed_rake_v1_5.symbol_status_presence_bits.dissect(buffer, index, packet, parent)

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_seed_rake_v1_5.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: Short
  index, symbol_id = txse_txseequities_seed_rake_v1_5.symbol_id.dissect(buffer, index, packet, parent)

  -- Symbol Trading State: Enum
  index, symbol_trading_state = txse_txseequities_seed_rake_v1_5.symbol_trading_state.dissect(buffer, index, packet, parent)

  -- Short Sale Restriction State: Enum
  index, short_sale_restriction_state = txse_txseequities_seed_rake_v1_5.short_sale_restriction_state.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Symbol Status Operational Halt Reason
  local symbol_status_operational_halt_reason = nil

  local symbol_status_operational_halt_reason_exists = bit.band(symbol_status_presence_bits, 0x01) == 1

  if symbol_status_operational_halt_reason_exists then
    index, symbol_status_operational_halt_reason = txse_txseequities_seed_rake_v1_5.symbol_status_operational_halt_reason.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Symbol Status Regulatory Halt Reason
  local symbol_status_regulatory_halt_reason = nil

  local symbol_status_regulatory_halt_reason_exists = bit.rshift(bit.band(symbol_status_presence_bits, 0x02), 1) == 1

  if symbol_status_regulatory_halt_reason_exists then
    index, symbol_status_regulatory_halt_reason = txse_txseequities_seed_rake_v1_5.symbol_status_regulatory_halt_reason.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Symbol Status Message
txse_txseequities_seed_rake_v1_5.symbol_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.symbol_status_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.symbol_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.symbol_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.symbol_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Define Symbol Bit Fields: Bitfield used in DefineSymbol message.

txse_txseequities_seed_rake_v1_5.define_symbol_bit_fields = {}

-- Size: Define Symbol Bit Fields
txse_txseequities_seed_rake_v1_5.define_symbol_bit_fields.size = 1

-- Parse: Define Symbol Bit Fields
txse_txseequities_seed_rake_v1_5.define_symbol_bit_fields.parse = TvbRange.le_uint

-- Display: Define Symbol Bit Fields
txse_txseequities_seed_rake_v1_5.define_symbol_bit_fields.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Test flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Is Test"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Define Symbol Bit Fields
txse_txseequities_seed_rake_v1_5.define_symbol_bit_fields.bits = function(range, value, packet, parent)

  -- Is Test: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.is_test, range, value)

  -- Reserved 7: 7 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_7, range, value)
end

-- Dissect: Define Symbol Bit Fields
txse_txseequities_seed_rake_v1_5.define_symbol_bit_fields.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.define_symbol_bit_fields.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.define_symbol_bit_fields.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.define_symbol_bit_fields.display(range, value, packet, parent)
  local element = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.define_symbol_bit_fields, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.define_symbol_bit_fields.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Define Symbol Message: Symbol definition containing instrument details and trading parameters. A
-- DefineSymbol will be followed by a SymbolStatus message establishing the initial trading state
-- for the symbol. Clients must treat a symbol as operationally HALTED while awaiting the
-- accompanying SymbolStatus.

txse_txseequities_seed_rake_v1_5.define_symbol_message = {}

-- Size: Define Symbol Message
txse_txseequities_seed_rake_v1_5.define_symbol_message.size =
  txse_txseequities_seed_rake_v1_5.transact_time.size + 
  txse_txseequities_seed_rake_v1_5.symbol_id.size + 
  txse_txseequities_seed_rake_v1_5.symbol.size + 
  txse_txseequities_seed_rake_v1_5.suffix.size + 
  txse_txseequities_seed_rake_v1_5.matching_engine_id.size + 
  txse_txseequities_seed_rake_v1_5.define_symbol_bit_fields.size + 
  txse_txseequities_seed_rake_v1_5.lot_size.size + 
  txse_txseequities_seed_rake_v1_5.listing_market.size

-- Display: Define Symbol Message
txse_txseequities_seed_rake_v1_5.define_symbol_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Define Symbol Message
txse_txseequities_seed_rake_v1_5.define_symbol_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_seed_rake_v1_5.transact_time.dissect(buffer, index, packet, parent)

  -- Symbol Id: Short
  index, symbol_id = txse_txseequities_seed_rake_v1_5.symbol_id.dissect(buffer, index, packet, parent)

  -- Symbol: Str(8)
  index, symbol = txse_txseequities_seed_rake_v1_5.symbol.dissect(buffer, index, packet, parent)

  -- Suffix: Str(8)
  index, suffix = txse_txseequities_seed_rake_v1_5.suffix.dissect(buffer, index, packet, parent)

  -- Matching Engine Id: Byte
  index, matching_engine_id = txse_txseequities_seed_rake_v1_5.matching_engine_id.dissect(buffer, index, packet, parent)

  -- Define Symbol Bit Fields: Struct of 2 fields
  index, define_symbol_bit_fields = txse_txseequities_seed_rake_v1_5.define_symbol_bit_fields.dissect(buffer, index, packet, parent)

  -- Lot Size: Int
  index, lot_size = txse_txseequities_seed_rake_v1_5.lot_size.dissect(buffer, index, packet, parent)

  -- Listing Market: Enum
  index, listing_market = txse_txseequities_seed_rake_v1_5.listing_market.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Define Symbol Message
txse_txseequities_seed_rake_v1_5.define_symbol_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.define_symbol_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.define_symbol_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.define_symbol_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.define_symbol_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trading Session Status Presence Bits: Presence bit flags for optional fields in the enclosing
-- message.

txse_txseequities_seed_rake_v1_5.trading_session_status_presence_bits = {}

-- Size: Trading Session Status Presence Bits
txse_txseequities_seed_rake_v1_5.trading_session_status_presence_bits.size = 1

-- Parse: Trading Session Status Presence Bits
txse_txseequities_seed_rake_v1_5.trading_session_status_presence_bits.parse = TvbRange.le_uint

-- Display: Trading Session Status Presence Bits
txse_txseequities_seed_rake_v1_5.trading_session_status_presence_bits.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Has Trading Session Status Operational Halt Reason flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Has Trading Session Status Operational Halt Reason"
  end
  -- Is Has Trading Session Status Regulatory Halt Reason flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Has Trading Session Status Regulatory Halt Reason"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Trading Session Status Presence Bits
txse_txseequities_seed_rake_v1_5.trading_session_status_presence_bits.bits = function(range, value, packet, parent)

  -- Has Trading Session Status Operational Halt Reason: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_trading_session_status_operational_halt_reason, range, value)

  -- Has Trading Session Status Regulatory Halt Reason: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_trading_session_status_regulatory_halt_reason, range, value)

  -- Reserved 6: 6 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_6, range, value)
end

-- Dissect: Trading Session Status Presence Bits
txse_txseequities_seed_rake_v1_5.trading_session_status_presence_bits.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.trading_session_status_presence_bits.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.trading_session_status_presence_bits.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.trading_session_status_presence_bits.display(range, value, packet, parent)
  local element = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.trading_session_status_presence_bits, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.trading_session_status_presence_bits.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Trading Session Status Message: Market-wide status representing the overall state of the trading
-- session.

txse_txseequities_seed_rake_v1_5.trading_session_status_message = {}

-- Calculate size of: Trading Session Status Message
txse_txseequities_seed_rake_v1_5.trading_session_status_message.size = function(buffer, offset)
  local index = 0

  index = index + txse_txseequities_seed_rake_v1_5.trading_session_status_presence_bits.size

  index = index + txse_txseequities_seed_rake_v1_5.transact_time.size

  index = index + txse_txseequities_seed_rake_v1_5.market_hours_state.size

  index = index + txse_txseequities_seed_rake_v1_5.session_trading_state.size

  local trading_session_status_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.band(trading_session_status_presence_bits, 0x01) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.trading_session_status_operational_halt_reason.size

  end

  local trading_session_status_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(trading_session_status_presence_bits, 0x02), 1) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.trading_session_status_regulatory_halt_reason.size

  end

  return index
end

-- Display: Trading Session Status Message
txse_txseequities_seed_rake_v1_5.trading_session_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Session Status Message
txse_txseequities_seed_rake_v1_5.trading_session_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trading Session Status Presence Bits: Struct of 3 fields
  index, trading_session_status_presence_bits = txse_txseequities_seed_rake_v1_5.trading_session_status_presence_bits.dissect(buffer, index, packet, parent)

  -- Transact Time: TimeStamp
  index, transact_time = txse_txseequities_seed_rake_v1_5.transact_time.dissect(buffer, index, packet, parent)

  -- Market Hours State: Enum
  index, market_hours_state = txse_txseequities_seed_rake_v1_5.market_hours_state.dissect(buffer, index, packet, parent)

  -- Session Trading State: Enum
  index, session_trading_state = txse_txseequities_seed_rake_v1_5.session_trading_state.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Trading Session Status Operational Halt Reason
  local trading_session_status_operational_halt_reason = nil

  local trading_session_status_operational_halt_reason_exists = bit.band(trading_session_status_presence_bits, 0x01) == 1

  if trading_session_status_operational_halt_reason_exists then
    index, trading_session_status_operational_halt_reason = txse_txseequities_seed_rake_v1_5.trading_session_status_operational_halt_reason.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Trading Session Status Regulatory Halt Reason
  local trading_session_status_regulatory_halt_reason = nil

  local trading_session_status_regulatory_halt_reason_exists = bit.rshift(bit.band(trading_session_status_presence_bits, 0x02), 1) == 1

  if trading_session_status_regulatory_halt_reason_exists then
    index, trading_session_status_regulatory_halt_reason = txse_txseequities_seed_rake_v1_5.trading_session_status_regulatory_halt_reason.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Trading Session Status Message
txse_txseequities_seed_rake_v1_5.trading_session_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.trading_session_status_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.trading_session_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.trading_session_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.trading_session_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sequenced Message: Branch

txse_txseequities_seed_rake_v1_5.sequenced_message = {}

-- Dispatch: Sequenced Message
txse_txseequities_seed_rake_v1_5.sequenced_message.dispatch = {
  [105] = txse_txseequities_seed_rake_v1_5.trading_session_status_message.dissect,
  [115] = txse_txseequities_seed_rake_v1_5.define_symbol_message.dissect,
  [121] = txse_txseequities_seed_rake_v1_5.symbol_status_message.dissect,
  [73] = txse_txseequities_seed_rake_v1_5.limit_order_accepted_message.dissect,
  [85] = txse_txseequities_seed_rake_v1_5.limit_order_rejected_message.dissect,
  [68] = txse_txseequities_seed_rake_v1_5.market_order_accepted_message.dissect,
  [84] = txse_txseequities_seed_rake_v1_5.market_order_rejected_message.dissect,
  [88] = txse_txseequities_seed_rake_v1_5.order_canceled_message.dissect,
  [87] = txse_txseequities_seed_rake_v1_5.cancel_rejected_message.dissect,
  [89] = txse_txseequities_seed_rake_v1_5.order_modified_message.dissect,
  [78] = txse_txseequities_seed_rake_v1_5.modify_rejected_message.dissect,
  [74] = txse_txseequities_seed_rake_v1_5.order_replaced_message.dissect,
  [75] = txse_txseequities_seed_rake_v1_5.replace_rejected_message.dissect,
  [69] = txse_txseequities_seed_rake_v1_5.order_executed_message.dissect,
  [70] = txse_txseequities_seed_rake_v1_5.order_restated_message.dissect,
  [90] = txse_txseequities_seed_rake_v1_5.self_match_prevented_message.dissect,
  [79] = txse_txseequities_seed_rake_v1_5.mass_cancel_accepted_message.dissect,
  [80] = txse_txseequities_seed_rake_v1_5.mass_cancel_rejected_message.dissect,
  [81] = txse_txseequities_seed_rake_v1_5.mass_cancel_result_message.dissect,
}

-- Dissect: Sequenced Message
txse_txseequities_seed_rake_v1_5.sequenced_message.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = txse_txseequities_seed_rake_v1_5.sequenced_message.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Tcp Sequenced Message: A sequenced message from the exchange

txse_txseequities_seed_rake_v1_5.tcp_sequenced_message = {}

-- Read runtime size of: Tcp Sequenced Message
txse_txseequities_seed_rake_v1_5.tcp_sequenced_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 3, 2):le_int()

  return message_length - 1
end

-- Display: Tcp Sequenced Message
txse_txseequities_seed_rake_v1_5.tcp_sequenced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tcp Sequenced Message
txse_txseequities_seed_rake_v1_5.tcp_sequenced_message.fields = function(buffer, offset, packet, parent, size_of_tcp_sequenced_message)
  local index = offset

  -- Stream Id: 1 Byte Signed Fixed Width Integer
  index, stream_id = txse_txseequities_seed_rake_v1_5.stream_id.dissect(buffer, index, packet, parent)

  -- Message Type: Byte
  index, message_type = txse_txseequities_seed_rake_v1_5.message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 19 branches
  index = txse_txseequities_seed_rake_v1_5.sequenced_message.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Tcp Sequenced Message
txse_txseequities_seed_rake_v1_5.tcp_sequenced_message.dissect = function(buffer, offset, packet, parent, size_of_tcp_sequenced_message)
  local size_of_tcp_sequenced_message = txse_txseequities_seed_rake_v1_5.tcp_sequenced_message.size(buffer, offset)
  local index = offset + size_of_tcp_sequenced_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.tcp_sequenced_message, buffer(offset, 0))
    local current = txse_txseequities_seed_rake_v1_5.tcp_sequenced_message.fields(buffer, offset, packet, parent, size_of_tcp_sequenced_message)
    tree.set_len(parent, size_of_tcp_sequenced_message)
    local display = txse_txseequities_seed_rake_v1_5.tcp_sequenced_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    txse_txseequities_seed_rake_v1_5.tcp_sequenced_message.fields(buffer, offset, packet, parent, size_of_tcp_sequenced_message)

    return index
  end
end

-----------------------------------------------------------------------
-- Logon Response Message: Response to a logon request

txse_txseequities_seed_rake_v1_5.logon_response_message = {}

-- Size: Logon Response Message
txse_txseequities_seed_rake_v1_5.logon_response_message.size =
  txse_txseequities_seed_rake_v1_5.session.size + 
  txse_txseequities_seed_rake_v1_5.next_sequence_number.size + 
  txse_txseequities_seed_rake_v1_5.highest_known_sequence_number.size + 
  txse_txseequities_seed_rake_v1_5.logon_response_code.size + 
  txse_txseequities_seed_rake_v1_5.number_stream_ids.size + 
  txse_txseequities_seed_rake_v1_5.instance.size

-- Display: Logon Response Message
txse_txseequities_seed_rake_v1_5.logon_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Response Message
txse_txseequities_seed_rake_v1_5.logon_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: Long
  index, session = txse_txseequities_seed_rake_v1_5.session.dissect(buffer, index, packet, parent)

  -- Next Sequence Number: Long
  index, next_sequence_number = txse_txseequities_seed_rake_v1_5.next_sequence_number.dissect(buffer, index, packet, parent)

  -- Highest Known Sequence Number: Long
  index, highest_known_sequence_number = txse_txseequities_seed_rake_v1_5.highest_known_sequence_number.dissect(buffer, index, packet, parent)

  -- Logon Response Code: Enum
  index, logon_response_code = txse_txseequities_seed_rake_v1_5.logon_response_code.dissect(buffer, index, packet, parent)

  -- Number Stream Ids: Byte
  index, number_stream_ids = txse_txseequities_seed_rake_v1_5.number_stream_ids.dissect(buffer, index, packet, parent)

  -- Instance: Int
  index, instance = txse_txseequities_seed_rake_v1_5.instance.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logon Response Message
txse_txseequities_seed_rake_v1_5.logon_response_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.logon_response_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.logon_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.logon_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.logon_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- End Of Session Message: The exchange trading session has ended

txse_txseequities_seed_rake_v1_5.end_of_session_message = {}

-- Display: End Of Session Message
txse_txseequities_seed_rake_v1_5.end_of_session_message.display = function(packet, parent, length)
  return "End Of Session Message"
end


-- Dissect: End Of Session Message
txse_txseequities_seed_rake_v1_5.end_of_session_message.dissect = function(buffer, offset, packet, parent)
  local display = txse_txseequities_seed_rake_v1_5.end_of_session_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Debug Message: human readable debug message

txse_txseequities_seed_rake_v1_5.debug_message = {}

-- Calculate size of: Debug Message
txse_txseequities_seed_rake_v1_5.debug_message.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Text
  local message_length = buffer(offset + index - 3, 2):le_int()
  index = index + message_length - 1

  return index
end

-- Display: Debug Message
txse_txseequities_seed_rake_v1_5.debug_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Message
txse_txseequities_seed_rake_v1_5.debug_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 3, 2):le_int()

  -- Runtime Size Of: Text
  local size_of_text = message_length - 1

  -- Text: 1 Byte Ascii String
  index, text = txse_txseequities_seed_rake_v1_5.text.dissect(buffer, index, packet, parent, size_of_text)

  return index
end

-- Dissect: Debug Message
txse_txseequities_seed_rake_v1_5.debug_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.debug_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.debug_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.debug_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.debug_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Payload: Branch

txse_txseequities_seed_rake_v1_5.server_payload = {}

-- Dispatch: Server Payload
txse_txseequities_seed_rake_v1_5.server_payload.dispatch = {
  [48] = txse_txseequities_seed_rake_v1_5.debug_message.dissect,
  [52] = txse_txseequities_seed_rake_v1_5.end_of_session_message.dissect,
  [49] = txse_txseequities_seed_rake_v1_5.logon_response_message.dissect,
  [50] = txse_txseequities_seed_rake_v1_5.tcp_sequenced_message.dissect,
}

-- Dissect: Server Payload
txse_txseequities_seed_rake_v1_5.server_payload.dissect = function(buffer, offset, packet, parent, packet_type)
  local dissect = txse_txseequities_seed_rake_v1_5.server_payload.dispatch[packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Rake Message Header: Rake Tcp per-message header carrying the frame length and packet-level
-- dispatch byte

txse_txseequities_seed_rake_v1_5.rake_message_header = {}

-- Size: Rake Message Header
txse_txseequities_seed_rake_v1_5.rake_message_header.size =
  txse_txseequities_seed_rake_v1_5.message_length.size + 
  txse_txseequities_seed_rake_v1_5.packet_type.size

-- Display: Rake Message Header
txse_txseequities_seed_rake_v1_5.rake_message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Rake Message Header
txse_txseequities_seed_rake_v1_5.rake_message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Signed Fixed Width Integer
  index, message_length = txse_txseequities_seed_rake_v1_5.message_length.dissect(buffer, index, packet, parent)

  -- Packet Type: 1 Byte Signed Fixed Width Integer Enum with 8 values
  index, packet_type = txse_txseequities_seed_rake_v1_5.packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Rake Message Header
txse_txseequities_seed_rake_v1_5.rake_message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.rake_message_header, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.rake_message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.rake_message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.rake_message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Rake Tcp Message: Rake Tcp Message sent by the Exchange to the Member

txse_txseequities_seed_rake_v1_5.server_rake_tcp_message = {}

-- Display: Server Rake Tcp Message
txse_txseequities_seed_rake_v1_5.server_rake_tcp_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Rake Tcp Message
txse_txseequities_seed_rake_v1_5.server_rake_tcp_message.fields = function(buffer, offset, packet, parent, size_of_server_rake_tcp_message)
  local index = offset

  -- Rake Message Header: Struct of 2 fields
  index, rake_message_header = txse_txseequities_seed_rake_v1_5.rake_message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Type
  local packet_type = buffer(index - 1, 1):int()

  -- Server Payload: Runtime Type with 4 branches
  index = txse_txseequities_seed_rake_v1_5.server_payload.dissect(buffer, index, packet, parent, packet_type)

  return index
end

-- Dissect: Server Rake Tcp Message
txse_txseequities_seed_rake_v1_5.server_rake_tcp_message.dissect = function(buffer, offset, packet, parent, size_of_server_rake_tcp_message)
  local index = offset + size_of_server_rake_tcp_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.server_rake_tcp_message, buffer(offset, 0))
    local decoded, failure = pcall(txse_txseequities_seed_rake_v1_5.server_rake_tcp_message.fields, bounded, offset, packet, parent, size_of_server_rake_tcp_message)
    if not decoded then
      undecoded(failure, parent, omi_txse_txseequities_seed_rake_v1_5.experts.undecoded, "Server Rake Tcp Message does not decode within its "..size_of_server_rake_tcp_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_txse_txseequities_seed_rake_v1_5.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Rake Tcp Message reads "..(failure - offset).." of its "..size_of_server_rake_tcp_message.." bytes")
    end
    tree.set_len(parent, size_of_server_rake_tcp_message)
    local display = txse_txseequities_seed_rake_v1_5.server_rake_tcp_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(txse_txseequities_seed_rake_v1_5.server_rake_tcp_message.fields, bounded, offset, packet, parent, size_of_server_rake_tcp_message)
    if not decoded then
      undecoded(failure, parent, omi_txse_txseequities_seed_rake_v1_5.experts.undecoded, "Server Rake Tcp Message does not decode within its "..size_of_server_rake_tcp_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_txse_txseequities_seed_rake_v1_5.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Rake Tcp Message reads "..(failure - offset).." of its "..size_of_server_rake_tcp_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Rake Tcp Message
local server_rake_tcp_message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < txse_txseequities_seed_rake_v1_5.rake_message_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):le_int() + 2

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-----------------------------------------------------------------------
-- Server Packet: Rake Packet sent by the Exchange

txse_txseequities_seed_rake_v1_5.server_packet = {}

-- Verify required size of Tcp packet
txse_txseequities_seed_rake_v1_5.server_packet.requiredsize = function(buffer)
  return buffer:len() >= txse_txseequities_seed_rake_v1_5.rake_message_header.size
end

-- Dissect Server Packet
txse_txseequities_seed_rake_v1_5.server_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Server Rake Tcp Message
  local end_of_payload = buffer:len()

  -- Server Rake Tcp Message: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_rake_tcp_message = server_rake_tcp_message_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_rake_tcp_message < 3 then
      parent:add_proto_expert_info(omi_txse_txseequities_seed_rake_v1_5.experts.message_length_too_small, "Server Rake Tcp Message of "..size_of_server_rake_tcp_message.." bytes ends inside its Rake Message Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_rake_tcp_message):tvb()
      index = txse_txseequities_seed_rake_v1_5.server_rake_tcp_message.dissect(frame, index, packet, parent, size_of_server_rake_tcp_message)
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
-- Mass Cancel Bit Fields: Bitfield used in MassCancel, MassCancelAccepted, and MassCancelRejected
-- messages.

txse_txseequities_seed_rake_v1_5.mass_cancel_bit_fields = {}

-- Size: Mass Cancel Bit Fields
txse_txseequities_seed_rake_v1_5.mass_cancel_bit_fields.size = 1

-- Parse: Mass Cancel Bit Fields
txse_txseequities_seed_rake_v1_5.mass_cancel_bit_fields.parse = TvbRange.le_uint

-- Display: Mass Cancel Bit Fields
txse_txseequities_seed_rake_v1_5.mass_cancel_bit_fields.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Exclude Auction Orders flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Exclude Auction Orders"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Mass Cancel Bit Fields
txse_txseequities_seed_rake_v1_5.mass_cancel_bit_fields.bits = function(range, value, packet, parent)

  -- Exclude Auction Orders: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.exclude_auction_orders, range, value)

  -- Reserved 7: 7 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_7, range, value)
end

-- Dissect: Mass Cancel Bit Fields
txse_txseequities_seed_rake_v1_5.mass_cancel_bit_fields.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.mass_cancel_bit_fields.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.mass_cancel_bit_fields.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.mass_cancel_bit_fields.display(range, value, packet, parent)
  local element = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_bit_fields, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.mass_cancel_bit_fields.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Mass Cancel Presence Bits: Presence bit flags for optional fields in the enclosing message.

txse_txseequities_seed_rake_v1_5.mass_cancel_presence_bits = {}

-- Size: Mass Cancel Presence Bits
txse_txseequities_seed_rake_v1_5.mass_cancel_presence_bits.size = 1

-- Parse: Mass Cancel Presence Bits
txse_txseequities_seed_rake_v1_5.mass_cancel_presence_bits.parse = TvbRange.le_uint

-- Display: Mass Cancel Presence Bits
txse_txseequities_seed_rake_v1_5.mass_cancel_presence_bits.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Has Mass Cancel Mpid flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Has Mass Cancel Mpid"
  end
  -- Is Has Mass Cancel Sender Comp flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Has Mass Cancel Sender Comp"
  end
  -- Is Has Mass Cancel Member Group flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Has Mass Cancel Member Group"
  end
  -- Is Has Mass Cancel Cl Ord Id flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Has Mass Cancel Cl Ord Id"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Mass Cancel Presence Bits
txse_txseequities_seed_rake_v1_5.mass_cancel_presence_bits.bits = function(range, value, packet, parent)

  -- Has Mass Cancel Mpid: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_mass_cancel_mpid, range, value)

  -- Has Mass Cancel Sender Comp: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_mass_cancel_sender_comp, range, value)

  -- Has Mass Cancel Member Group: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_mass_cancel_member_group, range, value)

  -- Has Mass Cancel Cl Ord Id: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_mass_cancel_cl_ord_id, range, value)

  -- Reserved 4: 4 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_4, range, value)
end

-- Dissect: Mass Cancel Presence Bits
txse_txseequities_seed_rake_v1_5.mass_cancel_presence_bits.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.mass_cancel_presence_bits.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.mass_cancel_presence_bits.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.mass_cancel_presence_bits.display(range, value, packet, parent)
  local element = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_presence_bits, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.mass_cancel_presence_bits.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Mass Cancel Message: Cancels all resting orders matching the specified scope and optional
-- filters.

txse_txseequities_seed_rake_v1_5.mass_cancel_message = {}

-- Calculate size of: Mass Cancel Message
txse_txseequities_seed_rake_v1_5.mass_cancel_message.size = function(buffer, offset)
  local index = 0

  index = index + txse_txseequities_seed_rake_v1_5.mass_cancel_presence_bits.size

  index = index + txse_txseequities_seed_rake_v1_5.mass_cancel_request_id.size

  index = index + txse_txseequities_seed_rake_v1_5.mass_cancel_scope.size

  index = index + txse_txseequities_seed_rake_v1_5.mass_cancel_bit_fields.size

  local mass_cancel_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.band(mass_cancel_presence_bits, 0x01) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.mass_cancel_mpid.size

  end

  local mass_cancel_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(mass_cancel_presence_bits, 0x02), 1) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.mass_cancel_sender_comp.size

  end

  local mass_cancel_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(mass_cancel_presence_bits, 0x04), 2) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.mass_cancel_member_group.size

  end

  local mass_cancel_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(mass_cancel_presence_bits, 0x08), 3) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.mass_cancel_cl_ord_id.size

  end

  return index
end

-- Display: Mass Cancel Message
txse_txseequities_seed_rake_v1_5.mass_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Cancel Message
txse_txseequities_seed_rake_v1_5.mass_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Mass Cancel Presence Bits: Struct of 5 fields
  index, mass_cancel_presence_bits = txse_txseequities_seed_rake_v1_5.mass_cancel_presence_bits.dissect(buffer, index, packet, parent)

  -- Mass Cancel Request Id: Long
  index, mass_cancel_request_id = txse_txseequities_seed_rake_v1_5.mass_cancel_request_id.dissect(buffer, index, packet, parent)

  -- Mass Cancel Scope: Enum
  index, mass_cancel_scope = txse_txseequities_seed_rake_v1_5.mass_cancel_scope.dissect(buffer, index, packet, parent)

  -- Mass Cancel Bit Fields: Struct of 2 fields
  index, mass_cancel_bit_fields = txse_txseequities_seed_rake_v1_5.mass_cancel_bit_fields.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Mass Cancel Mpid
  local mass_cancel_mpid = nil

  local mass_cancel_mpid_exists = bit.band(mass_cancel_presence_bits, 0x01) == 1

  if mass_cancel_mpid_exists then
    index, mass_cancel_mpid = txse_txseequities_seed_rake_v1_5.mass_cancel_mpid.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Mass Cancel Sender Comp
  local mass_cancel_sender_comp = nil

  local mass_cancel_sender_comp_exists = bit.rshift(bit.band(mass_cancel_presence_bits, 0x02), 1) == 1

  if mass_cancel_sender_comp_exists then
    index, mass_cancel_sender_comp = txse_txseequities_seed_rake_v1_5.mass_cancel_sender_comp.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Mass Cancel Member Group
  local mass_cancel_member_group = nil

  local mass_cancel_member_group_exists = bit.rshift(bit.band(mass_cancel_presence_bits, 0x04), 2) == 1

  if mass_cancel_member_group_exists then
    index, mass_cancel_member_group = txse_txseequities_seed_rake_v1_5.mass_cancel_member_group.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Mass Cancel Cl Ord Id
  local mass_cancel_cl_ord_id = nil

  local mass_cancel_cl_ord_id_exists = bit.rshift(bit.band(mass_cancel_presence_bits, 0x08), 3) == 1

  if mass_cancel_cl_ord_id_exists then
    index, mass_cancel_cl_ord_id = txse_txseequities_seed_rake_v1_5.mass_cancel_cl_ord_id.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Mass Cancel Message
txse_txseequities_seed_rake_v1_5.mass_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.mass_cancel_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.mass_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.mass_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.mass_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Replace Order Bit Fields: Bitfield used in ReplaceOrder, OrderReplaced, and ReplaceRejected
-- messages.

txse_txseequities_seed_rake_v1_5.replace_order_bit_fields = {}

-- Size: Replace Order Bit Fields
txse_txseequities_seed_rake_v1_5.replace_order_bit_fields.size = 2

-- Parse: Replace Order Bit Fields
txse_txseequities_seed_rake_v1_5.replace_order_bit_fields.parse = TvbRange.le_uint

-- Display: Replace Order Bit Fields
txse_txseequities_seed_rake_v1_5.replace_order_bit_fields.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Locate Required flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Is Locate Required"
  end
  -- Is Replace Order Is Iso flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Replace Order Is Iso"
  end
  -- Is Replace Order Is Post Only flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Replace Order Is Post Only"
  end
  -- Is Replace Order Cancel At Entry If Crossed flag set?
  if bit.band(value, 0x0040) ~= 0 then
    flags[#flags + 1] = "Replace Order Cancel At Entry If Crossed"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Replace Order Bit Fields
txse_txseequities_seed_rake_v1_5.replace_order_bit_fields.bits = function(range, value, packet, parent)

  -- Side: 3 Bit Unsigned Fixed Width Integer Enum with 4 values
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.side, range, value)

  -- Is Locate Required: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.is_locate_required, range, value)

  -- Replace Order Is Iso: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_is_iso, range, value)

  -- Replace Order Is Post Only: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_is_post_only, range, value)

  -- Replace Order Cancel At Entry If Crossed: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_cancel_at_entry_if_crossed, range, value)

  -- Reserved 9: 9 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_9, range, value)
end

-- Dissect: Replace Order Bit Fields
txse_txseequities_seed_rake_v1_5.replace_order_bit_fields.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.replace_order_bit_fields.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.replace_order_bit_fields.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.replace_order_bit_fields.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_bit_fields, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.replace_order_bit_fields.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Replace Order Presence Bits: Presence bit flags for optional fields in the enclosing message.

txse_txseequities_seed_rake_v1_5.replace_order_presence_bits = {}

-- Size: Replace Order Presence Bits
txse_txseequities_seed_rake_v1_5.replace_order_presence_bits.size = 2

-- Parse: Replace Order Presence Bits
txse_txseequities_seed_rake_v1_5.replace_order_presence_bits.parse = TvbRange.le_uint

-- Display: Replace Order Presence Bits
txse_txseequities_seed_rake_v1_5.replace_order_presence_bits.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Has Replace Order Price flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Has Replace Order Price"
  end
  -- Is Has Replace Order Order Qty flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Has Replace Order Order Qty"
  end
  -- Is Has Replace Order Max Floor Qty flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Has Replace Order Max Floor Qty"
  end
  -- Is Has Replace Order Self Match Scope flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Has Replace Order Self Match Scope"
  end
  -- Is Has Replace Order Self Match Instruction flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Has Replace Order Self Match Instruction"
  end
  -- Is Has Replace Order Price Slide Instruction flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Has Replace Order Price Slide Instruction"
  end
  -- Is Has Replace Order Reference Price Target flag set?
  if bit.band(value, 0x0040) ~= 0 then
    flags[#flags + 1] = "Has Replace Order Reference Price Target"
  end
  -- Is Has Replace Order Locate Broker flag set?
  if bit.band(value, 0x0080) ~= 0 then
    flags[#flags + 1] = "Has Replace Order Locate Broker"
  end
  -- Is Has Replace Order Min Qty flag set?
  if bit.band(value, 0x0100) ~= 0 then
    flags[#flags + 1] = "Has Replace Order Min Qty"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Replace Order Presence Bits
txse_txseequities_seed_rake_v1_5.replace_order_presence_bits.bits = function(range, value, packet, parent)

  -- Has Replace Order Price: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_order_price, range, value)

  -- Has Replace Order Order Qty: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_order_order_qty, range, value)

  -- Has Replace Order Max Floor Qty: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_order_max_floor_qty, range, value)

  -- Has Replace Order Self Match Scope: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_order_self_match_scope, range, value)

  -- Has Replace Order Self Match Instruction: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_order_self_match_instruction, range, value)

  -- Has Replace Order Price Slide Instruction: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_order_price_slide_instruction, range, value)

  -- Has Replace Order Reference Price Target: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_order_reference_price_target, range, value)

  -- Has Replace Order Locate Broker: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_order_locate_broker, range, value)

  -- Has Replace Order Min Qty: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_replace_order_min_qty, range, value)

  -- Reserved 7: 7 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_7, range, value)
end

-- Dissect: Replace Order Presence Bits
txse_txseequities_seed_rake_v1_5.replace_order_presence_bits.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.replace_order_presence_bits.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.replace_order_presence_bits.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.replace_order_presence_bits.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_presence_bits, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.replace_order_presence_bits.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Replace Order Message: Replace an existing order with a new order, always losing priority.

txse_txseequities_seed_rake_v1_5.replace_order_message = {}

-- Calculate size of: Replace Order Message
txse_txseequities_seed_rake_v1_5.replace_order_message.size = function(buffer, offset)
  local index = 0

  index = index + txse_txseequities_seed_rake_v1_5.replace_order_presence_bits.size

  index = index + txse_txseequities_seed_rake_v1_5.cl_ord_id.size

  index = index + txse_txseequities_seed_rake_v1_5.orig_cl_ord_id.size

  index = index + txse_txseequities_seed_rake_v1_5.replace_order_bit_fields.size

  local replace_order_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.band(replace_order_presence_bits, 0x0001) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.replace_order_price.size

  end

  local replace_order_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(replace_order_presence_bits, 0x0002), 1) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.replace_order_order_qty.size

  end

  local replace_order_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(replace_order_presence_bits, 0x0004), 2) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.replace_order_max_floor_qty.size

  end

  local replace_order_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(replace_order_presence_bits, 0x0008), 3) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.replace_order_self_match_scope.size

  end

  local replace_order_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(replace_order_presence_bits, 0x0010), 4) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.replace_order_self_match_instruction.size

  end

  local replace_order_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(replace_order_presence_bits, 0x0020), 5) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.replace_order_price_slide_instruction.size

  end

  local replace_order_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(replace_order_presence_bits, 0x0040), 6) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.replace_order_reference_price_target.size

  end

  local replace_order_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(replace_order_presence_bits, 0x0080), 7) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.replace_order_locate_broker.size

  end

  local replace_order_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(replace_order_presence_bits, 0x0100), 8) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.replace_order_min_qty.size

  end

  return index
end

-- Display: Replace Order Message
txse_txseequities_seed_rake_v1_5.replace_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Replace Order Message
txse_txseequities_seed_rake_v1_5.replace_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Replace Order Presence Bits: Struct of 10 fields
  index, replace_order_presence_bits = txse_txseequities_seed_rake_v1_5.replace_order_presence_bits.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Long
  index, cl_ord_id = txse_txseequities_seed_rake_v1_5.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Long
  index, orig_cl_ord_id = txse_txseequities_seed_rake_v1_5.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Replace Order Bit Fields: Struct of 6 fields
  index, replace_order_bit_fields = txse_txseequities_seed_rake_v1_5.replace_order_bit_fields.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Replace Order Price
  local replace_order_price = nil

  local replace_order_price_exists = bit.band(replace_order_presence_bits, 0x0001) == 1

  if replace_order_price_exists then
    index, replace_order_price = txse_txseequities_seed_rake_v1_5.replace_order_price.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Replace Order Order Qty
  local replace_order_order_qty = nil

  local replace_order_order_qty_exists = bit.rshift(bit.band(replace_order_presence_bits, 0x0002), 1) == 1

  if replace_order_order_qty_exists then
    index, replace_order_order_qty = txse_txseequities_seed_rake_v1_5.replace_order_order_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Replace Order Max Floor Qty
  local replace_order_max_floor_qty = nil

  local replace_order_max_floor_qty_exists = bit.rshift(bit.band(replace_order_presence_bits, 0x0004), 2) == 1

  if replace_order_max_floor_qty_exists then
    index, replace_order_max_floor_qty = txse_txseequities_seed_rake_v1_5.replace_order_max_floor_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Replace Order Self Match Scope
  local replace_order_self_match_scope = nil

  local replace_order_self_match_scope_exists = bit.rshift(bit.band(replace_order_presence_bits, 0x0008), 3) == 1

  if replace_order_self_match_scope_exists then
    index, replace_order_self_match_scope = txse_txseequities_seed_rake_v1_5.replace_order_self_match_scope.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Replace Order Self Match Instruction
  local replace_order_self_match_instruction = nil

  local replace_order_self_match_instruction_exists = bit.rshift(bit.band(replace_order_presence_bits, 0x0010), 4) == 1

  if replace_order_self_match_instruction_exists then
    index, replace_order_self_match_instruction = txse_txseequities_seed_rake_v1_5.replace_order_self_match_instruction.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Replace Order Price Slide Instruction
  local replace_order_price_slide_instruction = nil

  local replace_order_price_slide_instruction_exists = bit.rshift(bit.band(replace_order_presence_bits, 0x0020), 5) == 1

  if replace_order_price_slide_instruction_exists then
    index, replace_order_price_slide_instruction = txse_txseequities_seed_rake_v1_5.replace_order_price_slide_instruction.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Replace Order Reference Price Target
  local replace_order_reference_price_target = nil

  local replace_order_reference_price_target_exists = bit.rshift(bit.band(replace_order_presence_bits, 0x0040), 6) == 1

  if replace_order_reference_price_target_exists then
    index, replace_order_reference_price_target = txse_txseequities_seed_rake_v1_5.replace_order_reference_price_target.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Replace Order Locate Broker
  local replace_order_locate_broker = nil

  local replace_order_locate_broker_exists = bit.rshift(bit.band(replace_order_presence_bits, 0x0080), 7) == 1

  if replace_order_locate_broker_exists then
    index, replace_order_locate_broker = txse_txseequities_seed_rake_v1_5.replace_order_locate_broker.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Replace Order Min Qty
  local replace_order_min_qty = nil

  local replace_order_min_qty_exists = bit.rshift(bit.band(replace_order_presence_bits, 0x0100), 8) == 1

  if replace_order_min_qty_exists then
    index, replace_order_min_qty = txse_txseequities_seed_rake_v1_5.replace_order_min_qty.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Replace Order Message
txse_txseequities_seed_rake_v1_5.replace_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.replace_order_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.replace_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.replace_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.replace_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Modify Order Bit Fields: Bitfield used in ModifyOrder, OrderModified, and ModifyRejected
-- messages.

txse_txseequities_seed_rake_v1_5.modify_order_bit_fields = {}

-- Size: Modify Order Bit Fields
txse_txseequities_seed_rake_v1_5.modify_order_bit_fields.size = 1

-- Parse: Modify Order Bit Fields
txse_txseequities_seed_rake_v1_5.modify_order_bit_fields.parse = TvbRange.le_uint

-- Display: Modify Order Bit Fields
txse_txseequities_seed_rake_v1_5.modify_order_bit_fields.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Locate Required flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Is Locate Required"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Modify Order Bit Fields
txse_txseequities_seed_rake_v1_5.modify_order_bit_fields.bits = function(range, value, packet, parent)

  -- Side: 3 Bit Unsigned Fixed Width Integer Enum with 4 values
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.side, range, value)

  -- Is Locate Required: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.is_locate_required, range, value)

  -- Reserved 4: 4 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_4, range, value)
end

-- Dissect: Modify Order Bit Fields
txse_txseequities_seed_rake_v1_5.modify_order_bit_fields.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.modify_order_bit_fields.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.modify_order_bit_fields.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.modify_order_bit_fields.display(range, value, packet, parent)
  local element = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.modify_order_bit_fields, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.modify_order_bit_fields.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Modify Order Presence Bits: Presence bit flags for optional fields in the enclosing message.

txse_txseequities_seed_rake_v1_5.modify_order_presence_bits = {}

-- Size: Modify Order Presence Bits
txse_txseequities_seed_rake_v1_5.modify_order_presence_bits.size = 1

-- Parse: Modify Order Presence Bits
txse_txseequities_seed_rake_v1_5.modify_order_presence_bits.parse = TvbRange.le_uint

-- Display: Modify Order Presence Bits
txse_txseequities_seed_rake_v1_5.modify_order_presence_bits.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Has Modify Order Order Qty flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Has Modify Order Order Qty"
  end
  -- Is Has Modify Order Bit Fields flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Has Modify Order Bit Fields"
  end
  -- Is Has Modify Order Locate Broker flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Has Modify Order Locate Broker"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Modify Order Presence Bits
txse_txseequities_seed_rake_v1_5.modify_order_presence_bits.bits = function(range, value, packet, parent)

  -- Has Modify Order Order Qty: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_modify_order_order_qty, range, value)

  -- Has Modify Order Bit Fields: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_modify_order_bit_fields, range, value)

  -- Has Modify Order Locate Broker: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_modify_order_locate_broker, range, value)

  -- Reserved 5: 5 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_5, range, value)
end

-- Dissect: Modify Order Presence Bits
txse_txseequities_seed_rake_v1_5.modify_order_presence_bits.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.modify_order_presence_bits.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.modify_order_presence_bits.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.modify_order_presence_bits.display(range, value, packet, parent)
  local element = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.modify_order_presence_bits, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.modify_order_presence_bits.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Modify Order Message: Request to modify an existing order without losing book priority.

txse_txseequities_seed_rake_v1_5.modify_order_message = {}

-- Calculate size of: Modify Order Message
txse_txseequities_seed_rake_v1_5.modify_order_message.size = function(buffer, offset)
  local index = 0

  index = index + txse_txseequities_seed_rake_v1_5.modify_order_presence_bits.size

  index = index + txse_txseequities_seed_rake_v1_5.cl_ord_id.size

  index = index + txse_txseequities_seed_rake_v1_5.orig_cl_ord_id.size

  local modify_order_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.band(modify_order_presence_bits, 0x01) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.modify_order_order_qty.size

  end

  local modify_order_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(modify_order_presence_bits, 0x02), 1) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.modify_order_bit_fields.size

  end

  local modify_order_presence_bits = buffer(offset + 0, 1):le_uint()

  if bit.rshift(bit.band(modify_order_presence_bits, 0x04), 2) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.modify_order_locate_broker.size

  end

  return index
end

-- Display: Modify Order Message
txse_txseequities_seed_rake_v1_5.modify_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Message
txse_txseequities_seed_rake_v1_5.modify_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Modify Order Presence Bits: Struct of 4 fields
  index, modify_order_presence_bits = txse_txseequities_seed_rake_v1_5.modify_order_presence_bits.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Long
  index, cl_ord_id = txse_txseequities_seed_rake_v1_5.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: Long
  index, orig_cl_ord_id = txse_txseequities_seed_rake_v1_5.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Modify Order Order Qty
  local modify_order_order_qty = nil

  local modify_order_order_qty_exists = bit.band(modify_order_presence_bits, 0x01) == 1

  if modify_order_order_qty_exists then
    index, modify_order_order_qty = txse_txseequities_seed_rake_v1_5.modify_order_order_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Modify Order Bit Fields
  local modify_order_bit_fields = nil

  local modify_order_bit_fields_exists = bit.rshift(bit.band(modify_order_presence_bits, 0x02), 1) == 1

  if modify_order_bit_fields_exists then

    -- Modify Order Bit Fields: Struct of 3 fields
    index, modify_order_bit_fields = txse_txseequities_seed_rake_v1_5.modify_order_bit_fields.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Modify Order Locate Broker
  local modify_order_locate_broker = nil

  local modify_order_locate_broker_exists = bit.rshift(bit.band(modify_order_presence_bits, 0x04), 2) == 1

  if modify_order_locate_broker_exists then
    index, modify_order_locate_broker = txse_txseequities_seed_rake_v1_5.modify_order_locate_broker.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Modify Order Message
txse_txseequities_seed_rake_v1_5.modify_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.modify_order_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.modify_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.modify_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.modify_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Cancel Order Message: Cancel all outstanding shares of an order.

txse_txseequities_seed_rake_v1_5.cancel_order_message = {}

-- Size: Cancel Order Message
txse_txseequities_seed_rake_v1_5.cancel_order_message.size =
  txse_txseequities_seed_rake_v1_5.orig_cl_ord_id.size

-- Display: Cancel Order Message
txse_txseequities_seed_rake_v1_5.cancel_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel Order Message
txse_txseequities_seed_rake_v1_5.cancel_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Orig Cl Ord Id: Long
  index, orig_cl_ord_id = txse_txseequities_seed_rake_v1_5.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cancel Order Message
txse_txseequities_seed_rake_v1_5.cancel_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.cancel_order_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.cancel_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.cancel_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.cancel_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Order Bit Fields: Bitfield used in MarketOrder, MarketOrderAccepted, and
-- MarketOrderRejected messages.

txse_txseequities_seed_rake_v1_5.market_order_bit_fields = {}

-- Size: Market Order Bit Fields
txse_txseequities_seed_rake_v1_5.market_order_bit_fields.size = 2

-- Parse: Market Order Bit Fields
txse_txseequities_seed_rake_v1_5.market_order_bit_fields.parse = TvbRange.le_uint

-- Display: Market Order Bit Fields
txse_txseequities_seed_rake_v1_5.market_order_bit_fields.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Locate Required flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Is Locate Required"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Market Order Bit Fields
txse_txseequities_seed_rake_v1_5.market_order_bit_fields.bits = function(range, value, packet, parent)

  -- Side: 3 Bit Unsigned Fixed Width Integer Enum with 4 values
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.side, range, value)

  -- Is Locate Required: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.is_locate_required, range, value)

  -- Time In Force: 4 Bit Unsigned Fixed Width Integer Enum with 7 values
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.time_in_force, range, value)

  -- Order Capacity: 3 Bit Unsigned Fixed Width Integer Enum with 3 values
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_capacity, range, value)

  -- Reserved 5: 5 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_5, range, value)
end

-- Dissect: Market Order Bit Fields
txse_txseequities_seed_rake_v1_5.market_order_bit_fields.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.market_order_bit_fields.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.market_order_bit_fields.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.market_order_bit_fields.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_bit_fields, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.market_order_bit_fields.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Market Order Presence Bits: Presence bit flags for optional fields in the enclosing message.

txse_txseequities_seed_rake_v1_5.market_order_presence_bits = {}

-- Size: Market Order Presence Bits
txse_txseequities_seed_rake_v1_5.market_order_presence_bits.size = 2

-- Parse: Market Order Presence Bits
txse_txseequities_seed_rake_v1_5.market_order_presence_bits.parse = TvbRange.le_uint

-- Display: Market Order Presence Bits
txse_txseequities_seed_rake_v1_5.market_order_presence_bits.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Has Market Order Self Match Scope flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Has Market Order Self Match Scope"
  end
  -- Is Has Market Order Self Match Instruction flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Has Market Order Self Match Instruction"
  end
  -- Is Has Market Order User Data flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Has Market Order User Data"
  end
  -- Is Has Market Order Mpid flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Has Market Order Mpid"
  end
  -- Is Has Market Order Member Group flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Has Market Order Member Group"
  end
  -- Is Has Market Order Locate Broker flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Has Market Order Locate Broker"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Market Order Presence Bits
txse_txseequities_seed_rake_v1_5.market_order_presence_bits.bits = function(range, value, packet, parent)

  -- Has Market Order Self Match Scope: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_self_match_scope, range, value)

  -- Has Market Order Self Match Instruction: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_self_match_instruction, range, value)

  -- Has Market Order User Data: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_user_data, range, value)

  -- Has Market Order Mpid: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_mpid, range, value)

  -- Has Market Order Member Group: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_member_group, range, value)

  -- Has Market Order Locate Broker: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_market_order_locate_broker, range, value)

  -- Reserved 10: 10 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_10, range, value)
end

-- Dissect: Market Order Presence Bits
txse_txseequities_seed_rake_v1_5.market_order_presence_bits.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.market_order_presence_bits.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.market_order_presence_bits.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.market_order_presence_bits.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_presence_bits, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.market_order_presence_bits.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Market Order Message: Client-specified market order.

txse_txseequities_seed_rake_v1_5.market_order_message = {}

-- Calculate size of: Market Order Message
txse_txseequities_seed_rake_v1_5.market_order_message.size = function(buffer, offset)
  local index = 0

  index = index + txse_txseequities_seed_rake_v1_5.market_order_presence_bits.size

  index = index + txse_txseequities_seed_rake_v1_5.cl_ord_id.size

  index = index + txse_txseequities_seed_rake_v1_5.order_qty.size

  index = index + txse_txseequities_seed_rake_v1_5.market_order_bit_fields.size

  index = index + txse_txseequities_seed_rake_v1_5.symbol_id.size

  local market_order_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.band(market_order_presence_bits, 0x0001) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.market_order_self_match_scope.size

  end

  local market_order_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(market_order_presence_bits, 0x0002), 1) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.market_order_self_match_instruction.size

  end

  local market_order_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(market_order_presence_bits, 0x0004), 2) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.market_order_user_data.size

  end

  local market_order_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(market_order_presence_bits, 0x0008), 3) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.market_order_mpid.size

  end

  local market_order_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(market_order_presence_bits, 0x0010), 4) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.market_order_member_group.size

  end

  local market_order_presence_bits = buffer(offset + 0, 2):le_uint()

  if bit.rshift(bit.band(market_order_presence_bits, 0x0020), 5) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.market_order_locate_broker.size

  end

  return index
end

-- Display: Market Order Message
txse_txseequities_seed_rake_v1_5.market_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Order Message
txse_txseequities_seed_rake_v1_5.market_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Order Presence Bits: Struct of 7 fields
  index, market_order_presence_bits = txse_txseequities_seed_rake_v1_5.market_order_presence_bits.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Long
  index, cl_ord_id = txse_txseequities_seed_rake_v1_5.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Qty: Int
  index, order_qty = txse_txseequities_seed_rake_v1_5.order_qty.dissect(buffer, index, packet, parent)

  -- Market Order Bit Fields: Struct of 5 fields
  index, market_order_bit_fields = txse_txseequities_seed_rake_v1_5.market_order_bit_fields.dissect(buffer, index, packet, parent)

  -- Symbol Id: Short
  index, symbol_id = txse_txseequities_seed_rake_v1_5.symbol_id.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Market Order Self Match Scope
  local market_order_self_match_scope = nil

  local market_order_self_match_scope_exists = bit.band(market_order_presence_bits, 0x0001) == 1

  if market_order_self_match_scope_exists then
    index, market_order_self_match_scope = txse_txseequities_seed_rake_v1_5.market_order_self_match_scope.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Market Order Self Match Instruction
  local market_order_self_match_instruction = nil

  local market_order_self_match_instruction_exists = bit.rshift(bit.band(market_order_presence_bits, 0x0002), 1) == 1

  if market_order_self_match_instruction_exists then
    index, market_order_self_match_instruction = txse_txseequities_seed_rake_v1_5.market_order_self_match_instruction.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Market Order User Data
  local market_order_user_data = nil

  local market_order_user_data_exists = bit.rshift(bit.band(market_order_presence_bits, 0x0004), 2) == 1

  if market_order_user_data_exists then
    index, market_order_user_data = txse_txseequities_seed_rake_v1_5.market_order_user_data.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Market Order Mpid
  local market_order_mpid = nil

  local market_order_mpid_exists = bit.rshift(bit.band(market_order_presence_bits, 0x0008), 3) == 1

  if market_order_mpid_exists then
    index, market_order_mpid = txse_txseequities_seed_rake_v1_5.market_order_mpid.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Market Order Member Group
  local market_order_member_group = nil

  local market_order_member_group_exists = bit.rshift(bit.band(market_order_presence_bits, 0x0010), 4) == 1

  if market_order_member_group_exists then
    index, market_order_member_group = txse_txseequities_seed_rake_v1_5.market_order_member_group.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Market Order Locate Broker
  local market_order_locate_broker = nil

  local market_order_locate_broker_exists = bit.rshift(bit.band(market_order_presence_bits, 0x0020), 5) == 1

  if market_order_locate_broker_exists then
    index, market_order_locate_broker = txse_txseequities_seed_rake_v1_5.market_order_locate_broker.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Market Order Message
txse_txseequities_seed_rake_v1_5.market_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.market_order_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.market_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.market_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.market_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Limit Order Bit Fields: Bitfield used in LimitOrder, LimitOrderAccepted, and LimitOrderRejected
-- messages.

txse_txseequities_seed_rake_v1_5.limit_order_bit_fields = {}

-- Size: Limit Order Bit Fields
txse_txseequities_seed_rake_v1_5.limit_order_bit_fields.size = 4

-- Parse: Limit Order Bit Fields
txse_txseequities_seed_rake_v1_5.limit_order_bit_fields.parse = TvbRange.le_uint

-- Display: Limit Order Bit Fields
txse_txseequities_seed_rake_v1_5.limit_order_bit_fields.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Locate Required flag set?
  if bit.band(value, 0x00000008) ~= 0 then
    flags[#flags + 1] = "Is Locate Required"
  end
  -- Is Is Iso flag set?
  if bit.band(value, 0x00000800) ~= 0 then
    flags[#flags + 1] = "Is Iso"
  end
  -- Is Is Hidden flag set?
  if bit.band(value, 0x00001000) ~= 0 then
    flags[#flags + 1] = "Is Hidden"
  end
  -- Is Is Post Only flag set?
  if bit.band(value, 0x00002000) ~= 0 then
    flags[#flags + 1] = "Is Post Only"
  end
  -- Is Cancel At Entry If Crossed flag set?
  if bit.band(value, 0x00004000) ~= 0 then
    flags[#flags + 1] = "Cancel At Entry If Crossed"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Limit Order Bit Fields
txse_txseequities_seed_rake_v1_5.limit_order_bit_fields.bits = function(range, value, packet, parent)

  -- Side: 3 Bit Unsigned Fixed Width Integer Enum with 4 values
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.side, range, value)

  -- Is Locate Required: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.is_locate_required, range, value)

  -- Time In Force: 4 Bit Unsigned Fixed Width Integer Enum with 7 values
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.time_in_force, range, value)

  -- Order Capacity: 3 Bit Unsigned Fixed Width Integer Enum with 3 values
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.order_capacity, range, value)

  -- Is Iso: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.is_iso, range, value)

  -- Is Hidden: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.is_hidden, range, value)

  -- Is Post Only: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.is_post_only, range, value)

  -- Cancel At Entry If Crossed: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.cancel_at_entry_if_crossed, range, value)

  -- Reserved 17: 17 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_17, range, value)
end

-- Dissect: Limit Order Bit Fields
txse_txseequities_seed_rake_v1_5.limit_order_bit_fields.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.limit_order_bit_fields.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_bit_fields.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_bit_fields.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_bit_fields, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.limit_order_bit_fields.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Limit Order Presence Bits: Presence bit flags for optional fields in the enclosing message.

txse_txseequities_seed_rake_v1_5.limit_order_presence_bits = {}

-- Size: Limit Order Presence Bits
txse_txseequities_seed_rake_v1_5.limit_order_presence_bits.size = 4

-- Parse: Limit Order Presence Bits
txse_txseequities_seed_rake_v1_5.limit_order_presence_bits.parse = TvbRange.le_uint

-- Display: Limit Order Presence Bits
txse_txseequities_seed_rake_v1_5.limit_order_presence_bits.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Has Limit Order Self Match Scope flag set?
  if bit.band(value, 0x00000001) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Self Match Scope"
  end
  -- Is Has Limit Order Self Match Instruction flag set?
  if bit.band(value, 0x00000002) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Self Match Instruction"
  end
  -- Is Has Limit Order Price Slide Instruction flag set?
  if bit.band(value, 0x00000004) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Price Slide Instruction"
  end
  -- Is Has Limit Order Min Qty flag set?
  if bit.band(value, 0x00000008) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Min Qty"
  end
  -- Is Has Limit Order Max Floor Qty flag set?
  if bit.band(value, 0x00000010) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Max Floor Qty"
  end
  -- Is Has Limit Order Max Replenish Qty Range flag set?
  if bit.band(value, 0x00000020) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Max Replenish Qty Range"
  end
  -- Is Has Limit Order Max Replenish Time Range flag set?
  if bit.band(value, 0x00000040) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Max Replenish Time Range"
  end
  -- Is Has Limit Order Reference Price Target flag set?
  if bit.band(value, 0x00000080) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Reference Price Target"
  end
  -- Is Has Limit Order Expire Time flag set?
  if bit.band(value, 0x00000100) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Expire Time"
  end
  -- Is Has Limit Order User Data flag set?
  if bit.band(value, 0x00000200) ~= 0 then
    flags[#flags + 1] = "Has Limit Order User Data"
  end
  -- Is Has Limit Order Mpid flag set?
  if bit.band(value, 0x00000400) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Mpid"
  end
  -- Is Has Limit Order Member Group flag set?
  if bit.band(value, 0x00000800) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Member Group"
  end
  -- Is Has Limit Order Locate Broker flag set?
  if bit.band(value, 0x00001000) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Locate Broker"
  end
  -- Is Has Limit Order Min Qty Instruction flag set?
  if bit.band(value, 0x00002000) ~= 0 then
    flags[#flags + 1] = "Has Limit Order Min Qty Instruction"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Limit Order Presence Bits
txse_txseequities_seed_rake_v1_5.limit_order_presence_bits.bits = function(range, value, packet, parent)

  -- Has Limit Order Self Match Scope: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_self_match_scope, range, value)

  -- Has Limit Order Self Match Instruction: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_self_match_instruction, range, value)

  -- Has Limit Order Price Slide Instruction: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_price_slide_instruction, range, value)

  -- Has Limit Order Min Qty: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_min_qty, range, value)

  -- Has Limit Order Max Floor Qty: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_max_floor_qty, range, value)

  -- Has Limit Order Max Replenish Qty Range: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_max_replenish_qty_range, range, value)

  -- Has Limit Order Max Replenish Time Range: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_max_replenish_time_range, range, value)

  -- Has Limit Order Reference Price Target: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_reference_price_target, range, value)

  -- Has Limit Order Expire Time: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_expire_time, range, value)

  -- Has Limit Order User Data: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_user_data, range, value)

  -- Has Limit Order Mpid: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_mpid, range, value)

  -- Has Limit Order Member Group: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_member_group, range, value)

  -- Has Limit Order Locate Broker: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_locate_broker, range, value)

  -- Has Limit Order Min Qty Instruction: 1 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.has_limit_order_min_qty_instruction, range, value)

  -- Reserved 18: 18 Bit
  tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.reserved_18, range, value)
end

-- Dissect: Limit Order Presence Bits
txse_txseequities_seed_rake_v1_5.limit_order_presence_bits.dissect = function(buffer, offset, packet, parent)
  local size = txse_txseequities_seed_rake_v1_5.limit_order_presence_bits.size
  local range = buffer(offset, size)
  local value = txse_txseequities_seed_rake_v1_5.limit_order_presence_bits.parse(range)
  local display = txse_txseequities_seed_rake_v1_5.limit_order_presence_bits.display(range, value, packet, parent)
  local element = tree.add_le(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_presence_bits, range, display)

  if show.structs then
    txse_txseequities_seed_rake_v1_5.limit_order_presence_bits.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Limit Order Message: Client-specified limit order.

txse_txseequities_seed_rake_v1_5.limit_order_message = {}

-- Calculate size of: Limit Order Message
txse_txseequities_seed_rake_v1_5.limit_order_message.size = function(buffer, offset)
  local index = 0

  index = index + txse_txseequities_seed_rake_v1_5.limit_order_presence_bits.size

  index = index + txse_txseequities_seed_rake_v1_5.cl_ord_id.size

  index = index + txse_txseequities_seed_rake_v1_5.order_qty.size

  index = index + txse_txseequities_seed_rake_v1_5.limit_order_bit_fields.size

  index = index + txse_txseequities_seed_rake_v1_5.symbol_id.size

  index = index + txse_txseequities_seed_rake_v1_5.price.size

  local limit_order_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.band(limit_order_presence_bits, 0x00000001) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_self_match_scope.size

  end

  local limit_order_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_presence_bits, 0x00000002), 1) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_self_match_instruction.size

  end

  local limit_order_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_presence_bits, 0x00000004), 2) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_price_slide_instruction.size

  end

  local limit_order_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_presence_bits, 0x00000008), 3) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_min_qty.size

  end

  local limit_order_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_presence_bits, 0x00000010), 4) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_max_floor_qty.size

  end

  local limit_order_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_presence_bits, 0x00000020), 5) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_max_replenish_qty_range.size

  end

  local limit_order_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_presence_bits, 0x00000040), 6) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_max_replenish_time_range.size

  end

  local limit_order_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_presence_bits, 0x00000080), 7) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_reference_price_target.size

  end

  local limit_order_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_presence_bits, 0x00000100), 8) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_expire_time.size

  end

  local limit_order_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_presence_bits, 0x00000200), 9) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_user_data.size

  end

  local limit_order_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_presence_bits, 0x00000400), 10) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_mpid.size

  end

  local limit_order_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_presence_bits, 0x00000800), 11) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_member_group.size

  end

  local limit_order_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_presence_bits, 0x00001000), 12) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_locate_broker.size

  end

  local limit_order_presence_bits = buffer(offset + 0, 4):le_uint()

  if bit.rshift(bit.band(limit_order_presence_bits, 0x00002000), 13) == 1 then
    index = index + txse_txseequities_seed_rake_v1_5.limit_order_min_qty_instruction.size

  end

  return index
end

-- Display: Limit Order Message
txse_txseequities_seed_rake_v1_5.limit_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Limit Order Message
txse_txseequities_seed_rake_v1_5.limit_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Limit Order Presence Bits: Struct of 15 fields
  index, limit_order_presence_bits = txse_txseequities_seed_rake_v1_5.limit_order_presence_bits.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: Long
  index, cl_ord_id = txse_txseequities_seed_rake_v1_5.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Order Qty: Int
  index, order_qty = txse_txseequities_seed_rake_v1_5.order_qty.dissect(buffer, index, packet, parent)

  -- Limit Order Bit Fields: Struct of 9 fields
  index, limit_order_bit_fields = txse_txseequities_seed_rake_v1_5.limit_order_bit_fields.dissect(buffer, index, packet, parent)

  -- Symbol Id: Short
  index, symbol_id = txse_txseequities_seed_rake_v1_5.symbol_id.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = txse_txseequities_seed_rake_v1_5.price.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Limit Order Self Match Scope
  local limit_order_self_match_scope = nil

  local limit_order_self_match_scope_exists = bit.band(limit_order_presence_bits, 0x00000001) == 1

  if limit_order_self_match_scope_exists then
    index, limit_order_self_match_scope = txse_txseequities_seed_rake_v1_5.limit_order_self_match_scope.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Self Match Instruction
  local limit_order_self_match_instruction = nil

  local limit_order_self_match_instruction_exists = bit.rshift(bit.band(limit_order_presence_bits, 0x00000002), 1) == 1

  if limit_order_self_match_instruction_exists then
    index, limit_order_self_match_instruction = txse_txseequities_seed_rake_v1_5.limit_order_self_match_instruction.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Price Slide Instruction
  local limit_order_price_slide_instruction = nil

  local limit_order_price_slide_instruction_exists = bit.rshift(bit.band(limit_order_presence_bits, 0x00000004), 2) == 1

  if limit_order_price_slide_instruction_exists then
    index, limit_order_price_slide_instruction = txse_txseequities_seed_rake_v1_5.limit_order_price_slide_instruction.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Min Qty
  local limit_order_min_qty = nil

  local limit_order_min_qty_exists = bit.rshift(bit.band(limit_order_presence_bits, 0x00000008), 3) == 1

  if limit_order_min_qty_exists then
    index, limit_order_min_qty = txse_txseequities_seed_rake_v1_5.limit_order_min_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Max Floor Qty
  local limit_order_max_floor_qty = nil

  local limit_order_max_floor_qty_exists = bit.rshift(bit.band(limit_order_presence_bits, 0x00000010), 4) == 1

  if limit_order_max_floor_qty_exists then
    index, limit_order_max_floor_qty = txse_txseequities_seed_rake_v1_5.limit_order_max_floor_qty.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Max Replenish Qty Range
  local limit_order_max_replenish_qty_range = nil

  local limit_order_max_replenish_qty_range_exists = bit.rshift(bit.band(limit_order_presence_bits, 0x00000020), 5) == 1

  if limit_order_max_replenish_qty_range_exists then
    index, limit_order_max_replenish_qty_range = txse_txseequities_seed_rake_v1_5.limit_order_max_replenish_qty_range.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Max Replenish Time Range
  local limit_order_max_replenish_time_range = nil

  local limit_order_max_replenish_time_range_exists = bit.rshift(bit.band(limit_order_presence_bits, 0x00000040), 6) == 1

  if limit_order_max_replenish_time_range_exists then
    index, limit_order_max_replenish_time_range = txse_txseequities_seed_rake_v1_5.limit_order_max_replenish_time_range.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Reference Price Target
  local limit_order_reference_price_target = nil

  local limit_order_reference_price_target_exists = bit.rshift(bit.band(limit_order_presence_bits, 0x00000080), 7) == 1

  if limit_order_reference_price_target_exists then
    index, limit_order_reference_price_target = txse_txseequities_seed_rake_v1_5.limit_order_reference_price_target.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Expire Time
  local limit_order_expire_time = nil

  local limit_order_expire_time_exists = bit.rshift(bit.band(limit_order_presence_bits, 0x00000100), 8) == 1

  if limit_order_expire_time_exists then
    index, limit_order_expire_time = txse_txseequities_seed_rake_v1_5.limit_order_expire_time.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order User Data
  local limit_order_user_data = nil

  local limit_order_user_data_exists = bit.rshift(bit.band(limit_order_presence_bits, 0x00000200), 9) == 1

  if limit_order_user_data_exists then
    index, limit_order_user_data = txse_txseequities_seed_rake_v1_5.limit_order_user_data.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Mpid
  local limit_order_mpid = nil

  local limit_order_mpid_exists = bit.rshift(bit.band(limit_order_presence_bits, 0x00000400), 10) == 1

  if limit_order_mpid_exists then
    index, limit_order_mpid = txse_txseequities_seed_rake_v1_5.limit_order_mpid.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Member Group
  local limit_order_member_group = nil

  local limit_order_member_group_exists = bit.rshift(bit.band(limit_order_presence_bits, 0x00000800), 11) == 1

  if limit_order_member_group_exists then
    index, limit_order_member_group = txse_txseequities_seed_rake_v1_5.limit_order_member_group.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Locate Broker
  local limit_order_locate_broker = nil

  local limit_order_locate_broker_exists = bit.rshift(bit.band(limit_order_presence_bits, 0x00001000), 12) == 1

  if limit_order_locate_broker_exists then
    index, limit_order_locate_broker = txse_txseequities_seed_rake_v1_5.limit_order_locate_broker.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Limit Order Min Qty Instruction
  local limit_order_min_qty_instruction = nil

  local limit_order_min_qty_instruction_exists = bit.rshift(bit.band(limit_order_presence_bits, 0x00002000), 13) == 1

  if limit_order_min_qty_instruction_exists then
    index, limit_order_min_qty_instruction = txse_txseequities_seed_rake_v1_5.limit_order_min_qty_instruction.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Limit Order Message
txse_txseequities_seed_rake_v1_5.limit_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.limit_order_message, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.limit_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.limit_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.limit_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Unsequenced Message: Branch

txse_txseequities_seed_rake_v1_5.unsequenced_message = {}

-- Dispatch: Unsequenced Message
txse_txseequities_seed_rake_v1_5.unsequenced_message.dispatch = {
  [76] = txse_txseequities_seed_rake_v1_5.limit_order_message.dissect,
  [65] = txse_txseequities_seed_rake_v1_5.market_order_message.dissect,
  [67] = txse_txseequities_seed_rake_v1_5.cancel_order_message.dissect,
  [77] = txse_txseequities_seed_rake_v1_5.modify_order_message.dissect,
  [82] = txse_txseequities_seed_rake_v1_5.replace_order_message.dissect,
  [86] = txse_txseequities_seed_rake_v1_5.mass_cancel_message.dissect,
}

-- Dissect: Unsequenced Message
txse_txseequities_seed_rake_v1_5.unsequenced_message.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = txse_txseequities_seed_rake_v1_5.unsequenced_message.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Tcp Unsequenced Message: Send message from member to higher level protocol at exchange

txse_txseequities_seed_rake_v1_5.tcp_unsequenced_message = {}

-- Read runtime size of: Tcp Unsequenced Message
txse_txseequities_seed_rake_v1_5.tcp_unsequenced_message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 3, 2):le_int()

  return message_length - 1
end

-- Display: Tcp Unsequenced Message
txse_txseequities_seed_rake_v1_5.tcp_unsequenced_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tcp Unsequenced Message
txse_txseequities_seed_rake_v1_5.tcp_unsequenced_message.fields = function(buffer, offset, packet, parent, size_of_tcp_unsequenced_message)
  local index = offset

  -- Message Type: Byte
  index, message_type = txse_txseequities_seed_rake_v1_5.message_type.dissect(buffer, index, packet, parent)

  -- Unsequenced Message: Runtime Type with 6 branches
  index = txse_txseequities_seed_rake_v1_5.unsequenced_message.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Tcp Unsequenced Message
txse_txseequities_seed_rake_v1_5.tcp_unsequenced_message.dissect = function(buffer, offset, packet, parent, size_of_tcp_unsequenced_message)
  local size_of_tcp_unsequenced_message = txse_txseequities_seed_rake_v1_5.tcp_unsequenced_message.size(buffer, offset)
  local index = offset + size_of_tcp_unsequenced_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.tcp_unsequenced_message, buffer(offset, 0))
    local current = txse_txseequities_seed_rake_v1_5.tcp_unsequenced_message.fields(buffer, offset, packet, parent, size_of_tcp_unsequenced_message)
    tree.set_len(parent, size_of_tcp_unsequenced_message)
    local display = txse_txseequities_seed_rake_v1_5.tcp_unsequenced_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    txse_txseequities_seed_rake_v1_5.tcp_unsequenced_message.fields(buffer, offset, packet, parent, size_of_tcp_unsequenced_message)

    return index
  end
end

-----------------------------------------------------------------------
-- Logon Request Packet: Must be the first message a Member sends to the Exchange after establishing
-- a TCP/IP connection

txse_txseequities_seed_rake_v1_5.logon_request_packet = {}

-- Size: Logon Request Packet
txse_txseequities_seed_rake_v1_5.logon_request_packet.size =
  txse_txseequities_seed_rake_v1_5.session.size + 
  txse_txseequities_seed_rake_v1_5.sender_comp.size + 
  txse_txseequities_seed_rake_v1_5.token.size + 
  txse_txseequities_seed_rake_v1_5.next_sequence_number.size

-- Display: Logon Request Packet
txse_txseequities_seed_rake_v1_5.logon_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Request Packet
txse_txseequities_seed_rake_v1_5.logon_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: Long
  index, session = txse_txseequities_seed_rake_v1_5.session.dissect(buffer, index, packet, parent)

  -- Sender Comp: Str(8)
  index, sender_comp = txse_txseequities_seed_rake_v1_5.sender_comp.dissect(buffer, index, packet, parent)

  -- Token: Str(8)
  index, token = txse_txseequities_seed_rake_v1_5.token.dissect(buffer, index, packet, parent)

  -- Next Sequence Number: Long
  index, next_sequence_number = txse_txseequities_seed_rake_v1_5.next_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logon Request Packet
txse_txseequities_seed_rake_v1_5.logon_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.logon_request_packet, buffer(offset, 0))
    local index = txse_txseequities_seed_rake_v1_5.logon_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = txse_txseequities_seed_rake_v1_5.logon_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return txse_txseequities_seed_rake_v1_5.logon_request_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Payload: Branch

txse_txseequities_seed_rake_v1_5.client_payload = {}

-- Dispatch: Client Payload
txse_txseequities_seed_rake_v1_5.client_payload.dispatch = {
  [53] = txse_txseequities_seed_rake_v1_5.logon_request_packet.dissect,
  [54] = txse_txseequities_seed_rake_v1_5.tcp_unsequenced_message.dissect,
}

-- Dissect: Client Payload
txse_txseequities_seed_rake_v1_5.client_payload.dissect = function(buffer, offset, packet, parent, packet_type)
  local dissect = txse_txseequities_seed_rake_v1_5.client_payload.dispatch[packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Client Rake Tcp Message: Rake Tcp Message sent by the Member to the Exchange

txse_txseequities_seed_rake_v1_5.client_rake_tcp_message = {}

-- Display: Client Rake Tcp Message
txse_txseequities_seed_rake_v1_5.client_rake_tcp_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Rake Tcp Message
txse_txseequities_seed_rake_v1_5.client_rake_tcp_message.fields = function(buffer, offset, packet, parent, size_of_client_rake_tcp_message)
  local index = offset

  -- Rake Message Header: Struct of 2 fields
  index, rake_message_header = txse_txseequities_seed_rake_v1_5.rake_message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Type
  local packet_type = buffer(index - 1, 1):int()

  -- Client Payload: Runtime Type with 2 branches
  index = txse_txseequities_seed_rake_v1_5.client_payload.dissect(buffer, index, packet, parent, packet_type)

  return index
end

-- Dissect: Client Rake Tcp Message
txse_txseequities_seed_rake_v1_5.client_rake_tcp_message.dissect = function(buffer, offset, packet, parent, size_of_client_rake_tcp_message)
  local index = offset + size_of_client_rake_tcp_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5.fields.client_rake_tcp_message, buffer(offset, 0))
    local decoded, failure = pcall(txse_txseequities_seed_rake_v1_5.client_rake_tcp_message.fields, bounded, offset, packet, parent, size_of_client_rake_tcp_message)
    if not decoded then
      undecoded(failure, parent, omi_txse_txseequities_seed_rake_v1_5.experts.undecoded, "Client Rake Tcp Message does not decode within its "..size_of_client_rake_tcp_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_txse_txseequities_seed_rake_v1_5.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Rake Tcp Message reads "..(failure - offset).." of its "..size_of_client_rake_tcp_message.." bytes")
    end
    tree.set_len(parent, size_of_client_rake_tcp_message)
    local display = txse_txseequities_seed_rake_v1_5.client_rake_tcp_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(txse_txseequities_seed_rake_v1_5.client_rake_tcp_message.fields, bounded, offset, packet, parent, size_of_client_rake_tcp_message)
    if not decoded then
      undecoded(failure, parent, omi_txse_txseequities_seed_rake_v1_5.experts.undecoded, "Client Rake Tcp Message does not decode within its "..size_of_client_rake_tcp_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_txse_txseequities_seed_rake_v1_5.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Rake Tcp Message reads "..(failure - offset).." of its "..size_of_client_rake_tcp_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Rake Tcp Message
local client_rake_tcp_message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < txse_txseequities_seed_rake_v1_5.rake_message_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):le_int() + 2

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-----------------------------------------------------------------------
-- Client Packet: Rake Packet sent by the Member

txse_txseequities_seed_rake_v1_5.client_packet = {}

-- Verify required size of Tcp packet
txse_txseequities_seed_rake_v1_5.client_packet.requiredsize = function(buffer)
  return buffer:len() >= txse_txseequities_seed_rake_v1_5.rake_message_header.size
end

-- Dissect Client Packet
txse_txseequities_seed_rake_v1_5.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Rake Tcp Message
  local end_of_payload = buffer:len()

  -- Client Rake Tcp Message: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_rake_tcp_message = client_rake_tcp_message_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_rake_tcp_message < 3 then
      parent:add_proto_expert_info(omi_txse_txseequities_seed_rake_v1_5.experts.message_length_too_small, "Client Rake Tcp Message of "..size_of_client_rake_tcp_message.." bytes ends inside its Rake Message Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_rake_tcp_message):tvb()
      index = txse_txseequities_seed_rake_v1_5.client_rake_tcp_message.dissect(frame, index, packet, parent, size_of_client_rake_tcp_message)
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
function omi_txse_txseequities_seed_rake_v1_5.init()
end

-- Connection roles for Txse TxseEquities Seed Rake 1.5: Client is the initiator, Server is the acceptor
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
txse_txseequities_seed_rake_v1_5.role = function(packet, buffer)
  if omi_txse_txseequities_seed_rake_v1_5.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_txse_txseequities_seed_rake_v1_5.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_txse_txseequities_seed_rake_v1_5.prefs.acceptor_port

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
    if buffer ~= nil and not txse_txseequities_seed_rake_v1_5.client_packet.fingerprint(buffer) and txse_txseequities_seed_rake_v1_5.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_txse_txseequities_seed_rake_v1_5.prefs.swap_sides then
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
txse_txseequities_seed_rake_v1_5.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Txse TxseEquities Seed Rake 1.5
function omi_txse_txseequities_seed_rake_v1_5.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_txse_txseequities_seed_rake_v1_5.name

  local role = txse_txseequities_seed_rake_v1_5.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5, buffer(), omi_txse_txseequities_seed_rake_v1_5.description, "("..buffer:len().." Bytes)")
    return txse_txseequities_seed_rake_v1_5.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_txse_txseequities_seed_rake_v1_5, buffer(), omi_txse_txseequities_seed_rake_v1_5.description, "("..buffer:len().." Bytes)")
  return txse_txseequities_seed_rake_v1_5.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
txse_txseequities_seed_rake_v1_5.client_packet.fingerprint = function(buffer)
  if buffer:len() < 3 then
    return false
  end

  local packet_type = buffer(2, 1):int()

  -- Logon Request Packet
  if packet_type == 53 then
    return true
  end

  -- Tcp Unsequenced Message: carries the application messages, which tell this protocol from others sharing the session framing
  if packet_type == 54 then
    if buffer:len() < 4 then
      return false
    end

    local message_type = buffer(3, 1):int()

    -- Limit Order Message
    if message_type == 76 then
      return true
    end

    -- Market Order Message
    if message_type == 65 then
      return true
    end

    -- Cancel Order Message
    if message_type == 67 then
      return true
    end

    -- Modify Order Message
    if message_type == 77 then
      return true
    end

    -- Replace Order Message
    if message_type == 82 then
      return true
    end

    -- Mass Cancel Message
    if message_type == 86 then
      return true
    end

    return false
  end

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
txse_txseequities_seed_rake_v1_5.server_packet.fingerprint = function(buffer)
  if buffer:len() < 3 then
    return false
  end

  local packet_type = buffer(2, 1):int()

  -- Debug Message
  if packet_type == 48 then
    return true
  end

  -- End Of Session Message
  if packet_type == 52 then
    return true
  end

  -- Logon Response Message
  if packet_type == 49 then
    return true
  end

  -- Tcp Sequenced Message
  if packet_type == 50 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Txse TxseEquities Seed Rake 1.5 (Tcp)
local function omi_txse_txseequities_seed_rake_v1_5_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not txse_txseequities_seed_rake_v1_5.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not txse_txseequities_seed_rake_v1_5.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_txse_txseequities_seed_rake_v1_5
  omi_txse_txseequities_seed_rake_v1_5.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Txse TxseEquities Seed Rake 1.5 (Tcp)
local function omi_txse_txseequities_seed_rake_v1_5_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not txse_txseequities_seed_rake_v1_5.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not txse_txseequities_seed_rake_v1_5.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_txse_txseequities_seed_rake_v1_5
  omi_txse_txseequities_seed_rake_v1_5.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Txse TxseEquities Seed Rake 1.5 (Tcp): apply the heuristic of the sender's connection role
local function omi_txse_txseequities_seed_rake_v1_5_tcp_heuristic(buffer, packet, parent)
  local role = txse_txseequities_seed_rake_v1_5.role(packet)
  local initiator = omi_txse_txseequities_seed_rake_v1_5_tcp_initiator_heuristic
  local acceptor = omi_txse_txseequities_seed_rake_v1_5_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  txse_txseequities_seed_rake_v1_5.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  txse_txseequities_seed_rake_v1_5.swap(packet)

  return false
end

-- Register Heuristics for Txse TxseEquities Seed Rake 1.5
omi_txse_txseequities_seed_rake_v1_5:register_heuristic("tcp", omi_txse_txseequities_seed_rake_v1_5_tcp_heuristic)

-- Register Txse TxseEquities Seed Rake 1.5 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_txse_txseequities_seed_rake_v1_5)
