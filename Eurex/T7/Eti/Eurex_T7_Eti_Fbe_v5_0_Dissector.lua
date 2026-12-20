-----------------------------------------------------------------------
-- Eurex T7 Eti Fbe v5.0 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Eurex Exchange
--   Version: 5.0
--   Publication: Monday, May 22, 2017
--   Model: Eurex.T7.Eti.Fbe.v5.0
--   Specification: T7-Enhanced-Trading-Interface-Manual.v5.pdf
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

-- Eurex T7 Eti Fbe 5.0 Protocol
local omi_eurex_t7_eti_fbe_v5_0 = Proto("Omi.Eurex.T7.Eti.Fbe.v5.0", "Eurex T7 Eti Fbe 5.0")

-- Protocol table
local eurex_t7_eti_fbe_v5_0 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Eurex T7 Eti Fbe 5.0 Fields
omi_eurex_t7_eti_fbe_v5_0.fields.account = ProtoField.new("Account", "eurex.t7.eti.fbe.v5.0.account", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.alignment_padding = ProtoField.new("Alignment Padding", "eurex.t7.eti.fbe.v5.0.alignmentpadding", ftypes.BYTES, nil, nil, nil, "Alignment")
omi_eurex_t7_eti_fbe_v5_0.fields.alloc_id = ProtoField.new("Alloc Id", "eurex.t7.eti.fbe.v5.0.allocid", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.alloc_qty = ProtoField.new("Alloc Qty", "eurex.t7.eti.fbe.v5.0.allocqty", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.appl_beg_msg_id = ProtoField.new("Appl Beg Msg Id", "eurex.t7.eti.fbe.v5.0.applbegmsgid", ftypes.BYTES)
omi_eurex_t7_eti_fbe_v5_0.fields.appl_beg_seq_num = ProtoField.new("Appl Beg Seq Num", "eurex.t7.eti.fbe.v5.0.applbegseqnum", ftypes.UINT64)
omi_eurex_t7_eti_fbe_v5_0.fields.appl_end_msg_id = ProtoField.new("Appl End Msg Id", "eurex.t7.eti.fbe.v5.0.applendmsgid", ftypes.BYTES)
omi_eurex_t7_eti_fbe_v5_0.fields.appl_end_seq_num = ProtoField.new("Appl End Seq Num", "eurex.t7.eti.fbe.v5.0.applendseqnum", ftypes.UINT64)
omi_eurex_t7_eti_fbe_v5_0.fields.appl_id = ProtoField.new("Appl Id", "eurex.t7.eti.fbe.v5.0.applid", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.appl_id_status = ProtoField.new("Appl Id Status", "eurex.t7.eti.fbe.v5.0.applidstatus", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.appl_msg_id = ProtoField.new("Appl Msg Id", "eurex.t7.eti.fbe.v5.0.applmsgid", ftypes.BYTES)
omi_eurex_t7_eti_fbe_v5_0.fields.appl_resend_flag = ProtoField.new("Appl Resend Flag", "eurex.t7.eti.fbe.v5.0.applresendflag", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.appl_seq_indicator = ProtoField.new("Appl Seq Indicator", "eurex.t7.eti.fbe.v5.0.applseqindicator", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.appl_seq_num = ProtoField.new("Appl Seq Num", "eurex.t7.eti.fbe.v5.0.applseqnum", ftypes.UINT64)
omi_eurex_t7_eti_fbe_v5_0.fields.appl_seq_status = ProtoField.new("Appl Seq Status", "eurex.t7.eti.fbe.v5.0.applseqstatus", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.appl_seq_trade_date = ProtoField.new("Appl Seq Trade Date", "eurex.t7.eti.fbe.v5.0.applseqtradedate", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.appl_sub_id = ProtoField.new("Appl Sub Id", "eurex.t7.eti.fbe.v5.0.applsubid", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.appl_total_message_count = ProtoField.new("Appl Total Message Count", "eurex.t7.eti.fbe.v5.0.appltotalmessagecount", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.appl_usage_orders = ProtoField.new("Appl Usage Orders", "eurex.t7.eti.fbe.v5.0.applusageorders", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.appl_usage_quotes = ProtoField.new("Appl Usage Quotes", "eurex.t7.eti.fbe.v5.0.applusagequotes", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.application_system_name = ProtoField.new("Application System Name", "eurex.t7.eti.fbe.v5.0.applicationsystemname", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.application_system_vendor = ProtoField.new("Application System Vendor", "eurex.t7.eti.fbe.v5.0.applicationsystemvendor", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.application_system_version = ProtoField.new("Application System Version", "eurex.t7.eti.fbe.v5.0.applicationsystemversion", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.bid_cxl_size = ProtoField.new("Bid Cxl Size", "eurex.t7.eti.fbe.v5.0.bidcxlsize", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.bid_px = ProtoField.new("Bid Px", "eurex.t7.eti.fbe.v5.0.bidpx", ftypes.DOUBLE)
omi_eurex_t7_eti_fbe_v5_0.fields.bid_size = ProtoField.new("Bid Size", "eurex.t7.eti.fbe.v5.0.bidsize", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.body_len = ProtoField.new("Body Len", "eurex.t7.eti.fbe.v5.0.bodylen", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.cl_ord_id = ProtoField.new("Cl Ord Id", "eurex.t7.eti.fbe.v5.0.clordid", ftypes.UINT64)
omi_eurex_t7_eti_fbe_v5_0.fields.clearing_trade_price = ProtoField.new("Clearing Trade Price", "eurex.t7.eti.fbe.v5.0.clearingtradeprice", ftypes.DOUBLE)
omi_eurex_t7_eti_fbe_v5_0.fields.clearing_trade_qty = ProtoField.new("Clearing Trade Qty", "eurex.t7.eti.fbe.v5.0.clearingtradeqty", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.compliance_id = ProtoField.new("Compliance Id", "eurex.t7.eti.fbe.v5.0.complianceid", ftypes.UINT64)
omi_eurex_t7_eti_fbe_v5_0.fields.compliance_text = ProtoField.new("Compliance Text", "eurex.t7.eti.fbe.v5.0.compliancetext", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.crossed = ProtoField.new("Crossed", "eurex.t7.eti.fbe.v5.0.crossed", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.cum_qty = ProtoField.new("Cum Qty", "eurex.t7.eti.fbe.v5.0.cumqty", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.cust_order_handling_inst = ProtoField.new("Cust Order Handling Inst", "eurex.t7.eti.fbe.v5.0.custorderhandlinginst", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.cxl_qty = ProtoField.new("Cxl Qty", "eurex.t7.eti.fbe.v5.0.cxlqty", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.default_cstm_appl_ver_id = ProtoField.new("Default Cstm Appl Ver Id", "eurex.t7.eti.fbe.v5.0.defaultcstmapplverid", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.delete_reason = ProtoField.new("Delete Reason", "eurex.t7.eti.fbe.v5.0.deletereason", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.delta = ProtoField.new("Delta", "eurex.t7.eti.fbe.v5.0.delta", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.enrichment_rule_id = ProtoField.new("Enrichment Rule Id", "eurex.t7.eti.fbe.v5.0.enrichmentruleid", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.enrichment_rules_grp_comp = ProtoField.new("Enrichment Rules Grp Comp", "eurex.t7.eti.fbe.v5.0.enrichmentrulesgrpcomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.event_date = ProtoField.new("Event Date", "eurex.t7.eti.fbe.v5.0.eventdate", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.event_type = ProtoField.new("Event Type", "eurex.t7.eti.fbe.v5.0.eventtype", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.exec_id_utc = ProtoField.new("Exec Id", "eurex.t7.eti.fbe.v5.0.execid.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eurex_t7_eti_fbe_v5_0.fields.exec_id = ProtoField.new("Exec Id", "eurex.t7.eti.fbe.v5.0.execid", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eurex_t7_eti_fbe_v5_0.fields.exec_inst = ProtoField.new("Exec Inst", "eurex.t7.eti.fbe.v5.0.execinst", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.exec_restatement_reason = ProtoField.new("Exec Restatement Reason", "eurex.t7.eti.fbe.v5.0.execrestatementreason", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.exec_type = ProtoField.new("Exec Type", "eurex.t7.eti.fbe.v5.0.exectype", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.exercise_style = ProtoField.new("Exercise Style", "eurex.t7.eti.fbe.v5.0.exercisestyle", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.expire_date = ProtoField.new("Expire Date", "eurex.t7.eti.fbe.v5.0.expiredate", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.exposure_duration = ProtoField.new("Exposure Duration", "eurex.t7.eti.fbe.v5.0.exposureduration", ftypes.INT64)
omi_eurex_t7_eti_fbe_v5_0.fields.fill_exec_id = ProtoField.new("Fill Exec Id", "eurex.t7.eti.fbe.v5.0.fillexecid", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.fill_liquidity_ind = ProtoField.new("Fill Liquidity Ind", "eurex.t7.eti.fbe.v5.0.fillliquidityind", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.fill_match_id = ProtoField.new("Fill Match Id", "eurex.t7.eti.fbe.v5.0.fillmatchid", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.fill_px = ProtoField.new("Fill Px", "eurex.t7.eti.fbe.v5.0.fillpx", ftypes.DOUBLE)
omi_eurex_t7_eti_fbe_v5_0.fields.fill_qty = ProtoField.new("Fill Qty", "eurex.t7.eti.fbe.v5.0.fillqty", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.fill_ref_id = ProtoField.new("Fill Ref Id", "eurex.t7.eti.fbe.v5.0.fillrefid", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.fills_grp_comp = ProtoField.new("Fills Grp Comp", "eurex.t7.eti.fbe.v5.0.fillsgrpcomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.fix_engine_name = ProtoField.new("Fix Engine Name", "eurex.t7.eti.fbe.v5.0.fixenginename", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.fix_engine_vendor = ProtoField.new("Fix Engine Vendor", "eurex.t7.eti.fbe.v5.0.fixenginevendor", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.fix_engine_version = ProtoField.new("Fix Engine Version", "eurex.t7.eti.fbe.v5.0.fixengineversion", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.free_text_1 = ProtoField.new("Free Text 1", "eurex.t7.eti.fbe.v5.0.freetext1", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.free_text_2 = ProtoField.new("Free Text 2", "eurex.t7.eti.fbe.v5.0.freetext2", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.free_text_3 = ProtoField.new("Free Text 3", "eurex.t7.eti.fbe.v5.0.freetext3", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.gateway_id = ProtoField.new("Gateway Id", "eurex.t7.eti.fbe.v5.0.gatewayid", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.gateway_sub_id = ProtoField.new("Gateway Sub Id", "eurex.t7.eti.fbe.v5.0.gatewaysubid", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.headline = ProtoField.new("Headline", "eurex.t7.eti.fbe.v5.0.headline", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.heart_bt_int = ProtoField.new("Heart Bt Int", "eurex.t7.eti.fbe.v5.0.heartbtint", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.hedge_type = ProtoField.new("Hedge Type", "eurex.t7.eti.fbe.v5.0.hedgetype", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.high_limit_price = ProtoField.new("High Limit Price", "eurex.t7.eti.fbe.v5.0.highlimitprice", ftypes.DOUBLE)
omi_eurex_t7_eti_fbe_v5_0.fields.implied_market_indicator = ProtoField.new("Implied Market Indicator", "eurex.t7.eti.fbe.v5.0.impliedmarketindicator", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.individual_alloc_id = ProtoField.new("Individual Alloc Id", "eurex.t7.eti.fbe.v5.0.individualallocid", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.instr_attrib_type = ProtoField.new("Instr Attrib Type", "eurex.t7.eti.fbe.v5.0.instrattribtype", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.instr_attrib_value = ProtoField.new("Instr Attrib Value", "eurex.t7.eti.fbe.v5.0.instrattribvalue", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.instrmnt_leg_exec_grp_comp = ProtoField.new("Instrmnt Leg Exec Grp Comp", "eurex.t7.eti.fbe.v5.0.instrmntlegexecgrpcomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.instrmt_leg_grp_comp = ProtoField.new("Instrmt Leg Grp Comp", "eurex.t7.eti.fbe.v5.0.instrmtleggrpcomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.instrument_attribute_grp_comp = ProtoField.new("Instrument Attribute Grp Comp", "eurex.t7.eti.fbe.v5.0.instrumentattributegrpcomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.instrument_event_grp_comp = ProtoField.new("Instrument Event Grp Comp", "eurex.t7.eti.fbe.v5.0.instrumenteventgrpcomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.last_entity_processed = ProtoField.new("Last Entity Processed", "eurex.t7.eti.fbe.v5.0.lastentityprocessed", ftypes.BYTES)
omi_eurex_t7_eti_fbe_v5_0.fields.last_fragment = ProtoField.new("Last Fragment", "eurex.t7.eti.fbe.v5.0.lastfragment", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.last_px = ProtoField.new("Last Px", "eurex.t7.eti.fbe.v5.0.lastpx", ftypes.DOUBLE)
omi_eurex_t7_eti_fbe_v5_0.fields.last_qty = ProtoField.new("Last Qty", "eurex.t7.eti.fbe.v5.0.lastqty", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.last_update_time_utc = ProtoField.new("Last Update Time", "eurex.t7.eti.fbe.v5.0.lastupdatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eurex_t7_eti_fbe_v5_0.fields.last_update_time = ProtoField.new("Last Update Time", "eurex.t7.eti.fbe.v5.0.lastupdatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eurex_t7_eti_fbe_v5_0.fields.leaves_qty = ProtoField.new("Leaves Qty", "eurex.t7.eti.fbe.v5.0.leavesqty", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.leg_account = ProtoField.new("Leg Account", "eurex.t7.eti.fbe.v5.0.legaccount", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.leg_exec_id = ProtoField.new("Leg Exec Id", "eurex.t7.eti.fbe.v5.0.legexecid", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.leg_last_px = ProtoField.new("Leg Last Px", "eurex.t7.eti.fbe.v5.0.leglastpx", ftypes.DOUBLE)
omi_eurex_t7_eti_fbe_v5_0.fields.leg_last_qty = ProtoField.new("Leg Last Qty", "eurex.t7.eti.fbe.v5.0.leglastqty", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.leg_ord_grp_comp = ProtoField.new("Leg Ord Grp Comp", "eurex.t7.eti.fbe.v5.0.legordgrpcomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.leg_position_effect = ProtoField.new("Leg Position Effect", "eurex.t7.eti.fbe.v5.0.legpositioneffect", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.leg_price = ProtoField.new("Leg Price", "eurex.t7.eti.fbe.v5.0.legprice", ftypes.DOUBLE)
omi_eurex_t7_eti_fbe_v5_0.fields.leg_ratio_qty = ProtoField.new("Leg Ratio Qty", "eurex.t7.eti.fbe.v5.0.legratioqty", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.leg_security_id = ProtoField.new("Leg Security Id", "eurex.t7.eti.fbe.v5.0.legsecurityid", ftypes.INT64)
omi_eurex_t7_eti_fbe_v5_0.fields.leg_security_type = ProtoField.new("Leg Security Type", "eurex.t7.eti.fbe.v5.0.legsecuritytype", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.leg_side = ProtoField.new("Leg Side", "eurex.t7.eti.fbe.v5.0.legside", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.leg_symbol = ProtoField.new("Leg Symbol", "eurex.t7.eti.fbe.v5.0.legsymbol", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.list_update_action = ProtoField.new("List Update Action", "eurex.t7.eti.fbe.v5.0.listupdateaction", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.low_limit_price = ProtoField.new("Low Limit Price", "eurex.t7.eti.fbe.v5.0.lowlimitprice", ftypes.DOUBLE)
omi_eurex_t7_eti_fbe_v5_0.fields.market_id = ProtoField.new("Market Id", "eurex.t7.eti.fbe.v5.0.marketid", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.market_segment_id = ProtoField.new("Market Segment Id", "eurex.t7.eti.fbe.v5.0.marketsegmentid", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.mass_action_reason = ProtoField.new("Mass Action Reason", "eurex.t7.eti.fbe.v5.0.massactionreason", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.mass_action_report_id_utc = ProtoField.new("Mass Action Report Id", "eurex.t7.eti.fbe.v5.0.massactionreportid.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eurex_t7_eti_fbe_v5_0.fields.mass_action_report_id = ProtoField.new("Mass Action Report Id", "eurex.t7.eti.fbe.v5.0.massactionreportid", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eurex_t7_eti_fbe_v5_0.fields.mass_action_type = ProtoField.new("Mass Action Type", "eurex.t7.eti.fbe.v5.0.massactiontype", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.match_date = ProtoField.new("Match Date", "eurex.t7.eti.fbe.v5.0.matchdate", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.match_inst_cross_id = ProtoField.new("Match Inst Cross Id", "eurex.t7.eti.fbe.v5.0.matchinstcrossid", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.match_sub_type = ProtoField.new("Match Sub Type", "eurex.t7.eti.fbe.v5.0.matchsubtype", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.match_type = ProtoField.new("Match Type", "eurex.t7.eti.fbe.v5.0.matchtype", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.matching_engine_status = ProtoField.new("Matching Engine Status", "eurex.t7.eti.fbe.v5.0.matchingenginestatus", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.matching_engine_trade_date = ProtoField.new("Matching Engine Trade Date", "eurex.t7.eti.fbe.v5.0.matchingenginetradedate", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.maturity_date = ProtoField.new("Maturity Date", "eurex.t7.eti.fbe.v5.0.maturitydate", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.message_event_source = ProtoField.new("Message Event Source", "eurex.t7.eti.fbe.v5.0.messageeventsource", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.mm_parameter_grp_comp = ProtoField.new("Mm Parameter Grp Comp", "eurex.t7.eti.fbe.v5.0.mmparametergrpcomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.mm_parameter_report_id_utc = ProtoField.new("Mm Parameter Report Id", "eurex.t7.eti.fbe.v5.0.mmparameterreportid.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eurex_t7_eti_fbe_v5_0.fields.mm_parameter_report_id = ProtoField.new("Mm Parameter Report Id", "eurex.t7.eti.fbe.v5.0.mmparameterreportid", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eurex_t7_eti_fbe_v5_0.fields.msg_seq_num = ProtoField.new("Msg Seq Num", "eurex.t7.eti.fbe.v5.0.msgseqnum", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.multi_leg_reporting_type = ProtoField.new("Multi Leg Reporting Type", "eurex.t7.eti.fbe.v5.0.multilegreportingtype", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.multileg_model = ProtoField.new("Multileg Model", "eurex.t7.eti.fbe.v5.0.multilegmodel", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.network_msg_id = ProtoField.new("Network Msg Id", "eurex.t7.eti.fbe.v5.0.networkmsgid", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.no_enrichment_rules = ProtoField.new("No Enrichment Rules", "eurex.t7.eti.fbe.v5.0.noenrichmentrules", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.no_events = ProtoField.new("No Events", "eurex.t7.eti.fbe.v5.0.noevents", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.no_fills = ProtoField.new("No Fills", "eurex.t7.eti.fbe.v5.0.nofills", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.no_instr_attrib = ProtoField.new("No Instr Attrib", "eurex.t7.eti.fbe.v5.0.noinstrattrib", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.no_leg_execs = ProtoField.new("No Leg Execs", "eurex.t7.eti.fbe.v5.0.nolegexecs", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.no_legs = ProtoField.new("No Legs", "eurex.t7.eti.fbe.v5.0.nolegs", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.no_mm_parameters = ProtoField.new("No Mm Parameters", "eurex.t7.eti.fbe.v5.0.nommparameters", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.no_not_affected_orders = ProtoField.new("No Not Affected Orders", "eurex.t7.eti.fbe.v5.0.nonotaffectedorders", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.no_not_affected_securities = ProtoField.new("No Not Affected Securities", "eurex.t7.eti.fbe.v5.0.nonotaffectedsecurities", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.no_party_details = ProtoField.new("No Party Details", "eurex.t7.eti.fbe.v5.0.nopartydetails", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.no_quote_entries = ProtoField.new("No Quote Entries", "eurex.t7.eti.fbe.v5.0.noquoteentries", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.no_quote_events = ProtoField.new("No Quote Events", "eurex.t7.eti.fbe.v5.0.noquoteevents", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.no_quote_events_index = ProtoField.new("No Quote Events Index", "eurex.t7.eti.fbe.v5.0.noquoteeventsindex", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.no_sessions = ProtoField.new("No Sessions", "eurex.t7.eti.fbe.v5.0.nosessions", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.no_side_allocs = ProtoField.new("No Side Allocs", "eurex.t7.eti.fbe.v5.0.nosideallocs", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.no_underlying_stips = ProtoField.new("No Underlying Stips", "eurex.t7.eti.fbe.v5.0.nounderlyingstips", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.not_aff_orig_cl_ord_id = ProtoField.new("Not Aff Orig Cl Ord Id", "eurex.t7.eti.fbe.v5.0.notafforigclordid", ftypes.UINT64)
omi_eurex_t7_eti_fbe_v5_0.fields.not_affected_order_id = ProtoField.new("Not Affected Order Id", "eurex.t7.eti.fbe.v5.0.notaffectedorderid", ftypes.UINT64)
omi_eurex_t7_eti_fbe_v5_0.fields.not_affected_orders_grp_comp = ProtoField.new("Not Affected Orders Grp Comp", "eurex.t7.eti.fbe.v5.0.notaffectedordersgrpcomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.not_affected_securities_grp_comp = ProtoField.new("Not Affected Securities Grp Comp", "eurex.t7.eti.fbe.v5.0.notaffectedsecuritiesgrpcomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.not_affected_security_id = ProtoField.new("Not Affected Security Id", "eurex.t7.eti.fbe.v5.0.notaffectedsecurityid", ftypes.UINT64)
omi_eurex_t7_eti_fbe_v5_0.fields.notif_header_comp = ProtoField.new("Notif Header Comp", "eurex.t7.eti.fbe.v5.0.notifheadercomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.notification_in_utc = ProtoField.new("Notification In", "eurex.t7.eti.fbe.v5.0.notificationin.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eurex_t7_eti_fbe_v5_0.fields.notification_in = ProtoField.new("Notification In", "eurex.t7.eti.fbe.v5.0.notificationin", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eurex_t7_eti_fbe_v5_0.fields.nr_response_header_me_comp = ProtoField.new("Nr Response Header Me Comp", "eurex.t7.eti.fbe.v5.0.nrresponseheadermecomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.nrbc_header_comp = ProtoField.new("Nrbc Header Comp", "eurex.t7.eti.fbe.v5.0.nrbcheadercomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.number_of_securities = ProtoField.new("Number Of Securities", "eurex.t7.eti.fbe.v5.0.numberofsecurities", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.offer_cxl_size = ProtoField.new("Offer Cxl Size", "eurex.t7.eti.fbe.v5.0.offercxlsize", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.offer_px = ProtoField.new("Offer Px", "eurex.t7.eti.fbe.v5.0.offerpx", ftypes.DOUBLE)
omi_eurex_t7_eti_fbe_v5_0.fields.offer_size = ProtoField.new("Offer Size", "eurex.t7.eti.fbe.v5.0.offersize", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.opt_attribute = ProtoField.new("Opt Attribute", "eurex.t7.eti.fbe.v5.0.optattribute", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.ord_status = ProtoField.new("Ord Status", "eurex.t7.eti.fbe.v5.0.ordstatus", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.ord_type = ProtoField.new("Ord Type", "eurex.t7.eti.fbe.v5.0.ordtype", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.order_category = ProtoField.new("Order Category", "eurex.t7.eti.fbe.v5.0.ordercategory", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.order_id = ProtoField.new("Order Id", "eurex.t7.eti.fbe.v5.0.orderid", ftypes.UINT64)
omi_eurex_t7_eti_fbe_v5_0.fields.order_qty = ProtoField.new("Order Qty", "eurex.t7.eti.fbe.v5.0.orderqty", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.order_routing_indicator = ProtoField.new("Order Routing Indicator", "eurex.t7.eti.fbe.v5.0.orderroutingindicator", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.order_side = ProtoField.new("Order Side", "eurex.t7.eti.fbe.v5.0.orderside", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.orig_cl_ord_id = ProtoField.new("Orig Cl Ord Id", "eurex.t7.eti.fbe.v5.0.origclordid", ftypes.UINT64)
omi_eurex_t7_eti_fbe_v5_0.fields.orig_time_utc = ProtoField.new("Orig Time", "eurex.t7.eti.fbe.v5.0.origtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eurex_t7_eti_fbe_v5_0.fields.orig_time = ProtoField.new("Orig Time", "eurex.t7.eti.fbe.v5.0.origtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eurex_t7_eti_fbe_v5_0.fields.orig_trade_id = ProtoField.new("Orig Trade Id", "eurex.t7.eti.fbe.v5.0.origtradeid", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.ownership_indicator = ProtoField.new("Ownership Indicator", "eurex.t7.eti.fbe.v5.0.ownershipindicator", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.package_id = ProtoField.new("Package Id", "eurex.t7.eti.fbe.v5.0.packageid", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.pad1 = ProtoField.new("Pad1", "eurex.t7.eti.fbe.v5.0.pad1", ftypes.BYTES)
omi_eurex_t7_eti_fbe_v5_0.fields.pad2 = ProtoField.new("Pad2", "eurex.t7.eti.fbe.v5.0.pad2", ftypes.BYTES)
omi_eurex_t7_eti_fbe_v5_0.fields.pad2v2 = ProtoField.new("Pad2v2", "eurex.t7.eti.fbe.v5.0.pad2v2", ftypes.BYTES)
omi_eurex_t7_eti_fbe_v5_0.fields.pad3 = ProtoField.new("Pad3", "eurex.t7.eti.fbe.v5.0.pad3", ftypes.BYTES)
omi_eurex_t7_eti_fbe_v5_0.fields.pad4 = ProtoField.new("Pad4", "eurex.t7.eti.fbe.v5.0.pad4", ftypes.BYTES)
omi_eurex_t7_eti_fbe_v5_0.fields.pad5 = ProtoField.new("Pad5", "eurex.t7.eti.fbe.v5.0.pad5", ftypes.BYTES)
omi_eurex_t7_eti_fbe_v5_0.fields.pad6 = ProtoField.new("Pad6", "eurex.t7.eti.fbe.v5.0.pad6", ftypes.BYTES)
omi_eurex_t7_eti_fbe_v5_0.fields.pad7 = ProtoField.new("Pad7", "eurex.t7.eti.fbe.v5.0.pad7", ftypes.BYTES)
omi_eurex_t7_eti_fbe_v5_0.fields.partition_id = ProtoField.new("Partition Id", "eurex.t7.eti.fbe.v5.0.partitionid", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.party_action_type = ProtoField.new("Party Action Type", "eurex.t7.eti.fbe.v5.0.partyactiontype", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.party_detail_desk_id = ProtoField.new("Party Detail Desk Id", "eurex.t7.eti.fbe.v5.0.partydetaildeskid", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.party_detail_executing_trader = ProtoField.new("Party Detail Executing Trader", "eurex.t7.eti.fbe.v5.0.partydetailexecutingtrader", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.party_detail_id_executing_trader = ProtoField.new("Party Detail Id Executing Trader", "eurex.t7.eti.fbe.v5.0.partydetailidexecutingtrader", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.party_detail_id_executing_unit = ProtoField.new("Party Detail Id Executing Unit", "eurex.t7.eti.fbe.v5.0.partydetailidexecutingunit", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.party_detail_role_qualifier = ProtoField.new("Party Detail Role Qualifier", "eurex.t7.eti.fbe.v5.0.partydetailrolequalifier", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.party_detail_status = ProtoField.new("Party Detail Status", "eurex.t7.eti.fbe.v5.0.partydetailstatus", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.party_details_grp_comp = ProtoField.new("Party Details Grp Comp", "eurex.t7.eti.fbe.v5.0.partydetailsgrpcomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.party_entering_trader = ProtoField.new("Party Entering Trader", "eurex.t7.eti.fbe.v5.0.partyenteringtrader", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.party_executing_firm = ProtoField.new("Party Executing Firm", "eurex.t7.eti.fbe.v5.0.partyexecutingfirm", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.party_executing_trader = ProtoField.new("Party Executing Trader", "eurex.t7.eti.fbe.v5.0.partyexecutingtrader", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.party_id_beneficiary = ProtoField.new("Party Id Beneficiary", "eurex.t7.eti.fbe.v5.0.partyidbeneficiary", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.party_id_entering_firm = ProtoField.new("Party Id Entering Firm", "eurex.t7.eti.fbe.v5.0.partyidenteringfirm", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.party_id_entering_trader = ProtoField.new("Party Id Entering Trader", "eurex.t7.eti.fbe.v5.0.partyidenteringtrader", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.party_id_executing_trader = ProtoField.new("Party Id Executing Trader", "eurex.t7.eti.fbe.v5.0.partyidexecutingtrader", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.party_id_executing_unit = ProtoField.new("Party Id Executing Unit", "eurex.t7.eti.fbe.v5.0.partyidexecutingunit", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.party_id_location_id = ProtoField.new("Party Id Location Id", "eurex.t7.eti.fbe.v5.0.partyidlocationid", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.party_id_order_origination_firm = ProtoField.new("Party Id Order Origination Firm", "eurex.t7.eti.fbe.v5.0.partyidorderoriginationfirm", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.party_id_origination_market = ProtoField.new("Party Id Origination Market", "eurex.t7.eti.fbe.v5.0.partyidoriginationmarket", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.party_id_position_account = ProtoField.new("Party Id Position Account", "eurex.t7.eti.fbe.v5.0.partyidpositionaccount", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.party_id_session_id = ProtoField.new("Party Id Session Id", "eurex.t7.eti.fbe.v5.0.partyidsessionid", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.party_id_settlement_location = ProtoField.new("Party Id Settlement Location", "eurex.t7.eti.fbe.v5.0.partyidsettlementlocation", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.party_id_take_up_trading_firm = ProtoField.new("Party Id Take Up Trading Firm", "eurex.t7.eti.fbe.v5.0.partyidtakeuptradingfirm", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.password = ProtoField.new("Password", "eurex.t7.eti.fbe.v5.0.password", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.pct_count = ProtoField.new("Pct Count", "eurex.t7.eti.fbe.v5.0.pctcount", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.position_effect = ProtoField.new("Position Effect", "eurex.t7.eti.fbe.v5.0.positioneffect", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.price = ProtoField.new("Price", "eurex.t7.eti.fbe.v5.0.price", ftypes.DOUBLE)
omi_eurex_t7_eti_fbe_v5_0.fields.price_validity_check_type = ProtoField.new("Price Validity Check Type", "eurex.t7.eti.fbe.v5.0.pricevaliditychecktype", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.product_complex = ProtoField.new("Product Complex", "eurex.t7.eti.fbe.v5.0.productcomplex", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.put_or_call = ProtoField.new("Put Or Call", "eurex.t7.eti.fbe.v5.0.putorcall", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_entry_ack_grp_comp = ProtoField.new("Quote Entry Ack Grp Comp", "eurex.t7.eti.fbe.v5.0.quoteentryackgrpcomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_entry_grp_comp = ProtoField.new("Quote Entry Grp Comp", "eurex.t7.eti.fbe.v5.0.quoteentrygrpcomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_entry_reject_reason = ProtoField.new("Quote Entry Reject Reason", "eurex.t7.eti.fbe.v5.0.quoteentryrejectreason", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_entry_status = ProtoField.new("Quote Entry Status", "eurex.t7.eti.fbe.v5.0.quoteentrystatus", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_event_exec_id = ProtoField.new("Quote Event Exec Id", "eurex.t7.eti.fbe.v5.0.quoteeventexecid", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_event_grp_comp = ProtoField.new("Quote Event Grp Comp", "eurex.t7.eti.fbe.v5.0.quoteeventgrpcomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_event_liquidity_ind = ProtoField.new("Quote Event Liquidity Ind", "eurex.t7.eti.fbe.v5.0.quoteeventliquidityind", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_event_match_id = ProtoField.new("Quote Event Match Id", "eurex.t7.eti.fbe.v5.0.quoteeventmatchid", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_event_px = ProtoField.new("Quote Event Px", "eurex.t7.eti.fbe.v5.0.quoteeventpx", ftypes.DOUBLE)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_event_qty = ProtoField.new("Quote Event Qty", "eurex.t7.eti.fbe.v5.0.quoteeventqty", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_event_reason = ProtoField.new("Quote Event Reason", "eurex.t7.eti.fbe.v5.0.quoteeventreason", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_event_side = ProtoField.new("Quote Event Side", "eurex.t7.eti.fbe.v5.0.quoteeventside", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_event_type = ProtoField.new("Quote Event Type", "eurex.t7.eti.fbe.v5.0.quoteeventtype", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_id = ProtoField.new("Quote Id", "eurex.t7.eti.fbe.v5.0.quoteid", ftypes.UINT64)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_leg_exec_grp_comp = ProtoField.new("Quote Leg Exec Grp Comp", "eurex.t7.eti.fbe.v5.0.quotelegexecgrpcomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_msg_id = ProtoField.new("Quote Msg Id", "eurex.t7.eti.fbe.v5.0.quotemsgid", ftypes.UINT64)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_response_id_utc = ProtoField.new("Quote Response Id", "eurex.t7.eti.fbe.v5.0.quoteresponseid.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_response_id = ProtoField.new("Quote Response Id", "eurex.t7.eti.fbe.v5.0.quoteresponseid", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_size_type = ProtoField.new("Quote Size Type", "eurex.t7.eti.fbe.v5.0.quotesizetype", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.rbc_header_comp = ProtoField.new("Rbc Header Comp", "eurex.t7.eti.fbe.v5.0.rbcheadercomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.rbc_header_me_comp = ProtoField.new("Rbc Header Me Comp", "eurex.t7.eti.fbe.v5.0.rbcheadermecomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.ref_appl_id = ProtoField.new("Ref Appl Id", "eurex.t7.eti.fbe.v5.0.refapplid", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.ref_appl_last_msg_id = ProtoField.new("Ref Appl Last Msg Id", "eurex.t7.eti.fbe.v5.0.refappllastmsgid", ftypes.BYTES)
omi_eurex_t7_eti_fbe_v5_0.fields.ref_appl_last_seq_num = ProtoField.new("Ref Appl Last Seq Num", "eurex.t7.eti.fbe.v5.0.refappllastseqnum", ftypes.UINT64)
omi_eurex_t7_eti_fbe_v5_0.fields.ref_appl_sub_id = ProtoField.new("Ref Appl Sub Id", "eurex.t7.eti.fbe.v5.0.refapplsubid", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.related_close_price = ProtoField.new("Related Close Price", "eurex.t7.eti.fbe.v5.0.relatedcloseprice", ftypes.DOUBLE)
omi_eurex_t7_eti_fbe_v5_0.fields.related_market_segment_id = ProtoField.new("Related Market Segment Id", "eurex.t7.eti.fbe.v5.0.relatedmarketsegmentid", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.related_product_complex = ProtoField.new("Related Product Complex", "eurex.t7.eti.fbe.v5.0.relatedproductcomplex", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.related_security_id = ProtoField.new("Related Security Id", "eurex.t7.eti.fbe.v5.0.relatedsecurityid", ftypes.INT64)
omi_eurex_t7_eti_fbe_v5_0.fields.related_symbol = ProtoField.new("Related Symbol", "eurex.t7.eti.fbe.v5.0.relatedsymbol", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.related_trade_id = ProtoField.new("Related Trade Id", "eurex.t7.eti.fbe.v5.0.relatedtradeid", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.related_trade_quantity = ProtoField.new("Related Trade Quantity", "eurex.t7.eti.fbe.v5.0.relatedtradequantity", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.request_header_comp = ProtoField.new("Request Header Comp", "eurex.t7.eti.fbe.v5.0.requestheadercomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.request_out_utc = ProtoField.new("Request Out", "eurex.t7.eti.fbe.v5.0.requestout.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eurex_t7_eti_fbe_v5_0.fields.request_out = ProtoField.new("Request Out", "eurex.t7.eti.fbe.v5.0.requestout", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eurex_t7_eti_fbe_v5_0.fields.request_time_utc = ProtoField.new("Request Time", "eurex.t7.eti.fbe.v5.0.requesttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eurex_t7_eti_fbe_v5_0.fields.request_time = ProtoField.new("Request Time", "eurex.t7.eti.fbe.v5.0.requesttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eurex_t7_eti_fbe_v5_0.fields.requesting_party_clearing_firm = ProtoField.new("Requesting Party Clearing Firm", "eurex.t7.eti.fbe.v5.0.requestingpartyclearingfirm", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.requesting_party_entering_firm = ProtoField.new("Requesting Party Entering Firm", "eurex.t7.eti.fbe.v5.0.requestingpartyenteringfirm", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.requesting_party_id_entering_firm = ProtoField.new("Requesting Party Id Entering Firm", "eurex.t7.eti.fbe.v5.0.requestingpartyidenteringfirm", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.requesting_party_id_executing_system = ProtoField.new("Requesting Party Id Executing System", "eurex.t7.eti.fbe.v5.0.requestingpartyidexecutingsystem", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.requesting_party_id_executing_trader = ProtoField.new("Requesting Party Id Executing Trader", "eurex.t7.eti.fbe.v5.0.requestingpartyidexecutingtrader", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.response_header_comp = ProtoField.new("Response Header Comp", "eurex.t7.eti.fbe.v5.0.responseheadercomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.response_header_me_comp = ProtoField.new("Response Header Me Comp", "eurex.t7.eti.fbe.v5.0.responseheadermecomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.response_in_utc = ProtoField.new("Response In", "eurex.t7.eti.fbe.v5.0.responsein.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eurex_t7_eti_fbe_v5_0.fields.response_in = ProtoField.new("Response In", "eurex.t7.eti.fbe.v5.0.responsein", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eurex_t7_eti_fbe_v5_0.fields.risk_limit_action = ProtoField.new("Risk Limit Action", "eurex.t7.eti.fbe.v5.0.risklimitaction", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.root_party_clearing_firm = ProtoField.new("Root Party Clearing Firm", "eurex.t7.eti.fbe.v5.0.rootpartyclearingfirm", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.root_party_clearing_organization = ProtoField.new("Root Party Clearing Organization", "eurex.t7.eti.fbe.v5.0.rootpartyclearingorganization", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.root_party_executing_firm = ProtoField.new("Root Party Executing Firm", "eurex.t7.eti.fbe.v5.0.rootpartyexecutingfirm", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.root_party_executing_trader = ProtoField.new("Root Party Executing Trader", "eurex.t7.eti.fbe.v5.0.rootpartyexecutingtrader", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.root_party_id_beneficiary = ProtoField.new("Root Party Id Beneficiary", "eurex.t7.eti.fbe.v5.0.rootpartyidbeneficiary", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.root_party_id_clearing_unit = ProtoField.new("Root Party Id Clearing Unit", "eurex.t7.eti.fbe.v5.0.rootpartyidclearingunit", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.root_party_id_executing_trader = ProtoField.new("Root Party Id Executing Trader", "eurex.t7.eti.fbe.v5.0.rootpartyidexecutingtrader", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.root_party_id_executing_unit = ProtoField.new("Root Party Id Executing Unit", "eurex.t7.eti.fbe.v5.0.rootpartyidexecutingunit", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.root_party_id_order_origination_firm = ProtoField.new("Root Party Id Order Origination Firm", "eurex.t7.eti.fbe.v5.0.rootpartyidorderoriginationfirm", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.root_party_id_position_account = ProtoField.new("Root Party Id Position Account", "eurex.t7.eti.fbe.v5.0.rootpartyidpositionaccount", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.root_party_id_session_id = ProtoField.new("Root Party Id Session Id", "eurex.t7.eti.fbe.v5.0.rootpartyidsessionid", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.root_party_id_take_up_trading_firm = ProtoField.new("Root Party Id Take Up Trading Firm", "eurex.t7.eti.fbe.v5.0.rootpartyidtakeuptradingfirm", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.secondary_gateway_id = ProtoField.new("Secondary Gateway Id", "eurex.t7.eti.fbe.v5.0.secondarygatewayid", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.secondary_gateway_sub_id = ProtoField.new("Secondary Gateway Sub Id", "eurex.t7.eti.fbe.v5.0.secondarygatewaysubid", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.security_id = ProtoField.new("Security Id", "eurex.t7.eti.fbe.v5.0.securityid", ftypes.INT64)
omi_eurex_t7_eti_fbe_v5_0.fields.security_response_id_utc = ProtoField.new("Security Response Id", "eurex.t7.eti.fbe.v5.0.securityresponseid.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eurex_t7_eti_fbe_v5_0.fields.security_response_id = ProtoField.new("Security Response Id", "eurex.t7.eti.fbe.v5.0.securityresponseid", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eurex_t7_eti_fbe_v5_0.fields.security_sub_type = ProtoField.new("Security Sub Type", "eurex.t7.eti.fbe.v5.0.securitysubtype", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.sender_sub_id = ProtoField.new("Sender Sub Id", "eurex.t7.eti.fbe.v5.0.sendersubid", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.sending_time_utc = ProtoField.new("Sending Time", "eurex.t7.eti.fbe.v5.0.sendingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eurex_t7_eti_fbe_v5_0.fields.sending_time = ProtoField.new("Sending Time", "eurex.t7.eti.fbe.v5.0.sendingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eurex_t7_eti_fbe_v5_0.fields.session_instance_id = ProtoField.new("Session Instance Id", "eurex.t7.eti.fbe.v5.0.sessioninstanceid", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.session_mode = ProtoField.new("Session Mode", "eurex.t7.eti.fbe.v5.0.sessionmode", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.session_reject_reason = ProtoField.new("Session Reject Reason", "eurex.t7.eti.fbe.v5.0.sessionrejectreason", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.session_status = ProtoField.new("Session Status", "eurex.t7.eti.fbe.v5.0.sessionstatus", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.session_sub_mode = ProtoField.new("Session Sub Mode", "eurex.t7.eti.fbe.v5.0.sessionsubmode", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.sessions_grp_comp = ProtoField.new("Sessions Grp Comp", "eurex.t7.eti.fbe.v5.0.sessionsgrpcomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.settl_method = ProtoField.new("Settl Method", "eurex.t7.eti.fbe.v5.0.settlmethod", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.side = ProtoField.new("Side", "eurex.t7.eti.fbe.v5.0.side", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.side_alloc_ext_grp_comp = ProtoField.new("Side Alloc Ext Grp Comp", "eurex.t7.eti.fbe.v5.0.sideallocextgrpcomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.side_alloc_grp_bc_comp = ProtoField.new("Side Alloc Grp Bc Comp", "eurex.t7.eti.fbe.v5.0.sideallocgrpbccomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.side_alloc_grp_comp = ProtoField.new("Side Alloc Grp Comp", "eurex.t7.eti.fbe.v5.0.sideallocgrpcomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.side_last_px = ProtoField.new("Side Last Px", "eurex.t7.eti.fbe.v5.0.sidelastpx", ftypes.DOUBLE)
omi_eurex_t7_eti_fbe_v5_0.fields.side_last_qty = ProtoField.new("Side Last Qty", "eurex.t7.eti.fbe.v5.0.sidelastqty", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.side_liquidity_ind = ProtoField.new("Side Liquidity Ind", "eurex.t7.eti.fbe.v5.0.sideliquidityind", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.side_trade_id = ProtoField.new("Side Trade Id", "eurex.t7.eti.fbe.v5.0.sidetradeid", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.simple_security_id = ProtoField.new("Simple Security Id", "eurex.t7.eti.fbe.v5.0.simplesecurityid", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.skip_validations = ProtoField.new("Skip Validations", "eurex.t7.eti.fbe.v5.0.skipvalidations", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.stop_px = ProtoField.new("Stop Px", "eurex.t7.eti.fbe.v5.0.stoppx", ftypes.DOUBLE)
omi_eurex_t7_eti_fbe_v5_0.fields.strategy_link_id = ProtoField.new("Strategy Link Id", "eurex.t7.eti.fbe.v5.0.strategylinkid", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.strike_price = ProtoField.new("Strike Price", "eurex.t7.eti.fbe.v5.0.strikeprice", ftypes.DOUBLE)
omi_eurex_t7_eti_fbe_v5_0.fields.subscription_scope = ProtoField.new("Subscription Scope", "eurex.t7.eti.fbe.v5.0.subscriptionscope", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.symbol = ProtoField.new("Symbol", "eurex.t7.eti.fbe.v5.0.symbol", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.t_7_entry_service_rtm_status = ProtoField.new("T 7 Entry Service Rtm Status", "eurex.t7.eti.fbe.v5.0.t7entryservicertmstatus", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.t_7_entry_service_rtm_trade_date = ProtoField.new("T 7 Entry Service Rtm Trade Date", "eurex.t7.eti.fbe.v5.0.t7entryservicertmtradedate", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.t_7_entry_service_status = ProtoField.new("T 7 Entry Service Status", "eurex.t7.eti.fbe.v5.0.t7entryservicestatus", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.t_7_entry_service_trade_date = ProtoField.new("T 7 Entry Service Trade Date", "eurex.t7.eti.fbe.v5.0.t7entryservicetradedate", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.target_party_id_desk_id = ProtoField.new("Target Party Id Desk Id", "eurex.t7.eti.fbe.v5.0.targetpartyiddeskid", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.target_party_id_executing_trader = ProtoField.new("Target Party Id Executing Trader", "eurex.t7.eti.fbe.v5.0.targetpartyidexecutingtrader", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.target_party_id_session_id = ProtoField.new("Target Party Id Session Id", "eurex.t7.eti.fbe.v5.0.targetpartyidsessionid", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.template_id = ProtoField.new("Template Id", "eurex.t7.eti.fbe.v5.0.templateid", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.tes_exec_id = ProtoField.new("Tes Exec Id", "eurex.t7.eti.fbe.v5.0.tesexecid", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.throttle_disconnect_limit = ProtoField.new("Throttle Disconnect Limit", "eurex.t7.eti.fbe.v5.0.throttledisconnectlimit", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.throttle_no_msgs = ProtoField.new("Throttle No Msgs", "eurex.t7.eti.fbe.v5.0.throttlenomsgs", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.throttle_time_interval = ProtoField.new("Throttle Time Interval", "eurex.t7.eti.fbe.v5.0.throttletimeinterval", ftypes.INT64)
omi_eurex_t7_eti_fbe_v5_0.fields.time_in_force = ProtoField.new("Time In Force", "eurex.t7.eti.fbe.v5.0.timeinforce", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.tot_num_trade_reports = ProtoField.new("Tot Num Trade Reports", "eurex.t7.eti.fbe.v5.0.totnumtradereports", ftypes.INT32)
omi_eurex_t7_eti_fbe_v5_0.fields.trad_ses_event = ProtoField.new("Trad Ses Event", "eurex.t7.eti.fbe.v5.0.tradsesevent", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.trad_ses_mode = ProtoField.new("Trad Ses Mode", "eurex.t7.eti.fbe.v5.0.tradsesmode", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.trade_alloc_status = ProtoField.new("Trade Alloc Status", "eurex.t7.eti.fbe.v5.0.tradeallocstatus", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.trade_date = ProtoField.new("Trade Date", "eurex.t7.eti.fbe.v5.0.tradedate", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.trade_id = ProtoField.new("Trade Id", "eurex.t7.eti.fbe.v5.0.tradeid", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.trade_manager_status = ProtoField.new("Trade Manager Status", "eurex.t7.eti.fbe.v5.0.trademanagerstatus", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.trade_manager_trade_date = ProtoField.new("Trade Manager Trade Date", "eurex.t7.eti.fbe.v5.0.trademanagertradedate", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.trade_publish_indicator = ProtoField.new("Trade Publish Indicator", "eurex.t7.eti.fbe.v5.0.tradepublishindicator", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.trade_report_id = ProtoField.new("Trade Report Id", "eurex.t7.eti.fbe.v5.0.tradereportid", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.trade_report_text = ProtoField.new("Trade Report Text", "eurex.t7.eti.fbe.v5.0.tradereporttext", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.trade_report_type = ProtoField.new("Trade Report Type", "eurex.t7.eti.fbe.v5.0.tradereporttype", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.trading_capacity = ProtoField.new("Trading Capacity", "eurex.t7.eti.fbe.v5.0.tradingcapacity", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.trading_session_sub_id = ProtoField.new("Trading Session Sub Id", "eurex.t7.eti.fbe.v5.0.tradingsessionsubid", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.trans_bkd_time_utc = ProtoField.new("Trans Bkd Time", "eurex.t7.eti.fbe.v5.0.transbkdtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eurex_t7_eti_fbe_v5_0.fields.trans_bkd_time = ProtoField.new("Trans Bkd Time", "eurex.t7.eti.fbe.v5.0.transbkdtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eurex_t7_eti_fbe_v5_0.fields.transact_time_utc = ProtoField.new("Transact Time", "eurex.t7.eti.fbe.v5.0.transacttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eurex_t7_eti_fbe_v5_0.fields.transact_time = ProtoField.new("Transact Time", "eurex.t7.eti.fbe.v5.0.transacttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eurex_t7_eti_fbe_v5_0.fields.transfer_reason = ProtoField.new("Transfer Reason", "eurex.t7.eti.fbe.v5.0.transferreason", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.trd_match_id = ProtoField.new("Trd Match Id", "eurex.t7.eti.fbe.v5.0.trdmatchid", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.trd_reg_ts_entry_time_utc = ProtoField.new("Trd Reg Ts Entry Time", "eurex.t7.eti.fbe.v5.0.trdregtsentrytime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eurex_t7_eti_fbe_v5_0.fields.trd_reg_ts_entry_time = ProtoField.new("Trd Reg Ts Entry Time", "eurex.t7.eti.fbe.v5.0.trdregtsentrytime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eurex_t7_eti_fbe_v5_0.fields.trd_reg_ts_time_in_utc = ProtoField.new("Trd Reg Ts Time In", "eurex.t7.eti.fbe.v5.0.trdregtstimein.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eurex_t7_eti_fbe_v5_0.fields.trd_reg_ts_time_in = ProtoField.new("Trd Reg Ts Time In", "eurex.t7.eti.fbe.v5.0.trdregtstimein", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eurex_t7_eti_fbe_v5_0.fields.trd_reg_ts_time_out_utc = ProtoField.new("Trd Reg Ts Time Out", "eurex.t7.eti.fbe.v5.0.trdregtstimeout.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eurex_t7_eti_fbe_v5_0.fields.trd_reg_ts_time_out = ProtoField.new("Trd Reg Ts Time Out", "eurex.t7.eti.fbe.v5.0.trdregtstimeout", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eurex_t7_eti_fbe_v5_0.fields.trd_reg_ts_time_priority_utc = ProtoField.new("Trd Reg Ts Time Priority", "eurex.t7.eti.fbe.v5.0.trdregtstimepriority.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eurex_t7_eti_fbe_v5_0.fields.trd_reg_ts_time_priority = ProtoField.new("Trd Reg Ts Time Priority", "eurex.t7.eti.fbe.v5.0.trdregtstimepriority", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eurex_t7_eti_fbe_v5_0.fields.trd_type = ProtoField.new("Trd Type", "eurex.t7.eti.fbe.v5.0.trdtype", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.triggered = ProtoField.new("Triggered", "eurex.t7.eti.fbe.v5.0.triggered", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.underlying_currency = ProtoField.new("Underlying Currency", "eurex.t7.eti.fbe.v5.0.underlyingcurrency", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.underlying_issuer = ProtoField.new("Underlying Issuer", "eurex.t7.eti.fbe.v5.0.underlyingissuer", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.underlying_maturity_date = ProtoField.new("Underlying Maturity Date", "eurex.t7.eti.fbe.v5.0.underlyingmaturitydate", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.underlying_px = ProtoField.new("Underlying Px", "eurex.t7.eti.fbe.v5.0.underlyingpx", ftypes.DOUBLE)
omi_eurex_t7_eti_fbe_v5_0.fields.underlying_qty = ProtoField.new("Underlying Qty", "eurex.t7.eti.fbe.v5.0.underlyingqty", ftypes.DOUBLE)
omi_eurex_t7_eti_fbe_v5_0.fields.underlying_security_desc = ProtoField.new("Underlying Security Desc", "eurex.t7.eti.fbe.v5.0.underlyingsecuritydesc", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.underlying_security_id = ProtoField.new("Underlying Security Id", "eurex.t7.eti.fbe.v5.0.underlyingsecurityid", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.underlying_settlement_date = ProtoField.new("Underlying Settlement Date", "eurex.t7.eti.fbe.v5.0.underlyingsettlementdate", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.underlying_stip_grp_comp = ProtoField.new("Underlying Stip Grp Comp", "eurex.t7.eti.fbe.v5.0.underlyingstipgrpcomp", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.underlying_stip_type = ProtoField.new("Underlying Stip Type", "eurex.t7.eti.fbe.v5.0.underlyingstiptype", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.underlying_stip_value = ProtoField.new("Underlying Stip Value", "eurex.t7.eti.fbe.v5.0.underlyingstipvalue", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.user_status = ProtoField.new("User Status", "eurex.t7.eti.fbe.v5.0.userstatus", ftypes.UINT8)
omi_eurex_t7_eti_fbe_v5_0.fields.username = ProtoField.new("Username", "eurex.t7.eti.fbe.v5.0.username", ftypes.UINT32)
omi_eurex_t7_eti_fbe_v5_0.fields.var_text = ProtoField.new("Var Text", "eurex.t7.eti.fbe.v5.0.vartext", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.var_text_len = ProtoField.new("Var Text Len", "eurex.t7.eti.fbe.v5.0.vartextlen", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.vega = ProtoField.new("Vega", "eurex.t7.eti.fbe.v5.0.vega", ftypes.INT32)

-- Eurex T7 Eti Fbe 5.0 Framing
omi_eurex_t7_eti_fbe_v5_0.fields.client_message = ProtoField.new("Client Message", "eurex.t7.eti.fbe.v5.0.clientmessage", ftypes.STRING, nil, nil, nil, "Eurex T7 Eti Message sent by the participant to Eurex")
omi_eurex_t7_eti_fbe_v5_0.fields.client_packet = ProtoField.new("Client Packet", "eurex.t7.eti.fbe.v5.0.clientpacket", ftypes.STRING, nil, nil, nil, "T7 Tcp Message Block sent by the participant to Eurex")
omi_eurex_t7_eti_fbe_v5_0.fields.message_header = ProtoField.new("Message Header", "eurex.t7.eti.fbe.v5.0.messageheader", ftypes.STRING, nil, nil, nil, "Eurex T7 Eti message header")
omi_eurex_t7_eti_fbe_v5_0.fields.server_message = ProtoField.new("Server Message", "eurex.t7.eti.fbe.v5.0.servermessage", ftypes.STRING, nil, nil, nil, "Eurex T7 Eti Message sent by Eurex to the participant")
omi_eurex_t7_eti_fbe_v5_0.fields.server_packet = ProtoField.new("Server Packet", "eurex.t7.eti.fbe.v5.0.serverpacket", ftypes.STRING, nil, nil, nil, "T7 Tcp Message Block sent by Eurex to the participant")

-- Eurex T7 Eti 5.0 Application Messages
omi_eurex_t7_eti_fbe_v5_0.fields.add_complex_instrument_request = ProtoField.new("Add Complex Instrument Request", "eurex.t7.eti.fbe.v5.0.addcomplexinstrumentrequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.add_complex_instrument_response = ProtoField.new("Add Complex Instrument Response", "eurex.t7.eti.fbe.v5.0.addcomplexinstrumentresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.add_flexible_instrument_request = ProtoField.new("Add Flexible Instrument Request", "eurex.t7.eti.fbe.v5.0.addflexibleinstrumentrequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.add_flexible_instrument_response = ProtoField.new("Add Flexible Instrument Response", "eurex.t7.eti.fbe.v5.0.addflexibleinstrumentresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.approve_tes_trade_request = ProtoField.new("Approve Tes Trade Request", "eurex.t7.eti.fbe.v5.0.approvetestraderequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.broadcast_error_notification = ProtoField.new("Broadcast Error Notification", "eurex.t7.eti.fbe.v5.0.broadcasterrornotification", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.cross_request = ProtoField.new("Cross Request", "eurex.t7.eti.fbe.v5.0.crossrequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.cross_request_response = ProtoField.new("Cross Request Response", "eurex.t7.eti.fbe.v5.0.crossrequestresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.delete_all_order_broadcast = ProtoField.new("Delete All Order Broadcast", "eurex.t7.eti.fbe.v5.0.deleteallorderbroadcast", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.delete_all_order_nr_response = ProtoField.new("Delete All Order Nr Response", "eurex.t7.eti.fbe.v5.0.deleteallordernrresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.delete_all_order_quote_event_broadcast = ProtoField.new("Delete All Order Quote Event Broadcast", "eurex.t7.eti.fbe.v5.0.deleteallorderquoteeventbroadcast", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.delete_all_order_request = ProtoField.new("Delete All Order Request", "eurex.t7.eti.fbe.v5.0.deleteallorderrequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.delete_all_order_response = ProtoField.new("Delete All Order Response", "eurex.t7.eti.fbe.v5.0.deleteallorderresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.delete_all_quote_broadcast = ProtoField.new("Delete All Quote Broadcast", "eurex.t7.eti.fbe.v5.0.deleteallquotebroadcast", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.delete_all_quote_request = ProtoField.new("Delete All Quote Request", "eurex.t7.eti.fbe.v5.0.deleteallquoterequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.delete_all_quote_response = ProtoField.new("Delete All Quote Response", "eurex.t7.eti.fbe.v5.0.deleteallquoteresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.delete_order_broadcast = ProtoField.new("Delete Order Broadcast", "eurex.t7.eti.fbe.v5.0.deleteorderbroadcast", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.delete_order_complex_request = ProtoField.new("Delete Order Complex Request", "eurex.t7.eti.fbe.v5.0.deleteordercomplexrequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.delete_order_nr_response = ProtoField.new("Delete Order Nr Response", "eurex.t7.eti.fbe.v5.0.deleteordernrresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.delete_order_response = ProtoField.new("Delete Order Response", "eurex.t7.eti.fbe.v5.0.deleteorderresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.delete_order_single_request = ProtoField.new("Delete Order Single Request", "eurex.t7.eti.fbe.v5.0.deleteordersinglerequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.delete_tes_trade_request = ProtoField.new("Delete Tes Trade Request", "eurex.t7.eti.fbe.v5.0.deletetestraderequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.enter_tes_trade_request = ProtoField.new("Enter Tes Trade Request", "eurex.t7.eti.fbe.v5.0.entertestraderequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.forced_logout_notification = ProtoField.new("Forced Logout Notification", "eurex.t7.eti.fbe.v5.0.forcedlogoutnotification", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.forced_user_logout_notification = ProtoField.new("Forced User Logout Notification", "eurex.t7.eti.fbe.v5.0.forceduserlogoutnotification", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.gateway_request = ProtoField.new("Gateway Request", "eurex.t7.eti.fbe.v5.0.gatewayrequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.gateway_response = ProtoField.new("Gateway Response", "eurex.t7.eti.fbe.v5.0.gatewayresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.heartbeat = ProtoField.new("Heartbeat", "eurex.t7.eti.fbe.v5.0.heartbeat", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.heartbeat_notification = ProtoField.new("Heartbeat Notification", "eurex.t7.eti.fbe.v5.0.heartbeatnotification", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.inquire_enrichment_rule_id_list_request = ProtoField.new("Inquire Enrichment Rule Id List Request", "eurex.t7.eti.fbe.v5.0.inquireenrichmentruleidlistrequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.inquire_enrichment_rule_id_list_response = ProtoField.new("Inquire Enrichment Rule Id List Response", "eurex.t7.eti.fbe.v5.0.inquireenrichmentruleidlistresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.inquire_mm_parameter_request = ProtoField.new("Inquire Mm Parameter Request", "eurex.t7.eti.fbe.v5.0.inquiremmparameterrequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.inquire_mm_parameter_response = ProtoField.new("Inquire Mm Parameter Response", "eurex.t7.eti.fbe.v5.0.inquiremmparameterresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.inquire_session_list_request = ProtoField.new("Inquire Session List Request", "eurex.t7.eti.fbe.v5.0.inquiresessionlistrequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.inquire_session_list_response = ProtoField.new("Inquire Session List Response", "eurex.t7.eti.fbe.v5.0.inquiresessionlistresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.inquire_user_request = ProtoField.new("Inquire User Request", "eurex.t7.eti.fbe.v5.0.inquireuserrequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.inquire_user_response = ProtoField.new("Inquire User Response", "eurex.t7.eti.fbe.v5.0.inquireuserresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.legal_notification_broadcast = ProtoField.new("Legal Notification Broadcast", "eurex.t7.eti.fbe.v5.0.legalnotificationbroadcast", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.logon_request = ProtoField.new("Logon Request", "eurex.t7.eti.fbe.v5.0.logonrequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.logon_response = ProtoField.new("Logon Response", "eurex.t7.eti.fbe.v5.0.logonresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.logout_request = ProtoField.new("Logout Request", "eurex.t7.eti.fbe.v5.0.logoutrequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.logout_response = ProtoField.new("Logout Response", "eurex.t7.eti.fbe.v5.0.logoutresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.mass_quote_request = ProtoField.new("Mass Quote Request", "eurex.t7.eti.fbe.v5.0.massquoterequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.mass_quote_response = ProtoField.new("Mass Quote Response", "eurex.t7.eti.fbe.v5.0.massquoteresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.mm_parameter_definition_request = ProtoField.new("Mm Parameter Definition Request", "eurex.t7.eti.fbe.v5.0.mmparameterdefinitionrequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.mm_parameter_definition_response = ProtoField.new("Mm Parameter Definition Response", "eurex.t7.eti.fbe.v5.0.mmparameterdefinitionresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.modify_order_complex_request = ProtoField.new("Modify Order Complex Request", "eurex.t7.eti.fbe.v5.0.modifyordercomplexrequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.modify_order_nr_response = ProtoField.new("Modify Order Nr Response", "eurex.t7.eti.fbe.v5.0.modifyordernrresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.modify_order_response = ProtoField.new("Modify Order Response", "eurex.t7.eti.fbe.v5.0.modifyorderresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.modify_order_single_request = ProtoField.new("Modify Order Single Request", "eurex.t7.eti.fbe.v5.0.modifyordersinglerequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.modify_order_single_short_request = ProtoField.new("Modify Order Single Short Request", "eurex.t7.eti.fbe.v5.0.modifyordersingleshortrequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.modify_tes_trade_request = ProtoField.new("Modify Tes Trade Request", "eurex.t7.eti.fbe.v5.0.modifytestraderequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.new_order_complex_request = ProtoField.new("New Order Complex Request", "eurex.t7.eti.fbe.v5.0.newordercomplexrequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.new_order_nr_response = ProtoField.new("New Order Nr Response", "eurex.t7.eti.fbe.v5.0.newordernrresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.new_order_response = ProtoField.new("New Order Response", "eurex.t7.eti.fbe.v5.0.neworderresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.new_order_single_request = ProtoField.new("New Order Single Request", "eurex.t7.eti.fbe.v5.0.newordersinglerequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.new_order_single_short_request = ProtoField.new("New Order Single Short Request", "eurex.t7.eti.fbe.v5.0.newordersingleshortrequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.news_broadcast = ProtoField.new("News Broadcast", "eurex.t7.eti.fbe.v5.0.newsbroadcast", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.order_exec_notification = ProtoField.new("Order Exec Notification", "eurex.t7.eti.fbe.v5.0.orderexecnotification", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.order_exec_report_broadcast = ProtoField.new("Order Exec Report Broadcast", "eurex.t7.eti.fbe.v5.0.orderexecreportbroadcast", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.order_exec_response = ProtoField.new("Order Exec Response", "eurex.t7.eti.fbe.v5.0.orderexecresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.party_action_report = ProtoField.new("Party Action Report", "eurex.t7.eti.fbe.v5.0.partyactionreport", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.party_entitlements_update_report = ProtoField.new("Party Entitlements Update Report", "eurex.t7.eti.fbe.v5.0.partyentitlementsupdatereport", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_activation_notification = ProtoField.new("Quote Activation Notification", "eurex.t7.eti.fbe.v5.0.quoteactivationnotification", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_activation_request = ProtoField.new("Quote Activation Request", "eurex.t7.eti.fbe.v5.0.quoteactivationrequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_activation_response = ProtoField.new("Quote Activation Response", "eurex.t7.eti.fbe.v5.0.quoteactivationresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_execution_report = ProtoField.new("Quote Execution Report", "eurex.t7.eti.fbe.v5.0.quoteexecutionreport", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.reject = ProtoField.new("Reject", "eurex.t7.eti.fbe.v5.0.reject", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.retransmit_me_message_request = ProtoField.new("Retransmit Me Message Request", "eurex.t7.eti.fbe.v5.0.retransmitmemessagerequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.retransmit_me_message_response = ProtoField.new("Retransmit Me Message Response", "eurex.t7.eti.fbe.v5.0.retransmitmemessageresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.retransmit_request = ProtoField.new("Retransmit Request", "eurex.t7.eti.fbe.v5.0.retransmitrequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.retransmit_response = ProtoField.new("Retransmit Response", "eurex.t7.eti.fbe.v5.0.retransmitresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.rfq_request = ProtoField.new("Rfq Request", "eurex.t7.eti.fbe.v5.0.rfqrequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.rfq_response = ProtoField.new("Rfq Response", "eurex.t7.eti.fbe.v5.0.rfqresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.risk_notification_broadcast = ProtoField.new("Risk Notification Broadcast", "eurex.t7.eti.fbe.v5.0.risknotificationbroadcast", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.service_availability_broadcast = ProtoField.new("Service Availability Broadcast", "eurex.t7.eti.fbe.v5.0.serviceavailabilitybroadcast", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.subscribe_request = ProtoField.new("Subscribe Request", "eurex.t7.eti.fbe.v5.0.subscriberequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.subscribe_response = ProtoField.new("Subscribe Response", "eurex.t7.eti.fbe.v5.0.subscriberesponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.tes_approve_broadcast = ProtoField.new("Tes Approve Broadcast", "eurex.t7.eti.fbe.v5.0.tesapprovebroadcast", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.tes_broadcast = ProtoField.new("Tes Broadcast", "eurex.t7.eti.fbe.v5.0.tesbroadcast", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.tes_delete_broadcast = ProtoField.new("Tes Delete Broadcast", "eurex.t7.eti.fbe.v5.0.tesdeletebroadcast", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.tes_execution_broadcast = ProtoField.new("Tes Execution Broadcast", "eurex.t7.eti.fbe.v5.0.tesexecutionbroadcast", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.tes_response = ProtoField.new("Tes Response", "eurex.t7.eti.fbe.v5.0.tesresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.tes_trade_broadcast = ProtoField.new("Tes Trade Broadcast", "eurex.t7.eti.fbe.v5.0.testradebroadcast", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.tes_trading_session_status_broadcast = ProtoField.new("Tes Trading Session Status Broadcast", "eurex.t7.eti.fbe.v5.0.testradingsessionstatusbroadcast", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.tes_upload_broadcast = ProtoField.new("Tes Upload Broadcast", "eurex.t7.eti.fbe.v5.0.tesuploadbroadcast", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.throttle_update_notification = ProtoField.new("Throttle Update Notification", "eurex.t7.eti.fbe.v5.0.throttleupdatenotification", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.tm_trading_session_status_broadcast = ProtoField.new("Tm Trading Session Status Broadcast", "eurex.t7.eti.fbe.v5.0.tmtradingsessionstatusbroadcast", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.trade_broadcast = ProtoField.new("Trade Broadcast", "eurex.t7.eti.fbe.v5.0.tradebroadcast", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.trading_session_status_broadcast = ProtoField.new("Trading Session Status Broadcast", "eurex.t7.eti.fbe.v5.0.tradingsessionstatusbroadcast", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.unsubscribe_request = ProtoField.new("Unsubscribe Request", "eurex.t7.eti.fbe.v5.0.unsubscriberequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.unsubscribe_response = ProtoField.new("Unsubscribe Response", "eurex.t7.eti.fbe.v5.0.unsubscriberesponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.upload_tes_trade_request = ProtoField.new("Upload Tes Trade Request", "eurex.t7.eti.fbe.v5.0.uploadtestraderequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.user_login_request = ProtoField.new("User Login Request", "eurex.t7.eti.fbe.v5.0.userloginrequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.user_login_response = ProtoField.new("User Login Response", "eurex.t7.eti.fbe.v5.0.userloginresponse", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.user_logout_request = ProtoField.new("User Logout Request", "eurex.t7.eti.fbe.v5.0.userlogoutrequest", ftypes.STRING)
omi_eurex_t7_eti_fbe_v5_0.fields.user_logout_response = ProtoField.new("User Logout Response", "eurex.t7.eti.fbe.v5.0.userlogoutresponse", ftypes.STRING)

-- Eurex T7 Eti Fbe 5.0 Generated Fields
omi_eurex_t7_eti_fbe_v5_0.fields.enrichment_rules_grp_comp_index = ProtoField.new("Enrichment Rules Grp Comp Index", "eurex.t7.eti.fbe.v5.0.enrichmentrulesgrpcompindex", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.fills_grp_comp_index = ProtoField.new("Fills Grp Comp Index", "eurex.t7.eti.fbe.v5.0.fillsgrpcompindex", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.instrmnt_leg_exec_grp_comp_index = ProtoField.new("Instrmnt Leg Exec Grp Comp Index", "eurex.t7.eti.fbe.v5.0.instrmntlegexecgrpcompindex", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.instrmt_leg_grp_comp_index = ProtoField.new("Instrmt Leg Grp Comp Index", "eurex.t7.eti.fbe.v5.0.instrmtleggrpcompindex", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.instrument_attribute_grp_comp_index = ProtoField.new("Instrument Attribute Grp Comp Index", "eurex.t7.eti.fbe.v5.0.instrumentattributegrpcompindex", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.instrument_event_grp_comp_index = ProtoField.new("Instrument Event Grp Comp Index", "eurex.t7.eti.fbe.v5.0.instrumenteventgrpcompindex", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.leg_ord_grp_comp_index = ProtoField.new("Leg Ord Grp Comp Index", "eurex.t7.eti.fbe.v5.0.legordgrpcompindex", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.mm_parameter_grp_comp_index = ProtoField.new("Mm Parameter Grp Comp Index", "eurex.t7.eti.fbe.v5.0.mmparametergrpcompindex", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.not_affected_orders_grp_comp_index = ProtoField.new("Not Affected Orders Grp Comp Index", "eurex.t7.eti.fbe.v5.0.notaffectedordersgrpcompindex", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.not_affected_securities_grp_comp_index = ProtoField.new("Not Affected Securities Grp Comp Index", "eurex.t7.eti.fbe.v5.0.notaffectedsecuritiesgrpcompindex", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.party_details_grp_comp_index = ProtoField.new("Party Details Grp Comp Index", "eurex.t7.eti.fbe.v5.0.partydetailsgrpcompindex", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_entry_ack_grp_comp_index = ProtoField.new("Quote Entry Ack Grp Comp Index", "eurex.t7.eti.fbe.v5.0.quoteentryackgrpcompindex", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_entry_grp_comp_index = ProtoField.new("Quote Entry Grp Comp Index", "eurex.t7.eti.fbe.v5.0.quoteentrygrpcompindex", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_event_grp_comp_index = ProtoField.new("Quote Event Grp Comp Index", "eurex.t7.eti.fbe.v5.0.quoteeventgrpcompindex", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.quote_leg_exec_grp_comp_index = ProtoField.new("Quote Leg Exec Grp Comp Index", "eurex.t7.eti.fbe.v5.0.quotelegexecgrpcompindex", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.sessions_grp_comp_index = ProtoField.new("Sessions Grp Comp Index", "eurex.t7.eti.fbe.v5.0.sessionsgrpcompindex", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.side_alloc_ext_grp_comp_index = ProtoField.new("Side Alloc Ext Grp Comp Index", "eurex.t7.eti.fbe.v5.0.sideallocextgrpcompindex", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.side_alloc_grp_bc_comp_index = ProtoField.new("Side Alloc Grp Bc Comp Index", "eurex.t7.eti.fbe.v5.0.sideallocgrpbccompindex", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.side_alloc_grp_comp_index = ProtoField.new("Side Alloc Grp Comp Index", "eurex.t7.eti.fbe.v5.0.sideallocgrpcompindex", ftypes.UINT16)
omi_eurex_t7_eti_fbe_v5_0.fields.underlying_stip_grp_comp_index = ProtoField.new("Underlying Stip Grp Comp Index", "eurex.t7.eti.fbe.v5.0.underlyingstipgrpcompindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_eurex_t7_eti_fbe_v5_0.experts.undecoded = ProtoExpert.new("eurex.t7.eti.fbe.v5.0.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_eurex_t7_eti_fbe_v5_0.experts.trailing_bytes = ProtoExpert.new("eurex.t7.eti.fbe.v5.0.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_eurex_t7_eti_fbe_v5_0.experts.body_len_too_small = ProtoExpert.new("eurex.t7.eti.fbe.v5.0.bodylentoosmall", "Body Len too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Eurex T7 Eti Fbe 5.0 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
eurex_t7_eti_fbe_v5_0.timestamp_format = 3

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

-- Eurex T7 Eti Fbe 5.0 Element Dissection Options
show.application_messages = true
show.structs = true
show.repeating_groups = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Eurex T7 Eti Fbe 5.0 Show Options
omi_eurex_t7_eti_fbe_v5_0.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_eurex_t7_eti_fbe_v5_0.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_eurex_t7_eti_fbe_v5_0.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_eurex_t7_eti_fbe_v5_0.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_eurex_t7_eti_fbe_v5_0.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_eurex_t7_eti_fbe_v5_0.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_eurex_t7_eti_fbe_v5_0.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_eurex_t7_eti_fbe_v5_0.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_eurex_t7_eti_fbe_v5_0.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_eurex_t7_eti_fbe_v5_0.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_eurex_t7_eti_fbe_v5_0.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_eurex_t7_eti_fbe_v5_0.prefs.show_application_messages then
    show.application_messages = omi_eurex_t7_eti_fbe_v5_0.prefs.show_application_messages
  end
  if show.headers ~= omi_eurex_t7_eti_fbe_v5_0.prefs.show_headers then
    show.headers = omi_eurex_t7_eti_fbe_v5_0.prefs.show_headers
  end
  if show.padding ~= omi_eurex_t7_eti_fbe_v5_0.prefs.show_padding then
    show.padding = omi_eurex_t7_eti_fbe_v5_0.prefs.show_padding
  end
  if show.repeating_groups ~= omi_eurex_t7_eti_fbe_v5_0.prefs.show_repeating_groups then
    show.repeating_groups = omi_eurex_t7_eti_fbe_v5_0.prefs.show_repeating_groups
  end
  if show.structs ~= omi_eurex_t7_eti_fbe_v5_0.prefs.show_structs then
    show.structs = omi_eurex_t7_eti_fbe_v5_0.prefs.show_structs
  end
  if show.indexes ~= omi_eurex_t7_eti_fbe_v5_0.prefs.show_indexes then
    show.indexes = omi_eurex_t7_eti_fbe_v5_0.prefs.show_indexes
  end
  if eurex_t7_eti_fbe_v5_0.timestamp_format ~= omi_eurex_t7_eti_fbe_v5_0.prefs.timestamp_format then
    eurex_t7_eti_fbe_v5_0.timestamp_format = omi_eurex_t7_eti_fbe_v5_0.prefs.timestamp_format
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
-- Eurex T7 Eti Fbe 5.0 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Account

eurex_t7_eti_fbe_v5_0.account = {}

-- Size: Account
eurex_t7_eti_fbe_v5_0.account.size = 2

-- Display: Account
eurex_t7_eti_fbe_v5_0.account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Account: No Value"
  end

  return "Account: "..value
end

-- Dissect: Account
eurex_t7_eti_fbe_v5_0.account.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.account.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.account.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Account: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.account, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Alignment Padding: Alignment

eurex_t7_eti_fbe_v5_0.alignment_padding = {}

-- Size: Alignment Padding
eurex_t7_eti_fbe_v5_0.alignment_padding.size = 0

-- Parse: Alignment Padding
eurex_t7_eti_fbe_v5_0.alignment_padding.parse = TvbRange.bytes

-- Display: Alignment Padding
eurex_t7_eti_fbe_v5_0.alignment_padding.display = function(value)
  return "Alignment Padding: "..value
end

-- Dissect: Alignment Padding
eurex_t7_eti_fbe_v5_0.alignment_padding.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.alignment_padding.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.alignment_padding.parse(range):tohex(false, " ")
  local display = eurex_t7_eti_fbe_v5_0.alignment_padding.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.alignment_padding, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Alloc Id

eurex_t7_eti_fbe_v5_0.alloc_id = {}

-- Size: Alloc Id
eurex_t7_eti_fbe_v5_0.alloc_id.size = 4

-- Parse: Alloc Id
eurex_t7_eti_fbe_v5_0.alloc_id.parse = TvbRange.le_uint

-- Display: Alloc Id
eurex_t7_eti_fbe_v5_0.alloc_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Alloc Id: No Value"
  end

  return "Alloc Id: "..value
end

-- Dissect: Alloc Id
eurex_t7_eti_fbe_v5_0.alloc_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.alloc_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.alloc_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.alloc_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.alloc_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Alloc Qty

eurex_t7_eti_fbe_v5_0.alloc_qty = {}

-- Size: Alloc Qty
eurex_t7_eti_fbe_v5_0.alloc_qty.size = 4

-- Parse: Alloc Qty
eurex_t7_eti_fbe_v5_0.alloc_qty.parse = TvbRange.le_int

-- Display: Alloc Qty
eurex_t7_eti_fbe_v5_0.alloc_qty.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Alloc Qty: No Value"
  end

  return "Alloc Qty: "..value
end

-- Dissect: Alloc Qty
eurex_t7_eti_fbe_v5_0.alloc_qty.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.alloc_qty.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.alloc_qty.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.alloc_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.alloc_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Appl Beg Msg Id

eurex_t7_eti_fbe_v5_0.appl_beg_msg_id = {}

-- Size: Appl Beg Msg Id
eurex_t7_eti_fbe_v5_0.appl_beg_msg_id.size = 16

-- Parse: Appl Beg Msg Id
eurex_t7_eti_fbe_v5_0.appl_beg_msg_id.parse = TvbRange.bytes

-- Display: Appl Beg Msg Id
eurex_t7_eti_fbe_v5_0.appl_beg_msg_id.display = function(value)
  -- Check if field has value
  if value == "00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00" then
    return "Appl Beg Msg Id: No Value"
  end

  return "Appl Beg Msg Id: "..value
end

-- Dissect: Appl Beg Msg Id
eurex_t7_eti_fbe_v5_0.appl_beg_msg_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.appl_beg_msg_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.appl_beg_msg_id.parse(range):tohex(false, " ")
  local display = eurex_t7_eti_fbe_v5_0.appl_beg_msg_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.appl_beg_msg_id, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Appl Beg Seq Num

eurex_t7_eti_fbe_v5_0.appl_beg_seq_num = {}

-- Size: Appl Beg Seq Num
eurex_t7_eti_fbe_v5_0.appl_beg_seq_num.size = 8

-- Parse: Appl Beg Seq Num
eurex_t7_eti_fbe_v5_0.appl_beg_seq_num.parse = TvbRange.le_uint64

-- Display: Appl Beg Seq Num
eurex_t7_eti_fbe_v5_0.appl_beg_seq_num.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Appl Beg Seq Num: No Value"
  end

  return "Appl Beg Seq Num: "..value
end

-- Dissect: Appl Beg Seq Num
eurex_t7_eti_fbe_v5_0.appl_beg_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.appl_beg_seq_num.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.appl_beg_seq_num.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.appl_beg_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.appl_beg_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Appl End Msg Id

eurex_t7_eti_fbe_v5_0.appl_end_msg_id = {}

-- Size: Appl End Msg Id
eurex_t7_eti_fbe_v5_0.appl_end_msg_id.size = 16

-- Parse: Appl End Msg Id
eurex_t7_eti_fbe_v5_0.appl_end_msg_id.parse = TvbRange.bytes

-- Display: Appl End Msg Id
eurex_t7_eti_fbe_v5_0.appl_end_msg_id.display = function(value)
  -- Check if field has value
  if value == "00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00" then
    return "Appl End Msg Id: No Value"
  end

  return "Appl End Msg Id: "..value
end

-- Dissect: Appl End Msg Id
eurex_t7_eti_fbe_v5_0.appl_end_msg_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.appl_end_msg_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.appl_end_msg_id.parse(range):tohex(false, " ")
  local display = eurex_t7_eti_fbe_v5_0.appl_end_msg_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.appl_end_msg_id, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Appl End Seq Num

eurex_t7_eti_fbe_v5_0.appl_end_seq_num = {}

-- Size: Appl End Seq Num
eurex_t7_eti_fbe_v5_0.appl_end_seq_num.size = 8

-- Parse: Appl End Seq Num
eurex_t7_eti_fbe_v5_0.appl_end_seq_num.parse = TvbRange.le_uint64

-- Display: Appl End Seq Num
eurex_t7_eti_fbe_v5_0.appl_end_seq_num.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Appl End Seq Num: No Value"
  end

  return "Appl End Seq Num: "..value
end

-- Dissect: Appl End Seq Num
eurex_t7_eti_fbe_v5_0.appl_end_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.appl_end_seq_num.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.appl_end_seq_num.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.appl_end_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.appl_end_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Appl Id

eurex_t7_eti_fbe_v5_0.appl_id = {}

-- Size: Appl Id
eurex_t7_eti_fbe_v5_0.appl_id.size = 1

-- Parse: Appl Id
eurex_t7_eti_fbe_v5_0.appl_id.parse = TvbRange.uint

-- Display: Appl Id
eurex_t7_eti_fbe_v5_0.appl_id.display = function(value)
  if value == 1 then
    return "Appl Id: Trade (1)"
  end
  if value == 2 then
    return "Appl Id: News (2)"
  end
  if value == 3 then
    return "Appl Id: Service Availability (3)"
  end
  if value == 4 then
    return "Appl Id: Session Data (4)"
  end
  if value == 5 then
    return "Appl Id: Listener Data (5)"
  end
  if value == 6 then
    return "Appl Id: Risk Control (6)"
  end
  if value == 7 then
    return "Appl Id: Tes Maintenance (7)"
  end
  if value == 8 then
    return "Appl Id: Tes Trade (8)"
  end
  if value == 0xFF then
    return "Appl Id: No Value"
  end

  return "Appl Id: Unknown("..value..")"
end

-- Dissect: Appl Id
eurex_t7_eti_fbe_v5_0.appl_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.appl_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.appl_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.appl_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.appl_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Appl Id Status

eurex_t7_eti_fbe_v5_0.appl_id_status = {}

-- Size: Appl Id Status
eurex_t7_eti_fbe_v5_0.appl_id_status.size = 4

-- Parse: Appl Id Status
eurex_t7_eti_fbe_v5_0.appl_id_status.parse = TvbRange.le_uint

-- Display: Appl Id Status
eurex_t7_eti_fbe_v5_0.appl_id_status.display = function(value)
  if value == 105 then
    return "Appl Id Status: Outbound Conversion Error (105)"
  end
  if value == 0xFFFFFFFF then
    return "Appl Id Status: No Value"
  end

  return "Appl Id Status: Unknown("..value..")"
end

-- Dissect: Appl Id Status
eurex_t7_eti_fbe_v5_0.appl_id_status.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.appl_id_status.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.appl_id_status.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.appl_id_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.appl_id_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Appl Msg Id

eurex_t7_eti_fbe_v5_0.appl_msg_id = {}

-- Size: Appl Msg Id
eurex_t7_eti_fbe_v5_0.appl_msg_id.size = 16

-- Parse: Appl Msg Id
eurex_t7_eti_fbe_v5_0.appl_msg_id.parse = TvbRange.bytes

-- Display: Appl Msg Id
eurex_t7_eti_fbe_v5_0.appl_msg_id.display = function(value)
  -- Check if field has value
  if value == "00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00" then
    return "Appl Msg Id: No Value"
  end

  return "Appl Msg Id: "..value
end

-- Dissect: Appl Msg Id
eurex_t7_eti_fbe_v5_0.appl_msg_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.appl_msg_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.appl_msg_id.parse(range):tohex(false, " ")
  local display = eurex_t7_eti_fbe_v5_0.appl_msg_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.appl_msg_id, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Appl Resend Flag

eurex_t7_eti_fbe_v5_0.appl_resend_flag = {}

-- Size: Appl Resend Flag
eurex_t7_eti_fbe_v5_0.appl_resend_flag.size = 1

-- Parse: Appl Resend Flag
eurex_t7_eti_fbe_v5_0.appl_resend_flag.parse = TvbRange.uint

-- Display: Appl Resend Flag
eurex_t7_eti_fbe_v5_0.appl_resend_flag.display = function(value)
  if value == 0 then
    return "Appl Resend Flag: False (0)"
  end
  if value == 1 then
    return "Appl Resend Flag: True (1)"
  end
  if value == 0xFF then
    return "Appl Resend Flag: No Value"
  end

  return "Appl Resend Flag: Unknown("..value..")"
end

-- Dissect: Appl Resend Flag
eurex_t7_eti_fbe_v5_0.appl_resend_flag.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.appl_resend_flag.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.appl_resend_flag.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.appl_resend_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.appl_resend_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Appl Seq Indicator

eurex_t7_eti_fbe_v5_0.appl_seq_indicator = {}

-- Size: Appl Seq Indicator
eurex_t7_eti_fbe_v5_0.appl_seq_indicator.size = 1

-- Parse: Appl Seq Indicator
eurex_t7_eti_fbe_v5_0.appl_seq_indicator.parse = TvbRange.uint

-- Display: Appl Seq Indicator
eurex_t7_eti_fbe_v5_0.appl_seq_indicator.display = function(value)
  if value == 0 then
    return "Appl Seq Indicator: No Recovery Required (0)"
  end
  if value == 1 then
    return "Appl Seq Indicator: Recovery Required (1)"
  end
  if value == 0xFF then
    return "Appl Seq Indicator: No Value"
  end

  return "Appl Seq Indicator: Unknown("..value..")"
end

-- Dissect: Appl Seq Indicator
eurex_t7_eti_fbe_v5_0.appl_seq_indicator.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.appl_seq_indicator.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.appl_seq_indicator.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.appl_seq_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.appl_seq_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Appl Seq Num

eurex_t7_eti_fbe_v5_0.appl_seq_num = {}

-- Size: Appl Seq Num
eurex_t7_eti_fbe_v5_0.appl_seq_num.size = 8

-- Parse: Appl Seq Num
eurex_t7_eti_fbe_v5_0.appl_seq_num.parse = TvbRange.le_uint64

-- Display: Appl Seq Num
eurex_t7_eti_fbe_v5_0.appl_seq_num.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Appl Seq Num: No Value"
  end

  return "Appl Seq Num: "..value
end

-- Dissect: Appl Seq Num
eurex_t7_eti_fbe_v5_0.appl_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.appl_seq_num.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.appl_seq_num.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.appl_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.appl_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Appl Seq Status

eurex_t7_eti_fbe_v5_0.appl_seq_status = {}

-- Size: Appl Seq Status
eurex_t7_eti_fbe_v5_0.appl_seq_status.size = 1

-- Parse: Appl Seq Status
eurex_t7_eti_fbe_v5_0.appl_seq_status.parse = TvbRange.uint

-- Display: Appl Seq Status
eurex_t7_eti_fbe_v5_0.appl_seq_status.display = function(value)
  if value == 0 then
    return "Appl Seq Status: Unavailable (0)"
  end
  if value == 1 then
    return "Appl Seq Status: Available (1)"
  end
  if value == 0xFF then
    return "Appl Seq Status: No Value"
  end

  return "Appl Seq Status: Unknown("..value..")"
end

-- Dissect: Appl Seq Status
eurex_t7_eti_fbe_v5_0.appl_seq_status.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.appl_seq_status.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.appl_seq_status.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.appl_seq_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.appl_seq_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Appl Seq Trade Date

eurex_t7_eti_fbe_v5_0.appl_seq_trade_date = {}

-- Size: Appl Seq Trade Date
eurex_t7_eti_fbe_v5_0.appl_seq_trade_date.size = 4

-- Parse: Appl Seq Trade Date
eurex_t7_eti_fbe_v5_0.appl_seq_trade_date.parse = TvbRange.le_uint

-- Display: Appl Seq Trade Date
eurex_t7_eti_fbe_v5_0.appl_seq_trade_date.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Appl Seq Trade Date: No Value"
  end

  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Appl Seq Trade Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Appl Seq Trade Date
eurex_t7_eti_fbe_v5_0.appl_seq_trade_date.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.appl_seq_trade_date.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.appl_seq_trade_date.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.appl_seq_trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.appl_seq_trade_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Appl Sub Id

eurex_t7_eti_fbe_v5_0.appl_sub_id = {}

-- Size: Appl Sub Id
eurex_t7_eti_fbe_v5_0.appl_sub_id.size = 4

-- Parse: Appl Sub Id
eurex_t7_eti_fbe_v5_0.appl_sub_id.parse = TvbRange.le_uint

-- Display: Appl Sub Id
eurex_t7_eti_fbe_v5_0.appl_sub_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Appl Sub Id: No Value"
  end

  return "Appl Sub Id: "..value
end

-- Dissect: Appl Sub Id
eurex_t7_eti_fbe_v5_0.appl_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.appl_sub_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.appl_sub_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.appl_sub_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.appl_sub_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Appl Total Message Count

eurex_t7_eti_fbe_v5_0.appl_total_message_count = {}

-- Size: Appl Total Message Count
eurex_t7_eti_fbe_v5_0.appl_total_message_count.size = 2

-- Parse: Appl Total Message Count
eurex_t7_eti_fbe_v5_0.appl_total_message_count.parse = TvbRange.le_uint

-- Display: Appl Total Message Count
eurex_t7_eti_fbe_v5_0.appl_total_message_count.display = function(value)
  -- Check if field has value
  if value == 0xFFFF then
    return "Appl Total Message Count: No Value"
  end

  return "Appl Total Message Count: "..value
end

-- Dissect: Appl Total Message Count
eurex_t7_eti_fbe_v5_0.appl_total_message_count.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.appl_total_message_count.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.appl_total_message_count.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.appl_total_message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.appl_total_message_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Appl Usage Orders

eurex_t7_eti_fbe_v5_0.appl_usage_orders = {}

-- Size: Appl Usage Orders
eurex_t7_eti_fbe_v5_0.appl_usage_orders.size = 1

-- Display: Appl Usage Orders
eurex_t7_eti_fbe_v5_0.appl_usage_orders.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Appl Usage Orders: No Value"
  end

  if value == "A" then
    return "Appl Usage Orders: Automated (A)"
  end
  if value == "M" then
    return "Appl Usage Orders: Manual (M)"
  end
  if value == "B" then
    return "Appl Usage Orders: Auto Select (B)"
  end
  if value == "N" then
    return "Appl Usage Orders: None (N)"
  end

  return "Appl Usage Orders: Unknown("..value..")"
end

-- Dissect: Appl Usage Orders
eurex_t7_eti_fbe_v5_0.appl_usage_orders.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.appl_usage_orders.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = eurex_t7_eti_fbe_v5_0.appl_usage_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.appl_usage_orders, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Appl Usage Quotes

eurex_t7_eti_fbe_v5_0.appl_usage_quotes = {}

-- Size: Appl Usage Quotes
eurex_t7_eti_fbe_v5_0.appl_usage_quotes.size = 1

-- Display: Appl Usage Quotes
eurex_t7_eti_fbe_v5_0.appl_usage_quotes.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Appl Usage Quotes: No Value"
  end

  if value == "A" then
    return "Appl Usage Quotes: Automated (A)"
  end
  if value == "M" then
    return "Appl Usage Quotes: Manual (M)"
  end
  if value == "B" then
    return "Appl Usage Quotes: Auto Select (B)"
  end
  if value == "N" then
    return "Appl Usage Quotes: None (N)"
  end

  return "Appl Usage Quotes: Unknown("..value..")"
end

-- Dissect: Appl Usage Quotes
eurex_t7_eti_fbe_v5_0.appl_usage_quotes.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.appl_usage_quotes.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = eurex_t7_eti_fbe_v5_0.appl_usage_quotes.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.appl_usage_quotes, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Application System Name

eurex_t7_eti_fbe_v5_0.application_system_name = {}

-- Size: Application System Name
eurex_t7_eti_fbe_v5_0.application_system_name.size = 30

-- Display: Application System Name
eurex_t7_eti_fbe_v5_0.application_system_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Application System Name: No Value"
  end

  return "Application System Name: "..value
end

-- Dissect: Application System Name
eurex_t7_eti_fbe_v5_0.application_system_name.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.application_system_name.size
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

  local display = eurex_t7_eti_fbe_v5_0.application_system_name.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Application System Name: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.application_system_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Application System Vendor

eurex_t7_eti_fbe_v5_0.application_system_vendor = {}

-- Size: Application System Vendor
eurex_t7_eti_fbe_v5_0.application_system_vendor.size = 30

-- Display: Application System Vendor
eurex_t7_eti_fbe_v5_0.application_system_vendor.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Application System Vendor: No Value"
  end

  return "Application System Vendor: "..value
end

-- Dissect: Application System Vendor
eurex_t7_eti_fbe_v5_0.application_system_vendor.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.application_system_vendor.size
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

  local display = eurex_t7_eti_fbe_v5_0.application_system_vendor.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Application System Vendor: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.application_system_vendor, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Application System Version

eurex_t7_eti_fbe_v5_0.application_system_version = {}

-- Size: Application System Version
eurex_t7_eti_fbe_v5_0.application_system_version.size = 30

-- Display: Application System Version
eurex_t7_eti_fbe_v5_0.application_system_version.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Application System Version: No Value"
  end

  return "Application System Version: "..value
end

-- Dissect: Application System Version
eurex_t7_eti_fbe_v5_0.application_system_version.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.application_system_version.size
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

  local display = eurex_t7_eti_fbe_v5_0.application_system_version.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Application System Version: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.application_system_version, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Cxl Size

eurex_t7_eti_fbe_v5_0.bid_cxl_size = {}

-- Size: Bid Cxl Size
eurex_t7_eti_fbe_v5_0.bid_cxl_size.size = 4

-- Parse: Bid Cxl Size
eurex_t7_eti_fbe_v5_0.bid_cxl_size.parse = TvbRange.le_int

-- Display: Bid Cxl Size
eurex_t7_eti_fbe_v5_0.bid_cxl_size.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Bid Cxl Size: No Value"
  end

  return "Bid Cxl Size: "..value
end

-- Dissect: Bid Cxl Size
eurex_t7_eti_fbe_v5_0.bid_cxl_size.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.bid_cxl_size.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.bid_cxl_size.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.bid_cxl_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.bid_cxl_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Px

eurex_t7_eti_fbe_v5_0.bid_px = {}

-- Size: Bid Px
eurex_t7_eti_fbe_v5_0.bid_px.size = 8

-- Parse: Bid Px
eurex_t7_eti_fbe_v5_0.bid_px.parse = TvbRange.le_int64

-- Display: Bid Px
eurex_t7_eti_fbe_v5_0.bid_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Bid Px: No Value"
  end

  return "Bid Px: "..value
end

-- Translate: Bid Px
eurex_t7_eti_fbe_v5_0.bid_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Bid Px
eurex_t7_eti_fbe_v5_0.bid_px.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.bid_px.size
  local range = buffer(offset, length)
  local raw = eurex_t7_eti_fbe_v5_0.bid_px.parse(range)
  local value = eurex_t7_eti_fbe_v5_0.bid_px.translate(raw)
  local display = eurex_t7_eti_fbe_v5_0.bid_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.bid_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Size

eurex_t7_eti_fbe_v5_0.bid_size = {}

-- Size: Bid Size
eurex_t7_eti_fbe_v5_0.bid_size.size = 4

-- Parse: Bid Size
eurex_t7_eti_fbe_v5_0.bid_size.parse = TvbRange.le_int

-- Display: Bid Size
eurex_t7_eti_fbe_v5_0.bid_size.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Bid Size: No Value"
  end

  return "Bid Size: "..value
end

-- Dissect: Bid Size
eurex_t7_eti_fbe_v5_0.bid_size.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.bid_size.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.bid_size.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.bid_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Body Len

eurex_t7_eti_fbe_v5_0.body_len = {}

-- Size: Body Len
eurex_t7_eti_fbe_v5_0.body_len.size = 4

-- Parse: Body Len
eurex_t7_eti_fbe_v5_0.body_len.parse = TvbRange.le_uint

-- Display: Body Len
eurex_t7_eti_fbe_v5_0.body_len.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Body Len: No Value"
  end

  return "Body Len: "..value
end

-- Dissect: Body Len
eurex_t7_eti_fbe_v5_0.body_len.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.body_len.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.body_len.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.body_len.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.body_len, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cl Ord Id

eurex_t7_eti_fbe_v5_0.cl_ord_id = {}

-- Size: Cl Ord Id
eurex_t7_eti_fbe_v5_0.cl_ord_id.size = 8

-- Parse: Cl Ord Id
eurex_t7_eti_fbe_v5_0.cl_ord_id.parse = TvbRange.le_uint64

-- Display: Cl Ord Id
eurex_t7_eti_fbe_v5_0.cl_ord_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Cl Ord Id: No Value"
  end

  return "Cl Ord Id: "..value
end

-- Dissect: Cl Ord Id
eurex_t7_eti_fbe_v5_0.cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.cl_ord_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.cl_ord_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.cl_ord_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.cl_ord_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Trade Price

eurex_t7_eti_fbe_v5_0.clearing_trade_price = {}

-- Size: Clearing Trade Price
eurex_t7_eti_fbe_v5_0.clearing_trade_price.size = 8

-- Parse: Clearing Trade Price
eurex_t7_eti_fbe_v5_0.clearing_trade_price.parse = TvbRange.le_int64

-- Display: Clearing Trade Price
eurex_t7_eti_fbe_v5_0.clearing_trade_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Clearing Trade Price: No Value"
  end

  return "Clearing Trade Price: "..value
end

-- Translate: Clearing Trade Price
eurex_t7_eti_fbe_v5_0.clearing_trade_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Clearing Trade Price
eurex_t7_eti_fbe_v5_0.clearing_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.clearing_trade_price.size
  local range = buffer(offset, length)
  local raw = eurex_t7_eti_fbe_v5_0.clearing_trade_price.parse(range)
  local value = eurex_t7_eti_fbe_v5_0.clearing_trade_price.translate(raw)
  local display = eurex_t7_eti_fbe_v5_0.clearing_trade_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.clearing_trade_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Trade Qty

eurex_t7_eti_fbe_v5_0.clearing_trade_qty = {}

-- Size: Clearing Trade Qty
eurex_t7_eti_fbe_v5_0.clearing_trade_qty.size = 4

-- Parse: Clearing Trade Qty
eurex_t7_eti_fbe_v5_0.clearing_trade_qty.parse = TvbRange.le_int

-- Display: Clearing Trade Qty
eurex_t7_eti_fbe_v5_0.clearing_trade_qty.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Clearing Trade Qty: No Value"
  end

  return "Clearing Trade Qty: "..value
end

-- Dissect: Clearing Trade Qty
eurex_t7_eti_fbe_v5_0.clearing_trade_qty.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.clearing_trade_qty.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.clearing_trade_qty.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.clearing_trade_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.clearing_trade_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Compliance Id

eurex_t7_eti_fbe_v5_0.compliance_id = {}

-- Size: Compliance Id
eurex_t7_eti_fbe_v5_0.compliance_id.size = 8

-- Parse: Compliance Id
eurex_t7_eti_fbe_v5_0.compliance_id.parse = TvbRange.le_uint64

-- Display: Compliance Id
eurex_t7_eti_fbe_v5_0.compliance_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Compliance Id: No Value"
  end

  return "Compliance Id: "..value
end

-- Dissect: Compliance Id
eurex_t7_eti_fbe_v5_0.compliance_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.compliance_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.compliance_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.compliance_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.compliance_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Compliance Text

eurex_t7_eti_fbe_v5_0.compliance_text = {}

-- Size: Compliance Text
eurex_t7_eti_fbe_v5_0.compliance_text.size = 20

-- Display: Compliance Text
eurex_t7_eti_fbe_v5_0.compliance_text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Compliance Text: No Value"
  end

  return "Compliance Text: "..value
end

-- Dissect: Compliance Text
eurex_t7_eti_fbe_v5_0.compliance_text.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.compliance_text.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.compliance_text.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Compliance Text: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.compliance_text, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Crossed

eurex_t7_eti_fbe_v5_0.crossed = {}

-- Size: Crossed
eurex_t7_eti_fbe_v5_0.crossed.size = 1

-- Parse: Crossed
eurex_t7_eti_fbe_v5_0.crossed.parse = TvbRange.uint

-- Display: Crossed
eurex_t7_eti_fbe_v5_0.crossed.display = function(value)
  if value == 0 then
    return "Crossed: No Crossing (0)"
  end
  if value == 1 then
    return "Crossed: Cross Rejected (1)"
  end
  if value == 0xFF then
    return "Crossed: No Value"
  end

  return "Crossed: Unknown("..value..")"
end

-- Dissect: Crossed
eurex_t7_eti_fbe_v5_0.crossed.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.crossed.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.crossed.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.crossed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.crossed, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cum Qty

eurex_t7_eti_fbe_v5_0.cum_qty = {}

-- Size: Cum Qty
eurex_t7_eti_fbe_v5_0.cum_qty.size = 4

-- Parse: Cum Qty
eurex_t7_eti_fbe_v5_0.cum_qty.parse = TvbRange.le_int

-- Display: Cum Qty
eurex_t7_eti_fbe_v5_0.cum_qty.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Cum Qty: No Value"
  end

  return "Cum Qty: "..value
end

-- Dissect: Cum Qty
eurex_t7_eti_fbe_v5_0.cum_qty.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.cum_qty.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.cum_qty.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.cum_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.cum_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cust Order Handling Inst

eurex_t7_eti_fbe_v5_0.cust_order_handling_inst = {}

-- Size: Cust Order Handling Inst
eurex_t7_eti_fbe_v5_0.cust_order_handling_inst.size = 1

-- Display: Cust Order Handling Inst
eurex_t7_eti_fbe_v5_0.cust_order_handling_inst.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Cust Order Handling Inst: No Value"
  end

  return "Cust Order Handling Inst: "..value
end

-- Dissect: Cust Order Handling Inst
eurex_t7_eti_fbe_v5_0.cust_order_handling_inst.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.cust_order_handling_inst.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = eurex_t7_eti_fbe_v5_0.cust_order_handling_inst.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.cust_order_handling_inst, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cxl Qty

eurex_t7_eti_fbe_v5_0.cxl_qty = {}

-- Size: Cxl Qty
eurex_t7_eti_fbe_v5_0.cxl_qty.size = 4

-- Parse: Cxl Qty
eurex_t7_eti_fbe_v5_0.cxl_qty.parse = TvbRange.le_int

-- Display: Cxl Qty
eurex_t7_eti_fbe_v5_0.cxl_qty.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Cxl Qty: No Value"
  end

  return "Cxl Qty: "..value
end

-- Dissect: Cxl Qty
eurex_t7_eti_fbe_v5_0.cxl_qty.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.cxl_qty.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.cxl_qty.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.cxl_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.cxl_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Default Cstm Appl Ver Id

eurex_t7_eti_fbe_v5_0.default_cstm_appl_ver_id = {}

-- Size: Default Cstm Appl Ver Id
eurex_t7_eti_fbe_v5_0.default_cstm_appl_ver_id.size = 30

-- Display: Default Cstm Appl Ver Id
eurex_t7_eti_fbe_v5_0.default_cstm_appl_ver_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Default Cstm Appl Ver Id: No Value"
  end

  return "Default Cstm Appl Ver Id: "..value
end

-- Dissect: Default Cstm Appl Ver Id
eurex_t7_eti_fbe_v5_0.default_cstm_appl_ver_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.default_cstm_appl_ver_id.size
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

  local display = eurex_t7_eti_fbe_v5_0.default_cstm_appl_ver_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Default Cstm Appl Ver Id: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.default_cstm_appl_ver_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Delete Reason

eurex_t7_eti_fbe_v5_0.delete_reason = {}

-- Size: Delete Reason
eurex_t7_eti_fbe_v5_0.delete_reason.size = 1

-- Parse: Delete Reason
eurex_t7_eti_fbe_v5_0.delete_reason.parse = TvbRange.uint

-- Display: Delete Reason
eurex_t7_eti_fbe_v5_0.delete_reason.display = function(value)
  if value == 100 then
    return "Delete Reason: No Special Reason (100)"
  end
  if value == 101 then
    return "Delete Reason: Tas Change (101)"
  end
  if value == 102 then
    return "Delete Reason: Intraday Expiration (102)"
  end
  if value == 103 then
    return "Delete Reason: Risk Event (103)"
  end
  if value == 104 then
    return "Delete Reason: Stop Trading (104)"
  end
  if value == 105 then
    return "Delete Reason: Instrument Deletion (105)"
  end
  if value == 106 then
    return "Delete Reason: Instrument Suspension (106)"
  end
  if value == 0xFF then
    return "Delete Reason: No Value"
  end

  return "Delete Reason: Unknown("..value..")"
end

-- Dissect: Delete Reason
eurex_t7_eti_fbe_v5_0.delete_reason.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.delete_reason.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.delete_reason.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.delete_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.delete_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Delta

eurex_t7_eti_fbe_v5_0.delta = {}

-- Size: Delta
eurex_t7_eti_fbe_v5_0.delta.size = 4

-- Parse: Delta
eurex_t7_eti_fbe_v5_0.delta.parse = TvbRange.le_int

-- Display: Delta
eurex_t7_eti_fbe_v5_0.delta.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Delta: No Value"
  end

  return "Delta: "..value
end

-- Dissect: Delta
eurex_t7_eti_fbe_v5_0.delta.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.delta.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.delta.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.delta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.delta, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Enrichment Rule Id

eurex_t7_eti_fbe_v5_0.enrichment_rule_id = {}

-- Size: Enrichment Rule Id
eurex_t7_eti_fbe_v5_0.enrichment_rule_id.size = 2

-- Parse: Enrichment Rule Id
eurex_t7_eti_fbe_v5_0.enrichment_rule_id.parse = TvbRange.le_uint

-- Display: Enrichment Rule Id
eurex_t7_eti_fbe_v5_0.enrichment_rule_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFF then
    return "Enrichment Rule Id: No Value"
  end

  return "Enrichment Rule Id: "..value
end

-- Dissect: Enrichment Rule Id
eurex_t7_eti_fbe_v5_0.enrichment_rule_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.enrichment_rule_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.enrichment_rule_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.enrichment_rule_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.enrichment_rule_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event Date

eurex_t7_eti_fbe_v5_0.event_date = {}

-- Size: Event Date
eurex_t7_eti_fbe_v5_0.event_date.size = 4

-- Parse: Event Date
eurex_t7_eti_fbe_v5_0.event_date.parse = TvbRange.le_uint

-- Display: Event Date
eurex_t7_eti_fbe_v5_0.event_date.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Event Date: No Value"
  end

  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Event Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Event Date
eurex_t7_eti_fbe_v5_0.event_date.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.event_date.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.event_date.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.event_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.event_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Event Type

eurex_t7_eti_fbe_v5_0.event_type = {}

-- Size: Event Type
eurex_t7_eti_fbe_v5_0.event_type.size = 1

-- Parse: Event Type
eurex_t7_eti_fbe_v5_0.event_type.parse = TvbRange.uint

-- Display: Event Type
eurex_t7_eti_fbe_v5_0.event_type.display = function(value)
  if value == 8 then
    return "Event Type: Swap Start Date (8)"
  end
  if value == 9 then
    return "Event Type: Swap End Date (9)"
  end
  if value == 0xFF then
    return "Event Type: No Value"
  end

  return "Event Type: Unknown("..value..")"
end

-- Dissect: Event Type
eurex_t7_eti_fbe_v5_0.event_type.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.event_type.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.event_type.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.event_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.event_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Id

eurex_t7_eti_fbe_v5_0.exec_id = {}

-- Size: Exec Id
eurex_t7_eti_fbe_v5_0.exec_id.size = 8

-- Parse: Exec Id
eurex_t7_eti_fbe_v5_0.exec_id.parse = TvbRange.le_uint64

-- Dissect: Exec Id
eurex_t7_eti_fbe_v5_0.exec_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.exec_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.exec_id.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eurex_t7_eti_fbe_v5_0.fields.exec_id
  if eurex_t7_eti_fbe_v5_0.timestamp_format == 3 then field = omi_eurex_t7_eti_fbe_v5_0.fields.exec_id_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Exec Id: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Inst

eurex_t7_eti_fbe_v5_0.exec_inst = {}

-- Size: Exec Inst
eurex_t7_eti_fbe_v5_0.exec_inst.size = 1

-- Parse: Exec Inst
eurex_t7_eti_fbe_v5_0.exec_inst.parse = TvbRange.uint

-- Display: Exec Inst
eurex_t7_eti_fbe_v5_0.exec_inst.display = function(value)
  if value == 1 then
    return "Exec Inst: H (1)"
  end
  if value == 2 then
    return "Exec Inst: Q (2)"
  end
  if value == 3 then
    return "Exec Inst: Hq (3)"
  end
  if value == 5 then
    return "Exec Inst: H 6 (5)"
  end
  if value == 6 then
    return "Exec Inst: Q 6 (6)"
  end
  if value == 0xFF then
    return "Exec Inst: No Value"
  end

  return "Exec Inst: Unknown("..value..")"
end

-- Dissect: Exec Inst
eurex_t7_eti_fbe_v5_0.exec_inst.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.exec_inst.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.exec_inst.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.exec_inst.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.exec_inst, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Restatement Reason

eurex_t7_eti_fbe_v5_0.exec_restatement_reason = {}

-- Size: Exec Restatement Reason
eurex_t7_eti_fbe_v5_0.exec_restatement_reason.size = 2

-- Parse: Exec Restatement Reason
eurex_t7_eti_fbe_v5_0.exec_restatement_reason.parse = TvbRange.le_uint

-- Display: Exec Restatement Reason
eurex_t7_eti_fbe_v5_0.exec_restatement_reason.display = function(value)
  if value == 1 then
    return "Exec Restatement Reason: Order Book Restatement (1)"
  end
  if value == 101 then
    return "Exec Restatement Reason: Order Added (101)"
  end
  if value == 102 then
    return "Exec Restatement Reason: Order Modified (102)"
  end
  if value == 103 then
    return "Exec Restatement Reason: Order Cancelled (103)"
  end
  if value == 105 then
    return "Exec Restatement Reason: Ioc Order Cancelled (105)"
  end
  if value == 108 then
    return "Exec Restatement Reason: Book Order Executed (108)"
  end
  if value == 135 then
    return "Exec Restatement Reason: Market Order Triggered (135)"
  end
  if value == 149 then
    return "Exec Restatement Reason: Cao Order Activated (149)"
  end
  if value == 150 then
    return "Exec Restatement Reason: Cao Order Inactivated (150)"
  end
  if value == 164 then
    return "Exec Restatement Reason: Oco Order Triggered (164)"
  end
  if value == 172 then
    return "Exec Restatement Reason: Stop Order Triggered (172)"
  end
  if value == 181 then
    return "Exec Restatement Reason: Ownership Changed (181)"
  end
  if value == 197 then
    return "Exec Restatement Reason: Order Cancellation Pending (197)"
  end
  if value == 199 then
    return "Exec Restatement Reason: Pending Cancellation Executed (199)"
  end
  if value == 212 then
    return "Exec Restatement Reason: Boc Order Cancelled (212)"
  end
  if value == 0xFFFF then
    return "Exec Restatement Reason: No Value"
  end

  return "Exec Restatement Reason: Unknown("..value..")"
end

-- Dissect: Exec Restatement Reason
eurex_t7_eti_fbe_v5_0.exec_restatement_reason.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.exec_restatement_reason.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.exec_restatement_reason.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.exec_restatement_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.exec_restatement_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Type

eurex_t7_eti_fbe_v5_0.exec_type = {}

-- Size: Exec Type
eurex_t7_eti_fbe_v5_0.exec_type.size = 1

-- Display: Exec Type
eurex_t7_eti_fbe_v5_0.exec_type.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Exec Type: No Value"
  end

  if value == "0" then
    return "Exec Type: New (0)"
  end
  if value == "4" then
    return "Exec Type: Canceled (4)"
  end
  if value == "5" then
    return "Exec Type: Replaced (5)"
  end
  if value == "6" then
    return "Exec Type: Pending Cancel (6)"
  end
  if value == "9" then
    return "Exec Type: Suspended (9)"
  end
  if value == "D" then
    return "Exec Type: Restated (D)"
  end
  if value == "L" then
    return "Exec Type: Triggered (L)"
  end
  if value == "F" then
    return "Exec Type: Trade (F)"
  end

  return "Exec Type: Unknown("..value..")"
end

-- Dissect: Exec Type
eurex_t7_eti_fbe_v5_0.exec_type.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.exec_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = eurex_t7_eti_fbe_v5_0.exec_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.exec_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exercise Style

eurex_t7_eti_fbe_v5_0.exercise_style = {}

-- Size: Exercise Style
eurex_t7_eti_fbe_v5_0.exercise_style.size = 1

-- Parse: Exercise Style
eurex_t7_eti_fbe_v5_0.exercise_style.parse = TvbRange.uint

-- Display: Exercise Style
eurex_t7_eti_fbe_v5_0.exercise_style.display = function(value)
  if value == 0 then
    return "Exercise Style: European (0)"
  end
  if value == 1 then
    return "Exercise Style: American (1)"
  end
  if value == 0xFF then
    return "Exercise Style: No Value"
  end

  return "Exercise Style: Unknown("..value..")"
end

-- Dissect: Exercise Style
eurex_t7_eti_fbe_v5_0.exercise_style.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.exercise_style.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.exercise_style.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.exercise_style.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.exercise_style, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expire Date

eurex_t7_eti_fbe_v5_0.expire_date = {}

-- Size: Expire Date
eurex_t7_eti_fbe_v5_0.expire_date.size = 4

-- Parse: Expire Date
eurex_t7_eti_fbe_v5_0.expire_date.parse = TvbRange.le_uint

-- Display: Expire Date
eurex_t7_eti_fbe_v5_0.expire_date.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Expire Date: No Value"
  end

  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Expire Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Expire Date
eurex_t7_eti_fbe_v5_0.expire_date.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.expire_date.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.expire_date.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.expire_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.expire_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exposure Duration

eurex_t7_eti_fbe_v5_0.exposure_duration = {}

-- Size: Exposure Duration
eurex_t7_eti_fbe_v5_0.exposure_duration.size = 8

-- Parse: Exposure Duration
eurex_t7_eti_fbe_v5_0.exposure_duration.parse = TvbRange.le_int64

-- Display: Exposure Duration
eurex_t7_eti_fbe_v5_0.exposure_duration.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Exposure Duration: No Value"
  end

  return "Exposure Duration: "..value
end

-- Dissect: Exposure Duration
eurex_t7_eti_fbe_v5_0.exposure_duration.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.exposure_duration.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.exposure_duration.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.exposure_duration.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.exposure_duration, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Exec Id

eurex_t7_eti_fbe_v5_0.fill_exec_id = {}

-- Size: Fill Exec Id
eurex_t7_eti_fbe_v5_0.fill_exec_id.size = 4

-- Parse: Fill Exec Id
eurex_t7_eti_fbe_v5_0.fill_exec_id.parse = TvbRange.le_int

-- Display: Fill Exec Id
eurex_t7_eti_fbe_v5_0.fill_exec_id.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Fill Exec Id: No Value"
  end

  return "Fill Exec Id: "..value
end

-- Dissect: Fill Exec Id
eurex_t7_eti_fbe_v5_0.fill_exec_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.fill_exec_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.fill_exec_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.fill_exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.fill_exec_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Liquidity Ind

eurex_t7_eti_fbe_v5_0.fill_liquidity_ind = {}

-- Size: Fill Liquidity Ind
eurex_t7_eti_fbe_v5_0.fill_liquidity_ind.size = 1

-- Parse: Fill Liquidity Ind
eurex_t7_eti_fbe_v5_0.fill_liquidity_ind.parse = TvbRange.uint

-- Display: Fill Liquidity Ind
eurex_t7_eti_fbe_v5_0.fill_liquidity_ind.display = function(value)
  if value == 1 then
    return "Fill Liquidity Ind: Added Liquidity (1)"
  end
  if value == 2 then
    return "Fill Liquidity Ind: Removed Liquidity (2)"
  end
  if value == 5 then
    return "Fill Liquidity Ind: Triggered Stop Order (5)"
  end
  if value == 6 then
    return "Fill Liquidity Ind: Triggered Oco Order (6)"
  end
  if value == 7 then
    return "Fill Liquidity Ind: Triggered Market Order (7)"
  end
  if value == 0xFF then
    return "Fill Liquidity Ind: No Value"
  end

  return "Fill Liquidity Ind: Unknown("..value..")"
end

-- Dissect: Fill Liquidity Ind
eurex_t7_eti_fbe_v5_0.fill_liquidity_ind.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.fill_liquidity_ind.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.fill_liquidity_ind.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.fill_liquidity_ind.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.fill_liquidity_ind, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Match Id

eurex_t7_eti_fbe_v5_0.fill_match_id = {}

-- Size: Fill Match Id
eurex_t7_eti_fbe_v5_0.fill_match_id.size = 4

-- Parse: Fill Match Id
eurex_t7_eti_fbe_v5_0.fill_match_id.parse = TvbRange.le_uint

-- Display: Fill Match Id
eurex_t7_eti_fbe_v5_0.fill_match_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Fill Match Id: No Value"
  end

  return "Fill Match Id: "..value
end

-- Dissect: Fill Match Id
eurex_t7_eti_fbe_v5_0.fill_match_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.fill_match_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.fill_match_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.fill_match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.fill_match_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Px

eurex_t7_eti_fbe_v5_0.fill_px = {}

-- Size: Fill Px
eurex_t7_eti_fbe_v5_0.fill_px.size = 8

-- Parse: Fill Px
eurex_t7_eti_fbe_v5_0.fill_px.parse = TvbRange.le_int64

-- Display: Fill Px
eurex_t7_eti_fbe_v5_0.fill_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Fill Px: No Value"
  end

  return "Fill Px: "..value
end

-- Translate: Fill Px
eurex_t7_eti_fbe_v5_0.fill_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Fill Px
eurex_t7_eti_fbe_v5_0.fill_px.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.fill_px.size
  local range = buffer(offset, length)
  local raw = eurex_t7_eti_fbe_v5_0.fill_px.parse(range)
  local value = eurex_t7_eti_fbe_v5_0.fill_px.translate(raw)
  local display = eurex_t7_eti_fbe_v5_0.fill_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.fill_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Qty

eurex_t7_eti_fbe_v5_0.fill_qty = {}

-- Size: Fill Qty
eurex_t7_eti_fbe_v5_0.fill_qty.size = 4

-- Parse: Fill Qty
eurex_t7_eti_fbe_v5_0.fill_qty.parse = TvbRange.le_int

-- Display: Fill Qty
eurex_t7_eti_fbe_v5_0.fill_qty.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Fill Qty: No Value"
  end

  return "Fill Qty: "..value
end

-- Dissect: Fill Qty
eurex_t7_eti_fbe_v5_0.fill_qty.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.fill_qty.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.fill_qty.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.fill_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.fill_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Ref Id

eurex_t7_eti_fbe_v5_0.fill_ref_id = {}

-- Size: Fill Ref Id
eurex_t7_eti_fbe_v5_0.fill_ref_id.size = 1

-- Parse: Fill Ref Id
eurex_t7_eti_fbe_v5_0.fill_ref_id.parse = TvbRange.uint

-- Display: Fill Ref Id
eurex_t7_eti_fbe_v5_0.fill_ref_id.display = function(value)
  -- Check if field has value
  if value == 0xFF then
    return "Fill Ref Id: No Value"
  end

  return "Fill Ref Id: "..value
end

-- Dissect: Fill Ref Id
eurex_t7_eti_fbe_v5_0.fill_ref_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.fill_ref_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.fill_ref_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.fill_ref_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.fill_ref_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fix Engine Name

eurex_t7_eti_fbe_v5_0.fix_engine_name = {}

-- Size: Fix Engine Name
eurex_t7_eti_fbe_v5_0.fix_engine_name.size = 30

-- Display: Fix Engine Name
eurex_t7_eti_fbe_v5_0.fix_engine_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Fix Engine Name: No Value"
  end

  return "Fix Engine Name: "..value
end

-- Dissect: Fix Engine Name
eurex_t7_eti_fbe_v5_0.fix_engine_name.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.fix_engine_name.size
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

  local display = eurex_t7_eti_fbe_v5_0.fix_engine_name.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Fix Engine Name: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.fix_engine_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fix Engine Vendor

eurex_t7_eti_fbe_v5_0.fix_engine_vendor = {}

-- Size: Fix Engine Vendor
eurex_t7_eti_fbe_v5_0.fix_engine_vendor.size = 30

-- Display: Fix Engine Vendor
eurex_t7_eti_fbe_v5_0.fix_engine_vendor.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Fix Engine Vendor: No Value"
  end

  return "Fix Engine Vendor: "..value
end

-- Dissect: Fix Engine Vendor
eurex_t7_eti_fbe_v5_0.fix_engine_vendor.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.fix_engine_vendor.size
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

  local display = eurex_t7_eti_fbe_v5_0.fix_engine_vendor.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Fix Engine Vendor: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.fix_engine_vendor, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fix Engine Version

eurex_t7_eti_fbe_v5_0.fix_engine_version = {}

-- Size: Fix Engine Version
eurex_t7_eti_fbe_v5_0.fix_engine_version.size = 30

-- Display: Fix Engine Version
eurex_t7_eti_fbe_v5_0.fix_engine_version.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Fix Engine Version: No Value"
  end

  return "Fix Engine Version: "..value
end

-- Dissect: Fix Engine Version
eurex_t7_eti_fbe_v5_0.fix_engine_version.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.fix_engine_version.size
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

  local display = eurex_t7_eti_fbe_v5_0.fix_engine_version.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Fix Engine Version: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.fix_engine_version, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Free Text 1

eurex_t7_eti_fbe_v5_0.free_text_1 = {}

-- Size: Free Text 1
eurex_t7_eti_fbe_v5_0.free_text_1.size = 12

-- Display: Free Text 1
eurex_t7_eti_fbe_v5_0.free_text_1.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Free Text 1: No Value"
  end

  return "Free Text 1: "..value
end

-- Dissect: Free Text 1
eurex_t7_eti_fbe_v5_0.free_text_1.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.free_text_1.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.free_text_1.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Free Text 1: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.free_text_1, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Free Text 2

eurex_t7_eti_fbe_v5_0.free_text_2 = {}

-- Size: Free Text 2
eurex_t7_eti_fbe_v5_0.free_text_2.size = 12

-- Display: Free Text 2
eurex_t7_eti_fbe_v5_0.free_text_2.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Free Text 2: No Value"
  end

  return "Free Text 2: "..value
end

-- Dissect: Free Text 2
eurex_t7_eti_fbe_v5_0.free_text_2.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.free_text_2.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.free_text_2.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Free Text 2: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.free_text_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Free Text 3

eurex_t7_eti_fbe_v5_0.free_text_3 = {}

-- Size: Free Text 3
eurex_t7_eti_fbe_v5_0.free_text_3.size = 12

-- Display: Free Text 3
eurex_t7_eti_fbe_v5_0.free_text_3.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Free Text 3: No Value"
  end

  return "Free Text 3: "..value
end

-- Dissect: Free Text 3
eurex_t7_eti_fbe_v5_0.free_text_3.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.free_text_3.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.free_text_3.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Free Text 3: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.free_text_3, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Gateway Id

eurex_t7_eti_fbe_v5_0.gateway_id = {}

-- Size: Gateway Id
eurex_t7_eti_fbe_v5_0.gateway_id.size = 4

-- Parse: Gateway Id
eurex_t7_eti_fbe_v5_0.gateway_id.parse = TvbRange.le_uint

-- Display: Gateway Id
eurex_t7_eti_fbe_v5_0.gateway_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Gateway Id: No Value"
  end

  return "Gateway Id: "..value
end

-- Dissect: Gateway Id
eurex_t7_eti_fbe_v5_0.gateway_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.gateway_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.gateway_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.gateway_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.gateway_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Gateway Sub Id

eurex_t7_eti_fbe_v5_0.gateway_sub_id = {}

-- Size: Gateway Sub Id
eurex_t7_eti_fbe_v5_0.gateway_sub_id.size = 4

-- Parse: Gateway Sub Id
eurex_t7_eti_fbe_v5_0.gateway_sub_id.parse = TvbRange.le_uint

-- Display: Gateway Sub Id
eurex_t7_eti_fbe_v5_0.gateway_sub_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Gateway Sub Id: No Value"
  end

  return "Gateway Sub Id: "..value
end

-- Dissect: Gateway Sub Id
eurex_t7_eti_fbe_v5_0.gateway_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.gateway_sub_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.gateway_sub_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.gateway_sub_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.gateway_sub_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Headline

eurex_t7_eti_fbe_v5_0.headline = {}

-- Size: Headline
eurex_t7_eti_fbe_v5_0.headline.size = 256

-- Display: Headline
eurex_t7_eti_fbe_v5_0.headline.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Headline: No Value"
  end

  return "Headline: "..value
end

-- Dissect: Headline
eurex_t7_eti_fbe_v5_0.headline.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.headline.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.headline.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Headline: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.headline, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Heart Bt Int

eurex_t7_eti_fbe_v5_0.heart_bt_int = {}

-- Size: Heart Bt Int
eurex_t7_eti_fbe_v5_0.heart_bt_int.size = 4

-- Parse: Heart Bt Int
eurex_t7_eti_fbe_v5_0.heart_bt_int.parse = TvbRange.le_uint

-- Display: Heart Bt Int
eurex_t7_eti_fbe_v5_0.heart_bt_int.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Heart Bt Int: No Value"
  end

  return "Heart Bt Int: "..value
end

-- Dissect: Heart Bt Int
eurex_t7_eti_fbe_v5_0.heart_bt_int.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.heart_bt_int.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.heart_bt_int.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.heart_bt_int.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.heart_bt_int, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Hedge Type

eurex_t7_eti_fbe_v5_0.hedge_type = {}

-- Size: Hedge Type
eurex_t7_eti_fbe_v5_0.hedge_type.size = 1

-- Parse: Hedge Type
eurex_t7_eti_fbe_v5_0.hedge_type.parse = TvbRange.uint

-- Display: Hedge Type
eurex_t7_eti_fbe_v5_0.hedge_type.display = function(value)
  if value == 0 then
    return "Hedge Type: Duration Hedge (0)"
  end
  if value == 1 then
    return "Hedge Type: Nominal Hedge (1)"
  end
  if value == 2 then
    return "Hedge Type: Price Factor Hedge (2)"
  end
  if value == 0xFF then
    return "Hedge Type: No Value"
  end

  return "Hedge Type: Unknown("..value..")"
end

-- Dissect: Hedge Type
eurex_t7_eti_fbe_v5_0.hedge_type.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.hedge_type.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.hedge_type.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.hedge_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.hedge_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- High Limit Price

eurex_t7_eti_fbe_v5_0.high_limit_price = {}

-- Size: High Limit Price
eurex_t7_eti_fbe_v5_0.high_limit_price.size = 8

-- Parse: High Limit Price
eurex_t7_eti_fbe_v5_0.high_limit_price.parse = TvbRange.le_int64

-- Display: High Limit Price
eurex_t7_eti_fbe_v5_0.high_limit_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "High Limit Price: No Value"
  end

  return "High Limit Price: "..value
end

-- Translate: High Limit Price
eurex_t7_eti_fbe_v5_0.high_limit_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: High Limit Price
eurex_t7_eti_fbe_v5_0.high_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.high_limit_price.size
  local range = buffer(offset, length)
  local raw = eurex_t7_eti_fbe_v5_0.high_limit_price.parse(range)
  local value = eurex_t7_eti_fbe_v5_0.high_limit_price.translate(raw)
  local display = eurex_t7_eti_fbe_v5_0.high_limit_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.high_limit_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Implied Market Indicator

eurex_t7_eti_fbe_v5_0.implied_market_indicator = {}

-- Size: Implied Market Indicator
eurex_t7_eti_fbe_v5_0.implied_market_indicator.size = 1

-- Parse: Implied Market Indicator
eurex_t7_eti_fbe_v5_0.implied_market_indicator.parse = TvbRange.uint

-- Display: Implied Market Indicator
eurex_t7_eti_fbe_v5_0.implied_market_indicator.display = function(value)
  if value == 0 then
    return "Implied Market Indicator: Not Implied (0)"
  end
  if value == 3 then
    return "Implied Market Indicator: Implied In Out (3)"
  end
  if value == 0xFF then
    return "Implied Market Indicator: No Value"
  end

  return "Implied Market Indicator: Unknown("..value..")"
end

-- Dissect: Implied Market Indicator
eurex_t7_eti_fbe_v5_0.implied_market_indicator.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.implied_market_indicator.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.implied_market_indicator.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.implied_market_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.implied_market_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Individual Alloc Id

eurex_t7_eti_fbe_v5_0.individual_alloc_id = {}

-- Size: Individual Alloc Id
eurex_t7_eti_fbe_v5_0.individual_alloc_id.size = 4

-- Parse: Individual Alloc Id
eurex_t7_eti_fbe_v5_0.individual_alloc_id.parse = TvbRange.le_uint

-- Display: Individual Alloc Id
eurex_t7_eti_fbe_v5_0.individual_alloc_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Individual Alloc Id: No Value"
  end

  return "Individual Alloc Id: "..value
end

-- Dissect: Individual Alloc Id
eurex_t7_eti_fbe_v5_0.individual_alloc_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.individual_alloc_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.individual_alloc_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.individual_alloc_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.individual_alloc_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instr Attrib Type

eurex_t7_eti_fbe_v5_0.instr_attrib_type = {}

-- Size: Instr Attrib Type
eurex_t7_eti_fbe_v5_0.instr_attrib_type.size = 1

-- Parse: Instr Attrib Type
eurex_t7_eti_fbe_v5_0.instr_attrib_type.parse = TvbRange.uint

-- Display: Instr Attrib Type
eurex_t7_eti_fbe_v5_0.instr_attrib_type.display = function(value)
  if value == 5 then
    return "Instr Attrib Type: Variable Rate (5)"
  end
  if value == 100 then
    return "Instr Attrib Type: Coupon Rate (100)"
  end
  if value == 101 then
    return "Instr Attrib Type: Offset To The Variable Coupon Rate (101)"
  end
  if value == 102 then
    return "Instr Attrib Type: Swap Customer 1 (102)"
  end
  if value == 103 then
    return "Instr Attrib Type: Swap Customer 2 (103)"
  end
  if value == 104 then
    return "Instr Attrib Type: Cash Basket Reference (104)"
  end
  if value == 0xFF then
    return "Instr Attrib Type: No Value"
  end

  return "Instr Attrib Type: Unknown("..value..")"
end

-- Dissect: Instr Attrib Type
eurex_t7_eti_fbe_v5_0.instr_attrib_type.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.instr_attrib_type.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.instr_attrib_type.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.instr_attrib_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.instr_attrib_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instr Attrib Value

eurex_t7_eti_fbe_v5_0.instr_attrib_value = {}

-- Size: Instr Attrib Value
eurex_t7_eti_fbe_v5_0.instr_attrib_value.size = 32

-- Display: Instr Attrib Value
eurex_t7_eti_fbe_v5_0.instr_attrib_value.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Instr Attrib Value: No Value"
  end

  return "Instr Attrib Value: "..value
end

-- Dissect: Instr Attrib Value
eurex_t7_eti_fbe_v5_0.instr_attrib_value.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.instr_attrib_value.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.instr_attrib_value.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Instr Attrib Value: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.instr_attrib_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Entity Processed

eurex_t7_eti_fbe_v5_0.last_entity_processed = {}

-- Size: Last Entity Processed
eurex_t7_eti_fbe_v5_0.last_entity_processed.size = 16

-- Parse: Last Entity Processed
eurex_t7_eti_fbe_v5_0.last_entity_processed.parse = TvbRange.bytes

-- Display: Last Entity Processed
eurex_t7_eti_fbe_v5_0.last_entity_processed.display = function(value)
  -- Check if field has value
  if value == "00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00" then
    return "Last Entity Processed: No Value"
  end

  return "Last Entity Processed: "..value
end

-- Dissect: Last Entity Processed
eurex_t7_eti_fbe_v5_0.last_entity_processed.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.last_entity_processed.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.last_entity_processed.parse(range):tohex(false, " ")
  local display = eurex_t7_eti_fbe_v5_0.last_entity_processed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.last_entity_processed, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Fragment

eurex_t7_eti_fbe_v5_0.last_fragment = {}

-- Size: Last Fragment
eurex_t7_eti_fbe_v5_0.last_fragment.size = 1

-- Parse: Last Fragment
eurex_t7_eti_fbe_v5_0.last_fragment.parse = TvbRange.uint

-- Display: Last Fragment
eurex_t7_eti_fbe_v5_0.last_fragment.display = function(value)
  if value == 0 then
    return "Last Fragment: Not Last Message (0)"
  end
  if value == 1 then
    return "Last Fragment: Last Message (1)"
  end
  if value == 0xFF then
    return "Last Fragment: No Value"
  end

  return "Last Fragment: Unknown("..value..")"
end

-- Dissect: Last Fragment
eurex_t7_eti_fbe_v5_0.last_fragment.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.last_fragment.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.last_fragment.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.last_fragment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.last_fragment, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Px

eurex_t7_eti_fbe_v5_0.last_px = {}

-- Size: Last Px
eurex_t7_eti_fbe_v5_0.last_px.size = 8

-- Parse: Last Px
eurex_t7_eti_fbe_v5_0.last_px.parse = TvbRange.le_int64

-- Display: Last Px
eurex_t7_eti_fbe_v5_0.last_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Last Px: No Value"
  end

  return "Last Px: "..value
end

-- Translate: Last Px
eurex_t7_eti_fbe_v5_0.last_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Last Px
eurex_t7_eti_fbe_v5_0.last_px.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.last_px.size
  local range = buffer(offset, length)
  local raw = eurex_t7_eti_fbe_v5_0.last_px.parse(range)
  local value = eurex_t7_eti_fbe_v5_0.last_px.translate(raw)
  local display = eurex_t7_eti_fbe_v5_0.last_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.last_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Qty

eurex_t7_eti_fbe_v5_0.last_qty = {}

-- Size: Last Qty
eurex_t7_eti_fbe_v5_0.last_qty.size = 4

-- Parse: Last Qty
eurex_t7_eti_fbe_v5_0.last_qty.parse = TvbRange.le_int

-- Display: Last Qty
eurex_t7_eti_fbe_v5_0.last_qty.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Last Qty: No Value"
  end

  return "Last Qty: "..value
end

-- Dissect: Last Qty
eurex_t7_eti_fbe_v5_0.last_qty.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.last_qty.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.last_qty.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.last_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.last_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Update Time

eurex_t7_eti_fbe_v5_0.last_update_time = {}

-- Size: Last Update Time
eurex_t7_eti_fbe_v5_0.last_update_time.size = 8

-- Parse: Last Update Time
eurex_t7_eti_fbe_v5_0.last_update_time.parse = TvbRange.le_uint64

-- Dissect: Last Update Time
eurex_t7_eti_fbe_v5_0.last_update_time.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.last_update_time.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.last_update_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eurex_t7_eti_fbe_v5_0.fields.last_update_time
  if eurex_t7_eti_fbe_v5_0.timestamp_format == 3 then field = omi_eurex_t7_eti_fbe_v5_0.fields.last_update_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Last Update Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leaves Qty

eurex_t7_eti_fbe_v5_0.leaves_qty = {}

-- Size: Leaves Qty
eurex_t7_eti_fbe_v5_0.leaves_qty.size = 4

-- Parse: Leaves Qty
eurex_t7_eti_fbe_v5_0.leaves_qty.parse = TvbRange.le_int

-- Display: Leaves Qty
eurex_t7_eti_fbe_v5_0.leaves_qty.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Leaves Qty: No Value"
  end

  return "Leaves Qty: "..value
end

-- Dissect: Leaves Qty
eurex_t7_eti_fbe_v5_0.leaves_qty.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.leaves_qty.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.leaves_qty.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.leaves_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.leaves_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Account

eurex_t7_eti_fbe_v5_0.leg_account = {}

-- Size: Leg Account
eurex_t7_eti_fbe_v5_0.leg_account.size = 2

-- Display: Leg Account
eurex_t7_eti_fbe_v5_0.leg_account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Leg Account: No Value"
  end

  return "Leg Account: "..value
end

-- Dissect: Leg Account
eurex_t7_eti_fbe_v5_0.leg_account.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.leg_account.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.leg_account.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Leg Account: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.leg_account, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Exec Id

eurex_t7_eti_fbe_v5_0.leg_exec_id = {}

-- Size: Leg Exec Id
eurex_t7_eti_fbe_v5_0.leg_exec_id.size = 4

-- Parse: Leg Exec Id
eurex_t7_eti_fbe_v5_0.leg_exec_id.parse = TvbRange.le_int

-- Display: Leg Exec Id
eurex_t7_eti_fbe_v5_0.leg_exec_id.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Leg Exec Id: No Value"
  end

  return "Leg Exec Id: "..value
end

-- Dissect: Leg Exec Id
eurex_t7_eti_fbe_v5_0.leg_exec_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.leg_exec_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.leg_exec_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.leg_exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.leg_exec_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Last Px

eurex_t7_eti_fbe_v5_0.leg_last_px = {}

-- Size: Leg Last Px
eurex_t7_eti_fbe_v5_0.leg_last_px.size = 8

-- Parse: Leg Last Px
eurex_t7_eti_fbe_v5_0.leg_last_px.parse = TvbRange.le_int64

-- Display: Leg Last Px
eurex_t7_eti_fbe_v5_0.leg_last_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Leg Last Px: No Value"
  end

  return "Leg Last Px: "..value
end

-- Translate: Leg Last Px
eurex_t7_eti_fbe_v5_0.leg_last_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Leg Last Px
eurex_t7_eti_fbe_v5_0.leg_last_px.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.leg_last_px.size
  local range = buffer(offset, length)
  local raw = eurex_t7_eti_fbe_v5_0.leg_last_px.parse(range)
  local value = eurex_t7_eti_fbe_v5_0.leg_last_px.translate(raw)
  local display = eurex_t7_eti_fbe_v5_0.leg_last_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.leg_last_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Last Qty

eurex_t7_eti_fbe_v5_0.leg_last_qty = {}

-- Size: Leg Last Qty
eurex_t7_eti_fbe_v5_0.leg_last_qty.size = 4

-- Parse: Leg Last Qty
eurex_t7_eti_fbe_v5_0.leg_last_qty.parse = TvbRange.le_int

-- Display: Leg Last Qty
eurex_t7_eti_fbe_v5_0.leg_last_qty.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Leg Last Qty: No Value"
  end

  return "Leg Last Qty: "..value
end

-- Dissect: Leg Last Qty
eurex_t7_eti_fbe_v5_0.leg_last_qty.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.leg_last_qty.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.leg_last_qty.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.leg_last_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.leg_last_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Position Effect

eurex_t7_eti_fbe_v5_0.leg_position_effect = {}

-- Size: Leg Position Effect
eurex_t7_eti_fbe_v5_0.leg_position_effect.size = 1

-- Display: Leg Position Effect
eurex_t7_eti_fbe_v5_0.leg_position_effect.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Leg Position Effect: No Value"
  end

  if value == "C" then
    return "Leg Position Effect: Close (C)"
  end
  if value == "O" then
    return "Leg Position Effect: Open (O)"
  end

  return "Leg Position Effect: Unknown("..value..")"
end

-- Dissect: Leg Position Effect
eurex_t7_eti_fbe_v5_0.leg_position_effect.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.leg_position_effect.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = eurex_t7_eti_fbe_v5_0.leg_position_effect.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.leg_position_effect, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Price

eurex_t7_eti_fbe_v5_0.leg_price = {}

-- Size: Leg Price
eurex_t7_eti_fbe_v5_0.leg_price.size = 8

-- Parse: Leg Price
eurex_t7_eti_fbe_v5_0.leg_price.parse = TvbRange.le_int64

-- Display: Leg Price
eurex_t7_eti_fbe_v5_0.leg_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Leg Price: No Value"
  end

  return "Leg Price: "..value
end

-- Translate: Leg Price
eurex_t7_eti_fbe_v5_0.leg_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Leg Price
eurex_t7_eti_fbe_v5_0.leg_price.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.leg_price.size
  local range = buffer(offset, length)
  local raw = eurex_t7_eti_fbe_v5_0.leg_price.parse(range)
  local value = eurex_t7_eti_fbe_v5_0.leg_price.translate(raw)
  local display = eurex_t7_eti_fbe_v5_0.leg_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.leg_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Ratio Qty

eurex_t7_eti_fbe_v5_0.leg_ratio_qty = {}

-- Size: Leg Ratio Qty
eurex_t7_eti_fbe_v5_0.leg_ratio_qty.size = 4

-- Parse: Leg Ratio Qty
eurex_t7_eti_fbe_v5_0.leg_ratio_qty.parse = TvbRange.le_uint

-- Display: Leg Ratio Qty
eurex_t7_eti_fbe_v5_0.leg_ratio_qty.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Leg Ratio Qty: No Value"
  end

  return "Leg Ratio Qty: "..value
end

-- Dissect: Leg Ratio Qty
eurex_t7_eti_fbe_v5_0.leg_ratio_qty.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.leg_ratio_qty.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.leg_ratio_qty.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.leg_ratio_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.leg_ratio_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Security Id

eurex_t7_eti_fbe_v5_0.leg_security_id = {}

-- Size: Leg Security Id
eurex_t7_eti_fbe_v5_0.leg_security_id.size = 8

-- Parse: Leg Security Id
eurex_t7_eti_fbe_v5_0.leg_security_id.parse = TvbRange.le_int64

-- Display: Leg Security Id
eurex_t7_eti_fbe_v5_0.leg_security_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Leg Security Id: No Value"
  end

  return "Leg Security Id: "..value
end

-- Dissect: Leg Security Id
eurex_t7_eti_fbe_v5_0.leg_security_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.leg_security_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.leg_security_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.leg_security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.leg_security_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Security Type

eurex_t7_eti_fbe_v5_0.leg_security_type = {}

-- Size: Leg Security Type
eurex_t7_eti_fbe_v5_0.leg_security_type.size = 1

-- Parse: Leg Security Type
eurex_t7_eti_fbe_v5_0.leg_security_type.parse = TvbRange.uint

-- Display: Leg Security Type
eurex_t7_eti_fbe_v5_0.leg_security_type.display = function(value)
  if value == 1 then
    return "Leg Security Type: Multileg Instrument (1)"
  end
  if value == 2 then
    return "Leg Security Type: Underlying Leg (2)"
  end
  if value == 0xFF then
    return "Leg Security Type: No Value"
  end

  return "Leg Security Type: Unknown("..value..")"
end

-- Dissect: Leg Security Type
eurex_t7_eti_fbe_v5_0.leg_security_type.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.leg_security_type.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.leg_security_type.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.leg_security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.leg_security_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Side

eurex_t7_eti_fbe_v5_0.leg_side = {}

-- Size: Leg Side
eurex_t7_eti_fbe_v5_0.leg_side.size = 1

-- Parse: Leg Side
eurex_t7_eti_fbe_v5_0.leg_side.parse = TvbRange.uint

-- Display: Leg Side
eurex_t7_eti_fbe_v5_0.leg_side.display = function(value)
  if value == 1 then
    return "Leg Side: Buy (1)"
  end
  if value == 2 then
    return "Leg Side: Sell (2)"
  end
  if value == 0xFF then
    return "Leg Side: No Value"
  end

  return "Leg Side: Unknown("..value..")"
end

-- Dissect: Leg Side
eurex_t7_eti_fbe_v5_0.leg_side.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.leg_side.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.leg_side.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.leg_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.leg_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leg Symbol

eurex_t7_eti_fbe_v5_0.leg_symbol = {}

-- Size: Leg Symbol
eurex_t7_eti_fbe_v5_0.leg_symbol.size = 4

-- Parse: Leg Symbol
eurex_t7_eti_fbe_v5_0.leg_symbol.parse = TvbRange.le_int

-- Display: Leg Symbol
eurex_t7_eti_fbe_v5_0.leg_symbol.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Leg Symbol: No Value"
  end

  return "Leg Symbol: "..value
end

-- Dissect: Leg Symbol
eurex_t7_eti_fbe_v5_0.leg_symbol.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.leg_symbol.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.leg_symbol.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.leg_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.leg_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- List Update Action

eurex_t7_eti_fbe_v5_0.list_update_action = {}

-- Size: List Update Action
eurex_t7_eti_fbe_v5_0.list_update_action.size = 1

-- Display: List Update Action
eurex_t7_eti_fbe_v5_0.list_update_action.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "List Update Action: No Value"
  end

  if value == "A" then
    return "List Update Action: Add (A)"
  end
  if value == "D" then
    return "List Update Action: Delete (D)"
  end

  return "List Update Action: Unknown("..value..")"
end

-- Dissect: List Update Action
eurex_t7_eti_fbe_v5_0.list_update_action.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.list_update_action.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = eurex_t7_eti_fbe_v5_0.list_update_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.list_update_action, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low Limit Price

eurex_t7_eti_fbe_v5_0.low_limit_price = {}

-- Size: Low Limit Price
eurex_t7_eti_fbe_v5_0.low_limit_price.size = 8

-- Parse: Low Limit Price
eurex_t7_eti_fbe_v5_0.low_limit_price.parse = TvbRange.le_int64

-- Display: Low Limit Price
eurex_t7_eti_fbe_v5_0.low_limit_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Low Limit Price: No Value"
  end

  return "Low Limit Price: "..value
end

-- Translate: Low Limit Price
eurex_t7_eti_fbe_v5_0.low_limit_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Low Limit Price
eurex_t7_eti_fbe_v5_0.low_limit_price.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.low_limit_price.size
  local range = buffer(offset, length)
  local raw = eurex_t7_eti_fbe_v5_0.low_limit_price.parse(range)
  local value = eurex_t7_eti_fbe_v5_0.low_limit_price.translate(raw)
  local display = eurex_t7_eti_fbe_v5_0.low_limit_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.low_limit_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Id

eurex_t7_eti_fbe_v5_0.market_id = {}

-- Size: Market Id
eurex_t7_eti_fbe_v5_0.market_id.size = 2

-- Parse: Market Id
eurex_t7_eti_fbe_v5_0.market_id.parse = TvbRange.le_uint

-- Display: Market Id
eurex_t7_eti_fbe_v5_0.market_id.display = function(value)
  if value == 1 then
    return "Market Id: Xeur (1)"
  end
  if value == 2 then
    return "Market Id: Xeee (2)"
  end
  if value == 0xFFFF then
    return "Market Id: No Value"
  end

  return "Market Id: Unknown("..value..")"
end

-- Dissect: Market Id
eurex_t7_eti_fbe_v5_0.market_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.market_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.market_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.market_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.market_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Segment Id

eurex_t7_eti_fbe_v5_0.market_segment_id = {}

-- Size: Market Segment Id
eurex_t7_eti_fbe_v5_0.market_segment_id.size = 4

-- Parse: Market Segment Id
eurex_t7_eti_fbe_v5_0.market_segment_id.parse = TvbRange.le_int

-- Display: Market Segment Id
eurex_t7_eti_fbe_v5_0.market_segment_id.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Market Segment Id: No Value"
  end

  return "Market Segment Id: "..value
end

-- Dissect: Market Segment Id
eurex_t7_eti_fbe_v5_0.market_segment_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.market_segment_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.market_segment_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.market_segment_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.market_segment_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Action Reason

eurex_t7_eti_fbe_v5_0.mass_action_reason = {}

-- Size: Mass Action Reason
eurex_t7_eti_fbe_v5_0.mass_action_reason.size = 1

-- Parse: Mass Action Reason
eurex_t7_eti_fbe_v5_0.mass_action_reason.parse = TvbRange.uint

-- Display: Mass Action Reason
eurex_t7_eti_fbe_v5_0.mass_action_reason.display = function(value)
  if value == 0 then
    return "Mass Action Reason: No Special Reason (0)"
  end
  if value == 1 then
    return "Mass Action Reason: Stop Trading (1)"
  end
  if value == 2 then
    return "Mass Action Reason: Emergency (2)"
  end
  if value == 3 then
    return "Mass Action Reason: Market Maker Protection (3)"
  end
  if value == 6 then
    return "Mass Action Reason: Session Loss (6)"
  end
  if value == 7 then
    return "Mass Action Reason: Duplicate Session Login (7)"
  end
  if value == 8 then
    return "Mass Action Reason: Clearing Risk Control (8)"
  end
  if value == 105 then
    return "Mass Action Reason: Product State Halt (105)"
  end
  if value == 106 then
    return "Mass Action Reason: Product State Holiday (106)"
  end
  if value == 107 then
    return "Mass Action Reason: Instrument Suspended (107)"
  end
  if value == 109 then
    return "Mass Action Reason: Complex Instrument Deletion (109)"
  end
  if value == 110 then
    return "Mass Action Reason: Volatility Interruption (110)"
  end
  if value == 111 then
    return "Mass Action Reason: Product Temporarily Not Tradeable (111)"
  end
  if value == 0xFF then
    return "Mass Action Reason: No Value"
  end

  return "Mass Action Reason: Unknown("..value..")"
end

-- Dissect: Mass Action Reason
eurex_t7_eti_fbe_v5_0.mass_action_reason.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.mass_action_reason.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.mass_action_reason.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.mass_action_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.mass_action_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Action Report Id

eurex_t7_eti_fbe_v5_0.mass_action_report_id = {}

-- Size: Mass Action Report Id
eurex_t7_eti_fbe_v5_0.mass_action_report_id.size = 8

-- Parse: Mass Action Report Id
eurex_t7_eti_fbe_v5_0.mass_action_report_id.parse = TvbRange.le_uint64

-- Dissect: Mass Action Report Id
eurex_t7_eti_fbe_v5_0.mass_action_report_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.mass_action_report_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.mass_action_report_id.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eurex_t7_eti_fbe_v5_0.fields.mass_action_report_id
  if eurex_t7_eti_fbe_v5_0.timestamp_format == 3 then field = omi_eurex_t7_eti_fbe_v5_0.fields.mass_action_report_id_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Mass Action Report Id: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Action Type

eurex_t7_eti_fbe_v5_0.mass_action_type = {}

-- Size: Mass Action Type
eurex_t7_eti_fbe_v5_0.mass_action_type.size = 1

-- Parse: Mass Action Type
eurex_t7_eti_fbe_v5_0.mass_action_type.parse = TvbRange.uint

-- Display: Mass Action Type
eurex_t7_eti_fbe_v5_0.mass_action_type.display = function(value)
  if value == 1 then
    return "Mass Action Type: Suspend Quotes (1)"
  end
  if value == 2 then
    return "Mass Action Type: Release Quotes (2)"
  end
  if value == 0xFF then
    return "Mass Action Type: No Value"
  end

  return "Mass Action Type: Unknown("..value..")"
end

-- Dissect: Mass Action Type
eurex_t7_eti_fbe_v5_0.mass_action_type.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.mass_action_type.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.mass_action_type.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.mass_action_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.mass_action_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Match Date

eurex_t7_eti_fbe_v5_0.match_date = {}

-- Size: Match Date
eurex_t7_eti_fbe_v5_0.match_date.size = 4

-- Parse: Match Date
eurex_t7_eti_fbe_v5_0.match_date.parse = TvbRange.le_uint

-- Display: Match Date
eurex_t7_eti_fbe_v5_0.match_date.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Match Date: No Value"
  end

  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Match Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Match Date
eurex_t7_eti_fbe_v5_0.match_date.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.match_date.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.match_date.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.match_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.match_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Match Inst Cross Id

eurex_t7_eti_fbe_v5_0.match_inst_cross_id = {}

-- Size: Match Inst Cross Id
eurex_t7_eti_fbe_v5_0.match_inst_cross_id.size = 4

-- Parse: Match Inst Cross Id
eurex_t7_eti_fbe_v5_0.match_inst_cross_id.parse = TvbRange.le_uint

-- Display: Match Inst Cross Id
eurex_t7_eti_fbe_v5_0.match_inst_cross_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Match Inst Cross Id: No Value"
  end

  return "Match Inst Cross Id: "..value
end

-- Dissect: Match Inst Cross Id
eurex_t7_eti_fbe_v5_0.match_inst_cross_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.match_inst_cross_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.match_inst_cross_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.match_inst_cross_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.match_inst_cross_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Match Sub Type

eurex_t7_eti_fbe_v5_0.match_sub_type = {}

-- Size: Match Sub Type
eurex_t7_eti_fbe_v5_0.match_sub_type.size = 1

-- Parse: Match Sub Type
eurex_t7_eti_fbe_v5_0.match_sub_type.parse = TvbRange.uint

-- Display: Match Sub Type
eurex_t7_eti_fbe_v5_0.match_sub_type.display = function(value)
  if value == 1 then
    return "Match Sub Type: Opening Auction (1)"
  end
  if value == 2 then
    return "Match Sub Type: Closing Auction (2)"
  end
  if value == 3 then
    return "Match Sub Type: Intraday Auction (3)"
  end
  if value == 4 then
    return "Match Sub Type: Circuit Breaker Auction (4)"
  end
  if value == 0xFF then
    return "Match Sub Type: No Value"
  end

  return "Match Sub Type: Unknown("..value..")"
end

-- Dissect: Match Sub Type
eurex_t7_eti_fbe_v5_0.match_sub_type.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.match_sub_type.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.match_sub_type.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.match_sub_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.match_sub_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Match Type

eurex_t7_eti_fbe_v5_0.match_type = {}

-- Size: Match Type
eurex_t7_eti_fbe_v5_0.match_type.size = 1

-- Parse: Match Type
eurex_t7_eti_fbe_v5_0.match_type.parse = TvbRange.uint

-- Display: Match Type
eurex_t7_eti_fbe_v5_0.match_type.display = function(value)
  if value == 3 then
    return "Match Type: Confirmed Trade Report (3)"
  end
  if value == 4 then
    return "Match Type: Auto Match Incoming (4)"
  end
  if value == 5 then
    return "Match Type: Cross Auction (5)"
  end
  if value == 7 then
    return "Match Type: Call Auction (7)"
  end
  if value == 11 then
    return "Match Type: Auto Match Resting (11)"
  end
  if value == 0xFF then
    return "Match Type: No Value"
  end

  return "Match Type: Unknown("..value..")"
end

-- Dissect: Match Type
eurex_t7_eti_fbe_v5_0.match_type.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.match_type.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.match_type.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.match_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.match_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Matching Engine Status

eurex_t7_eti_fbe_v5_0.matching_engine_status = {}

-- Size: Matching Engine Status
eurex_t7_eti_fbe_v5_0.matching_engine_status.size = 1

-- Parse: Matching Engine Status
eurex_t7_eti_fbe_v5_0.matching_engine_status.parse = TvbRange.uint

-- Display: Matching Engine Status
eurex_t7_eti_fbe_v5_0.matching_engine_status.display = function(value)
  if value == 0 then
    return "Matching Engine Status: Unavailable (0)"
  end
  if value == 1 then
    return "Matching Engine Status: Available (1)"
  end
  if value == 0xFF then
    return "Matching Engine Status: No Value"
  end

  return "Matching Engine Status: Unknown("..value..")"
end

-- Dissect: Matching Engine Status
eurex_t7_eti_fbe_v5_0.matching_engine_status.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.matching_engine_status.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.matching_engine_status.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.matching_engine_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.matching_engine_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Matching Engine Trade Date

eurex_t7_eti_fbe_v5_0.matching_engine_trade_date = {}

-- Size: Matching Engine Trade Date
eurex_t7_eti_fbe_v5_0.matching_engine_trade_date.size = 4

-- Parse: Matching Engine Trade Date
eurex_t7_eti_fbe_v5_0.matching_engine_trade_date.parse = TvbRange.le_uint

-- Display: Matching Engine Trade Date
eurex_t7_eti_fbe_v5_0.matching_engine_trade_date.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Matching Engine Trade Date: No Value"
  end

  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Matching Engine Trade Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Matching Engine Trade Date
eurex_t7_eti_fbe_v5_0.matching_engine_trade_date.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.matching_engine_trade_date.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.matching_engine_trade_date.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.matching_engine_trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.matching_engine_trade_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Maturity Date

eurex_t7_eti_fbe_v5_0.maturity_date = {}

-- Size: Maturity Date
eurex_t7_eti_fbe_v5_0.maturity_date.size = 4

-- Parse: Maturity Date
eurex_t7_eti_fbe_v5_0.maturity_date.parse = TvbRange.le_uint

-- Display: Maturity Date
eurex_t7_eti_fbe_v5_0.maturity_date.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Maturity Date: No Value"
  end

  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Maturity Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Maturity Date
eurex_t7_eti_fbe_v5_0.maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.maturity_date.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.maturity_date.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.maturity_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.maturity_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Event Source

eurex_t7_eti_fbe_v5_0.message_event_source = {}

-- Size: Message Event Source
eurex_t7_eti_fbe_v5_0.message_event_source.size = 1

-- Display: Message Event Source
eurex_t7_eti_fbe_v5_0.message_event_source.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Message Event Source: No Value"
  end

  if value == "I" then
    return "Message Event Source: Broadcast To Initiator (I)"
  end
  if value == "A" then
    return "Message Event Source: Broadcast To Approver (A)"
  end

  return "Message Event Source: Unknown("..value..")"
end

-- Dissect: Message Event Source
eurex_t7_eti_fbe_v5_0.message_event_source.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.message_event_source.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = eurex_t7_eti_fbe_v5_0.message_event_source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.message_event_source, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mm Parameter Report Id

eurex_t7_eti_fbe_v5_0.mm_parameter_report_id = {}

-- Size: Mm Parameter Report Id
eurex_t7_eti_fbe_v5_0.mm_parameter_report_id.size = 8

-- Parse: Mm Parameter Report Id
eurex_t7_eti_fbe_v5_0.mm_parameter_report_id.parse = TvbRange.le_uint64

-- Dissect: Mm Parameter Report Id
eurex_t7_eti_fbe_v5_0.mm_parameter_report_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.mm_parameter_report_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.mm_parameter_report_id.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eurex_t7_eti_fbe_v5_0.fields.mm_parameter_report_id
  if eurex_t7_eti_fbe_v5_0.timestamp_format == 3 then field = omi_eurex_t7_eti_fbe_v5_0.fields.mm_parameter_report_id_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Mm Parameter Report Id: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Msg Seq Num

eurex_t7_eti_fbe_v5_0.msg_seq_num = {}

-- Size: Msg Seq Num
eurex_t7_eti_fbe_v5_0.msg_seq_num.size = 4

-- Parse: Msg Seq Num
eurex_t7_eti_fbe_v5_0.msg_seq_num.parse = TvbRange.le_uint

-- Display: Msg Seq Num
eurex_t7_eti_fbe_v5_0.msg_seq_num.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Msg Seq Num: No Value"
  end

  return "Msg Seq Num: "..value
end

-- Dissect: Msg Seq Num
eurex_t7_eti_fbe_v5_0.msg_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.msg_seq_num.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.msg_seq_num.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.msg_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.msg_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Multi Leg Reporting Type

eurex_t7_eti_fbe_v5_0.multi_leg_reporting_type = {}

-- Size: Multi Leg Reporting Type
eurex_t7_eti_fbe_v5_0.multi_leg_reporting_type.size = 1

-- Parse: Multi Leg Reporting Type
eurex_t7_eti_fbe_v5_0.multi_leg_reporting_type.parse = TvbRange.uint

-- Display: Multi Leg Reporting Type
eurex_t7_eti_fbe_v5_0.multi_leg_reporting_type.display = function(value)
  if value == 1 then
    return "Multi Leg Reporting Type: Single Security (1)"
  end
  if value == 2 then
    return "Multi Leg Reporting Type: Individual Leg Of A Multileg Security (2)"
  end
  if value == 0xFF then
    return "Multi Leg Reporting Type: No Value"
  end

  return "Multi Leg Reporting Type: Unknown("..value..")"
end

-- Dissect: Multi Leg Reporting Type
eurex_t7_eti_fbe_v5_0.multi_leg_reporting_type.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.multi_leg_reporting_type.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.multi_leg_reporting_type.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.multi_leg_reporting_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.multi_leg_reporting_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Multileg Model

eurex_t7_eti_fbe_v5_0.multileg_model = {}

-- Size: Multileg Model
eurex_t7_eti_fbe_v5_0.multileg_model.size = 1

-- Parse: Multileg Model
eurex_t7_eti_fbe_v5_0.multileg_model.parse = TvbRange.uint

-- Display: Multileg Model
eurex_t7_eti_fbe_v5_0.multileg_model.display = function(value)
  if value == 0 then
    return "Multileg Model: Predefined Multileg Security (0)"
  end
  if value == 1 then
    return "Multileg Model: User Defined Multileg (1)"
  end
  if value == 0xFF then
    return "Multileg Model: No Value"
  end

  return "Multileg Model: Unknown("..value..")"
end

-- Dissect: Multileg Model
eurex_t7_eti_fbe_v5_0.multileg_model.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.multileg_model.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.multileg_model.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.multileg_model.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.multileg_model, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Network Msg Id

eurex_t7_eti_fbe_v5_0.network_msg_id = {}

-- Size: Network Msg Id
eurex_t7_eti_fbe_v5_0.network_msg_id.size = 8

-- Display: Network Msg Id
eurex_t7_eti_fbe_v5_0.network_msg_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Network Msg Id: No Value"
  end

  return "Network Msg Id: "..value
end

-- Dissect: Network Msg Id
eurex_t7_eti_fbe_v5_0.network_msg_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.network_msg_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.network_msg_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Network Msg Id: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.network_msg_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Enrichment Rules

eurex_t7_eti_fbe_v5_0.no_enrichment_rules = {}

-- Size: No Enrichment Rules
eurex_t7_eti_fbe_v5_0.no_enrichment_rules.size = 2

-- Parse: No Enrichment Rules
eurex_t7_eti_fbe_v5_0.no_enrichment_rules.parse = TvbRange.le_uint

-- Display: No Enrichment Rules
eurex_t7_eti_fbe_v5_0.no_enrichment_rules.display = function(value)
  -- Check if field has value
  if value == 0xFFFF then
    return "No Enrichment Rules: No Value"
  end

  return "No Enrichment Rules: "..value
end

-- Dissect: No Enrichment Rules
eurex_t7_eti_fbe_v5_0.no_enrichment_rules.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.no_enrichment_rules.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.no_enrichment_rules.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.no_enrichment_rules.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.no_enrichment_rules, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Events

eurex_t7_eti_fbe_v5_0.no_events = {}

-- Size: No Events
eurex_t7_eti_fbe_v5_0.no_events.size = 1

-- Parse: No Events
eurex_t7_eti_fbe_v5_0.no_events.parse = TvbRange.uint

-- Display: No Events
eurex_t7_eti_fbe_v5_0.no_events.display = function(value)
  -- Check if field has value
  if value == 0xFF then
    return "No Events: No Value"
  end

  return "No Events: "..value
end

-- Dissect: No Events
eurex_t7_eti_fbe_v5_0.no_events.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.no_events.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.no_events.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.no_events.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.no_events, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Fills

eurex_t7_eti_fbe_v5_0.no_fills = {}

-- Size: No Fills
eurex_t7_eti_fbe_v5_0.no_fills.size = 1

-- Parse: No Fills
eurex_t7_eti_fbe_v5_0.no_fills.parse = TvbRange.uint

-- Display: No Fills
eurex_t7_eti_fbe_v5_0.no_fills.display = function(value)
  -- Check if field has value
  if value == 0xFF then
    return "No Fills: No Value"
  end

  return "No Fills: "..value
end

-- Dissect: No Fills
eurex_t7_eti_fbe_v5_0.no_fills.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.no_fills.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.no_fills.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.no_fills.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.no_fills, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Instr Attrib

eurex_t7_eti_fbe_v5_0.no_instr_attrib = {}

-- Size: No Instr Attrib
eurex_t7_eti_fbe_v5_0.no_instr_attrib.size = 1

-- Parse: No Instr Attrib
eurex_t7_eti_fbe_v5_0.no_instr_attrib.parse = TvbRange.uint

-- Display: No Instr Attrib
eurex_t7_eti_fbe_v5_0.no_instr_attrib.display = function(value)
  -- Check if field has value
  if value == 0xFF then
    return "No Instr Attrib: No Value"
  end

  return "No Instr Attrib: "..value
end

-- Dissect: No Instr Attrib
eurex_t7_eti_fbe_v5_0.no_instr_attrib.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.no_instr_attrib.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.no_instr_attrib.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.no_instr_attrib.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.no_instr_attrib, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Leg Execs

eurex_t7_eti_fbe_v5_0.no_leg_execs = {}

-- Size: No Leg Execs
eurex_t7_eti_fbe_v5_0.no_leg_execs.size = 2

-- Parse: No Leg Execs
eurex_t7_eti_fbe_v5_0.no_leg_execs.parse = TvbRange.le_uint

-- Display: No Leg Execs
eurex_t7_eti_fbe_v5_0.no_leg_execs.display = function(value)
  -- Check if field has value
  if value == 0xFFFF then
    return "No Leg Execs: No Value"
  end

  return "No Leg Execs: "..value
end

-- Dissect: No Leg Execs
eurex_t7_eti_fbe_v5_0.no_leg_execs.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.no_leg_execs.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.no_leg_execs.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.no_leg_execs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.no_leg_execs, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Legs

eurex_t7_eti_fbe_v5_0.no_legs = {}

-- Size: No Legs
eurex_t7_eti_fbe_v5_0.no_legs.size = 1

-- Parse: No Legs
eurex_t7_eti_fbe_v5_0.no_legs.parse = TvbRange.uint

-- Display: No Legs
eurex_t7_eti_fbe_v5_0.no_legs.display = function(value)
  -- Check if field has value
  if value == 0xFF then
    return "No Legs: No Value"
  end

  return "No Legs: "..value
end

-- Dissect: No Legs
eurex_t7_eti_fbe_v5_0.no_legs.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.no_legs.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.no_legs.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.no_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.no_legs, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Mm Parameters

eurex_t7_eti_fbe_v5_0.no_mm_parameters = {}

-- Size: No Mm Parameters
eurex_t7_eti_fbe_v5_0.no_mm_parameters.size = 1

-- Parse: No Mm Parameters
eurex_t7_eti_fbe_v5_0.no_mm_parameters.parse = TvbRange.uint

-- Display: No Mm Parameters
eurex_t7_eti_fbe_v5_0.no_mm_parameters.display = function(value)
  -- Check if field has value
  if value == 0xFF then
    return "No Mm Parameters: No Value"
  end

  return "No Mm Parameters: "..value
end

-- Dissect: No Mm Parameters
eurex_t7_eti_fbe_v5_0.no_mm_parameters.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.no_mm_parameters.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.no_mm_parameters.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.no_mm_parameters.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.no_mm_parameters, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Not Affected Orders

eurex_t7_eti_fbe_v5_0.no_not_affected_orders = {}

-- Size: No Not Affected Orders
eurex_t7_eti_fbe_v5_0.no_not_affected_orders.size = 2

-- Parse: No Not Affected Orders
eurex_t7_eti_fbe_v5_0.no_not_affected_orders.parse = TvbRange.le_uint

-- Display: No Not Affected Orders
eurex_t7_eti_fbe_v5_0.no_not_affected_orders.display = function(value)
  -- Check if field has value
  if value == 0xFFFF then
    return "No Not Affected Orders: No Value"
  end

  return "No Not Affected Orders: "..value
end

-- Dissect: No Not Affected Orders
eurex_t7_eti_fbe_v5_0.no_not_affected_orders.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.no_not_affected_orders.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.no_not_affected_orders.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.no_not_affected_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.no_not_affected_orders, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Not Affected Securities

eurex_t7_eti_fbe_v5_0.no_not_affected_securities = {}

-- Size: No Not Affected Securities
eurex_t7_eti_fbe_v5_0.no_not_affected_securities.size = 2

-- Parse: No Not Affected Securities
eurex_t7_eti_fbe_v5_0.no_not_affected_securities.parse = TvbRange.le_uint

-- Display: No Not Affected Securities
eurex_t7_eti_fbe_v5_0.no_not_affected_securities.display = function(value)
  -- Check if field has value
  if value == 0xFFFF then
    return "No Not Affected Securities: No Value"
  end

  return "No Not Affected Securities: "..value
end

-- Dissect: No Not Affected Securities
eurex_t7_eti_fbe_v5_0.no_not_affected_securities.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.no_not_affected_securities.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.no_not_affected_securities.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.no_not_affected_securities.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.no_not_affected_securities, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Party Details

eurex_t7_eti_fbe_v5_0.no_party_details = {}

-- Size: No Party Details
eurex_t7_eti_fbe_v5_0.no_party_details.size = 2

-- Parse: No Party Details
eurex_t7_eti_fbe_v5_0.no_party_details.parse = TvbRange.le_uint

-- Display: No Party Details
eurex_t7_eti_fbe_v5_0.no_party_details.display = function(value)
  -- Check if field has value
  if value == 0xFFFF then
    return "No Party Details: No Value"
  end

  return "No Party Details: "..value
end

-- Dissect: No Party Details
eurex_t7_eti_fbe_v5_0.no_party_details.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.no_party_details.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.no_party_details.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.no_party_details.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.no_party_details, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Quote Entries

eurex_t7_eti_fbe_v5_0.no_quote_entries = {}

-- Size: No Quote Entries
eurex_t7_eti_fbe_v5_0.no_quote_entries.size = 1

-- Parse: No Quote Entries
eurex_t7_eti_fbe_v5_0.no_quote_entries.parse = TvbRange.uint

-- Display: No Quote Entries
eurex_t7_eti_fbe_v5_0.no_quote_entries.display = function(value)
  -- Check if field has value
  if value == 0xFF then
    return "No Quote Entries: No Value"
  end

  return "No Quote Entries: "..value
end

-- Dissect: No Quote Entries
eurex_t7_eti_fbe_v5_0.no_quote_entries.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.no_quote_entries.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.no_quote_entries.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.no_quote_entries.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.no_quote_entries, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Quote Events

eurex_t7_eti_fbe_v5_0.no_quote_events = {}

-- Size: No Quote Events
eurex_t7_eti_fbe_v5_0.no_quote_events.size = 1

-- Parse: No Quote Events
eurex_t7_eti_fbe_v5_0.no_quote_events.parse = TvbRange.uint

-- Display: No Quote Events
eurex_t7_eti_fbe_v5_0.no_quote_events.display = function(value)
  -- Check if field has value
  if value == 0xFF then
    return "No Quote Events: No Value"
  end

  return "No Quote Events: "..value
end

-- Dissect: No Quote Events
eurex_t7_eti_fbe_v5_0.no_quote_events.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.no_quote_events.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.no_quote_events.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.no_quote_events.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.no_quote_events, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Quote Events Index

eurex_t7_eti_fbe_v5_0.no_quote_events_index = {}

-- Size: No Quote Events Index
eurex_t7_eti_fbe_v5_0.no_quote_events_index.size = 1

-- Parse: No Quote Events Index
eurex_t7_eti_fbe_v5_0.no_quote_events_index.parse = TvbRange.uint

-- Display: No Quote Events Index
eurex_t7_eti_fbe_v5_0.no_quote_events_index.display = function(value)
  -- Check if field has value
  if value == 0xFF then
    return "No Quote Events Index: No Value"
  end

  return "No Quote Events Index: "..value
end

-- Dissect: No Quote Events Index
eurex_t7_eti_fbe_v5_0.no_quote_events_index.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.no_quote_events_index.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.no_quote_events_index.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.no_quote_events_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.no_quote_events_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Sessions

eurex_t7_eti_fbe_v5_0.no_sessions = {}

-- Size: No Sessions
eurex_t7_eti_fbe_v5_0.no_sessions.size = 2

-- Parse: No Sessions
eurex_t7_eti_fbe_v5_0.no_sessions.parse = TvbRange.le_uint

-- Display: No Sessions
eurex_t7_eti_fbe_v5_0.no_sessions.display = function(value)
  -- Check if field has value
  if value == 0xFFFF then
    return "No Sessions: No Value"
  end

  return "No Sessions: "..value
end

-- Dissect: No Sessions
eurex_t7_eti_fbe_v5_0.no_sessions.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.no_sessions.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.no_sessions.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.no_sessions.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.no_sessions, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Side Allocs

eurex_t7_eti_fbe_v5_0.no_side_allocs = {}

-- Size: No Side Allocs
eurex_t7_eti_fbe_v5_0.no_side_allocs.size = 1

-- Parse: No Side Allocs
eurex_t7_eti_fbe_v5_0.no_side_allocs.parse = TvbRange.uint

-- Display: No Side Allocs
eurex_t7_eti_fbe_v5_0.no_side_allocs.display = function(value)
  -- Check if field has value
  if value == 0xFF then
    return "No Side Allocs: No Value"
  end

  return "No Side Allocs: "..value
end

-- Dissect: No Side Allocs
eurex_t7_eti_fbe_v5_0.no_side_allocs.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.no_side_allocs.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.no_side_allocs.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.no_side_allocs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.no_side_allocs, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Underlying Stips

eurex_t7_eti_fbe_v5_0.no_underlying_stips = {}

-- Size: No Underlying Stips
eurex_t7_eti_fbe_v5_0.no_underlying_stips.size = 1

-- Parse: No Underlying Stips
eurex_t7_eti_fbe_v5_0.no_underlying_stips.parse = TvbRange.uint

-- Display: No Underlying Stips
eurex_t7_eti_fbe_v5_0.no_underlying_stips.display = function(value)
  -- Check if field has value
  if value == 0xFF then
    return "No Underlying Stips: No Value"
  end

  return "No Underlying Stips: "..value
end

-- Dissect: No Underlying Stips
eurex_t7_eti_fbe_v5_0.no_underlying_stips.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.no_underlying_stips.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.no_underlying_stips.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.no_underlying_stips.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.no_underlying_stips, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Not Aff Orig Cl Ord Id

eurex_t7_eti_fbe_v5_0.not_aff_orig_cl_ord_id = {}

-- Size: Not Aff Orig Cl Ord Id
eurex_t7_eti_fbe_v5_0.not_aff_orig_cl_ord_id.size = 8

-- Parse: Not Aff Orig Cl Ord Id
eurex_t7_eti_fbe_v5_0.not_aff_orig_cl_ord_id.parse = TvbRange.le_uint64

-- Display: Not Aff Orig Cl Ord Id
eurex_t7_eti_fbe_v5_0.not_aff_orig_cl_ord_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Not Aff Orig Cl Ord Id: No Value"
  end

  return "Not Aff Orig Cl Ord Id: "..value
end

-- Dissect: Not Aff Orig Cl Ord Id
eurex_t7_eti_fbe_v5_0.not_aff_orig_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.not_aff_orig_cl_ord_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.not_aff_orig_cl_ord_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.not_aff_orig_cl_ord_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.not_aff_orig_cl_ord_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Not Affected Order Id

eurex_t7_eti_fbe_v5_0.not_affected_order_id = {}

-- Size: Not Affected Order Id
eurex_t7_eti_fbe_v5_0.not_affected_order_id.size = 8

-- Parse: Not Affected Order Id
eurex_t7_eti_fbe_v5_0.not_affected_order_id.parse = TvbRange.le_uint64

-- Display: Not Affected Order Id
eurex_t7_eti_fbe_v5_0.not_affected_order_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Not Affected Order Id: No Value"
  end

  return "Not Affected Order Id: "..value
end

-- Dissect: Not Affected Order Id
eurex_t7_eti_fbe_v5_0.not_affected_order_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.not_affected_order_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.not_affected_order_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.not_affected_order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.not_affected_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Not Affected Security Id

eurex_t7_eti_fbe_v5_0.not_affected_security_id = {}

-- Size: Not Affected Security Id
eurex_t7_eti_fbe_v5_0.not_affected_security_id.size = 8

-- Parse: Not Affected Security Id
eurex_t7_eti_fbe_v5_0.not_affected_security_id.parse = TvbRange.le_uint64

-- Display: Not Affected Security Id
eurex_t7_eti_fbe_v5_0.not_affected_security_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Not Affected Security Id: No Value"
  end

  return "Not Affected Security Id: "..value
end

-- Dissect: Not Affected Security Id
eurex_t7_eti_fbe_v5_0.not_affected_security_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.not_affected_security_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.not_affected_security_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.not_affected_security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.not_affected_security_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Notification In

eurex_t7_eti_fbe_v5_0.notification_in = {}

-- Size: Notification In
eurex_t7_eti_fbe_v5_0.notification_in.size = 8

-- Parse: Notification In
eurex_t7_eti_fbe_v5_0.notification_in.parse = TvbRange.le_uint64

-- Dissect: Notification In
eurex_t7_eti_fbe_v5_0.notification_in.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.notification_in.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.notification_in.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eurex_t7_eti_fbe_v5_0.fields.notification_in
  if eurex_t7_eti_fbe_v5_0.timestamp_format == 3 then field = omi_eurex_t7_eti_fbe_v5_0.fields.notification_in_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Notification In: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Securities

eurex_t7_eti_fbe_v5_0.number_of_securities = {}

-- Size: Number Of Securities
eurex_t7_eti_fbe_v5_0.number_of_securities.size = 4

-- Parse: Number Of Securities
eurex_t7_eti_fbe_v5_0.number_of_securities.parse = TvbRange.le_int

-- Display: Number Of Securities
eurex_t7_eti_fbe_v5_0.number_of_securities.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Number Of Securities: No Value"
  end

  return "Number Of Securities: "..value
end

-- Dissect: Number Of Securities
eurex_t7_eti_fbe_v5_0.number_of_securities.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.number_of_securities.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.number_of_securities.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.number_of_securities.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.number_of_securities, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Cxl Size

eurex_t7_eti_fbe_v5_0.offer_cxl_size = {}

-- Size: Offer Cxl Size
eurex_t7_eti_fbe_v5_0.offer_cxl_size.size = 4

-- Parse: Offer Cxl Size
eurex_t7_eti_fbe_v5_0.offer_cxl_size.parse = TvbRange.le_int

-- Display: Offer Cxl Size
eurex_t7_eti_fbe_v5_0.offer_cxl_size.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Offer Cxl Size: No Value"
  end

  return "Offer Cxl Size: "..value
end

-- Dissect: Offer Cxl Size
eurex_t7_eti_fbe_v5_0.offer_cxl_size.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.offer_cxl_size.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.offer_cxl_size.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.offer_cxl_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.offer_cxl_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Px

eurex_t7_eti_fbe_v5_0.offer_px = {}

-- Size: Offer Px
eurex_t7_eti_fbe_v5_0.offer_px.size = 8

-- Parse: Offer Px
eurex_t7_eti_fbe_v5_0.offer_px.parse = TvbRange.le_int64

-- Display: Offer Px
eurex_t7_eti_fbe_v5_0.offer_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Offer Px: No Value"
  end

  return "Offer Px: "..value
end

-- Translate: Offer Px
eurex_t7_eti_fbe_v5_0.offer_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Offer Px
eurex_t7_eti_fbe_v5_0.offer_px.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.offer_px.size
  local range = buffer(offset, length)
  local raw = eurex_t7_eti_fbe_v5_0.offer_px.parse(range)
  local value = eurex_t7_eti_fbe_v5_0.offer_px.translate(raw)
  local display = eurex_t7_eti_fbe_v5_0.offer_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.offer_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Size

eurex_t7_eti_fbe_v5_0.offer_size = {}

-- Size: Offer Size
eurex_t7_eti_fbe_v5_0.offer_size.size = 4

-- Parse: Offer Size
eurex_t7_eti_fbe_v5_0.offer_size.parse = TvbRange.le_int

-- Display: Offer Size
eurex_t7_eti_fbe_v5_0.offer_size.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Offer Size: No Value"
  end

  return "Offer Size: "..value
end

-- Dissect: Offer Size
eurex_t7_eti_fbe_v5_0.offer_size.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.offer_size.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.offer_size.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.offer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.offer_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Opt Attribute

eurex_t7_eti_fbe_v5_0.opt_attribute = {}

-- Size: Opt Attribute
eurex_t7_eti_fbe_v5_0.opt_attribute.size = 1

-- Parse: Opt Attribute
eurex_t7_eti_fbe_v5_0.opt_attribute.parse = TvbRange.uint

-- Display: Opt Attribute
eurex_t7_eti_fbe_v5_0.opt_attribute.display = function(value)
  -- Check if field has value
  if value == 0xFF then
    return "Opt Attribute: No Value"
  end

  return "Opt Attribute: "..value
end

-- Dissect: Opt Attribute
eurex_t7_eti_fbe_v5_0.opt_attribute.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.opt_attribute.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.opt_attribute.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.opt_attribute.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.opt_attribute, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ord Status

eurex_t7_eti_fbe_v5_0.ord_status = {}

-- Size: Ord Status
eurex_t7_eti_fbe_v5_0.ord_status.size = 1

-- Display: Ord Status
eurex_t7_eti_fbe_v5_0.ord_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Ord Status: No Value"
  end

  if value == "0" then
    return "Ord Status: New (0)"
  end
  if value == "1" then
    return "Ord Status: Partially Filled (1)"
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
  if value == "9" then
    return "Ord Status: Suspended (9)"
  end

  return "Ord Status: Unknown("..value..")"
end

-- Dissect: Ord Status
eurex_t7_eti_fbe_v5_0.ord_status.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.ord_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = eurex_t7_eti_fbe_v5_0.ord_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.ord_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ord Type

eurex_t7_eti_fbe_v5_0.ord_type = {}

-- Size: Ord Type
eurex_t7_eti_fbe_v5_0.ord_type.size = 1

-- Parse: Ord Type
eurex_t7_eti_fbe_v5_0.ord_type.parse = TvbRange.uint

-- Display: Ord Type
eurex_t7_eti_fbe_v5_0.ord_type.display = function(value)
  if value == 1 then
    return "Ord Type: Market (1)"
  end
  if value == 2 then
    return "Ord Type: Limit (2)"
  end
  if value == 3 then
    return "Ord Type: Stop (3)"
  end
  if value == 4 then
    return "Ord Type: Stop Limit (4)"
  end
  if value == 0xFF then
    return "Ord Type: No Value"
  end

  return "Ord Type: Unknown("..value..")"
end

-- Dissect: Ord Type
eurex_t7_eti_fbe_v5_0.ord_type.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.ord_type.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.ord_type.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.ord_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.ord_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Category

eurex_t7_eti_fbe_v5_0.order_category = {}

-- Size: Order Category
eurex_t7_eti_fbe_v5_0.order_category.size = 1

-- Display: Order Category
eurex_t7_eti_fbe_v5_0.order_category.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Order Category: No Value"
  end

  if value == "1" then
    return "Order Category: Order (1)"
  end
  if value == "2" then
    return "Order Category: Quote (2)"
  end

  return "Order Category: Unknown("..value..")"
end

-- Dissect: Order Category
eurex_t7_eti_fbe_v5_0.order_category.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.order_category.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = eurex_t7_eti_fbe_v5_0.order_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.order_category, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id

eurex_t7_eti_fbe_v5_0.order_id = {}

-- Size: Order Id
eurex_t7_eti_fbe_v5_0.order_id.size = 8

-- Parse: Order Id
eurex_t7_eti_fbe_v5_0.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
eurex_t7_eti_fbe_v5_0.order_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Order Id: No Value"
  end

  return "Order Id: "..value
end

-- Dissect: Order Id
eurex_t7_eti_fbe_v5_0.order_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.order_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.order_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Qty

eurex_t7_eti_fbe_v5_0.order_qty = {}

-- Size: Order Qty
eurex_t7_eti_fbe_v5_0.order_qty.size = 4

-- Parse: Order Qty
eurex_t7_eti_fbe_v5_0.order_qty.parse = TvbRange.le_int

-- Display: Order Qty
eurex_t7_eti_fbe_v5_0.order_qty.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Order Qty: No Value"
  end

  return "Order Qty: "..value
end

-- Dissect: Order Qty
eurex_t7_eti_fbe_v5_0.order_qty.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.order_qty.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.order_qty.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.order_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Routing Indicator

eurex_t7_eti_fbe_v5_0.order_routing_indicator = {}

-- Size: Order Routing Indicator
eurex_t7_eti_fbe_v5_0.order_routing_indicator.size = 1

-- Display: Order Routing Indicator
eurex_t7_eti_fbe_v5_0.order_routing_indicator.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Order Routing Indicator: No Value"
  end

  if value == "Y" then
    return "Order Routing Indicator: Yes (Y)"
  end
  if value == "N" then
    return "Order Routing Indicator: No (N)"
  end

  return "Order Routing Indicator: Unknown("..value..")"
end

-- Dissect: Order Routing Indicator
eurex_t7_eti_fbe_v5_0.order_routing_indicator.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.order_routing_indicator.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = eurex_t7_eti_fbe_v5_0.order_routing_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.order_routing_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Side

eurex_t7_eti_fbe_v5_0.order_side = {}

-- Size: Order Side
eurex_t7_eti_fbe_v5_0.order_side.size = 1

-- Parse: Order Side
eurex_t7_eti_fbe_v5_0.order_side.parse = TvbRange.uint

-- Display: Order Side
eurex_t7_eti_fbe_v5_0.order_side.display = function(value)
  if value == 1 then
    return "Order Side: Buy (1)"
  end
  if value == 2 then
    return "Order Side: Sell (2)"
  end
  if value == 0xFF then
    return "Order Side: No Value"
  end

  return "Order Side: Unknown("..value..")"
end

-- Dissect: Order Side
eurex_t7_eti_fbe_v5_0.order_side.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.order_side.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.order_side.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.order_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.order_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Orig Cl Ord Id

eurex_t7_eti_fbe_v5_0.orig_cl_ord_id = {}

-- Size: Orig Cl Ord Id
eurex_t7_eti_fbe_v5_0.orig_cl_ord_id.size = 8

-- Parse: Orig Cl Ord Id
eurex_t7_eti_fbe_v5_0.orig_cl_ord_id.parse = TvbRange.le_uint64

-- Display: Orig Cl Ord Id
eurex_t7_eti_fbe_v5_0.orig_cl_ord_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Orig Cl Ord Id: No Value"
  end

  return "Orig Cl Ord Id: "..value
end

-- Dissect: Orig Cl Ord Id
eurex_t7_eti_fbe_v5_0.orig_cl_ord_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.orig_cl_ord_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.orig_cl_ord_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.orig_cl_ord_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.orig_cl_ord_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Orig Time

eurex_t7_eti_fbe_v5_0.orig_time = {}

-- Size: Orig Time
eurex_t7_eti_fbe_v5_0.orig_time.size = 8

-- Parse: Orig Time
eurex_t7_eti_fbe_v5_0.orig_time.parse = TvbRange.le_uint64

-- Dissect: Orig Time
eurex_t7_eti_fbe_v5_0.orig_time.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.orig_time.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.orig_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eurex_t7_eti_fbe_v5_0.fields.orig_time
  if eurex_t7_eti_fbe_v5_0.timestamp_format == 3 then field = omi_eurex_t7_eti_fbe_v5_0.fields.orig_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Orig Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Orig Trade Id

eurex_t7_eti_fbe_v5_0.orig_trade_id = {}

-- Size: Orig Trade Id
eurex_t7_eti_fbe_v5_0.orig_trade_id.size = 4

-- Parse: Orig Trade Id
eurex_t7_eti_fbe_v5_0.orig_trade_id.parse = TvbRange.le_uint

-- Display: Orig Trade Id
eurex_t7_eti_fbe_v5_0.orig_trade_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Orig Trade Id: No Value"
  end

  return "Orig Trade Id: "..value
end

-- Dissect: Orig Trade Id
eurex_t7_eti_fbe_v5_0.orig_trade_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.orig_trade_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.orig_trade_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.orig_trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.orig_trade_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ownership Indicator

eurex_t7_eti_fbe_v5_0.ownership_indicator = {}

-- Size: Ownership Indicator
eurex_t7_eti_fbe_v5_0.ownership_indicator.size = 1

-- Parse: Ownership Indicator
eurex_t7_eti_fbe_v5_0.ownership_indicator.parse = TvbRange.uint

-- Display: Ownership Indicator
eurex_t7_eti_fbe_v5_0.ownership_indicator.display = function(value)
  if value == 0 then
    return "Ownership Indicator: No Change Of Ownership (0)"
  end
  if value == 1 then
    return "Ownership Indicator: Change To Executing Trader (1)"
  end
  if value == 0xFF then
    return "Ownership Indicator: No Value"
  end

  return "Ownership Indicator: Unknown("..value..")"
end

-- Dissect: Ownership Indicator
eurex_t7_eti_fbe_v5_0.ownership_indicator.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.ownership_indicator.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.ownership_indicator.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.ownership_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.ownership_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Package Id

eurex_t7_eti_fbe_v5_0.package_id = {}

-- Size: Package Id
eurex_t7_eti_fbe_v5_0.package_id.size = 4

-- Parse: Package Id
eurex_t7_eti_fbe_v5_0.package_id.parse = TvbRange.le_uint

-- Display: Package Id
eurex_t7_eti_fbe_v5_0.package_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Package Id: No Value"
  end

  return "Package Id: "..value
end

-- Dissect: Package Id
eurex_t7_eti_fbe_v5_0.package_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.package_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.package_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.package_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.package_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pad1

eurex_t7_eti_fbe_v5_0.pad1 = {}

-- Size: Pad1
eurex_t7_eti_fbe_v5_0.pad1.size = 1

-- Parse: Pad1
eurex_t7_eti_fbe_v5_0.pad1.parse = TvbRange.bytes

-- Display: Pad1
eurex_t7_eti_fbe_v5_0.pad1.display = function(value)
  return "Pad1: "..value
end

-- Dissect: Pad1
eurex_t7_eti_fbe_v5_0.pad1.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.pad1.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.pad1.parse(range):tohex(false, " ")
  local display = eurex_t7_eti_fbe_v5_0.pad1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.pad1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pad2

eurex_t7_eti_fbe_v5_0.pad2 = {}

-- Size: Pad2
eurex_t7_eti_fbe_v5_0.pad2.size = 2

-- Parse: Pad2
eurex_t7_eti_fbe_v5_0.pad2.parse = TvbRange.bytes

-- Display: Pad2
eurex_t7_eti_fbe_v5_0.pad2.display = function(value)
  return "Pad2: "..value
end

-- Dissect: Pad2
eurex_t7_eti_fbe_v5_0.pad2.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.pad2.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.pad2.parse(range):tohex(false, " ")
  local display = eurex_t7_eti_fbe_v5_0.pad2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.pad2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pad2v2

eurex_t7_eti_fbe_v5_0.pad2v2 = {}

-- Size: Pad2v2
eurex_t7_eti_fbe_v5_0.pad2v2.size = 2

-- Parse: Pad2v2
eurex_t7_eti_fbe_v5_0.pad2v2.parse = TvbRange.bytes

-- Display: Pad2v2
eurex_t7_eti_fbe_v5_0.pad2v2.display = function(value)
  return "Pad2v2: "..value
end

-- Dissect: Pad2v2
eurex_t7_eti_fbe_v5_0.pad2v2.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.pad2v2.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.pad2v2.parse(range):tohex(false, " ")
  local display = eurex_t7_eti_fbe_v5_0.pad2v2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.pad2v2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pad3

eurex_t7_eti_fbe_v5_0.pad3 = {}

-- Size: Pad3
eurex_t7_eti_fbe_v5_0.pad3.size = 3

-- Parse: Pad3
eurex_t7_eti_fbe_v5_0.pad3.parse = TvbRange.bytes

-- Display: Pad3
eurex_t7_eti_fbe_v5_0.pad3.display = function(value)
  return "Pad3: "..value
end

-- Dissect: Pad3
eurex_t7_eti_fbe_v5_0.pad3.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.pad3.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.pad3.parse(range):tohex(false, " ")
  local display = eurex_t7_eti_fbe_v5_0.pad3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.pad3, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pad4

eurex_t7_eti_fbe_v5_0.pad4 = {}

-- Size: Pad4
eurex_t7_eti_fbe_v5_0.pad4.size = 4

-- Parse: Pad4
eurex_t7_eti_fbe_v5_0.pad4.parse = TvbRange.bytes

-- Display: Pad4
eurex_t7_eti_fbe_v5_0.pad4.display = function(value)
  return "Pad4: "..value
end

-- Dissect: Pad4
eurex_t7_eti_fbe_v5_0.pad4.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.pad4.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.pad4.parse(range):tohex(false, " ")
  local display = eurex_t7_eti_fbe_v5_0.pad4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.pad4, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pad5

eurex_t7_eti_fbe_v5_0.pad5 = {}

-- Size: Pad5
eurex_t7_eti_fbe_v5_0.pad5.size = 5

-- Parse: Pad5
eurex_t7_eti_fbe_v5_0.pad5.parse = TvbRange.bytes

-- Display: Pad5
eurex_t7_eti_fbe_v5_0.pad5.display = function(value)
  return "Pad5: "..value
end

-- Dissect: Pad5
eurex_t7_eti_fbe_v5_0.pad5.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.pad5.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.pad5.parse(range):tohex(false, " ")
  local display = eurex_t7_eti_fbe_v5_0.pad5.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.pad5, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pad6

eurex_t7_eti_fbe_v5_0.pad6 = {}

-- Size: Pad6
eurex_t7_eti_fbe_v5_0.pad6.size = 6

-- Parse: Pad6
eurex_t7_eti_fbe_v5_0.pad6.parse = TvbRange.bytes

-- Display: Pad6
eurex_t7_eti_fbe_v5_0.pad6.display = function(value)
  return "Pad6: "..value
end

-- Dissect: Pad6
eurex_t7_eti_fbe_v5_0.pad6.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.pad6.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.pad6.parse(range):tohex(false, " ")
  local display = eurex_t7_eti_fbe_v5_0.pad6.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.pad6, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pad7

eurex_t7_eti_fbe_v5_0.pad7 = {}

-- Size: Pad7
eurex_t7_eti_fbe_v5_0.pad7.size = 7

-- Parse: Pad7
eurex_t7_eti_fbe_v5_0.pad7.parse = TvbRange.bytes

-- Display: Pad7
eurex_t7_eti_fbe_v5_0.pad7.display = function(value)
  return "Pad7: "..value
end

-- Dissect: Pad7
eurex_t7_eti_fbe_v5_0.pad7.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.pad7.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.pad7.parse(range):tohex(false, " ")
  local display = eurex_t7_eti_fbe_v5_0.pad7.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.pad7, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Partition Id

eurex_t7_eti_fbe_v5_0.partition_id = {}

-- Size: Partition Id
eurex_t7_eti_fbe_v5_0.partition_id.size = 2

-- Parse: Partition Id
eurex_t7_eti_fbe_v5_0.partition_id.parse = TvbRange.le_uint

-- Display: Partition Id
eurex_t7_eti_fbe_v5_0.partition_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFF then
    return "Partition Id: No Value"
  end

  return "Partition Id: "..value
end

-- Dissect: Partition Id
eurex_t7_eti_fbe_v5_0.partition_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.partition_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.partition_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.partition_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.partition_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Party Action Type

eurex_t7_eti_fbe_v5_0.party_action_type = {}

-- Size: Party Action Type
eurex_t7_eti_fbe_v5_0.party_action_type.size = 1

-- Parse: Party Action Type
eurex_t7_eti_fbe_v5_0.party_action_type.parse = TvbRange.uint

-- Display: Party Action Type
eurex_t7_eti_fbe_v5_0.party_action_type.display = function(value)
  if value == 1 then
    return "Party Action Type: Halt Trading (1)"
  end
  if value == 2 then
    return "Party Action Type: Reinstate (2)"
  end
  if value == 0xFF then
    return "Party Action Type: No Value"
  end

  return "Party Action Type: Unknown("..value..")"
end

-- Dissect: Party Action Type
eurex_t7_eti_fbe_v5_0.party_action_type.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.party_action_type.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.party_action_type.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.party_action_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.party_action_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Party Detail Desk Id

eurex_t7_eti_fbe_v5_0.party_detail_desk_id = {}

-- Size: Party Detail Desk Id
eurex_t7_eti_fbe_v5_0.party_detail_desk_id.size = 3

-- Display: Party Detail Desk Id
eurex_t7_eti_fbe_v5_0.party_detail_desk_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Party Detail Desk Id: No Value"
  end

  return "Party Detail Desk Id: "..value
end

-- Dissect: Party Detail Desk Id
eurex_t7_eti_fbe_v5_0.party_detail_desk_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.party_detail_desk_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.party_detail_desk_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Party Detail Desk Id: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.party_detail_desk_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Party Detail Executing Trader

eurex_t7_eti_fbe_v5_0.party_detail_executing_trader = {}

-- Size: Party Detail Executing Trader
eurex_t7_eti_fbe_v5_0.party_detail_executing_trader.size = 6

-- Display: Party Detail Executing Trader
eurex_t7_eti_fbe_v5_0.party_detail_executing_trader.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Party Detail Executing Trader: No Value"
  end

  return "Party Detail Executing Trader: "..value
end

-- Dissect: Party Detail Executing Trader
eurex_t7_eti_fbe_v5_0.party_detail_executing_trader.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.party_detail_executing_trader.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.party_detail_executing_trader.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Party Detail Executing Trader: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.party_detail_executing_trader, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Party Detail Id Executing Trader

eurex_t7_eti_fbe_v5_0.party_detail_id_executing_trader = {}

-- Size: Party Detail Id Executing Trader
eurex_t7_eti_fbe_v5_0.party_detail_id_executing_trader.size = 4

-- Parse: Party Detail Id Executing Trader
eurex_t7_eti_fbe_v5_0.party_detail_id_executing_trader.parse = TvbRange.le_uint

-- Display: Party Detail Id Executing Trader
eurex_t7_eti_fbe_v5_0.party_detail_id_executing_trader.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Party Detail Id Executing Trader: No Value"
  end

  return "Party Detail Id Executing Trader: "..value
end

-- Dissect: Party Detail Id Executing Trader
eurex_t7_eti_fbe_v5_0.party_detail_id_executing_trader.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.party_detail_id_executing_trader.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.party_detail_id_executing_trader.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.party_detail_id_executing_trader.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.party_detail_id_executing_trader, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Party Detail Id Executing Unit

eurex_t7_eti_fbe_v5_0.party_detail_id_executing_unit = {}

-- Size: Party Detail Id Executing Unit
eurex_t7_eti_fbe_v5_0.party_detail_id_executing_unit.size = 4

-- Parse: Party Detail Id Executing Unit
eurex_t7_eti_fbe_v5_0.party_detail_id_executing_unit.parse = TvbRange.le_uint

-- Display: Party Detail Id Executing Unit
eurex_t7_eti_fbe_v5_0.party_detail_id_executing_unit.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Party Detail Id Executing Unit: No Value"
  end

  return "Party Detail Id Executing Unit: "..value
end

-- Dissect: Party Detail Id Executing Unit
eurex_t7_eti_fbe_v5_0.party_detail_id_executing_unit.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.party_detail_id_executing_unit.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.party_detail_id_executing_unit.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.party_detail_id_executing_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.party_detail_id_executing_unit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Party Detail Role Qualifier

eurex_t7_eti_fbe_v5_0.party_detail_role_qualifier = {}

-- Size: Party Detail Role Qualifier
eurex_t7_eti_fbe_v5_0.party_detail_role_qualifier.size = 1

-- Parse: Party Detail Role Qualifier
eurex_t7_eti_fbe_v5_0.party_detail_role_qualifier.parse = TvbRange.uint

-- Display: Party Detail Role Qualifier
eurex_t7_eti_fbe_v5_0.party_detail_role_qualifier.display = function(value)
  if value == 10 then
    return "Party Detail Role Qualifier: Trader (10)"
  end
  if value == 11 then
    return "Party Detail Role Qualifier: Head Trader (11)"
  end
  if value == 12 then
    return "Party Detail Role Qualifier: Supervisor (12)"
  end
  if value == 0xFF then
    return "Party Detail Role Qualifier: No Value"
  end

  return "Party Detail Role Qualifier: Unknown("..value..")"
end

-- Dissect: Party Detail Role Qualifier
eurex_t7_eti_fbe_v5_0.party_detail_role_qualifier.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.party_detail_role_qualifier.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.party_detail_role_qualifier.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.party_detail_role_qualifier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.party_detail_role_qualifier, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Party Detail Status

eurex_t7_eti_fbe_v5_0.party_detail_status = {}

-- Size: Party Detail Status
eurex_t7_eti_fbe_v5_0.party_detail_status.size = 1

-- Parse: Party Detail Status
eurex_t7_eti_fbe_v5_0.party_detail_status.parse = TvbRange.uint

-- Display: Party Detail Status
eurex_t7_eti_fbe_v5_0.party_detail_status.display = function(value)
  if value == 0 then
    return "Party Detail Status: Active (0)"
  end
  if value == 1 then
    return "Party Detail Status: Suspend (1)"
  end
  if value == 0xFF then
    return "Party Detail Status: No Value"
  end

  return "Party Detail Status: Unknown("..value..")"
end

-- Dissect: Party Detail Status
eurex_t7_eti_fbe_v5_0.party_detail_status.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.party_detail_status.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.party_detail_status.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.party_detail_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.party_detail_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Party Entering Trader

eurex_t7_eti_fbe_v5_0.party_entering_trader = {}

-- Size: Party Entering Trader
eurex_t7_eti_fbe_v5_0.party_entering_trader.size = 6

-- Display: Party Entering Trader
eurex_t7_eti_fbe_v5_0.party_entering_trader.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Party Entering Trader: No Value"
  end

  return "Party Entering Trader: "..value
end

-- Dissect: Party Entering Trader
eurex_t7_eti_fbe_v5_0.party_entering_trader.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.party_entering_trader.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.party_entering_trader.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Party Entering Trader: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.party_entering_trader, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Party Executing Firm

eurex_t7_eti_fbe_v5_0.party_executing_firm = {}

-- Size: Party Executing Firm
eurex_t7_eti_fbe_v5_0.party_executing_firm.size = 5

-- Display: Party Executing Firm
eurex_t7_eti_fbe_v5_0.party_executing_firm.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Party Executing Firm: No Value"
  end

  return "Party Executing Firm: "..value
end

-- Dissect: Party Executing Firm
eurex_t7_eti_fbe_v5_0.party_executing_firm.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.party_executing_firm.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.party_executing_firm.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Party Executing Firm: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.party_executing_firm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Party Executing Trader

eurex_t7_eti_fbe_v5_0.party_executing_trader = {}

-- Size: Party Executing Trader
eurex_t7_eti_fbe_v5_0.party_executing_trader.size = 6

-- Display: Party Executing Trader
eurex_t7_eti_fbe_v5_0.party_executing_trader.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Party Executing Trader: No Value"
  end

  return "Party Executing Trader: "..value
end

-- Dissect: Party Executing Trader
eurex_t7_eti_fbe_v5_0.party_executing_trader.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.party_executing_trader.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.party_executing_trader.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Party Executing Trader: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.party_executing_trader, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Party Id Beneficiary

eurex_t7_eti_fbe_v5_0.party_id_beneficiary = {}

-- Size: Party Id Beneficiary
eurex_t7_eti_fbe_v5_0.party_id_beneficiary.size = 9

-- Display: Party Id Beneficiary
eurex_t7_eti_fbe_v5_0.party_id_beneficiary.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Party Id Beneficiary: No Value"
  end

  return "Party Id Beneficiary: "..value
end

-- Dissect: Party Id Beneficiary
eurex_t7_eti_fbe_v5_0.party_id_beneficiary.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.party_id_beneficiary.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.party_id_beneficiary.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Party Id Beneficiary: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.party_id_beneficiary, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Party Id Entering Firm

eurex_t7_eti_fbe_v5_0.party_id_entering_firm = {}

-- Size: Party Id Entering Firm
eurex_t7_eti_fbe_v5_0.party_id_entering_firm.size = 1

-- Parse: Party Id Entering Firm
eurex_t7_eti_fbe_v5_0.party_id_entering_firm.parse = TvbRange.uint

-- Display: Party Id Entering Firm
eurex_t7_eti_fbe_v5_0.party_id_entering_firm.display = function(value)
  if value == 1 then
    return "Party Id Entering Firm: Participant (1)"
  end
  if value == 2 then
    return "Party Id Entering Firm: Market Supervision (2)"
  end
  if value == 0xFF then
    return "Party Id Entering Firm: No Value"
  end

  return "Party Id Entering Firm: Unknown("..value..")"
end

-- Dissect: Party Id Entering Firm
eurex_t7_eti_fbe_v5_0.party_id_entering_firm.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.party_id_entering_firm.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.party_id_entering_firm.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.party_id_entering_firm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.party_id_entering_firm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Party Id Entering Trader

eurex_t7_eti_fbe_v5_0.party_id_entering_trader = {}

-- Size: Party Id Entering Trader
eurex_t7_eti_fbe_v5_0.party_id_entering_trader.size = 4

-- Parse: Party Id Entering Trader
eurex_t7_eti_fbe_v5_0.party_id_entering_trader.parse = TvbRange.le_uint

-- Display: Party Id Entering Trader
eurex_t7_eti_fbe_v5_0.party_id_entering_trader.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Party Id Entering Trader: No Value"
  end

  return "Party Id Entering Trader: "..value
end

-- Dissect: Party Id Entering Trader
eurex_t7_eti_fbe_v5_0.party_id_entering_trader.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.party_id_entering_trader.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.party_id_entering_trader.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.party_id_entering_trader.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.party_id_entering_trader, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Party Id Executing Trader

eurex_t7_eti_fbe_v5_0.party_id_executing_trader = {}

-- Size: Party Id Executing Trader
eurex_t7_eti_fbe_v5_0.party_id_executing_trader.size = 4

-- Parse: Party Id Executing Trader
eurex_t7_eti_fbe_v5_0.party_id_executing_trader.parse = TvbRange.le_uint

-- Display: Party Id Executing Trader
eurex_t7_eti_fbe_v5_0.party_id_executing_trader.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Party Id Executing Trader: No Value"
  end

  return "Party Id Executing Trader: "..value
end

-- Dissect: Party Id Executing Trader
eurex_t7_eti_fbe_v5_0.party_id_executing_trader.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.party_id_executing_trader.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.party_id_executing_trader.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.party_id_executing_trader.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.party_id_executing_trader, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Party Id Executing Unit

eurex_t7_eti_fbe_v5_0.party_id_executing_unit = {}

-- Size: Party Id Executing Unit
eurex_t7_eti_fbe_v5_0.party_id_executing_unit.size = 4

-- Parse: Party Id Executing Unit
eurex_t7_eti_fbe_v5_0.party_id_executing_unit.parse = TvbRange.le_uint

-- Display: Party Id Executing Unit
eurex_t7_eti_fbe_v5_0.party_id_executing_unit.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Party Id Executing Unit: No Value"
  end

  return "Party Id Executing Unit: "..value
end

-- Dissect: Party Id Executing Unit
eurex_t7_eti_fbe_v5_0.party_id_executing_unit.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.party_id_executing_unit.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.party_id_executing_unit.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.party_id_executing_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.party_id_executing_unit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Party Id Location Id

eurex_t7_eti_fbe_v5_0.party_id_location_id = {}

-- Size: Party Id Location Id
eurex_t7_eti_fbe_v5_0.party_id_location_id.size = 2

-- Display: Party Id Location Id
eurex_t7_eti_fbe_v5_0.party_id_location_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Party Id Location Id: No Value"
  end

  return "Party Id Location Id: "..value
end

-- Dissect: Party Id Location Id
eurex_t7_eti_fbe_v5_0.party_id_location_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.party_id_location_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.party_id_location_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Party Id Location Id: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.party_id_location_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Party Id Order Origination Firm

eurex_t7_eti_fbe_v5_0.party_id_order_origination_firm = {}

-- Size: Party Id Order Origination Firm
eurex_t7_eti_fbe_v5_0.party_id_order_origination_firm.size = 7

-- Display: Party Id Order Origination Firm
eurex_t7_eti_fbe_v5_0.party_id_order_origination_firm.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Party Id Order Origination Firm: No Value"
  end

  return "Party Id Order Origination Firm: "..value
end

-- Dissect: Party Id Order Origination Firm
eurex_t7_eti_fbe_v5_0.party_id_order_origination_firm.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.party_id_order_origination_firm.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.party_id_order_origination_firm.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Party Id Order Origination Firm: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.party_id_order_origination_firm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Party Id Origination Market

eurex_t7_eti_fbe_v5_0.party_id_origination_market = {}

-- Size: Party Id Origination Market
eurex_t7_eti_fbe_v5_0.party_id_origination_market.size = 1

-- Parse: Party Id Origination Market
eurex_t7_eti_fbe_v5_0.party_id_origination_market.parse = TvbRange.uint

-- Display: Party Id Origination Market
eurex_t7_eti_fbe_v5_0.party_id_origination_market.display = function(value)
  if value == 1 then
    return "Party Id Origination Market: Xkfe (1)"
  end
  if value == 2 then
    return "Party Id Origination Market: Xtaf (2)"
  end
  if value == 0xFF then
    return "Party Id Origination Market: No Value"
  end

  return "Party Id Origination Market: Unknown("..value..")"
end

-- Dissect: Party Id Origination Market
eurex_t7_eti_fbe_v5_0.party_id_origination_market.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.party_id_origination_market.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.party_id_origination_market.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.party_id_origination_market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.party_id_origination_market, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Party Id Position Account

eurex_t7_eti_fbe_v5_0.party_id_position_account = {}

-- Size: Party Id Position Account
eurex_t7_eti_fbe_v5_0.party_id_position_account.size = 32

-- Display: Party Id Position Account
eurex_t7_eti_fbe_v5_0.party_id_position_account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Party Id Position Account: No Value"
  end

  return "Party Id Position Account: "..value
end

-- Dissect: Party Id Position Account
eurex_t7_eti_fbe_v5_0.party_id_position_account.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.party_id_position_account.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.party_id_position_account.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Party Id Position Account: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.party_id_position_account, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Party Id Session Id

eurex_t7_eti_fbe_v5_0.party_id_session_id = {}

-- Size: Party Id Session Id
eurex_t7_eti_fbe_v5_0.party_id_session_id.size = 4

-- Parse: Party Id Session Id
eurex_t7_eti_fbe_v5_0.party_id_session_id.parse = TvbRange.le_uint

-- Display: Party Id Session Id
eurex_t7_eti_fbe_v5_0.party_id_session_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Party Id Session Id: No Value"
  end

  return "Party Id Session Id: "..value
end

-- Dissect: Party Id Session Id
eurex_t7_eti_fbe_v5_0.party_id_session_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.party_id_session_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.party_id_session_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.party_id_session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.party_id_session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Party Id Settlement Location

eurex_t7_eti_fbe_v5_0.party_id_settlement_location = {}

-- Size: Party Id Settlement Location
eurex_t7_eti_fbe_v5_0.party_id_settlement_location.size = 1

-- Parse: Party Id Settlement Location
eurex_t7_eti_fbe_v5_0.party_id_settlement_location.parse = TvbRange.uint

-- Display: Party Id Settlement Location
eurex_t7_eti_fbe_v5_0.party_id_settlement_location.display = function(value)
  if value == 1 then
    return "Party Id Settlement Location: Clearstrem Banking Frankfurt (1)"
  end
  if value == 2 then
    return "Party Id Settlement Location: Clearstrem Banking Luxemburg (2)"
  end
  if value == 3 then
    return "Party Id Settlement Location: Cls Group (3)"
  end
  if value == 4 then
    return "Party Id Settlement Location: Euroclear (4)"
  end
  if value == 0xFF then
    return "Party Id Settlement Location: No Value"
  end

  return "Party Id Settlement Location: Unknown("..value..")"
end

-- Dissect: Party Id Settlement Location
eurex_t7_eti_fbe_v5_0.party_id_settlement_location.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.party_id_settlement_location.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.party_id_settlement_location.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.party_id_settlement_location.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.party_id_settlement_location, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Party Id Take Up Trading Firm

eurex_t7_eti_fbe_v5_0.party_id_take_up_trading_firm = {}

-- Size: Party Id Take Up Trading Firm
eurex_t7_eti_fbe_v5_0.party_id_take_up_trading_firm.size = 5

-- Display: Party Id Take Up Trading Firm
eurex_t7_eti_fbe_v5_0.party_id_take_up_trading_firm.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Party Id Take Up Trading Firm: No Value"
  end

  return "Party Id Take Up Trading Firm: "..value
end

-- Dissect: Party Id Take Up Trading Firm
eurex_t7_eti_fbe_v5_0.party_id_take_up_trading_firm.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.party_id_take_up_trading_firm.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.party_id_take_up_trading_firm.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Party Id Take Up Trading Firm: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.party_id_take_up_trading_firm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Password

eurex_t7_eti_fbe_v5_0.password = {}

-- Size: Password
eurex_t7_eti_fbe_v5_0.password.size = 32

-- Display: Password
eurex_t7_eti_fbe_v5_0.password.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Password: No Value"
  end

  return "Password: "..value
end

-- Dissect: Password
eurex_t7_eti_fbe_v5_0.password.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.password.size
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

  local display = eurex_t7_eti_fbe_v5_0.password.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Password: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.password, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pct Count

eurex_t7_eti_fbe_v5_0.pct_count = {}

-- Size: Pct Count
eurex_t7_eti_fbe_v5_0.pct_count.size = 4

-- Parse: Pct Count
eurex_t7_eti_fbe_v5_0.pct_count.parse = TvbRange.le_int

-- Display: Pct Count
eurex_t7_eti_fbe_v5_0.pct_count.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Pct Count: No Value"
  end

  return "Pct Count: "..value
end

-- Dissect: Pct Count
eurex_t7_eti_fbe_v5_0.pct_count.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.pct_count.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.pct_count.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.pct_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.pct_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Position Effect

eurex_t7_eti_fbe_v5_0.position_effect = {}

-- Size: Position Effect
eurex_t7_eti_fbe_v5_0.position_effect.size = 1

-- Display: Position Effect
eurex_t7_eti_fbe_v5_0.position_effect.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Position Effect: No Value"
  end

  if value == "C" then
    return "Position Effect: Close (C)"
  end
  if value == "O" then
    return "Position Effect: Open (O)"
  end

  return "Position Effect: Unknown("..value..")"
end

-- Dissect: Position Effect
eurex_t7_eti_fbe_v5_0.position_effect.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.position_effect.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = eurex_t7_eti_fbe_v5_0.position_effect.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.position_effect, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price

eurex_t7_eti_fbe_v5_0.price = {}

-- Size: Price
eurex_t7_eti_fbe_v5_0.price.size = 8

-- Parse: Price
eurex_t7_eti_fbe_v5_0.price.parse = TvbRange.le_int64

-- Display: Price
eurex_t7_eti_fbe_v5_0.price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Price: No Value"
  end

  return "Price: "..value
end

-- Translate: Price
eurex_t7_eti_fbe_v5_0.price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Price
eurex_t7_eti_fbe_v5_0.price.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.price.size
  local range = buffer(offset, length)
  local raw = eurex_t7_eti_fbe_v5_0.price.parse(range)
  local value = eurex_t7_eti_fbe_v5_0.price.translate(raw)
  local display = eurex_t7_eti_fbe_v5_0.price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price Validity Check Type

eurex_t7_eti_fbe_v5_0.price_validity_check_type = {}

-- Size: Price Validity Check Type
eurex_t7_eti_fbe_v5_0.price_validity_check_type.size = 1

-- Parse: Price Validity Check Type
eurex_t7_eti_fbe_v5_0.price_validity_check_type.parse = TvbRange.uint

-- Display: Price Validity Check Type
eurex_t7_eti_fbe_v5_0.price_validity_check_type.display = function(value)
  if value == 0 then
    return "Price Validity Check Type: None (0)"
  end
  if value == 1 then
    return "Price Validity Check Type: Optional (1)"
  end
  if value == 2 then
    return "Price Validity Check Type: Mandatory (2)"
  end
  if value == 0xFF then
    return "Price Validity Check Type: No Value"
  end

  return "Price Validity Check Type: Unknown("..value..")"
end

-- Dissect: Price Validity Check Type
eurex_t7_eti_fbe_v5_0.price_validity_check_type.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.price_validity_check_type.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.price_validity_check_type.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.price_validity_check_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.price_validity_check_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Product Complex

eurex_t7_eti_fbe_v5_0.product_complex = {}

-- Size: Product Complex
eurex_t7_eti_fbe_v5_0.product_complex.size = 1

-- Parse: Product Complex
eurex_t7_eti_fbe_v5_0.product_complex.parse = TvbRange.uint

-- Display: Product Complex
eurex_t7_eti_fbe_v5_0.product_complex.display = function(value)
  if value == 1 then
    return "Product Complex: Simple Instrument (1)"
  end
  if value == 2 then
    return "Product Complex: Standard Option Strategy (2)"
  end
  if value == 3 then
    return "Product Complex: Non Standard Option Strategy (3)"
  end
  if value == 4 then
    return "Product Complex: Volatility Strategy (4)"
  end
  if value == 5 then
    return "Product Complex: Futures Spread (5)"
  end
  if value == 6 then
    return "Product Complex: Inter Product Spread (6)"
  end
  if value == 7 then
    return "Product Complex: Standard Future Strategy (7)"
  end
  if value == 8 then
    return "Product Complex: Pack And Bundle (8)"
  end
  if value == 9 then
    return "Product Complex: Strip (9)"
  end
  if value == 10 then
    return "Product Complex: Flexible Simple Instrument (10)"
  end
  if value == 0xFF then
    return "Product Complex: No Value"
  end

  return "Product Complex: Unknown("..value..")"
end

-- Dissect: Product Complex
eurex_t7_eti_fbe_v5_0.product_complex.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.product_complex.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.product_complex.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.product_complex.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.product_complex, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Put Or Call

eurex_t7_eti_fbe_v5_0.put_or_call = {}

-- Size: Put Or Call
eurex_t7_eti_fbe_v5_0.put_or_call.size = 1

-- Parse: Put Or Call
eurex_t7_eti_fbe_v5_0.put_or_call.parse = TvbRange.uint

-- Display: Put Or Call
eurex_t7_eti_fbe_v5_0.put_or_call.display = function(value)
  if value == 0 then
    return "Put Or Call: Put (0)"
  end
  if value == 1 then
    return "Put Or Call: Call (1)"
  end
  if value == 0xFF then
    return "Put Or Call: No Value"
  end

  return "Put Or Call: Unknown("..value..")"
end

-- Dissect: Put Or Call
eurex_t7_eti_fbe_v5_0.put_or_call.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.put_or_call.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.put_or_call.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.put_or_call.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.put_or_call, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Entry Reject Reason

eurex_t7_eti_fbe_v5_0.quote_entry_reject_reason = {}

-- Size: Quote Entry Reject Reason
eurex_t7_eti_fbe_v5_0.quote_entry_reject_reason.size = 4

-- Parse: Quote Entry Reject Reason
eurex_t7_eti_fbe_v5_0.quote_entry_reject_reason.parse = TvbRange.le_uint

-- Display: Quote Entry Reject Reason
eurex_t7_eti_fbe_v5_0.quote_entry_reject_reason.display = function(value)
  if value == 1 then
    return "Quote Entry Reject Reason: Unknown Security (1)"
  end
  if value == 6 then
    return "Quote Entry Reject Reason: Duplicate Quote (6)"
  end
  if value == 8 then
    return "Quote Entry Reject Reason: Invalid Price (8)"
  end
  if value == 16 then
    return "Quote Entry Reject Reason: No Reference Price Available (16)"
  end
  if value == 100 then
    return "Quote Entry Reject Reason: No Single Sided Quotes (100)"
  end
  if value == 103 then
    return "Quote Entry Reject Reason: Invalid Quoting Model (103)"
  end
  if value == 106 then
    return "Quote Entry Reject Reason: Invalid Size (106)"
  end
  if value == 107 then
    return "Quote Entry Reject Reason: Invalid Underlying Price (107)"
  end
  if value == 108 then
    return "Quote Entry Reject Reason: Bid Price Not Reasonable (108)"
  end
  if value == 109 then
    return "Quote Entry Reject Reason: Ask Price Not Reasonable (109)"
  end
  if value == 110 then
    return "Quote Entry Reject Reason: Bid Price Exceeds Range (110)"
  end
  if value == 111 then
    return "Quote Entry Reject Reason: Ask Price Exceeds Range (111)"
  end
  if value == 115 then
    return "Quote Entry Reject Reason: Instrument State Freeze (115)"
  end
  if value == 116 then
    return "Quote Entry Reject Reason: Deletion Already Pending (116)"
  end
  if value == 117 then
    return "Quote Entry Reject Reason: Pre Trade Risk Session Limit Exceeded (117)"
  end
  if value == 118 then
    return "Quote Entry Reject Reason: Pre Trade Risk Bu Limit Exceeded (118)"
  end
  if value == 119 then
    return "Quote Entry Reject Reason: Entitlement Not Assigned For Underlying (119)"
  end
  if value == 124 then
    return "Quote Entry Reject Reason: Currently Not Tradeable On Book (124)"
  end
  if value == 131 then
    return "Quote Entry Reject Reason: Cant Proc In Curr Instr State (131)"
  end
  if value == 0xFFFFFFFF then
    return "Quote Entry Reject Reason: No Value"
  end

  return "Quote Entry Reject Reason: Unknown("..value..")"
end

-- Dissect: Quote Entry Reject Reason
eurex_t7_eti_fbe_v5_0.quote_entry_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.quote_entry_reject_reason.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.quote_entry_reject_reason.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.quote_entry_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.quote_entry_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Entry Status

eurex_t7_eti_fbe_v5_0.quote_entry_status = {}

-- Size: Quote Entry Status
eurex_t7_eti_fbe_v5_0.quote_entry_status.size = 1

-- Parse: Quote Entry Status
eurex_t7_eti_fbe_v5_0.quote_entry_status.parse = TvbRange.uint

-- Display: Quote Entry Status
eurex_t7_eti_fbe_v5_0.quote_entry_status.display = function(value)
  if value == 0 then
    return "Quote Entry Status: Accepted (0)"
  end
  if value == 5 then
    return "Quote Entry Status: Rejected (5)"
  end
  if value == 6 then
    return "Quote Entry Status: Removed And Rejected (6)"
  end
  if value == 10 then
    return "Quote Entry Status: Pending (10)"
  end
  if value == 0xFF then
    return "Quote Entry Status: No Value"
  end

  return "Quote Entry Status: Unknown("..value..")"
end

-- Dissect: Quote Entry Status
eurex_t7_eti_fbe_v5_0.quote_entry_status.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.quote_entry_status.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.quote_entry_status.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.quote_entry_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.quote_entry_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Event Exec Id

eurex_t7_eti_fbe_v5_0.quote_event_exec_id = {}

-- Size: Quote Event Exec Id
eurex_t7_eti_fbe_v5_0.quote_event_exec_id.size = 4

-- Parse: Quote Event Exec Id
eurex_t7_eti_fbe_v5_0.quote_event_exec_id.parse = TvbRange.le_int

-- Display: Quote Event Exec Id
eurex_t7_eti_fbe_v5_0.quote_event_exec_id.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Quote Event Exec Id: No Value"
  end

  return "Quote Event Exec Id: "..value
end

-- Dissect: Quote Event Exec Id
eurex_t7_eti_fbe_v5_0.quote_event_exec_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.quote_event_exec_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.quote_event_exec_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.quote_event_exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.quote_event_exec_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Event Liquidity Ind

eurex_t7_eti_fbe_v5_0.quote_event_liquidity_ind = {}

-- Size: Quote Event Liquidity Ind
eurex_t7_eti_fbe_v5_0.quote_event_liquidity_ind.size = 1

-- Parse: Quote Event Liquidity Ind
eurex_t7_eti_fbe_v5_0.quote_event_liquidity_ind.parse = TvbRange.uint

-- Display: Quote Event Liquidity Ind
eurex_t7_eti_fbe_v5_0.quote_event_liquidity_ind.display = function(value)
  if value == 1 then
    return "Quote Event Liquidity Ind: Added Liquidity (1)"
  end
  if value == 2 then
    return "Quote Event Liquidity Ind: Removed Liquidity (2)"
  end
  if value == 0xFF then
    return "Quote Event Liquidity Ind: No Value"
  end

  return "Quote Event Liquidity Ind: Unknown("..value..")"
end

-- Dissect: Quote Event Liquidity Ind
eurex_t7_eti_fbe_v5_0.quote_event_liquidity_ind.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.quote_event_liquidity_ind.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.quote_event_liquidity_ind.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.quote_event_liquidity_ind.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.quote_event_liquidity_ind, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Event Match Id

eurex_t7_eti_fbe_v5_0.quote_event_match_id = {}

-- Size: Quote Event Match Id
eurex_t7_eti_fbe_v5_0.quote_event_match_id.size = 4

-- Parse: Quote Event Match Id
eurex_t7_eti_fbe_v5_0.quote_event_match_id.parse = TvbRange.le_uint

-- Display: Quote Event Match Id
eurex_t7_eti_fbe_v5_0.quote_event_match_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Quote Event Match Id: No Value"
  end

  return "Quote Event Match Id: "..value
end

-- Dissect: Quote Event Match Id
eurex_t7_eti_fbe_v5_0.quote_event_match_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.quote_event_match_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.quote_event_match_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.quote_event_match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.quote_event_match_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Event Px

eurex_t7_eti_fbe_v5_0.quote_event_px = {}

-- Size: Quote Event Px
eurex_t7_eti_fbe_v5_0.quote_event_px.size = 8

-- Parse: Quote Event Px
eurex_t7_eti_fbe_v5_0.quote_event_px.parse = TvbRange.le_int64

-- Display: Quote Event Px
eurex_t7_eti_fbe_v5_0.quote_event_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Quote Event Px: No Value"
  end

  return "Quote Event Px: "..value
end

-- Translate: Quote Event Px
eurex_t7_eti_fbe_v5_0.quote_event_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Quote Event Px
eurex_t7_eti_fbe_v5_0.quote_event_px.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.quote_event_px.size
  local range = buffer(offset, length)
  local raw = eurex_t7_eti_fbe_v5_0.quote_event_px.parse(range)
  local value = eurex_t7_eti_fbe_v5_0.quote_event_px.translate(raw)
  local display = eurex_t7_eti_fbe_v5_0.quote_event_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.quote_event_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Event Qty

eurex_t7_eti_fbe_v5_0.quote_event_qty = {}

-- Size: Quote Event Qty
eurex_t7_eti_fbe_v5_0.quote_event_qty.size = 4

-- Parse: Quote Event Qty
eurex_t7_eti_fbe_v5_0.quote_event_qty.parse = TvbRange.le_int

-- Display: Quote Event Qty
eurex_t7_eti_fbe_v5_0.quote_event_qty.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Quote Event Qty: No Value"
  end

  return "Quote Event Qty: "..value
end

-- Dissect: Quote Event Qty
eurex_t7_eti_fbe_v5_0.quote_event_qty.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.quote_event_qty.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.quote_event_qty.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.quote_event_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.quote_event_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Event Reason

eurex_t7_eti_fbe_v5_0.quote_event_reason = {}

-- Size: Quote Event Reason
eurex_t7_eti_fbe_v5_0.quote_event_reason.size = 1

-- Parse: Quote Event Reason
eurex_t7_eti_fbe_v5_0.quote_event_reason.parse = TvbRange.uint

-- Display: Quote Event Reason
eurex_t7_eti_fbe_v5_0.quote_event_reason.display = function(value)
  if value == 14 then
    return "Quote Event Reason: Pending Cancellation Executed (14)"
  end
  if value == 15 then
    return "Quote Event Reason: Invalid Price (15)"
  end
  if value == 16 then
    return "Quote Event Reason: Cross Rejected (16)"
  end
  if value == 0xFF then
    return "Quote Event Reason: No Value"
  end

  return "Quote Event Reason: Unknown("..value..")"
end

-- Dissect: Quote Event Reason
eurex_t7_eti_fbe_v5_0.quote_event_reason.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.quote_event_reason.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.quote_event_reason.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.quote_event_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.quote_event_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Event Side

eurex_t7_eti_fbe_v5_0.quote_event_side = {}

-- Size: Quote Event Side
eurex_t7_eti_fbe_v5_0.quote_event_side.size = 1

-- Parse: Quote Event Side
eurex_t7_eti_fbe_v5_0.quote_event_side.parse = TvbRange.uint

-- Display: Quote Event Side
eurex_t7_eti_fbe_v5_0.quote_event_side.display = function(value)
  if value == 1 then
    return "Quote Event Side: Buy (1)"
  end
  if value == 2 then
    return "Quote Event Side: Sell (2)"
  end
  if value == 0xFF then
    return "Quote Event Side: No Value"
  end

  return "Quote Event Side: Unknown("..value..")"
end

-- Dissect: Quote Event Side
eurex_t7_eti_fbe_v5_0.quote_event_side.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.quote_event_side.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.quote_event_side.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.quote_event_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.quote_event_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Event Type

eurex_t7_eti_fbe_v5_0.quote_event_type = {}

-- Size: Quote Event Type
eurex_t7_eti_fbe_v5_0.quote_event_type.size = 1

-- Parse: Quote Event Type
eurex_t7_eti_fbe_v5_0.quote_event_type.parse = TvbRange.uint

-- Display: Quote Event Type
eurex_t7_eti_fbe_v5_0.quote_event_type.display = function(value)
  if value == 2 then
    return "Quote Event Type: Modified Quote Side (2)"
  end
  if value == 3 then
    return "Quote Event Type: Removed Quote Side (3)"
  end
  if value == 4 then
    return "Quote Event Type: Partially Filled (4)"
  end
  if value == 5 then
    return "Quote Event Type: Filled (5)"
  end
  if value == 0xFF then
    return "Quote Event Type: No Value"
  end

  return "Quote Event Type: Unknown("..value..")"
end

-- Dissect: Quote Event Type
eurex_t7_eti_fbe_v5_0.quote_event_type.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.quote_event_type.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.quote_event_type.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.quote_event_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.quote_event_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Id

eurex_t7_eti_fbe_v5_0.quote_id = {}

-- Size: Quote Id
eurex_t7_eti_fbe_v5_0.quote_id.size = 8

-- Parse: Quote Id
eurex_t7_eti_fbe_v5_0.quote_id.parse = TvbRange.le_uint64

-- Display: Quote Id
eurex_t7_eti_fbe_v5_0.quote_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Quote Id: No Value"
  end

  return "Quote Id: "..value
end

-- Dissect: Quote Id
eurex_t7_eti_fbe_v5_0.quote_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.quote_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.quote_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.quote_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.quote_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Msg Id

eurex_t7_eti_fbe_v5_0.quote_msg_id = {}

-- Size: Quote Msg Id
eurex_t7_eti_fbe_v5_0.quote_msg_id.size = 8

-- Parse: Quote Msg Id
eurex_t7_eti_fbe_v5_0.quote_msg_id.parse = TvbRange.le_uint64

-- Display: Quote Msg Id
eurex_t7_eti_fbe_v5_0.quote_msg_id.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Quote Msg Id: No Value"
  end

  return "Quote Msg Id: "..value
end

-- Dissect: Quote Msg Id
eurex_t7_eti_fbe_v5_0.quote_msg_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.quote_msg_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.quote_msg_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.quote_msg_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.quote_msg_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Response Id

eurex_t7_eti_fbe_v5_0.quote_response_id = {}

-- Size: Quote Response Id
eurex_t7_eti_fbe_v5_0.quote_response_id.size = 8

-- Parse: Quote Response Id
eurex_t7_eti_fbe_v5_0.quote_response_id.parse = TvbRange.le_uint64

-- Dissect: Quote Response Id
eurex_t7_eti_fbe_v5_0.quote_response_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.quote_response_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.quote_response_id.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eurex_t7_eti_fbe_v5_0.fields.quote_response_id
  if eurex_t7_eti_fbe_v5_0.timestamp_format == 3 then field = omi_eurex_t7_eti_fbe_v5_0.fields.quote_response_id_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Quote Response Id: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Size Type

eurex_t7_eti_fbe_v5_0.quote_size_type = {}

-- Size: Quote Size Type
eurex_t7_eti_fbe_v5_0.quote_size_type.size = 1

-- Parse: Quote Size Type
eurex_t7_eti_fbe_v5_0.quote_size_type.parse = TvbRange.uint

-- Display: Quote Size Type
eurex_t7_eti_fbe_v5_0.quote_size_type.display = function(value)
  if value == 1 then
    return "Quote Size Type: Total Size (1)"
  end
  if value == 2 then
    return "Quote Size Type: Open Size (2)"
  end
  if value == 0xFF then
    return "Quote Size Type: No Value"
  end

  return "Quote Size Type: Unknown("..value..")"
end

-- Dissect: Quote Size Type
eurex_t7_eti_fbe_v5_0.quote_size_type.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.quote_size_type.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.quote_size_type.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.quote_size_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.quote_size_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ref Appl Id

eurex_t7_eti_fbe_v5_0.ref_appl_id = {}

-- Size: Ref Appl Id
eurex_t7_eti_fbe_v5_0.ref_appl_id.size = 1

-- Parse: Ref Appl Id
eurex_t7_eti_fbe_v5_0.ref_appl_id.parse = TvbRange.uint

-- Display: Ref Appl Id
eurex_t7_eti_fbe_v5_0.ref_appl_id.display = function(value)
  if value == 1 then
    return "Ref Appl Id: Trade (1)"
  end
  if value == 2 then
    return "Ref Appl Id: News (2)"
  end
  if value == 3 then
    return "Ref Appl Id: Service Availability (3)"
  end
  if value == 4 then
    return "Ref Appl Id: Session Data (4)"
  end
  if value == 5 then
    return "Ref Appl Id: Listener Data (5)"
  end
  if value == 6 then
    return "Ref Appl Id: Risk Control (6)"
  end
  if value == 7 then
    return "Ref Appl Id: Tes Maintenance (7)"
  end
  if value == 8 then
    return "Ref Appl Id: Tes Trade (8)"
  end
  if value == 0xFF then
    return "Ref Appl Id: No Value"
  end

  return "Ref Appl Id: Unknown("..value..")"
end

-- Dissect: Ref Appl Id
eurex_t7_eti_fbe_v5_0.ref_appl_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.ref_appl_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.ref_appl_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.ref_appl_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.ref_appl_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ref Appl Last Msg Id

eurex_t7_eti_fbe_v5_0.ref_appl_last_msg_id = {}

-- Size: Ref Appl Last Msg Id
eurex_t7_eti_fbe_v5_0.ref_appl_last_msg_id.size = 16

-- Parse: Ref Appl Last Msg Id
eurex_t7_eti_fbe_v5_0.ref_appl_last_msg_id.parse = TvbRange.bytes

-- Display: Ref Appl Last Msg Id
eurex_t7_eti_fbe_v5_0.ref_appl_last_msg_id.display = function(value)
  -- Check if field has value
  if value == "00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00" then
    return "Ref Appl Last Msg Id: No Value"
  end

  return "Ref Appl Last Msg Id: "..value
end

-- Dissect: Ref Appl Last Msg Id
eurex_t7_eti_fbe_v5_0.ref_appl_last_msg_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.ref_appl_last_msg_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.ref_appl_last_msg_id.parse(range):tohex(false, " ")
  local display = eurex_t7_eti_fbe_v5_0.ref_appl_last_msg_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.ref_appl_last_msg_id, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ref Appl Last Seq Num

eurex_t7_eti_fbe_v5_0.ref_appl_last_seq_num = {}

-- Size: Ref Appl Last Seq Num
eurex_t7_eti_fbe_v5_0.ref_appl_last_seq_num.size = 8

-- Parse: Ref Appl Last Seq Num
eurex_t7_eti_fbe_v5_0.ref_appl_last_seq_num.parse = TvbRange.le_uint64

-- Display: Ref Appl Last Seq Num
eurex_t7_eti_fbe_v5_0.ref_appl_last_seq_num.display = function(value)
  -- Check if field has value
  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Ref Appl Last Seq Num: No Value"
  end

  return "Ref Appl Last Seq Num: "..value
end

-- Dissect: Ref Appl Last Seq Num
eurex_t7_eti_fbe_v5_0.ref_appl_last_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.ref_appl_last_seq_num.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.ref_appl_last_seq_num.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.ref_appl_last_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.ref_appl_last_seq_num, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ref Appl Sub Id

eurex_t7_eti_fbe_v5_0.ref_appl_sub_id = {}

-- Size: Ref Appl Sub Id
eurex_t7_eti_fbe_v5_0.ref_appl_sub_id.size = 4

-- Parse: Ref Appl Sub Id
eurex_t7_eti_fbe_v5_0.ref_appl_sub_id.parse = TvbRange.le_uint

-- Display: Ref Appl Sub Id
eurex_t7_eti_fbe_v5_0.ref_appl_sub_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Ref Appl Sub Id: No Value"
  end

  return "Ref Appl Sub Id: "..value
end

-- Dissect: Ref Appl Sub Id
eurex_t7_eti_fbe_v5_0.ref_appl_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.ref_appl_sub_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.ref_appl_sub_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.ref_appl_sub_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.ref_appl_sub_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Related Close Price

eurex_t7_eti_fbe_v5_0.related_close_price = {}

-- Size: Related Close Price
eurex_t7_eti_fbe_v5_0.related_close_price.size = 8

-- Parse: Related Close Price
eurex_t7_eti_fbe_v5_0.related_close_price.parse = TvbRange.le_int64

-- Display: Related Close Price
eurex_t7_eti_fbe_v5_0.related_close_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Related Close Price: No Value"
  end

  return "Related Close Price: "..value
end

-- Translate: Related Close Price
eurex_t7_eti_fbe_v5_0.related_close_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Related Close Price
eurex_t7_eti_fbe_v5_0.related_close_price.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.related_close_price.size
  local range = buffer(offset, length)
  local raw = eurex_t7_eti_fbe_v5_0.related_close_price.parse(range)
  local value = eurex_t7_eti_fbe_v5_0.related_close_price.translate(raw)
  local display = eurex_t7_eti_fbe_v5_0.related_close_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.related_close_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Related Market Segment Id

eurex_t7_eti_fbe_v5_0.related_market_segment_id = {}

-- Size: Related Market Segment Id
eurex_t7_eti_fbe_v5_0.related_market_segment_id.size = 4

-- Parse: Related Market Segment Id
eurex_t7_eti_fbe_v5_0.related_market_segment_id.parse = TvbRange.le_int

-- Display: Related Market Segment Id
eurex_t7_eti_fbe_v5_0.related_market_segment_id.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Related Market Segment Id: No Value"
  end

  return "Related Market Segment Id: "..value
end

-- Dissect: Related Market Segment Id
eurex_t7_eti_fbe_v5_0.related_market_segment_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.related_market_segment_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.related_market_segment_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.related_market_segment_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.related_market_segment_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Related Product Complex

eurex_t7_eti_fbe_v5_0.related_product_complex = {}

-- Size: Related Product Complex
eurex_t7_eti_fbe_v5_0.related_product_complex.size = 1

-- Parse: Related Product Complex
eurex_t7_eti_fbe_v5_0.related_product_complex.parse = TvbRange.uint

-- Display: Related Product Complex
eurex_t7_eti_fbe_v5_0.related_product_complex.display = function(value)
  if value == 2 then
    return "Related Product Complex: Standard Option Strategy (2)"
  end
  if value == 3 then
    return "Related Product Complex: Non Standard Option Strategy (3)"
  end
  if value == 4 then
    return "Related Product Complex: Volatility Strategy (4)"
  end
  if value == 5 then
    return "Related Product Complex: Futures Spread (5)"
  end
  if value == 6 then
    return "Related Product Complex: Inter Product Spread (6)"
  end
  if value == 7 then
    return "Related Product Complex: Standard Future Strategy (7)"
  end
  if value == 8 then
    return "Related Product Complex: Pack And Bundle (8)"
  end
  if value == 9 then
    return "Related Product Complex: Strip (9)"
  end
  if value == 0xFF then
    return "Related Product Complex: No Value"
  end

  return "Related Product Complex: Unknown("..value..")"
end

-- Dissect: Related Product Complex
eurex_t7_eti_fbe_v5_0.related_product_complex.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.related_product_complex.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.related_product_complex.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.related_product_complex.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.related_product_complex, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Related Security Id

eurex_t7_eti_fbe_v5_0.related_security_id = {}

-- Size: Related Security Id
eurex_t7_eti_fbe_v5_0.related_security_id.size = 8

-- Parse: Related Security Id
eurex_t7_eti_fbe_v5_0.related_security_id.parse = TvbRange.le_int64

-- Display: Related Security Id
eurex_t7_eti_fbe_v5_0.related_security_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Related Security Id: No Value"
  end

  return "Related Security Id: "..value
end

-- Dissect: Related Security Id
eurex_t7_eti_fbe_v5_0.related_security_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.related_security_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.related_security_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.related_security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.related_security_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Related Symbol

eurex_t7_eti_fbe_v5_0.related_symbol = {}

-- Size: Related Symbol
eurex_t7_eti_fbe_v5_0.related_symbol.size = 4

-- Parse: Related Symbol
eurex_t7_eti_fbe_v5_0.related_symbol.parse = TvbRange.le_int

-- Display: Related Symbol
eurex_t7_eti_fbe_v5_0.related_symbol.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Related Symbol: No Value"
  end

  return "Related Symbol: "..value
end

-- Dissect: Related Symbol
eurex_t7_eti_fbe_v5_0.related_symbol.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.related_symbol.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.related_symbol.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.related_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.related_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Related Trade Id

eurex_t7_eti_fbe_v5_0.related_trade_id = {}

-- Size: Related Trade Id
eurex_t7_eti_fbe_v5_0.related_trade_id.size = 4

-- Parse: Related Trade Id
eurex_t7_eti_fbe_v5_0.related_trade_id.parse = TvbRange.le_uint

-- Display: Related Trade Id
eurex_t7_eti_fbe_v5_0.related_trade_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Related Trade Id: No Value"
  end

  return "Related Trade Id: "..value
end

-- Dissect: Related Trade Id
eurex_t7_eti_fbe_v5_0.related_trade_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.related_trade_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.related_trade_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.related_trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.related_trade_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Related Trade Quantity

eurex_t7_eti_fbe_v5_0.related_trade_quantity = {}

-- Size: Related Trade Quantity
eurex_t7_eti_fbe_v5_0.related_trade_quantity.size = 4

-- Parse: Related Trade Quantity
eurex_t7_eti_fbe_v5_0.related_trade_quantity.parse = TvbRange.le_int

-- Display: Related Trade Quantity
eurex_t7_eti_fbe_v5_0.related_trade_quantity.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Related Trade Quantity: No Value"
  end

  return "Related Trade Quantity: "..value
end

-- Dissect: Related Trade Quantity
eurex_t7_eti_fbe_v5_0.related_trade_quantity.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.related_trade_quantity.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.related_trade_quantity.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.related_trade_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.related_trade_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Request Out

eurex_t7_eti_fbe_v5_0.request_out = {}

-- Size: Request Out
eurex_t7_eti_fbe_v5_0.request_out.size = 8

-- Parse: Request Out
eurex_t7_eti_fbe_v5_0.request_out.parse = TvbRange.le_uint64

-- Dissect: Request Out
eurex_t7_eti_fbe_v5_0.request_out.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.request_out.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.request_out.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eurex_t7_eti_fbe_v5_0.fields.request_out
  if eurex_t7_eti_fbe_v5_0.timestamp_format == 3 then field = omi_eurex_t7_eti_fbe_v5_0.fields.request_out_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Request Out: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Request Time

eurex_t7_eti_fbe_v5_0.request_time = {}

-- Size: Request Time
eurex_t7_eti_fbe_v5_0.request_time.size = 8

-- Parse: Request Time
eurex_t7_eti_fbe_v5_0.request_time.parse = TvbRange.le_uint64

-- Dissect: Request Time
eurex_t7_eti_fbe_v5_0.request_time.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.request_time.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.request_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eurex_t7_eti_fbe_v5_0.fields.request_time
  if eurex_t7_eti_fbe_v5_0.timestamp_format == 3 then field = omi_eurex_t7_eti_fbe_v5_0.fields.request_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Request Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requesting Party Clearing Firm

eurex_t7_eti_fbe_v5_0.requesting_party_clearing_firm = {}

-- Size: Requesting Party Clearing Firm
eurex_t7_eti_fbe_v5_0.requesting_party_clearing_firm.size = 9

-- Display: Requesting Party Clearing Firm
eurex_t7_eti_fbe_v5_0.requesting_party_clearing_firm.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Requesting Party Clearing Firm: No Value"
  end

  return "Requesting Party Clearing Firm: "..value
end

-- Dissect: Requesting Party Clearing Firm
eurex_t7_eti_fbe_v5_0.requesting_party_clearing_firm.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.requesting_party_clearing_firm.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.requesting_party_clearing_firm.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Requesting Party Clearing Firm: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.requesting_party_clearing_firm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requesting Party Entering Firm

eurex_t7_eti_fbe_v5_0.requesting_party_entering_firm = {}

-- Size: Requesting Party Entering Firm
eurex_t7_eti_fbe_v5_0.requesting_party_entering_firm.size = 9

-- Display: Requesting Party Entering Firm
eurex_t7_eti_fbe_v5_0.requesting_party_entering_firm.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Requesting Party Entering Firm: No Value"
  end

  return "Requesting Party Entering Firm: "..value
end

-- Dissect: Requesting Party Entering Firm
eurex_t7_eti_fbe_v5_0.requesting_party_entering_firm.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.requesting_party_entering_firm.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.requesting_party_entering_firm.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Requesting Party Entering Firm: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.requesting_party_entering_firm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requesting Party Id Entering Firm

eurex_t7_eti_fbe_v5_0.requesting_party_id_entering_firm = {}

-- Size: Requesting Party Id Entering Firm
eurex_t7_eti_fbe_v5_0.requesting_party_id_entering_firm.size = 1

-- Parse: Requesting Party Id Entering Firm
eurex_t7_eti_fbe_v5_0.requesting_party_id_entering_firm.parse = TvbRange.uint

-- Display: Requesting Party Id Entering Firm
eurex_t7_eti_fbe_v5_0.requesting_party_id_entering_firm.display = function(value)
  if value == 1 then
    return "Requesting Party Id Entering Firm: Participant (1)"
  end
  if value == 2 then
    return "Requesting Party Id Entering Firm: Market Supervision (2)"
  end
  if value == 0xFF then
    return "Requesting Party Id Entering Firm: No Value"
  end

  return "Requesting Party Id Entering Firm: Unknown("..value..")"
end

-- Dissect: Requesting Party Id Entering Firm
eurex_t7_eti_fbe_v5_0.requesting_party_id_entering_firm.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.requesting_party_id_entering_firm.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.requesting_party_id_entering_firm.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.requesting_party_id_entering_firm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.requesting_party_id_entering_firm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requesting Party Id Executing System

eurex_t7_eti_fbe_v5_0.requesting_party_id_executing_system = {}

-- Size: Requesting Party Id Executing System
eurex_t7_eti_fbe_v5_0.requesting_party_id_executing_system.size = 4

-- Parse: Requesting Party Id Executing System
eurex_t7_eti_fbe_v5_0.requesting_party_id_executing_system.parse = TvbRange.le_uint

-- Display: Requesting Party Id Executing System
eurex_t7_eti_fbe_v5_0.requesting_party_id_executing_system.display = function(value)
  if value == 1 then
    return "Requesting Party Id Executing System: Eurex Clearing (1)"
  end
  if value == 2 then
    return "Requesting Party Id Executing System: T 7 (2)"
  end
  if value == 0xFFFFFFFF then
    return "Requesting Party Id Executing System: No Value"
  end

  return "Requesting Party Id Executing System: Unknown("..value..")"
end

-- Dissect: Requesting Party Id Executing System
eurex_t7_eti_fbe_v5_0.requesting_party_id_executing_system.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.requesting_party_id_executing_system.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.requesting_party_id_executing_system.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.requesting_party_id_executing_system.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.requesting_party_id_executing_system, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requesting Party Id Executing Trader

eurex_t7_eti_fbe_v5_0.requesting_party_id_executing_trader = {}

-- Size: Requesting Party Id Executing Trader
eurex_t7_eti_fbe_v5_0.requesting_party_id_executing_trader.size = 4

-- Parse: Requesting Party Id Executing Trader
eurex_t7_eti_fbe_v5_0.requesting_party_id_executing_trader.parse = TvbRange.le_uint

-- Display: Requesting Party Id Executing Trader
eurex_t7_eti_fbe_v5_0.requesting_party_id_executing_trader.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Requesting Party Id Executing Trader: No Value"
  end

  return "Requesting Party Id Executing Trader: "..value
end

-- Dissect: Requesting Party Id Executing Trader
eurex_t7_eti_fbe_v5_0.requesting_party_id_executing_trader.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.requesting_party_id_executing_trader.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.requesting_party_id_executing_trader.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.requesting_party_id_executing_trader.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.requesting_party_id_executing_trader, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Response In

eurex_t7_eti_fbe_v5_0.response_in = {}

-- Size: Response In
eurex_t7_eti_fbe_v5_0.response_in.size = 8

-- Parse: Response In
eurex_t7_eti_fbe_v5_0.response_in.parse = TvbRange.le_uint64

-- Dissect: Response In
eurex_t7_eti_fbe_v5_0.response_in.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.response_in.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.response_in.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eurex_t7_eti_fbe_v5_0.fields.response_in
  if eurex_t7_eti_fbe_v5_0.timestamp_format == 3 then field = omi_eurex_t7_eti_fbe_v5_0.fields.response_in_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Response In: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Risk Limit Action

eurex_t7_eti_fbe_v5_0.risk_limit_action = {}

-- Size: Risk Limit Action
eurex_t7_eti_fbe_v5_0.risk_limit_action.size = 1

-- Parse: Risk Limit Action
eurex_t7_eti_fbe_v5_0.risk_limit_action.parse = TvbRange.uint

-- Display: Risk Limit Action
eurex_t7_eti_fbe_v5_0.risk_limit_action.display = function(value)
  if value == 4 then
    return "Risk Limit Action: Warning (4)"
  end
  if value == 0 then
    return "Risk Limit Action: Queue Inbound (0)"
  end
  if value == 2 then
    return "Risk Limit Action: Reject (2)"
  end
  if value == 0xFF then
    return "Risk Limit Action: No Value"
  end

  return "Risk Limit Action: Unknown("..value..")"
end

-- Dissect: Risk Limit Action
eurex_t7_eti_fbe_v5_0.risk_limit_action.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.risk_limit_action.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.risk_limit_action.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.risk_limit_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.risk_limit_action, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Root Party Clearing Firm

eurex_t7_eti_fbe_v5_0.root_party_clearing_firm = {}

-- Size: Root Party Clearing Firm
eurex_t7_eti_fbe_v5_0.root_party_clearing_firm.size = 5

-- Display: Root Party Clearing Firm
eurex_t7_eti_fbe_v5_0.root_party_clearing_firm.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Root Party Clearing Firm: No Value"
  end

  return "Root Party Clearing Firm: "..value
end

-- Dissect: Root Party Clearing Firm
eurex_t7_eti_fbe_v5_0.root_party_clearing_firm.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.root_party_clearing_firm.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.root_party_clearing_firm.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Root Party Clearing Firm: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.root_party_clearing_firm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Root Party Clearing Organization

eurex_t7_eti_fbe_v5_0.root_party_clearing_organization = {}

-- Size: Root Party Clearing Organization
eurex_t7_eti_fbe_v5_0.root_party_clearing_organization.size = 4

-- Display: Root Party Clearing Organization
eurex_t7_eti_fbe_v5_0.root_party_clearing_organization.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Root Party Clearing Organization: No Value"
  end

  return "Root Party Clearing Organization: "..value
end

-- Dissect: Root Party Clearing Organization
eurex_t7_eti_fbe_v5_0.root_party_clearing_organization.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.root_party_clearing_organization.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.root_party_clearing_organization.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Root Party Clearing Organization: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.root_party_clearing_organization, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Root Party Executing Firm

eurex_t7_eti_fbe_v5_0.root_party_executing_firm = {}

-- Size: Root Party Executing Firm
eurex_t7_eti_fbe_v5_0.root_party_executing_firm.size = 5

-- Display: Root Party Executing Firm
eurex_t7_eti_fbe_v5_0.root_party_executing_firm.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Root Party Executing Firm: No Value"
  end

  return "Root Party Executing Firm: "..value
end

-- Dissect: Root Party Executing Firm
eurex_t7_eti_fbe_v5_0.root_party_executing_firm.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.root_party_executing_firm.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.root_party_executing_firm.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Root Party Executing Firm: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.root_party_executing_firm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Root Party Executing Trader

eurex_t7_eti_fbe_v5_0.root_party_executing_trader = {}

-- Size: Root Party Executing Trader
eurex_t7_eti_fbe_v5_0.root_party_executing_trader.size = 6

-- Display: Root Party Executing Trader
eurex_t7_eti_fbe_v5_0.root_party_executing_trader.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Root Party Executing Trader: No Value"
  end

  return "Root Party Executing Trader: "..value
end

-- Dissect: Root Party Executing Trader
eurex_t7_eti_fbe_v5_0.root_party_executing_trader.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.root_party_executing_trader.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.root_party_executing_trader.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Root Party Executing Trader: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.root_party_executing_trader, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Root Party Id Beneficiary

eurex_t7_eti_fbe_v5_0.root_party_id_beneficiary = {}

-- Size: Root Party Id Beneficiary
eurex_t7_eti_fbe_v5_0.root_party_id_beneficiary.size = 9

-- Display: Root Party Id Beneficiary
eurex_t7_eti_fbe_v5_0.root_party_id_beneficiary.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Root Party Id Beneficiary: No Value"
  end

  return "Root Party Id Beneficiary: "..value
end

-- Dissect: Root Party Id Beneficiary
eurex_t7_eti_fbe_v5_0.root_party_id_beneficiary.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.root_party_id_beneficiary.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.root_party_id_beneficiary.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Root Party Id Beneficiary: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.root_party_id_beneficiary, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Root Party Id Clearing Unit

eurex_t7_eti_fbe_v5_0.root_party_id_clearing_unit = {}

-- Size: Root Party Id Clearing Unit
eurex_t7_eti_fbe_v5_0.root_party_id_clearing_unit.size = 4

-- Parse: Root Party Id Clearing Unit
eurex_t7_eti_fbe_v5_0.root_party_id_clearing_unit.parse = TvbRange.le_uint

-- Display: Root Party Id Clearing Unit
eurex_t7_eti_fbe_v5_0.root_party_id_clearing_unit.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Root Party Id Clearing Unit: No Value"
  end

  return "Root Party Id Clearing Unit: "..value
end

-- Dissect: Root Party Id Clearing Unit
eurex_t7_eti_fbe_v5_0.root_party_id_clearing_unit.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.root_party_id_clearing_unit.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.root_party_id_clearing_unit.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.root_party_id_clearing_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.root_party_id_clearing_unit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Root Party Id Executing Trader

eurex_t7_eti_fbe_v5_0.root_party_id_executing_trader = {}

-- Size: Root Party Id Executing Trader
eurex_t7_eti_fbe_v5_0.root_party_id_executing_trader.size = 4

-- Parse: Root Party Id Executing Trader
eurex_t7_eti_fbe_v5_0.root_party_id_executing_trader.parse = TvbRange.le_uint

-- Display: Root Party Id Executing Trader
eurex_t7_eti_fbe_v5_0.root_party_id_executing_trader.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Root Party Id Executing Trader: No Value"
  end

  return "Root Party Id Executing Trader: "..value
end

-- Dissect: Root Party Id Executing Trader
eurex_t7_eti_fbe_v5_0.root_party_id_executing_trader.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.root_party_id_executing_trader.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.root_party_id_executing_trader.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.root_party_id_executing_trader.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.root_party_id_executing_trader, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Root Party Id Executing Unit

eurex_t7_eti_fbe_v5_0.root_party_id_executing_unit = {}

-- Size: Root Party Id Executing Unit
eurex_t7_eti_fbe_v5_0.root_party_id_executing_unit.size = 4

-- Parse: Root Party Id Executing Unit
eurex_t7_eti_fbe_v5_0.root_party_id_executing_unit.parse = TvbRange.le_uint

-- Display: Root Party Id Executing Unit
eurex_t7_eti_fbe_v5_0.root_party_id_executing_unit.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Root Party Id Executing Unit: No Value"
  end

  return "Root Party Id Executing Unit: "..value
end

-- Dissect: Root Party Id Executing Unit
eurex_t7_eti_fbe_v5_0.root_party_id_executing_unit.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.root_party_id_executing_unit.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.root_party_id_executing_unit.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.root_party_id_executing_unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.root_party_id_executing_unit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Root Party Id Order Origination Firm

eurex_t7_eti_fbe_v5_0.root_party_id_order_origination_firm = {}

-- Size: Root Party Id Order Origination Firm
eurex_t7_eti_fbe_v5_0.root_party_id_order_origination_firm.size = 7

-- Display: Root Party Id Order Origination Firm
eurex_t7_eti_fbe_v5_0.root_party_id_order_origination_firm.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Root Party Id Order Origination Firm: No Value"
  end

  return "Root Party Id Order Origination Firm: "..value
end

-- Dissect: Root Party Id Order Origination Firm
eurex_t7_eti_fbe_v5_0.root_party_id_order_origination_firm.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.root_party_id_order_origination_firm.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.root_party_id_order_origination_firm.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Root Party Id Order Origination Firm: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.root_party_id_order_origination_firm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Root Party Id Position Account

eurex_t7_eti_fbe_v5_0.root_party_id_position_account = {}

-- Size: Root Party Id Position Account
eurex_t7_eti_fbe_v5_0.root_party_id_position_account.size = 32

-- Display: Root Party Id Position Account
eurex_t7_eti_fbe_v5_0.root_party_id_position_account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Root Party Id Position Account: No Value"
  end

  return "Root Party Id Position Account: "..value
end

-- Dissect: Root Party Id Position Account
eurex_t7_eti_fbe_v5_0.root_party_id_position_account.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.root_party_id_position_account.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.root_party_id_position_account.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Root Party Id Position Account: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.root_party_id_position_account, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Root Party Id Session Id

eurex_t7_eti_fbe_v5_0.root_party_id_session_id = {}

-- Size: Root Party Id Session Id
eurex_t7_eti_fbe_v5_0.root_party_id_session_id.size = 4

-- Parse: Root Party Id Session Id
eurex_t7_eti_fbe_v5_0.root_party_id_session_id.parse = TvbRange.le_uint

-- Display: Root Party Id Session Id
eurex_t7_eti_fbe_v5_0.root_party_id_session_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Root Party Id Session Id: No Value"
  end

  return "Root Party Id Session Id: "..value
end

-- Dissect: Root Party Id Session Id
eurex_t7_eti_fbe_v5_0.root_party_id_session_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.root_party_id_session_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.root_party_id_session_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.root_party_id_session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.root_party_id_session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Root Party Id Take Up Trading Firm

eurex_t7_eti_fbe_v5_0.root_party_id_take_up_trading_firm = {}

-- Size: Root Party Id Take Up Trading Firm
eurex_t7_eti_fbe_v5_0.root_party_id_take_up_trading_firm.size = 5

-- Display: Root Party Id Take Up Trading Firm
eurex_t7_eti_fbe_v5_0.root_party_id_take_up_trading_firm.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Root Party Id Take Up Trading Firm: No Value"
  end

  return "Root Party Id Take Up Trading Firm: "..value
end

-- Dissect: Root Party Id Take Up Trading Firm
eurex_t7_eti_fbe_v5_0.root_party_id_take_up_trading_firm.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.root_party_id_take_up_trading_firm.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.root_party_id_take_up_trading_firm.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Root Party Id Take Up Trading Firm: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.root_party_id_take_up_trading_firm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Secondary Gateway Id

eurex_t7_eti_fbe_v5_0.secondary_gateway_id = {}

-- Size: Secondary Gateway Id
eurex_t7_eti_fbe_v5_0.secondary_gateway_id.size = 4

-- Parse: Secondary Gateway Id
eurex_t7_eti_fbe_v5_0.secondary_gateway_id.parse = TvbRange.le_uint

-- Display: Secondary Gateway Id
eurex_t7_eti_fbe_v5_0.secondary_gateway_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Secondary Gateway Id: No Value"
  end

  return "Secondary Gateway Id: "..value
end

-- Dissect: Secondary Gateway Id
eurex_t7_eti_fbe_v5_0.secondary_gateway_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.secondary_gateway_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.secondary_gateway_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.secondary_gateway_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.secondary_gateway_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Secondary Gateway Sub Id

eurex_t7_eti_fbe_v5_0.secondary_gateway_sub_id = {}

-- Size: Secondary Gateway Sub Id
eurex_t7_eti_fbe_v5_0.secondary_gateway_sub_id.size = 4

-- Parse: Secondary Gateway Sub Id
eurex_t7_eti_fbe_v5_0.secondary_gateway_sub_id.parse = TvbRange.le_uint

-- Display: Secondary Gateway Sub Id
eurex_t7_eti_fbe_v5_0.secondary_gateway_sub_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Secondary Gateway Sub Id: No Value"
  end

  return "Secondary Gateway Sub Id: "..value
end

-- Dissect: Secondary Gateway Sub Id
eurex_t7_eti_fbe_v5_0.secondary_gateway_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.secondary_gateway_sub_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.secondary_gateway_sub_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.secondary_gateway_sub_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.secondary_gateway_sub_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Id

eurex_t7_eti_fbe_v5_0.security_id = {}

-- Size: Security Id
eurex_t7_eti_fbe_v5_0.security_id.size = 8

-- Parse: Security Id
eurex_t7_eti_fbe_v5_0.security_id.parse = TvbRange.le_int64

-- Display: Security Id
eurex_t7_eti_fbe_v5_0.security_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Security Id: No Value"
  end

  return "Security Id: "..value
end

-- Dissect: Security Id
eurex_t7_eti_fbe_v5_0.security_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.security_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.security_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.security_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Response Id

eurex_t7_eti_fbe_v5_0.security_response_id = {}

-- Size: Security Response Id
eurex_t7_eti_fbe_v5_0.security_response_id.size = 8

-- Parse: Security Response Id
eurex_t7_eti_fbe_v5_0.security_response_id.parse = TvbRange.le_uint64

-- Dissect: Security Response Id
eurex_t7_eti_fbe_v5_0.security_response_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.security_response_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.security_response_id.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eurex_t7_eti_fbe_v5_0.fields.security_response_id
  if eurex_t7_eti_fbe_v5_0.timestamp_format == 3 then field = omi_eurex_t7_eti_fbe_v5_0.fields.security_response_id_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Security Response Id: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Security Sub Type

eurex_t7_eti_fbe_v5_0.security_sub_type = {}

-- Size: Security Sub Type
eurex_t7_eti_fbe_v5_0.security_sub_type.size = 4

-- Parse: Security Sub Type
eurex_t7_eti_fbe_v5_0.security_sub_type.parse = TvbRange.le_int

-- Display: Security Sub Type
eurex_t7_eti_fbe_v5_0.security_sub_type.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Security Sub Type: No Value"
  end

  return "Security Sub Type: "..value
end

-- Dissect: Security Sub Type
eurex_t7_eti_fbe_v5_0.security_sub_type.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.security_sub_type.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.security_sub_type.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.security_sub_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.security_sub_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sender Sub Id

eurex_t7_eti_fbe_v5_0.sender_sub_id = {}

-- Size: Sender Sub Id
eurex_t7_eti_fbe_v5_0.sender_sub_id.size = 4

-- Parse: Sender Sub Id
eurex_t7_eti_fbe_v5_0.sender_sub_id.parse = TvbRange.le_uint

-- Display: Sender Sub Id
eurex_t7_eti_fbe_v5_0.sender_sub_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Sender Sub Id: No Value"
  end

  return "Sender Sub Id: "..value
end

-- Dissect: Sender Sub Id
eurex_t7_eti_fbe_v5_0.sender_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.sender_sub_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.sender_sub_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.sender_sub_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.sender_sub_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sending Time

eurex_t7_eti_fbe_v5_0.sending_time = {}

-- Size: Sending Time
eurex_t7_eti_fbe_v5_0.sending_time.size = 8

-- Parse: Sending Time
eurex_t7_eti_fbe_v5_0.sending_time.parse = TvbRange.le_uint64

-- Dissect: Sending Time
eurex_t7_eti_fbe_v5_0.sending_time.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.sending_time.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.sending_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eurex_t7_eti_fbe_v5_0.fields.sending_time
  if eurex_t7_eti_fbe_v5_0.timestamp_format == 3 then field = omi_eurex_t7_eti_fbe_v5_0.fields.sending_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Sending Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Instance Id

eurex_t7_eti_fbe_v5_0.session_instance_id = {}

-- Size: Session Instance Id
eurex_t7_eti_fbe_v5_0.session_instance_id.size = 4

-- Parse: Session Instance Id
eurex_t7_eti_fbe_v5_0.session_instance_id.parse = TvbRange.le_uint

-- Display: Session Instance Id
eurex_t7_eti_fbe_v5_0.session_instance_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Session Instance Id: No Value"
  end

  return "Session Instance Id: "..value
end

-- Dissect: Session Instance Id
eurex_t7_eti_fbe_v5_0.session_instance_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.session_instance_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.session_instance_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.session_instance_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.session_instance_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Mode

eurex_t7_eti_fbe_v5_0.session_mode = {}

-- Size: Session Mode
eurex_t7_eti_fbe_v5_0.session_mode.size = 1

-- Parse: Session Mode
eurex_t7_eti_fbe_v5_0.session_mode.parse = TvbRange.uint

-- Display: Session Mode
eurex_t7_eti_fbe_v5_0.session_mode.display = function(value)
  if value == 1 then
    return "Session Mode: Hf (1)"
  end
  if value == 2 then
    return "Session Mode: Lf (2)"
  end
  if value == 3 then
    return "Session Mode: Gui (3)"
  end
  if value == 0xFF then
    return "Session Mode: No Value"
  end

  return "Session Mode: Unknown("..value..")"
end

-- Dissect: Session Mode
eurex_t7_eti_fbe_v5_0.session_mode.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.session_mode.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.session_mode.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.session_mode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.session_mode, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Reject Reason

eurex_t7_eti_fbe_v5_0.session_reject_reason = {}

-- Size: Session Reject Reason
eurex_t7_eti_fbe_v5_0.session_reject_reason.size = 4

-- Parse: Session Reject Reason
eurex_t7_eti_fbe_v5_0.session_reject_reason.parse = TvbRange.le_uint

-- Display: Session Reject Reason
eurex_t7_eti_fbe_v5_0.session_reject_reason.display = function(value)
  if value == 1 then
    return "Session Reject Reason: Required Tag Missing (1)"
  end
  if value == 5 then
    return "Session Reject Reason: Value Is Incorrect (5)"
  end
  if value == 7 then
    return "Session Reject Reason: Decryption Problem (7)"
  end
  if value == 11 then
    return "Session Reject Reason: Invalid Msg Id (11)"
  end
  if value == 16 then
    return "Session Reject Reason: Incorrect Num In Group Count (16)"
  end
  if value == 99 then
    return "Session Reject Reason: Other (99)"
  end
  if value == 100 then
    return "Session Reject Reason: Throttle Limit Exceeded (100)"
  end
  if value == 101 then
    return "Session Reject Reason: Exposure Limit Exceeded (101)"
  end
  if value == 102 then
    return "Session Reject Reason: Service Temporarily Not Available (102)"
  end
  if value == 103 then
    return "Session Reject Reason: Service Not Available (103)"
  end
  if value == 104 then
    return "Session Reject Reason: Result Of Transaction Unknown (104)"
  end
  if value == 105 then
    return "Session Reject Reason: Outbound Conversion Error (105)"
  end
  if value == 152 then
    return "Session Reject Reason: Heartbeat Violation (152)"
  end
  if value == 200 then
    return "Session Reject Reason: Internal Technical Error (200)"
  end
  if value == 210 then
    return "Session Reject Reason: Validation Error (210)"
  end
  if value == 211 then
    return "Session Reject Reason: User Already Logged In (211)"
  end
  if value == 214 then
    return "Session Reject Reason: Session Gateway Assignment Expired (214)"
  end
  if value == 215 then
    return "Session Reject Reason: Gateway Not Reserved To Session (215)"
  end
  if value == 10000 then
    return "Session Reject Reason: Order Not Found (10000)"
  end
  if value == 10001 then
    return "Session Reject Reason: Price Not Reasonable (10001)"
  end
  if value == 10002 then
    return "Session Reject Reason: Client Order Id Not Unique (10002)"
  end
  if value == 10003 then
    return "Session Reject Reason: Quote Activation In Progress (10003)"
  end
  if value == 10004 then
    return "Session Reject Reason: Bu Book Order Limit Exceeded (10004)"
  end
  if value == 10005 then
    return "Session Reject Reason: Session Book Order Limit Exceeded (10005)"
  end
  if value == 10006 then
    return "Session Reject Reason: Stop Bid Price Not Reasonable (10006)"
  end
  if value == 10007 then
    return "Session Reject Reason: Stop Ask Price Not Reasonable (10007)"
  end
  if value == 10008 then
    return "Session Reject Reason: Order Not Executable Within Validity (10008)"
  end
  if value == 10009 then
    return "Session Reject Reason: Invalid Trading Restriction For Instrument State (10009)"
  end
  if value == 10010 then
    return "Session Reject Reason: Create Ci Throttle Exceeded (10010)"
  end
  if value == 10011 then
    return "Session Reject Reason: Transaction Not Allowed In Current State (10011)"
  end
  if value == 0xFFFFFFFF then
    return "Session Reject Reason: No Value"
  end

  return "Session Reject Reason: Unknown("..value..")"
end

-- Dissect: Session Reject Reason
eurex_t7_eti_fbe_v5_0.session_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.session_reject_reason.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.session_reject_reason.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.session_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.session_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Status

eurex_t7_eti_fbe_v5_0.session_status = {}

-- Size: Session Status
eurex_t7_eti_fbe_v5_0.session_status.size = 1

-- Parse: Session Status
eurex_t7_eti_fbe_v5_0.session_status.parse = TvbRange.uint

-- Display: Session Status
eurex_t7_eti_fbe_v5_0.session_status.display = function(value)
  if value == 0 then
    return "Session Status: Active (0)"
  end
  if value == 4 then
    return "Session Status: Logout (4)"
  end
  if value == 0xFF then
    return "Session Status: No Value"
  end

  return "Session Status: Unknown("..value..")"
end

-- Dissect: Session Status
eurex_t7_eti_fbe_v5_0.session_status.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.session_status.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.session_status.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.session_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.session_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Sub Mode

eurex_t7_eti_fbe_v5_0.session_sub_mode = {}

-- Size: Session Sub Mode
eurex_t7_eti_fbe_v5_0.session_sub_mode.size = 1

-- Parse: Session Sub Mode
eurex_t7_eti_fbe_v5_0.session_sub_mode.parse = TvbRange.uint

-- Display: Session Sub Mode
eurex_t7_eti_fbe_v5_0.session_sub_mode.display = function(value)
  if value == 0 then
    return "Session Sub Mode: Regular Trading Session (0)"
  end
  if value == 1 then
    return "Session Sub Mode: Fix Trading Session (1)"
  end
  if value == 2 then
    return "Session Sub Mode: Regular Back Office Session (2)"
  end
  if value == 0xFF then
    return "Session Sub Mode: No Value"
  end

  return "Session Sub Mode: Unknown("..value..")"
end

-- Dissect: Session Sub Mode
eurex_t7_eti_fbe_v5_0.session_sub_mode.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.session_sub_mode.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.session_sub_mode.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.session_sub_mode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.session_sub_mode, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settl Method

eurex_t7_eti_fbe_v5_0.settl_method = {}

-- Size: Settl Method
eurex_t7_eti_fbe_v5_0.settl_method.size = 1

-- Display: Settl Method
eurex_t7_eti_fbe_v5_0.settl_method.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Settl Method: No Value"
  end

  if value == "C" then
    return "Settl Method: Cash Settlement (C)"
  end
  if value == "P" then
    return "Settl Method: Physical Settlement (P)"
  end

  return "Settl Method: Unknown("..value..")"
end

-- Dissect: Settl Method
eurex_t7_eti_fbe_v5_0.settl_method.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.settl_method.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = eurex_t7_eti_fbe_v5_0.settl_method.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.settl_method, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side

eurex_t7_eti_fbe_v5_0.side = {}

-- Size: Side
eurex_t7_eti_fbe_v5_0.side.size = 1

-- Parse: Side
eurex_t7_eti_fbe_v5_0.side.parse = TvbRange.uint

-- Display: Side
eurex_t7_eti_fbe_v5_0.side.display = function(value)
  if value == 1 then
    return "Side: Buy (1)"
  end
  if value == 2 then
    return "Side: Sell (2)"
  end
  if value == 0xFF then
    return "Side: No Value"
  end

  return "Side: Unknown("..value..")"
end

-- Dissect: Side
eurex_t7_eti_fbe_v5_0.side.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.side.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.side.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side Last Px

eurex_t7_eti_fbe_v5_0.side_last_px = {}

-- Size: Side Last Px
eurex_t7_eti_fbe_v5_0.side_last_px.size = 8

-- Parse: Side Last Px
eurex_t7_eti_fbe_v5_0.side_last_px.parse = TvbRange.le_int64

-- Display: Side Last Px
eurex_t7_eti_fbe_v5_0.side_last_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Side Last Px: No Value"
  end

  return "Side Last Px: "..value
end

-- Translate: Side Last Px
eurex_t7_eti_fbe_v5_0.side_last_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Side Last Px
eurex_t7_eti_fbe_v5_0.side_last_px.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.side_last_px.size
  local range = buffer(offset, length)
  local raw = eurex_t7_eti_fbe_v5_0.side_last_px.parse(range)
  local value = eurex_t7_eti_fbe_v5_0.side_last_px.translate(raw)
  local display = eurex_t7_eti_fbe_v5_0.side_last_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.side_last_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side Last Qty

eurex_t7_eti_fbe_v5_0.side_last_qty = {}

-- Size: Side Last Qty
eurex_t7_eti_fbe_v5_0.side_last_qty.size = 4

-- Parse: Side Last Qty
eurex_t7_eti_fbe_v5_0.side_last_qty.parse = TvbRange.le_int

-- Display: Side Last Qty
eurex_t7_eti_fbe_v5_0.side_last_qty.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Side Last Qty: No Value"
  end

  return "Side Last Qty: "..value
end

-- Dissect: Side Last Qty
eurex_t7_eti_fbe_v5_0.side_last_qty.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.side_last_qty.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.side_last_qty.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.side_last_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.side_last_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side Liquidity Ind

eurex_t7_eti_fbe_v5_0.side_liquidity_ind = {}

-- Size: Side Liquidity Ind
eurex_t7_eti_fbe_v5_0.side_liquidity_ind.size = 1

-- Parse: Side Liquidity Ind
eurex_t7_eti_fbe_v5_0.side_liquidity_ind.parse = TvbRange.uint

-- Display: Side Liquidity Ind
eurex_t7_eti_fbe_v5_0.side_liquidity_ind.display = function(value)
  if value == 1 then
    return "Side Liquidity Ind: Added Liquidity (1)"
  end
  if value == 2 then
    return "Side Liquidity Ind: Removed Liquidity (2)"
  end
  if value == 4 then
    return "Side Liquidity Ind: None (4)"
  end
  if value == 0xFF then
    return "Side Liquidity Ind: No Value"
  end

  return "Side Liquidity Ind: Unknown("..value..")"
end

-- Dissect: Side Liquidity Ind
eurex_t7_eti_fbe_v5_0.side_liquidity_ind.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.side_liquidity_ind.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.side_liquidity_ind.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.side_liquidity_ind.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.side_liquidity_ind, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side Trade Id

eurex_t7_eti_fbe_v5_0.side_trade_id = {}

-- Size: Side Trade Id
eurex_t7_eti_fbe_v5_0.side_trade_id.size = 4

-- Parse: Side Trade Id
eurex_t7_eti_fbe_v5_0.side_trade_id.parse = TvbRange.le_uint

-- Display: Side Trade Id
eurex_t7_eti_fbe_v5_0.side_trade_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Side Trade Id: No Value"
  end

  return "Side Trade Id: "..value
end

-- Dissect: Side Trade Id
eurex_t7_eti_fbe_v5_0.side_trade_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.side_trade_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.side_trade_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.side_trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.side_trade_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Simple Security Id

eurex_t7_eti_fbe_v5_0.simple_security_id = {}

-- Size: Simple Security Id
eurex_t7_eti_fbe_v5_0.simple_security_id.size = 4

-- Parse: Simple Security Id
eurex_t7_eti_fbe_v5_0.simple_security_id.parse = TvbRange.le_uint

-- Display: Simple Security Id
eurex_t7_eti_fbe_v5_0.simple_security_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Simple Security Id: No Value"
  end

  return "Simple Security Id: "..value
end

-- Dissect: Simple Security Id
eurex_t7_eti_fbe_v5_0.simple_security_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.simple_security_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.simple_security_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.simple_security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.simple_security_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Skip Validations

eurex_t7_eti_fbe_v5_0.skip_validations = {}

-- Size: Skip Validations
eurex_t7_eti_fbe_v5_0.skip_validations.size = 1

-- Parse: Skip Validations
eurex_t7_eti_fbe_v5_0.skip_validations.parse = TvbRange.uint

-- Display: Skip Validations
eurex_t7_eti_fbe_v5_0.skip_validations.display = function(value)
  if value == 0 then
    return "Skip Validations: False (0)"
  end
  if value == 1 then
    return "Skip Validations: True (1)"
  end
  if value == 0xFF then
    return "Skip Validations: No Value"
  end

  return "Skip Validations: Unknown("..value..")"
end

-- Dissect: Skip Validations
eurex_t7_eti_fbe_v5_0.skip_validations.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.skip_validations.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.skip_validations.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.skip_validations.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.skip_validations, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stop Px

eurex_t7_eti_fbe_v5_0.stop_px = {}

-- Size: Stop Px
eurex_t7_eti_fbe_v5_0.stop_px.size = 8

-- Parse: Stop Px
eurex_t7_eti_fbe_v5_0.stop_px.parse = TvbRange.le_int64

-- Display: Stop Px
eurex_t7_eti_fbe_v5_0.stop_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Stop Px: No Value"
  end

  return "Stop Px: "..value
end

-- Translate: Stop Px
eurex_t7_eti_fbe_v5_0.stop_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Stop Px
eurex_t7_eti_fbe_v5_0.stop_px.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.stop_px.size
  local range = buffer(offset, length)
  local raw = eurex_t7_eti_fbe_v5_0.stop_px.parse(range)
  local value = eurex_t7_eti_fbe_v5_0.stop_px.translate(raw)
  local display = eurex_t7_eti_fbe_v5_0.stop_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.stop_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strategy Link Id

eurex_t7_eti_fbe_v5_0.strategy_link_id = {}

-- Size: Strategy Link Id
eurex_t7_eti_fbe_v5_0.strategy_link_id.size = 4

-- Parse: Strategy Link Id
eurex_t7_eti_fbe_v5_0.strategy_link_id.parse = TvbRange.le_uint

-- Display: Strategy Link Id
eurex_t7_eti_fbe_v5_0.strategy_link_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Strategy Link Id: No Value"
  end

  return "Strategy Link Id: "..value
end

-- Dissect: Strategy Link Id
eurex_t7_eti_fbe_v5_0.strategy_link_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.strategy_link_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.strategy_link_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.strategy_link_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.strategy_link_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Price

eurex_t7_eti_fbe_v5_0.strike_price = {}

-- Size: Strike Price
eurex_t7_eti_fbe_v5_0.strike_price.size = 8

-- Parse: Strike Price
eurex_t7_eti_fbe_v5_0.strike_price.parse = TvbRange.le_int64

-- Display: Strike Price
eurex_t7_eti_fbe_v5_0.strike_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Strike Price: No Value"
  end

  return "Strike Price: "..value
end

-- Translate: Strike Price
eurex_t7_eti_fbe_v5_0.strike_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Strike Price
eurex_t7_eti_fbe_v5_0.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.strike_price.size
  local range = buffer(offset, length)
  local raw = eurex_t7_eti_fbe_v5_0.strike_price.parse(range)
  local value = eurex_t7_eti_fbe_v5_0.strike_price.translate(raw)
  local display = eurex_t7_eti_fbe_v5_0.strike_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.strike_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Subscription Scope

eurex_t7_eti_fbe_v5_0.subscription_scope = {}

-- Size: Subscription Scope
eurex_t7_eti_fbe_v5_0.subscription_scope.size = 4

-- Parse: Subscription Scope
eurex_t7_eti_fbe_v5_0.subscription_scope.parse = TvbRange.le_uint

-- Display: Subscription Scope
eurex_t7_eti_fbe_v5_0.subscription_scope.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Subscription Scope: No Value"
  end

  return "Subscription Scope: "..value
end

-- Dissect: Subscription Scope
eurex_t7_eti_fbe_v5_0.subscription_scope.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.subscription_scope.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.subscription_scope.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.subscription_scope.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.subscription_scope, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol

eurex_t7_eti_fbe_v5_0.symbol = {}

-- Size: Symbol
eurex_t7_eti_fbe_v5_0.symbol.size = 4

-- Display: Symbol
eurex_t7_eti_fbe_v5_0.symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Symbol: No Value"
  end

  return "Symbol: "..value
end

-- Dissect: Symbol
eurex_t7_eti_fbe_v5_0.symbol.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.symbol.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Symbol: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- T 7 Entry Service Rtm Status

eurex_t7_eti_fbe_v5_0.t_7_entry_service_rtm_status = {}

-- Size: T 7 Entry Service Rtm Status
eurex_t7_eti_fbe_v5_0.t_7_entry_service_rtm_status.size = 1

-- Parse: T 7 Entry Service Rtm Status
eurex_t7_eti_fbe_v5_0.t_7_entry_service_rtm_status.parse = TvbRange.uint

-- Display: T 7 Entry Service Rtm Status
eurex_t7_eti_fbe_v5_0.t_7_entry_service_rtm_status.display = function(value)
  if value == 0 then
    return "T 7 Entry Service Rtm Status: Unavailable (0)"
  end
  if value == 1 then
    return "T 7 Entry Service Rtm Status: Available (1)"
  end
  if value == 0xFF then
    return "T 7 Entry Service Rtm Status: No Value"
  end

  return "T 7 Entry Service Rtm Status: Unknown("..value..")"
end

-- Dissect: T 7 Entry Service Rtm Status
eurex_t7_eti_fbe_v5_0.t_7_entry_service_rtm_status.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.t_7_entry_service_rtm_status.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.t_7_entry_service_rtm_status.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.t_7_entry_service_rtm_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.t_7_entry_service_rtm_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- T 7 Entry Service Rtm Trade Date

eurex_t7_eti_fbe_v5_0.t_7_entry_service_rtm_trade_date = {}

-- Size: T 7 Entry Service Rtm Trade Date
eurex_t7_eti_fbe_v5_0.t_7_entry_service_rtm_trade_date.size = 4

-- Parse: T 7 Entry Service Rtm Trade Date
eurex_t7_eti_fbe_v5_0.t_7_entry_service_rtm_trade_date.parse = TvbRange.le_uint

-- Display: T 7 Entry Service Rtm Trade Date
eurex_t7_eti_fbe_v5_0.t_7_entry_service_rtm_trade_date.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "T 7 Entry Service Rtm Trade Date: No Value"
  end

  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("T 7 Entry Service Rtm Trade Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: T 7 Entry Service Rtm Trade Date
eurex_t7_eti_fbe_v5_0.t_7_entry_service_rtm_trade_date.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.t_7_entry_service_rtm_trade_date.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.t_7_entry_service_rtm_trade_date.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.t_7_entry_service_rtm_trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.t_7_entry_service_rtm_trade_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- T 7 Entry Service Status

eurex_t7_eti_fbe_v5_0.t_7_entry_service_status = {}

-- Size: T 7 Entry Service Status
eurex_t7_eti_fbe_v5_0.t_7_entry_service_status.size = 1

-- Parse: T 7 Entry Service Status
eurex_t7_eti_fbe_v5_0.t_7_entry_service_status.parse = TvbRange.uint

-- Display: T 7 Entry Service Status
eurex_t7_eti_fbe_v5_0.t_7_entry_service_status.display = function(value)
  if value == 0 then
    return "T 7 Entry Service Status: Unavailable (0)"
  end
  if value == 1 then
    return "T 7 Entry Service Status: Available (1)"
  end
  if value == 0xFF then
    return "T 7 Entry Service Status: No Value"
  end

  return "T 7 Entry Service Status: Unknown("..value..")"
end

-- Dissect: T 7 Entry Service Status
eurex_t7_eti_fbe_v5_0.t_7_entry_service_status.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.t_7_entry_service_status.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.t_7_entry_service_status.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.t_7_entry_service_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.t_7_entry_service_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- T 7 Entry Service Trade Date

eurex_t7_eti_fbe_v5_0.t_7_entry_service_trade_date = {}

-- Size: T 7 Entry Service Trade Date
eurex_t7_eti_fbe_v5_0.t_7_entry_service_trade_date.size = 4

-- Parse: T 7 Entry Service Trade Date
eurex_t7_eti_fbe_v5_0.t_7_entry_service_trade_date.parse = TvbRange.le_uint

-- Display: T 7 Entry Service Trade Date
eurex_t7_eti_fbe_v5_0.t_7_entry_service_trade_date.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "T 7 Entry Service Trade Date: No Value"
  end

  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("T 7 Entry Service Trade Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: T 7 Entry Service Trade Date
eurex_t7_eti_fbe_v5_0.t_7_entry_service_trade_date.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.t_7_entry_service_trade_date.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.t_7_entry_service_trade_date.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.t_7_entry_service_trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.t_7_entry_service_trade_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Target Party Id Desk Id

eurex_t7_eti_fbe_v5_0.target_party_id_desk_id = {}

-- Size: Target Party Id Desk Id
eurex_t7_eti_fbe_v5_0.target_party_id_desk_id.size = 3

-- Display: Target Party Id Desk Id
eurex_t7_eti_fbe_v5_0.target_party_id_desk_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Target Party Id Desk Id: No Value"
  end

  return "Target Party Id Desk Id: "..value
end

-- Dissect: Target Party Id Desk Id
eurex_t7_eti_fbe_v5_0.target_party_id_desk_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.target_party_id_desk_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.target_party_id_desk_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Target Party Id Desk Id: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.target_party_id_desk_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Target Party Id Executing Trader

eurex_t7_eti_fbe_v5_0.target_party_id_executing_trader = {}

-- Size: Target Party Id Executing Trader
eurex_t7_eti_fbe_v5_0.target_party_id_executing_trader.size = 4

-- Parse: Target Party Id Executing Trader
eurex_t7_eti_fbe_v5_0.target_party_id_executing_trader.parse = TvbRange.le_uint

-- Display: Target Party Id Executing Trader
eurex_t7_eti_fbe_v5_0.target_party_id_executing_trader.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Target Party Id Executing Trader: No Value"
  end

  return "Target Party Id Executing Trader: "..value
end

-- Dissect: Target Party Id Executing Trader
eurex_t7_eti_fbe_v5_0.target_party_id_executing_trader.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.target_party_id_executing_trader.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.target_party_id_executing_trader.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.target_party_id_executing_trader.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.target_party_id_executing_trader, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Target Party Id Session Id

eurex_t7_eti_fbe_v5_0.target_party_id_session_id = {}

-- Size: Target Party Id Session Id
eurex_t7_eti_fbe_v5_0.target_party_id_session_id.size = 4

-- Parse: Target Party Id Session Id
eurex_t7_eti_fbe_v5_0.target_party_id_session_id.parse = TvbRange.le_uint

-- Display: Target Party Id Session Id
eurex_t7_eti_fbe_v5_0.target_party_id_session_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Target Party Id Session Id: No Value"
  end

  return "Target Party Id Session Id: "..value
end

-- Dissect: Target Party Id Session Id
eurex_t7_eti_fbe_v5_0.target_party_id_session_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.target_party_id_session_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.target_party_id_session_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.target_party_id_session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.target_party_id_session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Template Id

eurex_t7_eti_fbe_v5_0.template_id = {}

-- Size: Template Id
eurex_t7_eti_fbe_v5_0.template_id.size = 2

-- Parse: Template Id
eurex_t7_eti_fbe_v5_0.template_id.parse = TvbRange.le_uint

-- Display: Template Id
eurex_t7_eti_fbe_v5_0.template_id.display = function(value)
  if value == 0xFFFF then
    return "Template Id: No Value"
  end
  if value == 10301 then
    return "Template Id: Add Complex Instrument Request (10301)"
  end
  if value == 10302 then
    return "Template Id: Add Complex Instrument Response (10302)"
  end
  if value == 10309 then
    return "Template Id: Add Flexible Instrument Request (10309)"
  end
  if value == 10310 then
    return "Template Id: Add Flexible Instrument Response (10310)"
  end
  if value == 10603 then
    return "Template Id: Approve Tes Trade Request (10603)"
  end
  if value == 10032 then
    return "Template Id: Broadcast Error Notification (10032)"
  end
  if value == 10118 then
    return "Template Id: Cross Request (10118)"
  end
  if value == 10119 then
    return "Template Id: Cross Request Response (10119)"
  end
  if value == 10122 then
    return "Template Id: Delete All Order Broadcast (10122)"
  end
  if value == 10124 then
    return "Template Id: Delete All Order Nr Response (10124)"
  end
  if value == 10308 then
    return "Template Id: Delete All Order Quote Event Broadcast (10308)"
  end
  if value == 10120 then
    return "Template Id: Delete All Order Request (10120)"
  end
  if value == 10121 then
    return "Template Id: Delete All Order Response (10121)"
  end
  if value == 10410 then
    return "Template Id: Delete All Quote Broadcast (10410)"
  end
  if value == 10408 then
    return "Template Id: Delete All Quote Request (10408)"
  end
  if value == 10409 then
    return "Template Id: Delete All Quote Response (10409)"
  end
  if value == 10112 then
    return "Template Id: Delete Order Broadcast (10112)"
  end
  if value == 10123 then
    return "Template Id: Delete Order Complex Request (10123)"
  end
  if value == 10111 then
    return "Template Id: Delete Order Nr Response (10111)"
  end
  if value == 10110 then
    return "Template Id: Delete Order Response (10110)"
  end
  if value == 10109 then
    return "Template Id: Delete Order Single Request (10109)"
  end
  if value == 10602 then
    return "Template Id: Delete Tes Trade Request (10602)"
  end
  if value == 10600 then
    return "Template Id: Enter Tes Trade Request (10600)"
  end
  if value == 10012 then
    return "Template Id: Forced Logout Notification (10012)"
  end
  if value == 10043 then
    return "Template Id: Forced User Logout Notification (10043)"
  end
  if value == 10020 then
    return "Template Id: Gateway Request (10020)"
  end
  if value == 10021 then
    return "Template Id: Gateway Response (10021)"
  end
  if value == 10011 then
    return "Template Id: Heartbeat (10011)"
  end
  if value == 10023 then
    return "Template Id: Heartbeat Notification (10023)"
  end
  if value == 10040 then
    return "Template Id: Inquire Enrichment Rule Id List Request (10040)"
  end
  if value == 10041 then
    return "Template Id: Inquire Enrichment Rule Id List Response (10041)"
  end
  if value == 10305 then
    return "Template Id: Inquire Mm Parameter Request (10305)"
  end
  if value == 10306 then
    return "Template Id: Inquire Mm Parameter Response (10306)"
  end
  if value == 10035 then
    return "Template Id: Inquire Session List Request (10035)"
  end
  if value == 10036 then
    return "Template Id: Inquire Session List Response (10036)"
  end
  if value == 10038 then
    return "Template Id: Inquire User Request (10038)"
  end
  if value == 10039 then
    return "Template Id: Inquire User Response (10039)"
  end
  if value == 10037 then
    return "Template Id: Legal Notification Broadcast (10037)"
  end
  if value == 10000 then
    return "Template Id: Logon Request (10000)"
  end
  if value == 10001 then
    return "Template Id: Logon Response (10001)"
  end
  if value == 10002 then
    return "Template Id: Logout Request (10002)"
  end
  if value == 10003 then
    return "Template Id: Logout Response (10003)"
  end
  if value == 10303 then
    return "Template Id: Mm Parameter Definition Request (10303)"
  end
  if value == 10304 then
    return "Template Id: Mm Parameter Definition Response (10304)"
  end
  if value == 10405 then
    return "Template Id: Mass Quote Request (10405)"
  end
  if value == 10406 then
    return "Template Id: Mass Quote Response (10406)"
  end
  if value == 10114 then
    return "Template Id: Modify Order Complex Request (10114)"
  end
  if value == 10108 then
    return "Template Id: Modify Order Nr Response (10108)"
  end
  if value == 10107 then
    return "Template Id: Modify Order Response (10107)"
  end
  if value == 10106 then
    return "Template Id: Modify Order Single Request (10106)"
  end
  if value == 10126 then
    return "Template Id: Modify Order Single Short Request (10126)"
  end
  if value == 10601 then
    return "Template Id: Modify Tes Trade Request (10601)"
  end
  if value == 10113 then
    return "Template Id: New Order Complex Request (10113)"
  end
  if value == 10102 then
    return "Template Id: New Order Nr Response (10102)"
  end
  if value == 10101 then
    return "Template Id: New Order Response (10101)"
  end
  if value == 10100 then
    return "Template Id: New Order Single Request (10100)"
  end
  if value == 10125 then
    return "Template Id: New Order Single Short Request (10125)"
  end
  if value == 10031 then
    return "Template Id: News Broadcast (10031)"
  end
  if value == 10104 then
    return "Template Id: Order Exec Notification (10104)"
  end
  if value == 10117 then
    return "Template Id: Order Exec Report Broadcast (10117)"
  end
  if value == 10103 then
    return "Template Id: Order Exec Response (10103)"
  end
  if value == 10042 then
    return "Template Id: Party Action Report (10042)"
  end
  if value == 10034 then
    return "Template Id: Party Entitlements Update Report (10034)"
  end
  if value == 10411 then
    return "Template Id: Quote Activation Notification (10411)"
  end
  if value == 10403 then
    return "Template Id: Quote Activation Request (10403)"
  end
  if value == 10404 then
    return "Template Id: Quote Activation Response (10404)"
  end
  if value == 10407 then
    return "Template Id: Quote Execution Report (10407)"
  end
  if value == 10401 then
    return "Template Id: Rfq Request (10401)"
  end
  if value == 10402 then
    return "Template Id: Rfq Response (10402)"
  end
  if value == 10010 then
    return "Template Id: Reject (10010)"
  end
  if value == 10026 then
    return "Template Id: Retransmit Me Message Request (10026)"
  end
  if value == 10027 then
    return "Template Id: Retransmit Me Message Response (10027)"
  end
  if value == 10008 then
    return "Template Id: Retransmit Request (10008)"
  end
  if value == 10009 then
    return "Template Id: Retransmit Response (10009)"
  end
  if value == 10033 then
    return "Template Id: Risk Notification Broadcast (10033)"
  end
  if value == 10030 then
    return "Template Id: Service Availability Broadcast (10030)"
  end
  if value == 10025 then
    return "Template Id: Subscribe Request (10025)"
  end
  if value == 10005 then
    return "Template Id: Subscribe Response (10005)"
  end
  if value == 10607 then
    return "Template Id: Tes Approve Broadcast (10607)"
  end
  if value == 10604 then
    return "Template Id: Tes Broadcast (10604)"
  end
  if value == 10606 then
    return "Template Id: Tes Delete Broadcast (10606)"
  end
  if value == 10610 then
    return "Template Id: Tes Execution Broadcast (10610)"
  end
  if value == 10611 then
    return "Template Id: Tes Response (10611)"
  end
  if value == 10614 then
    return "Template Id: Tes Trade Broadcast (10614)"
  end
  if value == 10615 then
    return "Template Id: Tes Trading Session Status Broadcast (10615)"
  end
  if value == 10613 then
    return "Template Id: Tes Upload Broadcast (10613)"
  end
  if value == 10501 then
    return "Template Id: Tm Trading Session Status Broadcast (10501)"
  end
  if value == 10028 then
    return "Template Id: Throttle Update Notification (10028)"
  end
  if value == 10500 then
    return "Template Id: Trade Broadcast (10500)"
  end
  if value == 10307 then
    return "Template Id: Trading Session Status Broadcast (10307)"
  end
  if value == 10006 then
    return "Template Id: Unsubscribe Request (10006)"
  end
  if value == 10007 then
    return "Template Id: Unsubscribe Response (10007)"
  end
  if value == 10612 then
    return "Template Id: Upload Tes Trade Request (10612)"
  end
  if value == 10018 then
    return "Template Id: User Login Request (10018)"
  end
  if value == 10019 then
    return "Template Id: User Login Response (10019)"
  end
  if value == 10029 then
    return "Template Id: User Logout Request (10029)"
  end
  if value == 10024 then
    return "Template Id: User Logout Response (10024)"
  end

  return "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
eurex_t7_eti_fbe_v5_0.template_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.template_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.template_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.template_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tes Exec Id

eurex_t7_eti_fbe_v5_0.tes_exec_id = {}

-- Size: Tes Exec Id
eurex_t7_eti_fbe_v5_0.tes_exec_id.size = 4

-- Parse: Tes Exec Id
eurex_t7_eti_fbe_v5_0.tes_exec_id.parse = TvbRange.le_uint

-- Display: Tes Exec Id
eurex_t7_eti_fbe_v5_0.tes_exec_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Tes Exec Id: No Value"
  end

  return "Tes Exec Id: "..value
end

-- Dissect: Tes Exec Id
eurex_t7_eti_fbe_v5_0.tes_exec_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.tes_exec_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.tes_exec_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.tes_exec_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.tes_exec_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Throttle Disconnect Limit

eurex_t7_eti_fbe_v5_0.throttle_disconnect_limit = {}

-- Size: Throttle Disconnect Limit
eurex_t7_eti_fbe_v5_0.throttle_disconnect_limit.size = 4

-- Parse: Throttle Disconnect Limit
eurex_t7_eti_fbe_v5_0.throttle_disconnect_limit.parse = TvbRange.le_uint

-- Display: Throttle Disconnect Limit
eurex_t7_eti_fbe_v5_0.throttle_disconnect_limit.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Throttle Disconnect Limit: No Value"
  end

  return "Throttle Disconnect Limit: "..value
end

-- Dissect: Throttle Disconnect Limit
eurex_t7_eti_fbe_v5_0.throttle_disconnect_limit.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.throttle_disconnect_limit.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.throttle_disconnect_limit.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.throttle_disconnect_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.throttle_disconnect_limit, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Throttle No Msgs

eurex_t7_eti_fbe_v5_0.throttle_no_msgs = {}

-- Size: Throttle No Msgs
eurex_t7_eti_fbe_v5_0.throttle_no_msgs.size = 4

-- Parse: Throttle No Msgs
eurex_t7_eti_fbe_v5_0.throttle_no_msgs.parse = TvbRange.le_uint

-- Display: Throttle No Msgs
eurex_t7_eti_fbe_v5_0.throttle_no_msgs.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Throttle No Msgs: No Value"
  end

  return "Throttle No Msgs: "..value
end

-- Dissect: Throttle No Msgs
eurex_t7_eti_fbe_v5_0.throttle_no_msgs.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.throttle_no_msgs.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.throttle_no_msgs.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.throttle_no_msgs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.throttle_no_msgs, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Throttle Time Interval

eurex_t7_eti_fbe_v5_0.throttle_time_interval = {}

-- Size: Throttle Time Interval
eurex_t7_eti_fbe_v5_0.throttle_time_interval.size = 8

-- Parse: Throttle Time Interval
eurex_t7_eti_fbe_v5_0.throttle_time_interval.parse = TvbRange.le_int64

-- Display: Throttle Time Interval
eurex_t7_eti_fbe_v5_0.throttle_time_interval.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Throttle Time Interval: No Value"
  end

  return "Throttle Time Interval: "..value
end

-- Dissect: Throttle Time Interval
eurex_t7_eti_fbe_v5_0.throttle_time_interval.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.throttle_time_interval.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.throttle_time_interval.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.throttle_time_interval.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.throttle_time_interval, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time In Force

eurex_t7_eti_fbe_v5_0.time_in_force = {}

-- Size: Time In Force
eurex_t7_eti_fbe_v5_0.time_in_force.size = 1

-- Parse: Time In Force
eurex_t7_eti_fbe_v5_0.time_in_force.parse = TvbRange.uint

-- Display: Time In Force
eurex_t7_eti_fbe_v5_0.time_in_force.display = function(value)
  if value == 0 then
    return "Time In Force: Day (0)"
  end
  if value == 1 then
    return "Time In Force: Gtc (1)"
  end
  if value == 3 then
    return "Time In Force: Ioc (3)"
  end
  if value == 6 then
    return "Time In Force: Gtd (6)"
  end
  if value == 0xFF then
    return "Time In Force: No Value"
  end

  return "Time In Force: Unknown("..value..")"
end

-- Dissect: Time In Force
eurex_t7_eti_fbe_v5_0.time_in_force.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.time_in_force.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.time_in_force.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.time_in_force.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.time_in_force, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tot Num Trade Reports

eurex_t7_eti_fbe_v5_0.tot_num_trade_reports = {}

-- Size: Tot Num Trade Reports
eurex_t7_eti_fbe_v5_0.tot_num_trade_reports.size = 4

-- Parse: Tot Num Trade Reports
eurex_t7_eti_fbe_v5_0.tot_num_trade_reports.parse = TvbRange.le_int

-- Display: Tot Num Trade Reports
eurex_t7_eti_fbe_v5_0.tot_num_trade_reports.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Tot Num Trade Reports: No Value"
  end

  return "Tot Num Trade Reports: "..value
end

-- Dissect: Tot Num Trade Reports
eurex_t7_eti_fbe_v5_0.tot_num_trade_reports.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.tot_num_trade_reports.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.tot_num_trade_reports.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.tot_num_trade_reports.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.tot_num_trade_reports, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trad Ses Event

eurex_t7_eti_fbe_v5_0.trad_ses_event = {}

-- Size: Trad Ses Event
eurex_t7_eti_fbe_v5_0.trad_ses_event.size = 1

-- Parse: Trad Ses Event
eurex_t7_eti_fbe_v5_0.trad_ses_event.parse = TvbRange.uint

-- Display: Trad Ses Event
eurex_t7_eti_fbe_v5_0.trad_ses_event.display = function(value)
  if value == 101 then
    return "Trad Ses Event: Start Of Service (101)"
  end
  if value == 102 then
    return "Trad Ses Event: Market Reset (102)"
  end
  if value == 103 then
    return "Trad Ses Event: End Of Restatement (103)"
  end
  if value == 104 then
    return "Trad Ses Event: End Of Day Service (104)"
  end
  if value == 105 then
    return "Trad Ses Event: Service Resumed (105)"
  end
  if value == 0xFF then
    return "Trad Ses Event: No Value"
  end

  return "Trad Ses Event: Unknown("..value..")"
end

-- Dissect: Trad Ses Event
eurex_t7_eti_fbe_v5_0.trad_ses_event.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.trad_ses_event.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.trad_ses_event.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.trad_ses_event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.trad_ses_event, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trad Ses Mode

eurex_t7_eti_fbe_v5_0.trad_ses_mode = {}

-- Size: Trad Ses Mode
eurex_t7_eti_fbe_v5_0.trad_ses_mode.size = 1

-- Parse: Trad Ses Mode
eurex_t7_eti_fbe_v5_0.trad_ses_mode.parse = TvbRange.uint

-- Display: Trad Ses Mode
eurex_t7_eti_fbe_v5_0.trad_ses_mode.display = function(value)
  if value == 1 then
    return "Trad Ses Mode: Testing (1)"
  end
  if value == 2 then
    return "Trad Ses Mode: Simulated (2)"
  end
  if value == 3 then
    return "Trad Ses Mode: Production (3)"
  end
  if value == 4 then
    return "Trad Ses Mode: Acceptance (4)"
  end
  if value == 0xFF then
    return "Trad Ses Mode: No Value"
  end

  return "Trad Ses Mode: Unknown("..value..")"
end

-- Dissect: Trad Ses Mode
eurex_t7_eti_fbe_v5_0.trad_ses_mode.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.trad_ses_mode.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.trad_ses_mode.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.trad_ses_mode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.trad_ses_mode, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Alloc Status

eurex_t7_eti_fbe_v5_0.trade_alloc_status = {}

-- Size: Trade Alloc Status
eurex_t7_eti_fbe_v5_0.trade_alloc_status.size = 1

-- Parse: Trade Alloc Status
eurex_t7_eti_fbe_v5_0.trade_alloc_status.parse = TvbRange.uint

-- Display: Trade Alloc Status
eurex_t7_eti_fbe_v5_0.trade_alloc_status.display = function(value)
  if value == 1 then
    return "Trade Alloc Status: Pending (1)"
  end
  if value == 2 then
    return "Trade Alloc Status: Approved (2)"
  end
  if value == 3 then
    return "Trade Alloc Status: Auto Approved (3)"
  end
  if value == 4 then
    return "Trade Alloc Status: Uploaded (4)"
  end
  if value == 5 then
    return "Trade Alloc Status: Canceled (5)"
  end
  if value == 0xFF then
    return "Trade Alloc Status: No Value"
  end

  return "Trade Alloc Status: Unknown("..value..")"
end

-- Dissect: Trade Alloc Status
eurex_t7_eti_fbe_v5_0.trade_alloc_status.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.trade_alloc_status.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.trade_alloc_status.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.trade_alloc_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.trade_alloc_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Date

eurex_t7_eti_fbe_v5_0.trade_date = {}

-- Size: Trade Date
eurex_t7_eti_fbe_v5_0.trade_date.size = 4

-- Parse: Trade Date
eurex_t7_eti_fbe_v5_0.trade_date.parse = TvbRange.le_uint

-- Display: Trade Date
eurex_t7_eti_fbe_v5_0.trade_date.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Trade Date: No Value"
  end

  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Trade Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Trade Date
eurex_t7_eti_fbe_v5_0.trade_date.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.trade_date.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.trade_date.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.trade_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Id

eurex_t7_eti_fbe_v5_0.trade_id = {}

-- Size: Trade Id
eurex_t7_eti_fbe_v5_0.trade_id.size = 4

-- Parse: Trade Id
eurex_t7_eti_fbe_v5_0.trade_id.parse = TvbRange.le_uint

-- Display: Trade Id
eurex_t7_eti_fbe_v5_0.trade_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Trade Id: No Value"
  end

  return "Trade Id: "..value
end

-- Dissect: Trade Id
eurex_t7_eti_fbe_v5_0.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.trade_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.trade_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.trade_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Manager Status

eurex_t7_eti_fbe_v5_0.trade_manager_status = {}

-- Size: Trade Manager Status
eurex_t7_eti_fbe_v5_0.trade_manager_status.size = 1

-- Parse: Trade Manager Status
eurex_t7_eti_fbe_v5_0.trade_manager_status.parse = TvbRange.uint

-- Display: Trade Manager Status
eurex_t7_eti_fbe_v5_0.trade_manager_status.display = function(value)
  if value == 0 then
    return "Trade Manager Status: Unavailable (0)"
  end
  if value == 1 then
    return "Trade Manager Status: Available (1)"
  end
  if value == 0xFF then
    return "Trade Manager Status: No Value"
  end

  return "Trade Manager Status: Unknown("..value..")"
end

-- Dissect: Trade Manager Status
eurex_t7_eti_fbe_v5_0.trade_manager_status.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.trade_manager_status.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.trade_manager_status.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.trade_manager_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.trade_manager_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Manager Trade Date

eurex_t7_eti_fbe_v5_0.trade_manager_trade_date = {}

-- Size: Trade Manager Trade Date
eurex_t7_eti_fbe_v5_0.trade_manager_trade_date.size = 4

-- Parse: Trade Manager Trade Date
eurex_t7_eti_fbe_v5_0.trade_manager_trade_date.parse = TvbRange.le_uint

-- Display: Trade Manager Trade Date
eurex_t7_eti_fbe_v5_0.trade_manager_trade_date.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Trade Manager Trade Date: No Value"
  end

  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Trade Manager Trade Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Trade Manager Trade Date
eurex_t7_eti_fbe_v5_0.trade_manager_trade_date.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.trade_manager_trade_date.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.trade_manager_trade_date.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.trade_manager_trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.trade_manager_trade_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Publish Indicator

eurex_t7_eti_fbe_v5_0.trade_publish_indicator = {}

-- Size: Trade Publish Indicator
eurex_t7_eti_fbe_v5_0.trade_publish_indicator.size = 1

-- Parse: Trade Publish Indicator
eurex_t7_eti_fbe_v5_0.trade_publish_indicator.parse = TvbRange.uint

-- Display: Trade Publish Indicator
eurex_t7_eti_fbe_v5_0.trade_publish_indicator.display = function(value)
  if value == 0 then
    return "Trade Publish Indicator: Do Not Publish Trade (0)"
  end
  if value == 1 then
    return "Trade Publish Indicator: Publish Trade (1)"
  end
  if value == 0xFF then
    return "Trade Publish Indicator: No Value"
  end

  return "Trade Publish Indicator: Unknown("..value..")"
end

-- Dissect: Trade Publish Indicator
eurex_t7_eti_fbe_v5_0.trade_publish_indicator.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.trade_publish_indicator.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.trade_publish_indicator.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.trade_publish_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.trade_publish_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Report Id

eurex_t7_eti_fbe_v5_0.trade_report_id = {}

-- Size: Trade Report Id
eurex_t7_eti_fbe_v5_0.trade_report_id.size = 20

-- Display: Trade Report Id
eurex_t7_eti_fbe_v5_0.trade_report_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Trade Report Id: No Value"
  end

  return "Trade Report Id: "..value
end

-- Dissect: Trade Report Id
eurex_t7_eti_fbe_v5_0.trade_report_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.trade_report_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.trade_report_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trade Report Id: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.trade_report_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Report Text

eurex_t7_eti_fbe_v5_0.trade_report_text = {}

-- Size: Trade Report Text
eurex_t7_eti_fbe_v5_0.trade_report_text.size = 20

-- Display: Trade Report Text
eurex_t7_eti_fbe_v5_0.trade_report_text.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Trade Report Text: No Value"
  end

  return "Trade Report Text: "..value
end

-- Dissect: Trade Report Text
eurex_t7_eti_fbe_v5_0.trade_report_text.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.trade_report_text.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.trade_report_text.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trade Report Text: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.trade_report_text, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Report Type

eurex_t7_eti_fbe_v5_0.trade_report_type = {}

-- Size: Trade Report Type
eurex_t7_eti_fbe_v5_0.trade_report_type.size = 1

-- Parse: Trade Report Type
eurex_t7_eti_fbe_v5_0.trade_report_type.parse = TvbRange.uint

-- Display: Trade Report Type
eurex_t7_eti_fbe_v5_0.trade_report_type.display = function(value)
  if value == 0 then
    return "Trade Report Type: Submit (0)"
  end
  if value == 1 then
    return "Trade Report Type: Alleged (1)"
  end
  if value == 2 then
    return "Trade Report Type: Accept (2)"
  end
  if value == 5 then
    return "Trade Report Type: No Was Replaced (5)"
  end
  if value == 6 then
    return "Trade Report Type: Trade Report Cancel (6)"
  end
  if value == 7 then
    return "Trade Report Type: Trade Break (7)"
  end
  if value == 11 then
    return "Trade Report Type: Alleged New (11)"
  end
  if value == 13 then
    return "Trade Report Type: Alleged No Was (13)"
  end
  if value == 0xFF then
    return "Trade Report Type: No Value"
  end

  return "Trade Report Type: Unknown("..value..")"
end

-- Dissect: Trade Report Type
eurex_t7_eti_fbe_v5_0.trade_report_type.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.trade_report_type.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.trade_report_type.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.trade_report_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.trade_report_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Capacity

eurex_t7_eti_fbe_v5_0.trading_capacity = {}

-- Size: Trading Capacity
eurex_t7_eti_fbe_v5_0.trading_capacity.size = 1

-- Parse: Trading Capacity
eurex_t7_eti_fbe_v5_0.trading_capacity.parse = TvbRange.uint

-- Display: Trading Capacity
eurex_t7_eti_fbe_v5_0.trading_capacity.display = function(value)
  if value == 1 then
    return "Trading Capacity: Customer (1)"
  end
  if value == 5 then
    return "Trading Capacity: Principal (5)"
  end
  if value == 6 then
    return "Trading Capacity: Market Maker (6)"
  end
  if value == 0xFF then
    return "Trading Capacity: No Value"
  end

  return "Trading Capacity: Unknown("..value..")"
end

-- Dissect: Trading Capacity
eurex_t7_eti_fbe_v5_0.trading_capacity.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.trading_capacity.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.trading_capacity.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.trading_capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.trading_capacity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Session Sub Id

eurex_t7_eti_fbe_v5_0.trading_session_sub_id = {}

-- Size: Trading Session Sub Id
eurex_t7_eti_fbe_v5_0.trading_session_sub_id.size = 1

-- Parse: Trading Session Sub Id
eurex_t7_eti_fbe_v5_0.trading_session_sub_id.parse = TvbRange.uint

-- Display: Trading Session Sub Id
eurex_t7_eti_fbe_v5_0.trading_session_sub_id.display = function(value)
  if value == 4 then
    return "Trading Session Sub Id: Closing Auction (4)"
  end
  if value == 0xFF then
    return "Trading Session Sub Id: No Value"
  end

  return "Trading Session Sub Id: Unknown("..value..")"
end

-- Dissect: Trading Session Sub Id
eurex_t7_eti_fbe_v5_0.trading_session_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.trading_session_sub_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.trading_session_sub_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.trading_session_sub_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.trading_session_sub_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trans Bkd Time

eurex_t7_eti_fbe_v5_0.trans_bkd_time = {}

-- Size: Trans Bkd Time
eurex_t7_eti_fbe_v5_0.trans_bkd_time.size = 8

-- Parse: Trans Bkd Time
eurex_t7_eti_fbe_v5_0.trans_bkd_time.parse = TvbRange.le_uint64

-- Dissect: Trans Bkd Time
eurex_t7_eti_fbe_v5_0.trans_bkd_time.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.trans_bkd_time.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.trans_bkd_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eurex_t7_eti_fbe_v5_0.fields.trans_bkd_time
  if eurex_t7_eti_fbe_v5_0.timestamp_format == 3 then field = omi_eurex_t7_eti_fbe_v5_0.fields.trans_bkd_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Trans Bkd Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transact Time

eurex_t7_eti_fbe_v5_0.transact_time = {}

-- Size: Transact Time
eurex_t7_eti_fbe_v5_0.transact_time.size = 8

-- Parse: Transact Time
eurex_t7_eti_fbe_v5_0.transact_time.parse = TvbRange.le_uint64

-- Dissect: Transact Time
eurex_t7_eti_fbe_v5_0.transact_time.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.transact_time.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.transact_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eurex_t7_eti_fbe_v5_0.fields.transact_time
  if eurex_t7_eti_fbe_v5_0.timestamp_format == 3 then field = omi_eurex_t7_eti_fbe_v5_0.fields.transact_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Transact Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transfer Reason

eurex_t7_eti_fbe_v5_0.transfer_reason = {}

-- Size: Transfer Reason
eurex_t7_eti_fbe_v5_0.transfer_reason.size = 1

-- Parse: Transfer Reason
eurex_t7_eti_fbe_v5_0.transfer_reason.parse = TvbRange.uint

-- Display: Transfer Reason
eurex_t7_eti_fbe_v5_0.transfer_reason.display = function(value)
  if value == 1 then
    return "Transfer Reason: Owner (1)"
  end
  if value == 2 then
    return "Transfer Reason: Clearer (2)"
  end
  if value == 0xFF then
    return "Transfer Reason: No Value"
  end

  return "Transfer Reason: Unknown("..value..")"
end

-- Dissect: Transfer Reason
eurex_t7_eti_fbe_v5_0.transfer_reason.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.transfer_reason.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.transfer_reason.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.transfer_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.transfer_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trd Match Id

eurex_t7_eti_fbe_v5_0.trd_match_id = {}

-- Size: Trd Match Id
eurex_t7_eti_fbe_v5_0.trd_match_id.size = 4

-- Parse: Trd Match Id
eurex_t7_eti_fbe_v5_0.trd_match_id.parse = TvbRange.le_uint

-- Display: Trd Match Id
eurex_t7_eti_fbe_v5_0.trd_match_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Trd Match Id: No Value"
  end

  return "Trd Match Id: "..value
end

-- Dissect: Trd Match Id
eurex_t7_eti_fbe_v5_0.trd_match_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.trd_match_id.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.trd_match_id.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.trd_match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.trd_match_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trd Reg Ts Entry Time

eurex_t7_eti_fbe_v5_0.trd_reg_ts_entry_time = {}

-- Size: Trd Reg Ts Entry Time
eurex_t7_eti_fbe_v5_0.trd_reg_ts_entry_time.size = 8

-- Parse: Trd Reg Ts Entry Time
eurex_t7_eti_fbe_v5_0.trd_reg_ts_entry_time.parse = TvbRange.le_uint64

-- Dissect: Trd Reg Ts Entry Time
eurex_t7_eti_fbe_v5_0.trd_reg_ts_entry_time.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.trd_reg_ts_entry_time.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.trd_reg_ts_entry_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eurex_t7_eti_fbe_v5_0.fields.trd_reg_ts_entry_time
  if eurex_t7_eti_fbe_v5_0.timestamp_format == 3 then field = omi_eurex_t7_eti_fbe_v5_0.fields.trd_reg_ts_entry_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Trd Reg Ts Entry Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trd Reg Ts Time In

eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_in = {}

-- Size: Trd Reg Ts Time In
eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_in.size = 8

-- Parse: Trd Reg Ts Time In
eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_in.parse = TvbRange.le_uint64

-- Dissect: Trd Reg Ts Time In
eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_in.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_in.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_in.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eurex_t7_eti_fbe_v5_0.fields.trd_reg_ts_time_in
  if eurex_t7_eti_fbe_v5_0.timestamp_format == 3 then field = omi_eurex_t7_eti_fbe_v5_0.fields.trd_reg_ts_time_in_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Trd Reg Ts Time In: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trd Reg Ts Time Out

eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_out = {}

-- Size: Trd Reg Ts Time Out
eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_out.size = 8

-- Parse: Trd Reg Ts Time Out
eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_out.parse = TvbRange.le_uint64

-- Dissect: Trd Reg Ts Time Out
eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_out.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_out.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_out.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eurex_t7_eti_fbe_v5_0.fields.trd_reg_ts_time_out
  if eurex_t7_eti_fbe_v5_0.timestamp_format == 3 then field = omi_eurex_t7_eti_fbe_v5_0.fields.trd_reg_ts_time_out_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Trd Reg Ts Time Out: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trd Reg Ts Time Priority

eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_priority = {}

-- Size: Trd Reg Ts Time Priority
eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_priority.size = 8

-- Parse: Trd Reg Ts Time Priority
eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_priority.parse = TvbRange.le_uint64

-- Dissect: Trd Reg Ts Time Priority
eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_priority.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_priority.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_priority.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eurex_t7_eti_fbe_v5_0.fields.trd_reg_ts_time_priority
  if eurex_t7_eti_fbe_v5_0.timestamp_format == 3 then field = omi_eurex_t7_eti_fbe_v5_0.fields.trd_reg_ts_time_priority_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Trd Reg Ts Time Priority: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trd Type

eurex_t7_eti_fbe_v5_0.trd_type = {}

-- Size: Trd Type
eurex_t7_eti_fbe_v5_0.trd_type.size = 2

-- Parse: Trd Type
eurex_t7_eti_fbe_v5_0.trd_type.parse = TvbRange.le_uint

-- Display: Trd Type
eurex_t7_eti_fbe_v5_0.trd_type.display = function(value)
  if value == 1 then
    return "Trd Type: Block Trade (1)"
  end
  if value == 12 then
    return "Trd Type: Exchange For Swap (12)"
  end
  if value == 55 then
    return "Trd Type: Exchange Basis Facility (55)"
  end
  if value == 1000 then
    return "Trd Type: Vola Trade (1000)"
  end
  if value == 1001 then
    return "Trd Type: Efp Fin Trade (1001)"
  end
  if value == 1002 then
    return "Trd Type: Efp Index Futures Trade (1002)"
  end
  if value == 1004 then
    return "Trd Type: Trade At Market (1004)"
  end
  if value == 0xFFFF then
    return "Trd Type: No Value"
  end

  return "Trd Type: Unknown("..value..")"
end

-- Dissect: Trd Type
eurex_t7_eti_fbe_v5_0.trd_type.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.trd_type.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.trd_type.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.trd_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.trd_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Triggered

eurex_t7_eti_fbe_v5_0.triggered = {}

-- Size: Triggered
eurex_t7_eti_fbe_v5_0.triggered.size = 1

-- Parse: Triggered
eurex_t7_eti_fbe_v5_0.triggered.parse = TvbRange.uint

-- Display: Triggered
eurex_t7_eti_fbe_v5_0.triggered.display = function(value)
  if value == 0 then
    return "Triggered: Not Triggered (0)"
  end
  if value == 1 then
    return "Triggered: Triggered Stop (1)"
  end
  if value == 2 then
    return "Triggered: Triggered Oco (2)"
  end
  if value == 0xFF then
    return "Triggered: No Value"
  end

  return "Triggered: Unknown("..value..")"
end

-- Dissect: Triggered
eurex_t7_eti_fbe_v5_0.triggered.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.triggered.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.triggered.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.triggered.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.triggered, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Currency

eurex_t7_eti_fbe_v5_0.underlying_currency = {}

-- Size: Underlying Currency
eurex_t7_eti_fbe_v5_0.underlying_currency.size = 3

-- Display: Underlying Currency
eurex_t7_eti_fbe_v5_0.underlying_currency.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Currency: No Value"
  end

  return "Underlying Currency: "..value
end

-- Dissect: Underlying Currency
eurex_t7_eti_fbe_v5_0.underlying_currency.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.underlying_currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.underlying_currency.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Underlying Currency: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.underlying_currency, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Issuer

eurex_t7_eti_fbe_v5_0.underlying_issuer = {}

-- Size: Underlying Issuer
eurex_t7_eti_fbe_v5_0.underlying_issuer.size = 30

-- Display: Underlying Issuer
eurex_t7_eti_fbe_v5_0.underlying_issuer.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Issuer: No Value"
  end

  return "Underlying Issuer: "..value
end

-- Dissect: Underlying Issuer
eurex_t7_eti_fbe_v5_0.underlying_issuer.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.underlying_issuer.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.underlying_issuer.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Underlying Issuer: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.underlying_issuer, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Maturity Date

eurex_t7_eti_fbe_v5_0.underlying_maturity_date = {}

-- Size: Underlying Maturity Date
eurex_t7_eti_fbe_v5_0.underlying_maturity_date.size = 4

-- Parse: Underlying Maturity Date
eurex_t7_eti_fbe_v5_0.underlying_maturity_date.parse = TvbRange.le_uint

-- Display: Underlying Maturity Date
eurex_t7_eti_fbe_v5_0.underlying_maturity_date.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Underlying Maturity Date: No Value"
  end

  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Underlying Maturity Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Underlying Maturity Date
eurex_t7_eti_fbe_v5_0.underlying_maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.underlying_maturity_date.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.underlying_maturity_date.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.underlying_maturity_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.underlying_maturity_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Px

eurex_t7_eti_fbe_v5_0.underlying_px = {}

-- Size: Underlying Px
eurex_t7_eti_fbe_v5_0.underlying_px.size = 8

-- Parse: Underlying Px
eurex_t7_eti_fbe_v5_0.underlying_px.parse = TvbRange.le_int64

-- Display: Underlying Px
eurex_t7_eti_fbe_v5_0.underlying_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Underlying Px: No Value"
  end

  return "Underlying Px: "..value
end

-- Translate: Underlying Px
eurex_t7_eti_fbe_v5_0.underlying_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Underlying Px
eurex_t7_eti_fbe_v5_0.underlying_px.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.underlying_px.size
  local range = buffer(offset, length)
  local raw = eurex_t7_eti_fbe_v5_0.underlying_px.parse(range)
  local value = eurex_t7_eti_fbe_v5_0.underlying_px.translate(raw)
  local display = eurex_t7_eti_fbe_v5_0.underlying_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.underlying_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Qty

eurex_t7_eti_fbe_v5_0.underlying_qty = {}

-- Size: Underlying Qty
eurex_t7_eti_fbe_v5_0.underlying_qty.size = 8

-- Parse: Underlying Qty
eurex_t7_eti_fbe_v5_0.underlying_qty.parse = TvbRange.le_int64

-- Display: Underlying Qty
eurex_t7_eti_fbe_v5_0.underlying_qty.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Underlying Qty: No Value"
  end

  return "Underlying Qty: "..value
end

-- Translate: Underlying Qty
eurex_t7_eti_fbe_v5_0.underlying_qty.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Underlying Qty
eurex_t7_eti_fbe_v5_0.underlying_qty.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.underlying_qty.size
  local range = buffer(offset, length)
  local raw = eurex_t7_eti_fbe_v5_0.underlying_qty.parse(range)
  local value = eurex_t7_eti_fbe_v5_0.underlying_qty.translate(raw)
  local display = eurex_t7_eti_fbe_v5_0.underlying_qty.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.underlying_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Security Desc

eurex_t7_eti_fbe_v5_0.underlying_security_desc = {}

-- Size: Underlying Security Desc
eurex_t7_eti_fbe_v5_0.underlying_security_desc.size = 30

-- Display: Underlying Security Desc
eurex_t7_eti_fbe_v5_0.underlying_security_desc.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Security Desc: No Value"
  end

  return "Underlying Security Desc: "..value
end

-- Dissect: Underlying Security Desc
eurex_t7_eti_fbe_v5_0.underlying_security_desc.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.underlying_security_desc.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.underlying_security_desc.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Underlying Security Desc: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.underlying_security_desc, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Security Id

eurex_t7_eti_fbe_v5_0.underlying_security_id = {}

-- Size: Underlying Security Id
eurex_t7_eti_fbe_v5_0.underlying_security_id.size = 12

-- Display: Underlying Security Id
eurex_t7_eti_fbe_v5_0.underlying_security_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Security Id: No Value"
  end

  return "Underlying Security Id: "..value
end

-- Dissect: Underlying Security Id
eurex_t7_eti_fbe_v5_0.underlying_security_id.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.underlying_security_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.underlying_security_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Underlying Security Id: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.underlying_security_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Settlement Date

eurex_t7_eti_fbe_v5_0.underlying_settlement_date = {}

-- Size: Underlying Settlement Date
eurex_t7_eti_fbe_v5_0.underlying_settlement_date.size = 4

-- Parse: Underlying Settlement Date
eurex_t7_eti_fbe_v5_0.underlying_settlement_date.parse = TvbRange.le_uint

-- Display: Underlying Settlement Date
eurex_t7_eti_fbe_v5_0.underlying_settlement_date.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Underlying Settlement Date: No Value"
  end

  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Underlying Settlement Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Underlying Settlement Date
eurex_t7_eti_fbe_v5_0.underlying_settlement_date.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.underlying_settlement_date.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.underlying_settlement_date.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.underlying_settlement_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.underlying_settlement_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Stip Type

eurex_t7_eti_fbe_v5_0.underlying_stip_type = {}

-- Size: Underlying Stip Type
eurex_t7_eti_fbe_v5_0.underlying_stip_type.size = 7

-- Display: Underlying Stip Type
eurex_t7_eti_fbe_v5_0.underlying_stip_type.display = function(value)
  if value == "PAYFREQ" then
    return "Underlying Stip Type: Pay Frequency (PAYFREQ)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Stip Type: No Value"
  end

  return "Underlying Stip Type: Unknown("..value..")"
end

-- Dissect: Underlying Stip Type
eurex_t7_eti_fbe_v5_0.underlying_stip_type.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.underlying_stip_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.underlying_stip_type.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Underlying Stip Type: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.underlying_stip_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Underlying Stip Value

eurex_t7_eti_fbe_v5_0.underlying_stip_value = {}

-- Size: Underlying Stip Value
eurex_t7_eti_fbe_v5_0.underlying_stip_value.size = 32

-- Display: Underlying Stip Value
eurex_t7_eti_fbe_v5_0.underlying_stip_value.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Stip Value: No Value"
  end

  return "Underlying Stip Value: "..value
end

-- Dissect: Underlying Stip Value
eurex_t7_eti_fbe_v5_0.underlying_stip_value.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.underlying_stip_value.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eurex_t7_eti_fbe_v5_0.underlying_stip_value.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Underlying Stip Value: No Value"
  end

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.underlying_stip_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- User Status

eurex_t7_eti_fbe_v5_0.user_status = {}

-- Size: User Status
eurex_t7_eti_fbe_v5_0.user_status.size = 1

-- Parse: User Status
eurex_t7_eti_fbe_v5_0.user_status.parse = TvbRange.uint

-- Display: User Status
eurex_t7_eti_fbe_v5_0.user_status.display = function(value)
  if value == 7 then
    return "User Status: User Forced Logout (7)"
  end
  if value == 10 then
    return "User Status: User Stopped (10)"
  end
  if value == 11 then
    return "User Status: User Released (11)"
  end
  if value == 0xFF then
    return "User Status: No Value"
  end

  return "User Status: Unknown("..value..")"
end

-- Dissect: User Status
eurex_t7_eti_fbe_v5_0.user_status.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.user_status.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.user_status.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.user_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.user_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Username

eurex_t7_eti_fbe_v5_0.username = {}

-- Size: Username
eurex_t7_eti_fbe_v5_0.username.size = 4

-- Parse: Username
eurex_t7_eti_fbe_v5_0.username.parse = TvbRange.le_uint

-- Display: Username
eurex_t7_eti_fbe_v5_0.username.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Username: No Value"
  end

  return "Username: "..value
end

-- Dissect: Username
eurex_t7_eti_fbe_v5_0.username.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.username.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.username.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.username, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Var Text

eurex_t7_eti_fbe_v5_0.var_text = {}

-- Display: Var Text
eurex_t7_eti_fbe_v5_0.var_text.display = function(value)
  return "Var Text: "..value
end

-- Dissect runtime sized field: Var Text
eurex_t7_eti_fbe_v5_0.var_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = eurex_t7_eti_fbe_v5_0.var_text.display(value, packet, parent, size)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.var_text, range, value, display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Var Text Len

eurex_t7_eti_fbe_v5_0.var_text_len = {}

-- Size: Var Text Len
eurex_t7_eti_fbe_v5_0.var_text_len.size = 2

-- Parse: Var Text Len
eurex_t7_eti_fbe_v5_0.var_text_len.parse = TvbRange.le_uint

-- Display: Var Text Len
eurex_t7_eti_fbe_v5_0.var_text_len.display = function(value)
  -- Check if field has value
  if value == 0xFFFF then
    return "Var Text Len: No Value"
  end

  return "Var Text Len: "..value
end

-- Dissect: Var Text Len
eurex_t7_eti_fbe_v5_0.var_text_len.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.var_text_len.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.var_text_len.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.var_text_len.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.var_text_len, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Vega

eurex_t7_eti_fbe_v5_0.vega = {}

-- Size: Vega
eurex_t7_eti_fbe_v5_0.vega.size = 4

-- Parse: Vega
eurex_t7_eti_fbe_v5_0.vega.parse = TvbRange.le_int

-- Display: Vega
eurex_t7_eti_fbe_v5_0.vega.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Vega: No Value"
  end

  return "Vega: "..value
end

-- Dissect: Vega
eurex_t7_eti_fbe_v5_0.vega.dissect = function(buffer, offset, packet, parent)
  local length = eurex_t7_eti_fbe_v5_0.vega.size
  local range = buffer(offset, length)
  local value = eurex_t7_eti_fbe_v5_0.vega.parse(range)
  local display = eurex_t7_eti_fbe_v5_0.vega.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.vega, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Eurex T7 Eti Fbe 5.0
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Response Header Comp

eurex_t7_eti_fbe_v5_0.response_header_comp = {}

-- Size: Response Header Comp
eurex_t7_eti_fbe_v5_0.response_header_comp.size =
  eurex_t7_eti_fbe_v5_0.request_time.size + 
  eurex_t7_eti_fbe_v5_0.sending_time.size + 
  eurex_t7_eti_fbe_v5_0.msg_seq_num.size + 
  eurex_t7_eti_fbe_v5_0.pad4.size

-- Display: Response Header Comp
eurex_t7_eti_fbe_v5_0.response_header_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Response Header Comp
eurex_t7_eti_fbe_v5_0.response_header_comp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Time: UTCTimestamp
  index, request_time = eurex_t7_eti_fbe_v5_0.request_time.dissect(buffer, index, packet, parent)

  -- Sending Time: UTCTimestamp
  index, sending_time = eurex_t7_eti_fbe_v5_0.sending_time.dissect(buffer, index, packet, parent)

  -- Msg Seq Num: int
  index, msg_seq_num = eurex_t7_eti_fbe_v5_0.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Pad4: String
  if show.padding then
    index, pad4 = eurex_t7_eti_fbe_v5_0.pad4.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad4.size
  end

  return index
end

-- Dissect: Response Header Comp
eurex_t7_eti_fbe_v5_0.response_header_comp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.response_header_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.response_header_comp.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.response_header_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.response_header_comp.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- User Logout Response

eurex_t7_eti_fbe_v5_0.user_logout_response = {}

-- Read runtime size of: User Logout Response
eurex_t7_eti_fbe_v5_0.user_logout_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: User Logout Response
eurex_t7_eti_fbe_v5_0.user_logout_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Logout Response
eurex_t7_eti_fbe_v5_0.user_logout_response.fields = function(buffer, offset, packet, parent, size_of_user_logout_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Response Header Comp: Struct of 4 fields
  index, response_header_comp = eurex_t7_eti_fbe_v5_0.response_header_comp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: User Logout Response
eurex_t7_eti_fbe_v5_0.user_logout_response.dissect = function(buffer, offset, packet, parent, size_of_user_logout_response)
  local size_of_user_logout_response = eurex_t7_eti_fbe_v5_0.user_logout_response.size(buffer, offset)
  local index = offset + size_of_user_logout_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.user_logout_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.user_logout_response.fields(buffer, offset, packet, parent, size_of_user_logout_response)
    tree.set_len(parent, size_of_user_logout_response)
    local display = eurex_t7_eti_fbe_v5_0.user_logout_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.user_logout_response.fields(buffer, offset, packet, parent, size_of_user_logout_response)

    return index
  end
end

-----------------------------------------------------------------------
-- User Login Response

eurex_t7_eti_fbe_v5_0.user_login_response = {}

-- Read runtime size of: User Login Response
eurex_t7_eti_fbe_v5_0.user_login_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: User Login Response
eurex_t7_eti_fbe_v5_0.user_login_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Login Response
eurex_t7_eti_fbe_v5_0.user_login_response.fields = function(buffer, offset, packet, parent, size_of_user_login_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Response Header Comp: Struct of 4 fields
  index, response_header_comp = eurex_t7_eti_fbe_v5_0.response_header_comp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: User Login Response
eurex_t7_eti_fbe_v5_0.user_login_response.dissect = function(buffer, offset, packet, parent, size_of_user_login_response)
  local size_of_user_login_response = eurex_t7_eti_fbe_v5_0.user_login_response.size(buffer, offset)
  local index = offset + size_of_user_login_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.user_login_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.user_login_response.fields(buffer, offset, packet, parent, size_of_user_login_response)
    tree.set_len(parent, size_of_user_login_response)
    local display = eurex_t7_eti_fbe_v5_0.user_login_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.user_login_response.fields(buffer, offset, packet, parent, size_of_user_login_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Unsubscribe Response

eurex_t7_eti_fbe_v5_0.unsubscribe_response = {}

-- Read runtime size of: Unsubscribe Response
eurex_t7_eti_fbe_v5_0.unsubscribe_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Unsubscribe Response
eurex_t7_eti_fbe_v5_0.unsubscribe_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsubscribe Response
eurex_t7_eti_fbe_v5_0.unsubscribe_response.fields = function(buffer, offset, packet, parent, size_of_unsubscribe_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Response Header Comp: Struct of 4 fields
  index, response_header_comp = eurex_t7_eti_fbe_v5_0.response_header_comp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unsubscribe Response
eurex_t7_eti_fbe_v5_0.unsubscribe_response.dissect = function(buffer, offset, packet, parent, size_of_unsubscribe_response)
  local size_of_unsubscribe_response = eurex_t7_eti_fbe_v5_0.unsubscribe_response.size(buffer, offset)
  local index = offset + size_of_unsubscribe_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.unsubscribe_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.unsubscribe_response.fields(buffer, offset, packet, parent, size_of_unsubscribe_response)
    tree.set_len(parent, size_of_unsubscribe_response)
    local display = eurex_t7_eti_fbe_v5_0.unsubscribe_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.unsubscribe_response.fields(buffer, offset, packet, parent, size_of_unsubscribe_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Rbc Header Me Comp

eurex_t7_eti_fbe_v5_0.rbc_header_me_comp = {}

-- Size: Rbc Header Me Comp
eurex_t7_eti_fbe_v5_0.rbc_header_me_comp.size =
  eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_out.size + 
  eurex_t7_eti_fbe_v5_0.notification_in.size + 
  eurex_t7_eti_fbe_v5_0.sending_time.size + 
  eurex_t7_eti_fbe_v5_0.appl_sub_id.size + 
  eurex_t7_eti_fbe_v5_0.partition_id.size + 
  eurex_t7_eti_fbe_v5_0.appl_msg_id.size + 
  eurex_t7_eti_fbe_v5_0.appl_id.size + 
  eurex_t7_eti_fbe_v5_0.appl_resend_flag.size + 
  eurex_t7_eti_fbe_v5_0.last_fragment.size + 
  eurex_t7_eti_fbe_v5_0.pad7.size

-- Display: Rbc Header Me Comp
eurex_t7_eti_fbe_v5_0.rbc_header_me_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Rbc Header Me Comp
eurex_t7_eti_fbe_v5_0.rbc_header_me_comp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trd Reg Ts Time Out: UTCTimestamp
  index, trd_reg_ts_time_out = eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_out.dissect(buffer, index, packet, parent)

  -- Notification In: UTCTimestamp
  index, notification_in = eurex_t7_eti_fbe_v5_0.notification_in.dissect(buffer, index, packet, parent)

  -- Sending Time: UTCTimestamp
  index, sending_time = eurex_t7_eti_fbe_v5_0.sending_time.dissect(buffer, index, packet, parent)

  -- Appl Sub Id: int
  index, appl_sub_id = eurex_t7_eti_fbe_v5_0.appl_sub_id.dissect(buffer, index, packet, parent)

  -- Partition Id: int
  index, partition_id = eurex_t7_eti_fbe_v5_0.partition_id.dissect(buffer, index, packet, parent)

  -- Appl Msg Id: data
  index, appl_msg_id = eurex_t7_eti_fbe_v5_0.appl_msg_id.dissect(buffer, index, packet, parent)

  -- Appl Id: int
  index, appl_id = eurex_t7_eti_fbe_v5_0.appl_id.dissect(buffer, index, packet, parent)

  -- Appl Resend Flag: int
  index, appl_resend_flag = eurex_t7_eti_fbe_v5_0.appl_resend_flag.dissect(buffer, index, packet, parent)

  -- Last Fragment: int
  index, last_fragment = eurex_t7_eti_fbe_v5_0.last_fragment.dissect(buffer, index, packet, parent)

  -- Pad7: String
  if show.padding then
    index, pad7 = eurex_t7_eti_fbe_v5_0.pad7.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad7.size
  end

  return index
end

-- Dissect: Rbc Header Me Comp
eurex_t7_eti_fbe_v5_0.rbc_header_me_comp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.rbc_header_me_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.rbc_header_me_comp.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.rbc_header_me_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.rbc_header_me_comp.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trading Session Status Broadcast

eurex_t7_eti_fbe_v5_0.trading_session_status_broadcast = {}

-- Read runtime size of: Trading Session Status Broadcast
eurex_t7_eti_fbe_v5_0.trading_session_status_broadcast.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Trading Session Status Broadcast
eurex_t7_eti_fbe_v5_0.trading_session_status_broadcast.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Session Status Broadcast
eurex_t7_eti_fbe_v5_0.trading_session_status_broadcast.fields = function(buffer, offset, packet, parent, size_of_trading_session_status_broadcast)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Rbc Header Me Comp: Struct of 10 fields
  index, rbc_header_me_comp = eurex_t7_eti_fbe_v5_0.rbc_header_me_comp.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Trade Date: LocalMktDate
  index, trade_date = eurex_t7_eti_fbe_v5_0.trade_date.dissect(buffer, index, packet, parent)

  -- Trad Ses Event: int
  index, trad_ses_event = eurex_t7_eti_fbe_v5_0.trad_ses_event.dissect(buffer, index, packet, parent)

  -- Ref Appl Last Msg Id: data
  index, ref_appl_last_msg_id = eurex_t7_eti_fbe_v5_0.ref_appl_last_msg_id.dissect(buffer, index, packet, parent)

  -- Pad7: String
  if show.padding then
    index, pad7 = eurex_t7_eti_fbe_v5_0.pad7.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad7.size
  end

  return index
end

-- Dissect: Trading Session Status Broadcast
eurex_t7_eti_fbe_v5_0.trading_session_status_broadcast.dissect = function(buffer, offset, packet, parent, size_of_trading_session_status_broadcast)
  local size_of_trading_session_status_broadcast = eurex_t7_eti_fbe_v5_0.trading_session_status_broadcast.size(buffer, offset)
  local index = offset + size_of_trading_session_status_broadcast

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.trading_session_status_broadcast, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.trading_session_status_broadcast.fields(buffer, offset, packet, parent, size_of_trading_session_status_broadcast)
    tree.set_len(parent, size_of_trading_session_status_broadcast)
    local display = eurex_t7_eti_fbe_v5_0.trading_session_status_broadcast.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.trading_session_status_broadcast.fields(buffer, offset, packet, parent, size_of_trading_session_status_broadcast)

    return index
  end
end

-----------------------------------------------------------------------
-- Rbc Header Comp

eurex_t7_eti_fbe_v5_0.rbc_header_comp = {}

-- Size: Rbc Header Comp
eurex_t7_eti_fbe_v5_0.rbc_header_comp.size =
  eurex_t7_eti_fbe_v5_0.sending_time.size + 
  eurex_t7_eti_fbe_v5_0.appl_seq_num.size + 
  eurex_t7_eti_fbe_v5_0.appl_sub_id.size + 
  eurex_t7_eti_fbe_v5_0.partition_id.size + 
  eurex_t7_eti_fbe_v5_0.appl_resend_flag.size + 
  eurex_t7_eti_fbe_v5_0.appl_id.size + 
  eurex_t7_eti_fbe_v5_0.last_fragment.size + 
  eurex_t7_eti_fbe_v5_0.pad7.size

-- Display: Rbc Header Comp
eurex_t7_eti_fbe_v5_0.rbc_header_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Rbc Header Comp
eurex_t7_eti_fbe_v5_0.rbc_header_comp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestamp
  index, sending_time = eurex_t7_eti_fbe_v5_0.sending_time.dissect(buffer, index, packet, parent)

  -- Appl Seq Num: int
  index, appl_seq_num = eurex_t7_eti_fbe_v5_0.appl_seq_num.dissect(buffer, index, packet, parent)

  -- Appl Sub Id: int
  index, appl_sub_id = eurex_t7_eti_fbe_v5_0.appl_sub_id.dissect(buffer, index, packet, parent)

  -- Partition Id: int
  index, partition_id = eurex_t7_eti_fbe_v5_0.partition_id.dissect(buffer, index, packet, parent)

  -- Appl Resend Flag: int
  index, appl_resend_flag = eurex_t7_eti_fbe_v5_0.appl_resend_flag.dissect(buffer, index, packet, parent)

  -- Appl Id: int
  index, appl_id = eurex_t7_eti_fbe_v5_0.appl_id.dissect(buffer, index, packet, parent)

  -- Last Fragment: int
  index, last_fragment = eurex_t7_eti_fbe_v5_0.last_fragment.dissect(buffer, index, packet, parent)

  -- Pad7: String
  if show.padding then
    index, pad7 = eurex_t7_eti_fbe_v5_0.pad7.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad7.size
  end

  return index
end

-- Dissect: Rbc Header Comp
eurex_t7_eti_fbe_v5_0.rbc_header_comp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.rbc_header_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.rbc_header_comp.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.rbc_header_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.rbc_header_comp.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade Broadcast

eurex_t7_eti_fbe_v5_0.trade_broadcast = {}

-- Read runtime size of: Trade Broadcast
eurex_t7_eti_fbe_v5_0.trade_broadcast.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Trade Broadcast
eurex_t7_eti_fbe_v5_0.trade_broadcast.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Broadcast
eurex_t7_eti_fbe_v5_0.trade_broadcast.fields = function(buffer, offset, packet, parent, size_of_trade_broadcast)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Rbc Header Comp: Struct of 8 fields
  index, rbc_header_comp = eurex_t7_eti_fbe_v5_0.rbc_header_comp.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Related Security Id: int
  index, related_security_id = eurex_t7_eti_fbe_v5_0.related_security_id.dissect(buffer, index, packet, parent)

  -- Price: PriceType
  index, price = eurex_t7_eti_fbe_v5_0.price.dissect(buffer, index, packet, parent)

  -- Last Px: PriceType
  index, last_px = eurex_t7_eti_fbe_v5_0.last_px.dissect(buffer, index, packet, parent)

  -- Side Last Px: PriceType
  index, side_last_px = eurex_t7_eti_fbe_v5_0.side_last_px.dissect(buffer, index, packet, parent)

  -- Clearing Trade Price: PriceType
  index, clearing_trade_price = eurex_t7_eti_fbe_v5_0.clearing_trade_price.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestamp
  index, transact_time = eurex_t7_eti_fbe_v5_0.transact_time.dissect(buffer, index, packet, parent)

  -- Order Id: int
  index, order_id = eurex_t7_eti_fbe_v5_0.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int
  index, cl_ord_id = eurex_t7_eti_fbe_v5_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Trade Id: int
  index, trade_id = eurex_t7_eti_fbe_v5_0.trade_id.dissect(buffer, index, packet, parent)

  -- Orig Trade Id: int
  index, orig_trade_id = eurex_t7_eti_fbe_v5_0.orig_trade_id.dissect(buffer, index, packet, parent)

  -- Root Party Id Executing Unit: int
  index, root_party_id_executing_unit = eurex_t7_eti_fbe_v5_0.root_party_id_executing_unit.dissect(buffer, index, packet, parent)

  -- Root Party Id Session Id: int
  index, root_party_id_session_id = eurex_t7_eti_fbe_v5_0.root_party_id_session_id.dissect(buffer, index, packet, parent)

  -- Root Party Id Executing Trader: int
  index, root_party_id_executing_trader = eurex_t7_eti_fbe_v5_0.root_party_id_executing_trader.dissect(buffer, index, packet, parent)

  -- Root Party Id Clearing Unit: int
  index, root_party_id_clearing_unit = eurex_t7_eti_fbe_v5_0.root_party_id_clearing_unit.dissect(buffer, index, packet, parent)

  -- Cum Qty: Qty
  index, cum_qty = eurex_t7_eti_fbe_v5_0.cum_qty.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Qty
  index, leaves_qty = eurex_t7_eti_fbe_v5_0.leaves_qty.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Related Symbol: int
  index, related_symbol = eurex_t7_eti_fbe_v5_0.related_symbol.dissect(buffer, index, packet, parent)

  -- Last Qty: Qty
  index, last_qty = eurex_t7_eti_fbe_v5_0.last_qty.dissect(buffer, index, packet, parent)

  -- Side Last Qty: int
  index, side_last_qty = eurex_t7_eti_fbe_v5_0.side_last_qty.dissect(buffer, index, packet, parent)

  -- Clearing Trade Qty: Qty
  index, clearing_trade_qty = eurex_t7_eti_fbe_v5_0.clearing_trade_qty.dissect(buffer, index, packet, parent)

  -- Side Trade Id: int
  index, side_trade_id = eurex_t7_eti_fbe_v5_0.side_trade_id.dissect(buffer, index, packet, parent)

  -- Match Date: LocalMktDate
  index, match_date = eurex_t7_eti_fbe_v5_0.match_date.dissect(buffer, index, packet, parent)

  -- Trd Match Id: int
  index, trd_match_id = eurex_t7_eti_fbe_v5_0.trd_match_id.dissect(buffer, index, packet, parent)

  -- Strategy Link Id: int
  index, strategy_link_id = eurex_t7_eti_fbe_v5_0.strategy_link_id.dissect(buffer, index, packet, parent)

  -- Tot Num Trade Reports: int
  index, tot_num_trade_reports = eurex_t7_eti_fbe_v5_0.tot_num_trade_reports.dissect(buffer, index, packet, parent)

  -- Multi Leg Reporting Type: int
  index, multi_leg_reporting_type = eurex_t7_eti_fbe_v5_0.multi_leg_reporting_type.dissect(buffer, index, packet, parent)

  -- Trade Report Type: int
  index, trade_report_type = eurex_t7_eti_fbe_v5_0.trade_report_type.dissect(buffer, index, packet, parent)

  -- Transfer Reason: int
  index, transfer_reason = eurex_t7_eti_fbe_v5_0.transfer_reason.dissect(buffer, index, packet, parent)

  -- Root Party Id Beneficiary: Freetext
  index, root_party_id_beneficiary = eurex_t7_eti_fbe_v5_0.root_party_id_beneficiary.dissect(buffer, index, packet, parent)

  -- Root Party Id Take Up Trading Firm: AlphaNumeric
  index, root_party_id_take_up_trading_firm = eurex_t7_eti_fbe_v5_0.root_party_id_take_up_trading_firm.dissect(buffer, index, packet, parent)

  -- Root Party Id Order Origination Firm: AlphaNumeric
  index, root_party_id_order_origination_firm = eurex_t7_eti_fbe_v5_0.root_party_id_order_origination_firm.dissect(buffer, index, packet, parent)

  -- Match Type: int
  index, match_type = eurex_t7_eti_fbe_v5_0.match_type.dissect(buffer, index, packet, parent)

  -- Match Sub Type: int
  index, match_sub_type = eurex_t7_eti_fbe_v5_0.match_sub_type.dissect(buffer, index, packet, parent)

  -- Side: int
  index, side = eurex_t7_eti_fbe_v5_0.side.dissect(buffer, index, packet, parent)

  -- Side Liquidity Ind: int
  index, side_liquidity_ind = eurex_t7_eti_fbe_v5_0.side_liquidity_ind.dissect(buffer, index, packet, parent)

  -- Trading Capacity: int
  index, trading_capacity = eurex_t7_eti_fbe_v5_0.trading_capacity.dissect(buffer, index, packet, parent)

  -- Account: String
  index, account = eurex_t7_eti_fbe_v5_0.account.dissect(buffer, index, packet, parent)

  -- Root Party Id Position Account: String
  index, root_party_id_position_account = eurex_t7_eti_fbe_v5_0.root_party_id_position_account.dissect(buffer, index, packet, parent)

  -- Position Effect: char
  index, position_effect = eurex_t7_eti_fbe_v5_0.position_effect.dissect(buffer, index, packet, parent)

  -- Cust Order Handling Inst: Freetext
  index, cust_order_handling_inst = eurex_t7_eti_fbe_v5_0.cust_order_handling_inst.dissect(buffer, index, packet, parent)

  -- Free Text 1: Freetext
  index, free_text_1 = eurex_t7_eti_fbe_v5_0.free_text_1.dissect(buffer, index, packet, parent)

  -- Free Text 2: Freetext
  index, free_text_2 = eurex_t7_eti_fbe_v5_0.free_text_2.dissect(buffer, index, packet, parent)

  -- Free Text 3: Freetext
  index, free_text_3 = eurex_t7_eti_fbe_v5_0.free_text_3.dissect(buffer, index, packet, parent)

  -- Order Category: char
  index, order_category = eurex_t7_eti_fbe_v5_0.order_category.dissect(buffer, index, packet, parent)

  -- Ord Type: int
  index, ord_type = eurex_t7_eti_fbe_v5_0.ord_type.dissect(buffer, index, packet, parent)

  -- Related Product Complex: int
  index, related_product_complex = eurex_t7_eti_fbe_v5_0.related_product_complex.dissect(buffer, index, packet, parent)

  -- Order Side: int
  index, order_side = eurex_t7_eti_fbe_v5_0.order_side.dissect(buffer, index, packet, parent)

  -- Root Party Clearing Organization: Freetext
  index, root_party_clearing_organization = eurex_t7_eti_fbe_v5_0.root_party_clearing_organization.dissect(buffer, index, packet, parent)

  -- Root Party Executing Firm: Freetext
  index, root_party_executing_firm = eurex_t7_eti_fbe_v5_0.root_party_executing_firm.dissect(buffer, index, packet, parent)

  -- Root Party Executing Trader: Freetext
  index, root_party_executing_trader = eurex_t7_eti_fbe_v5_0.root_party_executing_trader.dissect(buffer, index, packet, parent)

  -- Root Party Clearing Firm: Freetext
  index, root_party_clearing_firm = eurex_t7_eti_fbe_v5_0.root_party_clearing_firm.dissect(buffer, index, packet, parent)

  -- Pad3: String
  if show.padding then
    index, pad3 = eurex_t7_eti_fbe_v5_0.pad3.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad3.size
  end

  return index
end

-- Dissect: Trade Broadcast
eurex_t7_eti_fbe_v5_0.trade_broadcast.dissect = function(buffer, offset, packet, parent, size_of_trade_broadcast)
  local size_of_trade_broadcast = eurex_t7_eti_fbe_v5_0.trade_broadcast.size(buffer, offset)
  local index = offset + size_of_trade_broadcast

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.trade_broadcast, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.trade_broadcast.fields(buffer, offset, packet, parent, size_of_trade_broadcast)
    tree.set_len(parent, size_of_trade_broadcast)
    local display = eurex_t7_eti_fbe_v5_0.trade_broadcast.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.trade_broadcast.fields(buffer, offset, packet, parent, size_of_trade_broadcast)

    return index
  end
end

-----------------------------------------------------------------------
-- Notif Header Comp

eurex_t7_eti_fbe_v5_0.notif_header_comp = {}

-- Size: Notif Header Comp
eurex_t7_eti_fbe_v5_0.notif_header_comp.size =
  eurex_t7_eti_fbe_v5_0.sending_time.size

-- Display: Notif Header Comp
eurex_t7_eti_fbe_v5_0.notif_header_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Notif Header Comp
eurex_t7_eti_fbe_v5_0.notif_header_comp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestamp
  index, sending_time = eurex_t7_eti_fbe_v5_0.sending_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Notif Header Comp
eurex_t7_eti_fbe_v5_0.notif_header_comp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.notif_header_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.notif_header_comp.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.notif_header_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.notif_header_comp.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Throttle Update Notification

eurex_t7_eti_fbe_v5_0.throttle_update_notification = {}

-- Read runtime size of: Throttle Update Notification
eurex_t7_eti_fbe_v5_0.throttle_update_notification.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Throttle Update Notification
eurex_t7_eti_fbe_v5_0.throttle_update_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Throttle Update Notification
eurex_t7_eti_fbe_v5_0.throttle_update_notification.fields = function(buffer, offset, packet, parent, size_of_throttle_update_notification)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Notif Header Comp: Struct of 1 fields
  index, notif_header_comp = eurex_t7_eti_fbe_v5_0.notif_header_comp.dissect(buffer, index, packet, parent)

  -- Throttle Time Interval: int
  index, throttle_time_interval = eurex_t7_eti_fbe_v5_0.throttle_time_interval.dissect(buffer, index, packet, parent)

  -- Throttle No Msgs: int
  index, throttle_no_msgs = eurex_t7_eti_fbe_v5_0.throttle_no_msgs.dissect(buffer, index, packet, parent)

  -- Throttle Disconnect Limit: int
  index, throttle_disconnect_limit = eurex_t7_eti_fbe_v5_0.throttle_disconnect_limit.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Throttle Update Notification
eurex_t7_eti_fbe_v5_0.throttle_update_notification.dissect = function(buffer, offset, packet, parent, size_of_throttle_update_notification)
  local size_of_throttle_update_notification = eurex_t7_eti_fbe_v5_0.throttle_update_notification.size(buffer, offset)
  local index = offset + size_of_throttle_update_notification

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.throttle_update_notification, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.throttle_update_notification.fields(buffer, offset, packet, parent, size_of_throttle_update_notification)
    tree.set_len(parent, size_of_throttle_update_notification)
    local display = eurex_t7_eti_fbe_v5_0.throttle_update_notification.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.throttle_update_notification.fields(buffer, offset, packet, parent, size_of_throttle_update_notification)

    return index
  end
end

-----------------------------------------------------------------------
-- Tm Trading Session Status Broadcast

eurex_t7_eti_fbe_v5_0.tm_trading_session_status_broadcast = {}

-- Read runtime size of: Tm Trading Session Status Broadcast
eurex_t7_eti_fbe_v5_0.tm_trading_session_status_broadcast.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Tm Trading Session Status Broadcast
eurex_t7_eti_fbe_v5_0.tm_trading_session_status_broadcast.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tm Trading Session Status Broadcast
eurex_t7_eti_fbe_v5_0.tm_trading_session_status_broadcast.fields = function(buffer, offset, packet, parent, size_of_tm_trading_session_status_broadcast)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Rbc Header Comp: Struct of 8 fields
  index, rbc_header_comp = eurex_t7_eti_fbe_v5_0.rbc_header_comp.dissect(buffer, index, packet, parent)

  -- Trad Ses Event: int
  index, trad_ses_event = eurex_t7_eti_fbe_v5_0.trad_ses_event.dissect(buffer, index, packet, parent)

  -- Pad7: String
  if show.padding then
    index, pad7 = eurex_t7_eti_fbe_v5_0.pad7.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad7.size
  end

  return index
end

-- Dissect: Tm Trading Session Status Broadcast
eurex_t7_eti_fbe_v5_0.tm_trading_session_status_broadcast.dissect = function(buffer, offset, packet, parent, size_of_tm_trading_session_status_broadcast)
  local size_of_tm_trading_session_status_broadcast = eurex_t7_eti_fbe_v5_0.tm_trading_session_status_broadcast.size(buffer, offset)
  local index = offset + size_of_tm_trading_session_status_broadcast

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.tm_trading_session_status_broadcast, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.tm_trading_session_status_broadcast.fields(buffer, offset, packet, parent, size_of_tm_trading_session_status_broadcast)
    tree.set_len(parent, size_of_tm_trading_session_status_broadcast)
    local display = eurex_t7_eti_fbe_v5_0.tm_trading_session_status_broadcast.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.tm_trading_session_status_broadcast.fields(buffer, offset, packet, parent, size_of_tm_trading_session_status_broadcast)

    return index
  end
end

-----------------------------------------------------------------------
-- Underlying Stip Grp Comp

eurex_t7_eti_fbe_v5_0.underlying_stip_grp_comp = {}

-- Size: Underlying Stip Grp Comp
eurex_t7_eti_fbe_v5_0.underlying_stip_grp_comp.size =
  eurex_t7_eti_fbe_v5_0.underlying_stip_value.size + 
  eurex_t7_eti_fbe_v5_0.underlying_stip_type.size + 
  eurex_t7_eti_fbe_v5_0.pad1.size

-- Display: Underlying Stip Grp Comp
eurex_t7_eti_fbe_v5_0.underlying_stip_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Stip Grp Comp
eurex_t7_eti_fbe_v5_0.underlying_stip_grp_comp.fields = function(buffer, offset, packet, parent, underlying_stip_grp_comp_index)
  local index = offset

  -- Implicit Underlying Stip Grp Comp Index
  if underlying_stip_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.underlying_stip_grp_comp_index, underlying_stip_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Underlying Stip Value: String
  index, underlying_stip_value = eurex_t7_eti_fbe_v5_0.underlying_stip_value.dissect(buffer, index, packet, parent)

  -- Underlying Stip Type: String
  index, underlying_stip_type = eurex_t7_eti_fbe_v5_0.underlying_stip_type.dissect(buffer, index, packet, parent)

  -- Pad1: String
  if show.padding then
    index, pad1 = eurex_t7_eti_fbe_v5_0.pad1.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad1.size
  end

  return index
end

-- Dissect: Underlying Stip Grp Comp
eurex_t7_eti_fbe_v5_0.underlying_stip_grp_comp.dissect = function(buffer, offset, packet, parent, underlying_stip_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.underlying_stip_grp_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.underlying_stip_grp_comp.fields(buffer, offset, packet, parent, underlying_stip_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.underlying_stip_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.underlying_stip_grp_comp.fields(buffer, offset, packet, parent, underlying_stip_grp_comp_index)
  end
end

-----------------------------------------------------------------------
-- Instrument Attribute Grp Comp

eurex_t7_eti_fbe_v5_0.instrument_attribute_grp_comp = {}

-- Size: Instrument Attribute Grp Comp
eurex_t7_eti_fbe_v5_0.instrument_attribute_grp_comp.size =
  eurex_t7_eti_fbe_v5_0.instr_attrib_type.size + 
  eurex_t7_eti_fbe_v5_0.instr_attrib_value.size + 
  eurex_t7_eti_fbe_v5_0.pad7.size

-- Display: Instrument Attribute Grp Comp
eurex_t7_eti_fbe_v5_0.instrument_attribute_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Attribute Grp Comp
eurex_t7_eti_fbe_v5_0.instrument_attribute_grp_comp.fields = function(buffer, offset, packet, parent, instrument_attribute_grp_comp_index)
  local index = offset

  -- Implicit Instrument Attribute Grp Comp Index
  if instrument_attribute_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.instrument_attribute_grp_comp_index, instrument_attribute_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Instr Attrib Type: int
  index, instr_attrib_type = eurex_t7_eti_fbe_v5_0.instr_attrib_type.dissect(buffer, index, packet, parent)

  -- Instr Attrib Value: String
  index, instr_attrib_value = eurex_t7_eti_fbe_v5_0.instr_attrib_value.dissect(buffer, index, packet, parent)

  -- Pad7: String
  if show.padding then
    index, pad7 = eurex_t7_eti_fbe_v5_0.pad7.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad7.size
  end

  return index
end

-- Dissect: Instrument Attribute Grp Comp
eurex_t7_eti_fbe_v5_0.instrument_attribute_grp_comp.dissect = function(buffer, offset, packet, parent, instrument_attribute_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.instrument_attribute_grp_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.instrument_attribute_grp_comp.fields(buffer, offset, packet, parent, instrument_attribute_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.instrument_attribute_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.instrument_attribute_grp_comp.fields(buffer, offset, packet, parent, instrument_attribute_grp_comp_index)
  end
end

-----------------------------------------------------------------------
-- Instrument Event Grp Comp

eurex_t7_eti_fbe_v5_0.instrument_event_grp_comp = {}

-- Size: Instrument Event Grp Comp
eurex_t7_eti_fbe_v5_0.instrument_event_grp_comp.size =
  eurex_t7_eti_fbe_v5_0.event_date.size + 
  eurex_t7_eti_fbe_v5_0.event_type.size + 
  eurex_t7_eti_fbe_v5_0.pad3.size

-- Display: Instrument Event Grp Comp
eurex_t7_eti_fbe_v5_0.instrument_event_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Event Grp Comp
eurex_t7_eti_fbe_v5_0.instrument_event_grp_comp.fields = function(buffer, offset, packet, parent, instrument_event_grp_comp_index)
  local index = offset

  -- Implicit Instrument Event Grp Comp Index
  if instrument_event_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.instrument_event_grp_comp_index, instrument_event_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Event Date: LocalMktDate
  index, event_date = eurex_t7_eti_fbe_v5_0.event_date.dissect(buffer, index, packet, parent)

  -- Event Type: int
  index, event_type = eurex_t7_eti_fbe_v5_0.event_type.dissect(buffer, index, packet, parent)

  -- Pad3: String
  if show.padding then
    index, pad3 = eurex_t7_eti_fbe_v5_0.pad3.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad3.size
  end

  return index
end

-- Dissect: Instrument Event Grp Comp
eurex_t7_eti_fbe_v5_0.instrument_event_grp_comp.dissect = function(buffer, offset, packet, parent, instrument_event_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.instrument_event_grp_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.instrument_event_grp_comp.fields(buffer, offset, packet, parent, instrument_event_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.instrument_event_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.instrument_event_grp_comp.fields(buffer, offset, packet, parent, instrument_event_grp_comp_index)
  end
end

-----------------------------------------------------------------------
-- Side Alloc Ext Grp Comp

eurex_t7_eti_fbe_v5_0.side_alloc_ext_grp_comp = {}

-- Size: Side Alloc Ext Grp Comp
eurex_t7_eti_fbe_v5_0.side_alloc_ext_grp_comp.size =
  eurex_t7_eti_fbe_v5_0.compliance_id.size + 
  eurex_t7_eti_fbe_v5_0.individual_alloc_id.size + 
  eurex_t7_eti_fbe_v5_0.alloc_qty.size + 
  eurex_t7_eti_fbe_v5_0.party_executing_firm.size + 
  eurex_t7_eti_fbe_v5_0.party_executing_trader.size + 
  eurex_t7_eti_fbe_v5_0.side.size + 
  eurex_t7_eti_fbe_v5_0.trade_alloc_status.size + 
  eurex_t7_eti_fbe_v5_0.trading_capacity.size + 
  eurex_t7_eti_fbe_v5_0.position_effect.size + 
  eurex_t7_eti_fbe_v5_0.account.size + 
  eurex_t7_eti_fbe_v5_0.party_id_position_account.size + 
  eurex_t7_eti_fbe_v5_0.party_id_take_up_trading_firm.size + 
  eurex_t7_eti_fbe_v5_0.free_text_1.size + 
  eurex_t7_eti_fbe_v5_0.free_text_2.size + 
  eurex_t7_eti_fbe_v5_0.free_text_3.size + 
  eurex_t7_eti_fbe_v5_0.party_id_order_origination_firm.size + 
  eurex_t7_eti_fbe_v5_0.party_id_beneficiary.size + 
  eurex_t7_eti_fbe_v5_0.party_id_location_id.size + 
  eurex_t7_eti_fbe_v5_0.cust_order_handling_inst.size + 
  eurex_t7_eti_fbe_v5_0.compliance_text.size + 
  eurex_t7_eti_fbe_v5_0.pad7.size

-- Display: Side Alloc Ext Grp Comp
eurex_t7_eti_fbe_v5_0.side_alloc_ext_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Side Alloc Ext Grp Comp
eurex_t7_eti_fbe_v5_0.side_alloc_ext_grp_comp.fields = function(buffer, offset, packet, parent, side_alloc_ext_grp_comp_index)
  local index = offset

  -- Implicit Side Alloc Ext Grp Comp Index
  if side_alloc_ext_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.side_alloc_ext_grp_comp_index, side_alloc_ext_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Compliance Id: int
  index, compliance_id = eurex_t7_eti_fbe_v5_0.compliance_id.dissect(buffer, index, packet, parent)

  -- Individual Alloc Id: int
  index, individual_alloc_id = eurex_t7_eti_fbe_v5_0.individual_alloc_id.dissect(buffer, index, packet, parent)

  -- Alloc Qty: Qty
  index, alloc_qty = eurex_t7_eti_fbe_v5_0.alloc_qty.dissect(buffer, index, packet, parent)

  -- Party Executing Firm: AlphaNumeric
  index, party_executing_firm = eurex_t7_eti_fbe_v5_0.party_executing_firm.dissect(buffer, index, packet, parent)

  -- Party Executing Trader: AlphaNumeric
  index, party_executing_trader = eurex_t7_eti_fbe_v5_0.party_executing_trader.dissect(buffer, index, packet, parent)

  -- Side: int
  index, side = eurex_t7_eti_fbe_v5_0.side.dissect(buffer, index, packet, parent)

  -- Trade Alloc Status: int
  index, trade_alloc_status = eurex_t7_eti_fbe_v5_0.trade_alloc_status.dissect(buffer, index, packet, parent)

  -- Trading Capacity: int
  index, trading_capacity = eurex_t7_eti_fbe_v5_0.trading_capacity.dissect(buffer, index, packet, parent)

  -- Position Effect: char
  index, position_effect = eurex_t7_eti_fbe_v5_0.position_effect.dissect(buffer, index, packet, parent)

  -- Account: String
  index, account = eurex_t7_eti_fbe_v5_0.account.dissect(buffer, index, packet, parent)

  -- Party Id Position Account: String
  index, party_id_position_account = eurex_t7_eti_fbe_v5_0.party_id_position_account.dissect(buffer, index, packet, parent)

  -- Party Id Take Up Trading Firm: AlphaNumeric
  index, party_id_take_up_trading_firm = eurex_t7_eti_fbe_v5_0.party_id_take_up_trading_firm.dissect(buffer, index, packet, parent)

  -- Free Text 1: Freetext
  index, free_text_1 = eurex_t7_eti_fbe_v5_0.free_text_1.dissect(buffer, index, packet, parent)

  -- Free Text 2: Freetext
  index, free_text_2 = eurex_t7_eti_fbe_v5_0.free_text_2.dissect(buffer, index, packet, parent)

  -- Free Text 3: Freetext
  index, free_text_3 = eurex_t7_eti_fbe_v5_0.free_text_3.dissect(buffer, index, packet, parent)

  -- Party Id Order Origination Firm: AlphaNumeric
  index, party_id_order_origination_firm = eurex_t7_eti_fbe_v5_0.party_id_order_origination_firm.dissect(buffer, index, packet, parent)

  -- Party Id Beneficiary: AlphaNumeric
  index, party_id_beneficiary = eurex_t7_eti_fbe_v5_0.party_id_beneficiary.dissect(buffer, index, packet, parent)

  -- Party Id Location Id: String
  index, party_id_location_id = eurex_t7_eti_fbe_v5_0.party_id_location_id.dissect(buffer, index, packet, parent)

  -- Cust Order Handling Inst: Freetext
  index, cust_order_handling_inst = eurex_t7_eti_fbe_v5_0.cust_order_handling_inst.dissect(buffer, index, packet, parent)

  -- Compliance Text: Freetext
  index, compliance_text = eurex_t7_eti_fbe_v5_0.compliance_text.dissect(buffer, index, packet, parent)

  -- Pad7: String
  if show.padding then
    index, pad7 = eurex_t7_eti_fbe_v5_0.pad7.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad7.size
  end

  return index
end

-- Dissect: Side Alloc Ext Grp Comp
eurex_t7_eti_fbe_v5_0.side_alloc_ext_grp_comp.dissect = function(buffer, offset, packet, parent, side_alloc_ext_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.side_alloc_ext_grp_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.side_alloc_ext_grp_comp.fields(buffer, offset, packet, parent, side_alloc_ext_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.side_alloc_ext_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.side_alloc_ext_grp_comp.fields(buffer, offset, packet, parent, side_alloc_ext_grp_comp_index)
  end
end

-----------------------------------------------------------------------
-- Tes Upload Broadcast

eurex_t7_eti_fbe_v5_0.tes_upload_broadcast = {}

-- Read runtime size of: Tes Upload Broadcast
eurex_t7_eti_fbe_v5_0.tes_upload_broadcast.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Tes Upload Broadcast
eurex_t7_eti_fbe_v5_0.tes_upload_broadcast.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tes Upload Broadcast
eurex_t7_eti_fbe_v5_0.tes_upload_broadcast.fields = function(buffer, offset, packet, parent, size_of_tes_upload_broadcast)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Rbc Header Comp: Struct of 8 fields
  index, rbc_header_comp = eurex_t7_eti_fbe_v5_0.rbc_header_comp.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Last Px: PriceType
  index, last_px = eurex_t7_eti_fbe_v5_0.last_px.dissect(buffer, index, packet, parent)

  -- Trans Bkd Time: UTCTimestamp
  index, trans_bkd_time = eurex_t7_eti_fbe_v5_0.trans_bkd_time.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestamp
  index, transact_time = eurex_t7_eti_fbe_v5_0.transact_time.dissect(buffer, index, packet, parent)

  -- Underlying Px: PriceType
  index, underlying_px = eurex_t7_eti_fbe_v5_0.underlying_px.dissect(buffer, index, packet, parent)

  -- Underlying Qty: PriceType
  index, underlying_qty = eurex_t7_eti_fbe_v5_0.underlying_qty.dissect(buffer, index, packet, parent)

  -- Related Close Price: floatDecimal6
  index, related_close_price = eurex_t7_eti_fbe_v5_0.related_close_price.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Package Id: int
  index, package_id = eurex_t7_eti_fbe_v5_0.package_id.dissect(buffer, index, packet, parent)

  -- Tes Exec Id: int
  index, tes_exec_id = eurex_t7_eti_fbe_v5_0.tes_exec_id.dissect(buffer, index, packet, parent)

  -- Underlying Settlement Date: LocalMktDate
  index, underlying_settlement_date = eurex_t7_eti_fbe_v5_0.underlying_settlement_date.dissect(buffer, index, packet, parent)

  -- Underlying Maturity Date: LocalMktDate
  index, underlying_maturity_date = eurex_t7_eti_fbe_v5_0.underlying_maturity_date.dissect(buffer, index, packet, parent)

  -- Related Trade Id: int
  index, related_trade_id = eurex_t7_eti_fbe_v5_0.related_trade_id.dissect(buffer, index, packet, parent)

  -- Related Market Segment Id: int
  index, related_market_segment_id = eurex_t7_eti_fbe_v5_0.related_market_segment_id.dissect(buffer, index, packet, parent)

  -- Related Trade Quantity: Qty
  index, related_trade_quantity = eurex_t7_eti_fbe_v5_0.related_trade_quantity.dissect(buffer, index, packet, parent)

  -- Trd Type: int
  index, trd_type = eurex_t7_eti_fbe_v5_0.trd_type.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eurex_t7_eti_fbe_v5_0.product_complex.dissect(buffer, index, packet, parent)

  -- Trade Report Type: int
  index, trade_report_type = eurex_t7_eti_fbe_v5_0.trade_report_type.dissect(buffer, index, packet, parent)

  -- Trade Publish Indicator: int
  index, trade_publish_indicator = eurex_t7_eti_fbe_v5_0.trade_publish_indicator.dissect(buffer, index, packet, parent)

  -- No Side Allocs: Counter
  index, no_side_allocs = eurex_t7_eti_fbe_v5_0.no_side_allocs.dissect(buffer, index, packet, parent)

  -- No Events: Counter
  index, no_events = eurex_t7_eti_fbe_v5_0.no_events.dissect(buffer, index, packet, parent)

  -- No Instr Attrib: Counter
  index, no_instr_attrib = eurex_t7_eti_fbe_v5_0.no_instr_attrib.dissect(buffer, index, packet, parent)

  -- No Underlying Stips: Counter
  index, no_underlying_stips = eurex_t7_eti_fbe_v5_0.no_underlying_stips.dissect(buffer, index, packet, parent)

  -- Hedge Type: int
  index, hedge_type = eurex_t7_eti_fbe_v5_0.hedge_type.dissect(buffer, index, packet, parent)

  -- Party Id Settlement Location: int
  index, party_id_settlement_location = eurex_t7_eti_fbe_v5_0.party_id_settlement_location.dissect(buffer, index, packet, parent)

  -- Message Event Source: char
  index, message_event_source = eurex_t7_eti_fbe_v5_0.message_event_source.dissect(buffer, index, packet, parent)

  -- Trade Report Id: String
  index, trade_report_id = eurex_t7_eti_fbe_v5_0.trade_report_id.dissect(buffer, index, packet, parent)

  -- Root Party Executing Firm: Freetext
  index, root_party_executing_firm = eurex_t7_eti_fbe_v5_0.root_party_executing_firm.dissect(buffer, index, packet, parent)

  -- Root Party Executing Trader: Freetext
  index, root_party_executing_trader = eurex_t7_eti_fbe_v5_0.root_party_executing_trader.dissect(buffer, index, packet, parent)

  -- Underlying Security Id: ISIN
  index, underlying_security_id = eurex_t7_eti_fbe_v5_0.underlying_security_id.dissect(buffer, index, packet, parent)

  -- Underlying Security Desc: String
  index, underlying_security_desc = eurex_t7_eti_fbe_v5_0.underlying_security_desc.dissect(buffer, index, packet, parent)

  -- Underlying Currency: CurrencyType
  index, underlying_currency = eurex_t7_eti_fbe_v5_0.underlying_currency.dissect(buffer, index, packet, parent)

  -- Underlying Issuer: String
  index, underlying_issuer = eurex_t7_eti_fbe_v5_0.underlying_issuer.dissect(buffer, index, packet, parent)

  -- Pad2v2: String
  if show.padding then
    index, pad2v2 = eurex_t7_eti_fbe_v5_0.pad2v2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2v2.size
  end

  -- Repeating: Side Alloc Ext Grp Comp
  if no_side_allocs ~= 0xFF then
    for side_alloc_ext_grp_comp_index = 1, no_side_allocs do
      index, side_alloc_ext_grp_comp = eurex_t7_eti_fbe_v5_0.side_alloc_ext_grp_comp.dissect(buffer, index, packet, parent, side_alloc_ext_grp_comp_index)
    end
  end

  -- Repeating: Instrument Event Grp Comp
  if no_events ~= 0xFF then
    for instrument_event_grp_comp_index = 1, no_events do
      index, instrument_event_grp_comp = eurex_t7_eti_fbe_v5_0.instrument_event_grp_comp.dissect(buffer, index, packet, parent, instrument_event_grp_comp_index)
    end
  end

  -- Repeating: Instrument Attribute Grp Comp
  if no_instr_attrib ~= 0xFF then
    for instrument_attribute_grp_comp_index = 1, no_instr_attrib do
      index, instrument_attribute_grp_comp = eurex_t7_eti_fbe_v5_0.instrument_attribute_grp_comp.dissect(buffer, index, packet, parent, instrument_attribute_grp_comp_index)
    end
  end

  -- Repeating: Underlying Stip Grp Comp
  if no_underlying_stips ~= 0xFF then
    for underlying_stip_grp_comp_index = 1, no_underlying_stips do
      index, underlying_stip_grp_comp = eurex_t7_eti_fbe_v5_0.underlying_stip_grp_comp.dissect(buffer, index, packet, parent, underlying_stip_grp_comp_index)
    end
  end

  return index
end

-- Dissect: Tes Upload Broadcast
eurex_t7_eti_fbe_v5_0.tes_upload_broadcast.dissect = function(buffer, offset, packet, parent, size_of_tes_upload_broadcast)
  local size_of_tes_upload_broadcast = eurex_t7_eti_fbe_v5_0.tes_upload_broadcast.size(buffer, offset)
  local index = offset + size_of_tes_upload_broadcast

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.tes_upload_broadcast, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.tes_upload_broadcast.fields(buffer, offset, packet, parent, size_of_tes_upload_broadcast)
    tree.set_len(parent, size_of_tes_upload_broadcast)
    local display = eurex_t7_eti_fbe_v5_0.tes_upload_broadcast.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.tes_upload_broadcast.fields(buffer, offset, packet, parent, size_of_tes_upload_broadcast)

    return index
  end
end

-----------------------------------------------------------------------
-- Tes Trading Session Status Broadcast

eurex_t7_eti_fbe_v5_0.tes_trading_session_status_broadcast = {}

-- Read runtime size of: Tes Trading Session Status Broadcast
eurex_t7_eti_fbe_v5_0.tes_trading_session_status_broadcast.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Tes Trading Session Status Broadcast
eurex_t7_eti_fbe_v5_0.tes_trading_session_status_broadcast.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tes Trading Session Status Broadcast
eurex_t7_eti_fbe_v5_0.tes_trading_session_status_broadcast.fields = function(buffer, offset, packet, parent, size_of_tes_trading_session_status_broadcast)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Rbc Header Comp: Struct of 8 fields
  index, rbc_header_comp = eurex_t7_eti_fbe_v5_0.rbc_header_comp.dissect(buffer, index, packet, parent)

  -- Trade Date: LocalMktDate
  index, trade_date = eurex_t7_eti_fbe_v5_0.trade_date.dissect(buffer, index, packet, parent)

  -- Trad Ses Event: int
  index, trad_ses_event = eurex_t7_eti_fbe_v5_0.trad_ses_event.dissect(buffer, index, packet, parent)

  -- Pad3: String
  if show.padding then
    index, pad3 = eurex_t7_eti_fbe_v5_0.pad3.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad3.size
  end

  return index
end

-- Dissect: Tes Trading Session Status Broadcast
eurex_t7_eti_fbe_v5_0.tes_trading_session_status_broadcast.dissect = function(buffer, offset, packet, parent, size_of_tes_trading_session_status_broadcast)
  local size_of_tes_trading_session_status_broadcast = eurex_t7_eti_fbe_v5_0.tes_trading_session_status_broadcast.size(buffer, offset)
  local index = offset + size_of_tes_trading_session_status_broadcast

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.tes_trading_session_status_broadcast, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.tes_trading_session_status_broadcast.fields(buffer, offset, packet, parent, size_of_tes_trading_session_status_broadcast)
    tree.set_len(parent, size_of_tes_trading_session_status_broadcast)
    local display = eurex_t7_eti_fbe_v5_0.tes_trading_session_status_broadcast.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.tes_trading_session_status_broadcast.fields(buffer, offset, packet, parent, size_of_tes_trading_session_status_broadcast)

    return index
  end
end

-----------------------------------------------------------------------
-- Tes Trade Broadcast

eurex_t7_eti_fbe_v5_0.tes_trade_broadcast = {}

-- Read runtime size of: Tes Trade Broadcast
eurex_t7_eti_fbe_v5_0.tes_trade_broadcast.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Tes Trade Broadcast
eurex_t7_eti_fbe_v5_0.tes_trade_broadcast.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tes Trade Broadcast
eurex_t7_eti_fbe_v5_0.tes_trade_broadcast.fields = function(buffer, offset, packet, parent, size_of_tes_trade_broadcast)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Rbc Header Comp: Struct of 8 fields
  index, rbc_header_comp = eurex_t7_eti_fbe_v5_0.rbc_header_comp.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Last Px: PriceType
  index, last_px = eurex_t7_eti_fbe_v5_0.last_px.dissect(buffer, index, packet, parent)

  -- Clearing Trade Price: PriceType
  index, clearing_trade_price = eurex_t7_eti_fbe_v5_0.clearing_trade_price.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestamp
  index, transact_time = eurex_t7_eti_fbe_v5_0.transact_time.dissect(buffer, index, packet, parent)

  -- Related Security Id: int
  index, related_security_id = eurex_t7_eti_fbe_v5_0.related_security_id.dissect(buffer, index, packet, parent)

  -- Package Id: int
  index, package_id = eurex_t7_eti_fbe_v5_0.package_id.dissect(buffer, index, packet, parent)

  -- Last Qty: Qty
  index, last_qty = eurex_t7_eti_fbe_v5_0.last_qty.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Trade Id: int
  index, trade_id = eurex_t7_eti_fbe_v5_0.trade_id.dissect(buffer, index, packet, parent)

  -- Trade Date: LocalMktDate
  index, trade_date = eurex_t7_eti_fbe_v5_0.trade_date.dissect(buffer, index, packet, parent)

  -- Side Trade Id: int
  index, side_trade_id = eurex_t7_eti_fbe_v5_0.side_trade_id.dissect(buffer, index, packet, parent)

  -- Root Party Id Session Id: int
  index, root_party_id_session_id = eurex_t7_eti_fbe_v5_0.root_party_id_session_id.dissect(buffer, index, packet, parent)

  -- Orig Trade Id: int
  index, orig_trade_id = eurex_t7_eti_fbe_v5_0.orig_trade_id.dissect(buffer, index, packet, parent)

  -- Clearing Trade Qty: Qty
  index, clearing_trade_qty = eurex_t7_eti_fbe_v5_0.clearing_trade_qty.dissect(buffer, index, packet, parent)

  -- Root Party Id Executing Unit: int
  index, root_party_id_executing_unit = eurex_t7_eti_fbe_v5_0.root_party_id_executing_unit.dissect(buffer, index, packet, parent)

  -- Root Party Id Executing Trader: int
  index, root_party_id_executing_trader = eurex_t7_eti_fbe_v5_0.root_party_id_executing_trader.dissect(buffer, index, packet, parent)

  -- Root Party Id Clearing Unit: int
  index, root_party_id_clearing_unit = eurex_t7_eti_fbe_v5_0.root_party_id_clearing_unit.dissect(buffer, index, packet, parent)

  -- Strategy Link Id: int
  index, strategy_link_id = eurex_t7_eti_fbe_v5_0.strategy_link_id.dissect(buffer, index, packet, parent)

  -- Related Symbol: int
  index, related_symbol = eurex_t7_eti_fbe_v5_0.related_symbol.dissect(buffer, index, packet, parent)

  -- Tot Num Trade Reports: int
  index, tot_num_trade_reports = eurex_t7_eti_fbe_v5_0.tot_num_trade_reports.dissect(buffer, index, packet, parent)

  -- Trd Type: int
  index, trd_type = eurex_t7_eti_fbe_v5_0.trd_type.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eurex_t7_eti_fbe_v5_0.product_complex.dissect(buffer, index, packet, parent)

  -- Related Product Complex: int
  index, related_product_complex = eurex_t7_eti_fbe_v5_0.related_product_complex.dissect(buffer, index, packet, parent)

  -- Side: int
  index, side = eurex_t7_eti_fbe_v5_0.side.dissect(buffer, index, packet, parent)

  -- Trading Capacity: int
  index, trading_capacity = eurex_t7_eti_fbe_v5_0.trading_capacity.dissect(buffer, index, packet, parent)

  -- Trade Report Type: int
  index, trade_report_type = eurex_t7_eti_fbe_v5_0.trade_report_type.dissect(buffer, index, packet, parent)

  -- Transfer Reason: int
  index, transfer_reason = eurex_t7_eti_fbe_v5_0.transfer_reason.dissect(buffer, index, packet, parent)

  -- Multi Leg Reporting Type: int
  index, multi_leg_reporting_type = eurex_t7_eti_fbe_v5_0.multi_leg_reporting_type.dissect(buffer, index, packet, parent)

  -- Position Effect: char
  index, position_effect = eurex_t7_eti_fbe_v5_0.position_effect.dissect(buffer, index, packet, parent)

  -- Account: String
  index, account = eurex_t7_eti_fbe_v5_0.account.dissect(buffer, index, packet, parent)

  -- Root Party Id Position Account: String
  index, root_party_id_position_account = eurex_t7_eti_fbe_v5_0.root_party_id_position_account.dissect(buffer, index, packet, parent)

  -- Cust Order Handling Inst: Freetext
  index, cust_order_handling_inst = eurex_t7_eti_fbe_v5_0.cust_order_handling_inst.dissect(buffer, index, packet, parent)

  -- Free Text 1: Freetext
  index, free_text_1 = eurex_t7_eti_fbe_v5_0.free_text_1.dissect(buffer, index, packet, parent)

  -- Free Text 2: Freetext
  index, free_text_2 = eurex_t7_eti_fbe_v5_0.free_text_2.dissect(buffer, index, packet, parent)

  -- Free Text 3: Freetext
  index, free_text_3 = eurex_t7_eti_fbe_v5_0.free_text_3.dissect(buffer, index, packet, parent)

  -- Root Party Executing Firm: Freetext
  index, root_party_executing_firm = eurex_t7_eti_fbe_v5_0.root_party_executing_firm.dissect(buffer, index, packet, parent)

  -- Root Party Executing Trader: Freetext
  index, root_party_executing_trader = eurex_t7_eti_fbe_v5_0.root_party_executing_trader.dissect(buffer, index, packet, parent)

  -- Root Party Clearing Firm: Freetext
  index, root_party_clearing_firm = eurex_t7_eti_fbe_v5_0.root_party_clearing_firm.dissect(buffer, index, packet, parent)

  -- Root Party Clearing Organization: Freetext
  index, root_party_clearing_organization = eurex_t7_eti_fbe_v5_0.root_party_clearing_organization.dissect(buffer, index, packet, parent)

  -- Root Party Id Beneficiary: Freetext
  index, root_party_id_beneficiary = eurex_t7_eti_fbe_v5_0.root_party_id_beneficiary.dissect(buffer, index, packet, parent)

  -- Root Party Id Take Up Trading Firm: AlphaNumeric
  index, root_party_id_take_up_trading_firm = eurex_t7_eti_fbe_v5_0.root_party_id_take_up_trading_firm.dissect(buffer, index, packet, parent)

  -- Root Party Id Order Origination Firm: AlphaNumeric
  index, root_party_id_order_origination_firm = eurex_t7_eti_fbe_v5_0.root_party_id_order_origination_firm.dissect(buffer, index, packet, parent)

  -- Pad2v2: String
  if show.padding then
    index, pad2v2 = eurex_t7_eti_fbe_v5_0.pad2v2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2v2.size
  end

  return index
end

-- Dissect: Tes Trade Broadcast
eurex_t7_eti_fbe_v5_0.tes_trade_broadcast.dissect = function(buffer, offset, packet, parent, size_of_tes_trade_broadcast)
  local size_of_tes_trade_broadcast = eurex_t7_eti_fbe_v5_0.tes_trade_broadcast.size(buffer, offset)
  local index = offset + size_of_tes_trade_broadcast

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.tes_trade_broadcast, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.tes_trade_broadcast.fields(buffer, offset, packet, parent, size_of_tes_trade_broadcast)
    tree.set_len(parent, size_of_tes_trade_broadcast)
    local display = eurex_t7_eti_fbe_v5_0.tes_trade_broadcast.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.tes_trade_broadcast.fields(buffer, offset, packet, parent, size_of_tes_trade_broadcast)

    return index
  end
end

-----------------------------------------------------------------------
-- Tes Response

eurex_t7_eti_fbe_v5_0.tes_response = {}

-- Read runtime size of: Tes Response
eurex_t7_eti_fbe_v5_0.tes_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Tes Response
eurex_t7_eti_fbe_v5_0.tes_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tes Response
eurex_t7_eti_fbe_v5_0.tes_response.fields = function(buffer, offset, packet, parent, size_of_tes_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Response Header Comp: Struct of 4 fields
  index, response_header_comp = eurex_t7_eti_fbe_v5_0.response_header_comp.dissect(buffer, index, packet, parent)

  -- Tes Exec Id: int
  index, tes_exec_id = eurex_t7_eti_fbe_v5_0.tes_exec_id.dissect(buffer, index, packet, parent)

  -- Trade Report Id: String
  index, trade_report_id = eurex_t7_eti_fbe_v5_0.trade_report_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Tes Response
eurex_t7_eti_fbe_v5_0.tes_response.dissect = function(buffer, offset, packet, parent, size_of_tes_response)
  local size_of_tes_response = eurex_t7_eti_fbe_v5_0.tes_response.size(buffer, offset)
  local index = offset + size_of_tes_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.tes_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.tes_response.fields(buffer, offset, packet, parent, size_of_tes_response)
    tree.set_len(parent, size_of_tes_response)
    local display = eurex_t7_eti_fbe_v5_0.tes_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.tes_response.fields(buffer, offset, packet, parent, size_of_tes_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Tes Execution Broadcast

eurex_t7_eti_fbe_v5_0.tes_execution_broadcast = {}

-- Read runtime size of: Tes Execution Broadcast
eurex_t7_eti_fbe_v5_0.tes_execution_broadcast.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Tes Execution Broadcast
eurex_t7_eti_fbe_v5_0.tes_execution_broadcast.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tes Execution Broadcast
eurex_t7_eti_fbe_v5_0.tes_execution_broadcast.fields = function(buffer, offset, packet, parent, size_of_tes_execution_broadcast)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Rbc Header Comp: Struct of 8 fields
  index, rbc_header_comp = eurex_t7_eti_fbe_v5_0.rbc_header_comp.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestamp
  index, transact_time = eurex_t7_eti_fbe_v5_0.transact_time.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Package Id: int
  index, package_id = eurex_t7_eti_fbe_v5_0.package_id.dissect(buffer, index, packet, parent)

  -- Tes Exec Id: int
  index, tes_exec_id = eurex_t7_eti_fbe_v5_0.tes_exec_id.dissect(buffer, index, packet, parent)

  -- Alloc Id: int
  index, alloc_id = eurex_t7_eti_fbe_v5_0.alloc_id.dissect(buffer, index, packet, parent)

  -- Trd Type: int
  index, trd_type = eurex_t7_eti_fbe_v5_0.trd_type.dissect(buffer, index, packet, parent)

  -- Trade Report Type: int
  index, trade_report_type = eurex_t7_eti_fbe_v5_0.trade_report_type.dissect(buffer, index, packet, parent)

  -- Message Event Source: char
  index, message_event_source = eurex_t7_eti_fbe_v5_0.message_event_source.dissect(buffer, index, packet, parent)

  -- Pad4: String
  if show.padding then
    index, pad4 = eurex_t7_eti_fbe_v5_0.pad4.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad4.size
  end

  return index
end

-- Dissect: Tes Execution Broadcast
eurex_t7_eti_fbe_v5_0.tes_execution_broadcast.dissect = function(buffer, offset, packet, parent, size_of_tes_execution_broadcast)
  local size_of_tes_execution_broadcast = eurex_t7_eti_fbe_v5_0.tes_execution_broadcast.size(buffer, offset)
  local index = offset + size_of_tes_execution_broadcast

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.tes_execution_broadcast, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.tes_execution_broadcast.fields(buffer, offset, packet, parent, size_of_tes_execution_broadcast)
    tree.set_len(parent, size_of_tes_execution_broadcast)
    local display = eurex_t7_eti_fbe_v5_0.tes_execution_broadcast.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.tes_execution_broadcast.fields(buffer, offset, packet, parent, size_of_tes_execution_broadcast)

    return index
  end
end

-----------------------------------------------------------------------
-- Tes Delete Broadcast

eurex_t7_eti_fbe_v5_0.tes_delete_broadcast = {}

-- Read runtime size of: Tes Delete Broadcast
eurex_t7_eti_fbe_v5_0.tes_delete_broadcast.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Tes Delete Broadcast
eurex_t7_eti_fbe_v5_0.tes_delete_broadcast.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tes Delete Broadcast
eurex_t7_eti_fbe_v5_0.tes_delete_broadcast.fields = function(buffer, offset, packet, parent, size_of_tes_delete_broadcast)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Rbc Header Comp: Struct of 8 fields
  index, rbc_header_comp = eurex_t7_eti_fbe_v5_0.rbc_header_comp.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestamp
  index, transact_time = eurex_t7_eti_fbe_v5_0.transact_time.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Package Id: int
  index, package_id = eurex_t7_eti_fbe_v5_0.package_id.dissect(buffer, index, packet, parent)

  -- Tes Exec Id: int
  index, tes_exec_id = eurex_t7_eti_fbe_v5_0.tes_exec_id.dissect(buffer, index, packet, parent)

  -- Trd Type: int
  index, trd_type = eurex_t7_eti_fbe_v5_0.trd_type.dissect(buffer, index, packet, parent)

  -- Delete Reason: int
  index, delete_reason = eurex_t7_eti_fbe_v5_0.delete_reason.dissect(buffer, index, packet, parent)

  -- Trade Report Type: int
  index, trade_report_type = eurex_t7_eti_fbe_v5_0.trade_report_type.dissect(buffer, index, packet, parent)

  -- Message Event Source: char
  index, message_event_source = eurex_t7_eti_fbe_v5_0.message_event_source.dissect(buffer, index, packet, parent)

  -- Trade Report Id: String
  index, trade_report_id = eurex_t7_eti_fbe_v5_0.trade_report_id.dissect(buffer, index, packet, parent)

  -- Pad3: String
  if show.padding then
    index, pad3 = eurex_t7_eti_fbe_v5_0.pad3.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad3.size
  end

  return index
end

-- Dissect: Tes Delete Broadcast
eurex_t7_eti_fbe_v5_0.tes_delete_broadcast.dissect = function(buffer, offset, packet, parent, size_of_tes_delete_broadcast)
  local size_of_tes_delete_broadcast = eurex_t7_eti_fbe_v5_0.tes_delete_broadcast.size(buffer, offset)
  local index = offset + size_of_tes_delete_broadcast

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.tes_delete_broadcast, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.tes_delete_broadcast.fields(buffer, offset, packet, parent, size_of_tes_delete_broadcast)
    tree.set_len(parent, size_of_tes_delete_broadcast)
    local display = eurex_t7_eti_fbe_v5_0.tes_delete_broadcast.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.tes_delete_broadcast.fields(buffer, offset, packet, parent, size_of_tes_delete_broadcast)

    return index
  end
end

-----------------------------------------------------------------------
-- Side Alloc Grp Bc Comp

eurex_t7_eti_fbe_v5_0.side_alloc_grp_bc_comp = {}

-- Size: Side Alloc Grp Bc Comp
eurex_t7_eti_fbe_v5_0.side_alloc_grp_bc_comp.size =
  eurex_t7_eti_fbe_v5_0.individual_alloc_id.size + 
  eurex_t7_eti_fbe_v5_0.alloc_qty.size + 
  eurex_t7_eti_fbe_v5_0.party_executing_firm.size + 
  eurex_t7_eti_fbe_v5_0.party_executing_trader.size + 
  eurex_t7_eti_fbe_v5_0.side.size + 
  eurex_t7_eti_fbe_v5_0.trade_alloc_status.size + 
  eurex_t7_eti_fbe_v5_0.pad3.size

-- Display: Side Alloc Grp Bc Comp
eurex_t7_eti_fbe_v5_0.side_alloc_grp_bc_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Side Alloc Grp Bc Comp
eurex_t7_eti_fbe_v5_0.side_alloc_grp_bc_comp.fields = function(buffer, offset, packet, parent, side_alloc_grp_bc_comp_index)
  local index = offset

  -- Implicit Side Alloc Grp Bc Comp Index
  if side_alloc_grp_bc_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.side_alloc_grp_bc_comp_index, side_alloc_grp_bc_comp_index)
    tree.set_generated(iteration)
  end

  -- Individual Alloc Id: int
  index, individual_alloc_id = eurex_t7_eti_fbe_v5_0.individual_alloc_id.dissect(buffer, index, packet, parent)

  -- Alloc Qty: Qty
  index, alloc_qty = eurex_t7_eti_fbe_v5_0.alloc_qty.dissect(buffer, index, packet, parent)

  -- Party Executing Firm: AlphaNumeric
  index, party_executing_firm = eurex_t7_eti_fbe_v5_0.party_executing_firm.dissect(buffer, index, packet, parent)

  -- Party Executing Trader: AlphaNumeric
  index, party_executing_trader = eurex_t7_eti_fbe_v5_0.party_executing_trader.dissect(buffer, index, packet, parent)

  -- Side: int
  index, side = eurex_t7_eti_fbe_v5_0.side.dissect(buffer, index, packet, parent)

  -- Trade Alloc Status: int
  index, trade_alloc_status = eurex_t7_eti_fbe_v5_0.trade_alloc_status.dissect(buffer, index, packet, parent)

  -- Pad3: String
  if show.padding then
    index, pad3 = eurex_t7_eti_fbe_v5_0.pad3.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad3.size
  end

  return index
end

-- Dissect: Side Alloc Grp Bc Comp
eurex_t7_eti_fbe_v5_0.side_alloc_grp_bc_comp.dissect = function(buffer, offset, packet, parent, side_alloc_grp_bc_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.side_alloc_grp_bc_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.side_alloc_grp_bc_comp.fields(buffer, offset, packet, parent, side_alloc_grp_bc_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.side_alloc_grp_bc_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.side_alloc_grp_bc_comp.fields(buffer, offset, packet, parent, side_alloc_grp_bc_comp_index)
  end
end

-----------------------------------------------------------------------
-- Tes Broadcast

eurex_t7_eti_fbe_v5_0.tes_broadcast = {}

-- Read runtime size of: Tes Broadcast
eurex_t7_eti_fbe_v5_0.tes_broadcast.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Tes Broadcast
eurex_t7_eti_fbe_v5_0.tes_broadcast.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tes Broadcast
eurex_t7_eti_fbe_v5_0.tes_broadcast.fields = function(buffer, offset, packet, parent, size_of_tes_broadcast)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Rbc Header Comp: Struct of 8 fields
  index, rbc_header_comp = eurex_t7_eti_fbe_v5_0.rbc_header_comp.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Last Px: PriceType
  index, last_px = eurex_t7_eti_fbe_v5_0.last_px.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestamp
  index, transact_time = eurex_t7_eti_fbe_v5_0.transact_time.dissect(buffer, index, packet, parent)

  -- Underlying Px: PriceType
  index, underlying_px = eurex_t7_eti_fbe_v5_0.underlying_px.dissect(buffer, index, packet, parent)

  -- Underlying Qty: PriceType
  index, underlying_qty = eurex_t7_eti_fbe_v5_0.underlying_qty.dissect(buffer, index, packet, parent)

  -- Trans Bkd Time: UTCTimestamp
  index, trans_bkd_time = eurex_t7_eti_fbe_v5_0.trans_bkd_time.dissect(buffer, index, packet, parent)

  -- Related Close Price: floatDecimal6
  index, related_close_price = eurex_t7_eti_fbe_v5_0.related_close_price.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Package Id: int
  index, package_id = eurex_t7_eti_fbe_v5_0.package_id.dissect(buffer, index, packet, parent)

  -- Tes Exec Id: int
  index, tes_exec_id = eurex_t7_eti_fbe_v5_0.tes_exec_id.dissect(buffer, index, packet, parent)

  -- Underlying Settlement Date: LocalMktDate
  index, underlying_settlement_date = eurex_t7_eti_fbe_v5_0.underlying_settlement_date.dissect(buffer, index, packet, parent)

  -- Underlying Maturity Date: LocalMktDate
  index, underlying_maturity_date = eurex_t7_eti_fbe_v5_0.underlying_maturity_date.dissect(buffer, index, packet, parent)

  -- Related Trade Id: int
  index, related_trade_id = eurex_t7_eti_fbe_v5_0.related_trade_id.dissect(buffer, index, packet, parent)

  -- Related Market Segment Id: int
  index, related_market_segment_id = eurex_t7_eti_fbe_v5_0.related_market_segment_id.dissect(buffer, index, packet, parent)

  -- Related Trade Quantity: Qty
  index, related_trade_quantity = eurex_t7_eti_fbe_v5_0.related_trade_quantity.dissect(buffer, index, packet, parent)

  -- Trd Type: int
  index, trd_type = eurex_t7_eti_fbe_v5_0.trd_type.dissect(buffer, index, packet, parent)

  -- Trade Report Type: int
  index, trade_report_type = eurex_t7_eti_fbe_v5_0.trade_report_type.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eurex_t7_eti_fbe_v5_0.product_complex.dissect(buffer, index, packet, parent)

  -- Trade Publish Indicator: int
  index, trade_publish_indicator = eurex_t7_eti_fbe_v5_0.trade_publish_indicator.dissect(buffer, index, packet, parent)

  -- No Events: Counter
  index, no_events = eurex_t7_eti_fbe_v5_0.no_events.dissect(buffer, index, packet, parent)

  -- No Instr Attrib: Counter
  index, no_instr_attrib = eurex_t7_eti_fbe_v5_0.no_instr_attrib.dissect(buffer, index, packet, parent)

  -- No Underlying Stips: Counter
  index, no_underlying_stips = eurex_t7_eti_fbe_v5_0.no_underlying_stips.dissect(buffer, index, packet, parent)

  -- No Side Allocs: Counter
  index, no_side_allocs = eurex_t7_eti_fbe_v5_0.no_side_allocs.dissect(buffer, index, packet, parent)

  -- Party Id Settlement Location: int
  index, party_id_settlement_location = eurex_t7_eti_fbe_v5_0.party_id_settlement_location.dissect(buffer, index, packet, parent)

  -- Hedge Type: int
  index, hedge_type = eurex_t7_eti_fbe_v5_0.hedge_type.dissect(buffer, index, packet, parent)

  -- Message Event Source: char
  index, message_event_source = eurex_t7_eti_fbe_v5_0.message_event_source.dissect(buffer, index, packet, parent)

  -- Trade Report Text: String
  index, trade_report_text = eurex_t7_eti_fbe_v5_0.trade_report_text.dissect(buffer, index, packet, parent)

  -- Trade Report Id: String
  index, trade_report_id = eurex_t7_eti_fbe_v5_0.trade_report_id.dissect(buffer, index, packet, parent)

  -- Root Party Executing Firm: Freetext
  index, root_party_executing_firm = eurex_t7_eti_fbe_v5_0.root_party_executing_firm.dissect(buffer, index, packet, parent)

  -- Root Party Executing Trader: Freetext
  index, root_party_executing_trader = eurex_t7_eti_fbe_v5_0.root_party_executing_trader.dissect(buffer, index, packet, parent)

  -- Underlying Security Id: ISIN
  index, underlying_security_id = eurex_t7_eti_fbe_v5_0.underlying_security_id.dissect(buffer, index, packet, parent)

  -- Underlying Security Desc: String
  index, underlying_security_desc = eurex_t7_eti_fbe_v5_0.underlying_security_desc.dissect(buffer, index, packet, parent)

  -- Underlying Currency: CurrencyType
  index, underlying_currency = eurex_t7_eti_fbe_v5_0.underlying_currency.dissect(buffer, index, packet, parent)

  -- Underlying Issuer: String
  index, underlying_issuer = eurex_t7_eti_fbe_v5_0.underlying_issuer.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eurex_t7_eti_fbe_v5_0.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad6.size
  end

  -- Repeating: Side Alloc Grp Bc Comp
  if no_side_allocs ~= 0xFF then
    for side_alloc_grp_bc_comp_index = 1, no_side_allocs do
      index, side_alloc_grp_bc_comp = eurex_t7_eti_fbe_v5_0.side_alloc_grp_bc_comp.dissect(buffer, index, packet, parent, side_alloc_grp_bc_comp_index)
    end
  end

  -- Repeating: Instrument Event Grp Comp
  if no_events ~= 0xFF then
    for instrument_event_grp_comp_index = 1, no_events do
      index, instrument_event_grp_comp = eurex_t7_eti_fbe_v5_0.instrument_event_grp_comp.dissect(buffer, index, packet, parent, instrument_event_grp_comp_index)
    end
  end

  -- Repeating: Instrument Attribute Grp Comp
  if no_instr_attrib ~= 0xFF then
    for instrument_attribute_grp_comp_index = 1, no_instr_attrib do
      index, instrument_attribute_grp_comp = eurex_t7_eti_fbe_v5_0.instrument_attribute_grp_comp.dissect(buffer, index, packet, parent, instrument_attribute_grp_comp_index)
    end
  end

  -- Repeating: Underlying Stip Grp Comp
  if no_underlying_stips ~= 0xFF then
    for underlying_stip_grp_comp_index = 1, no_underlying_stips do
      index, underlying_stip_grp_comp = eurex_t7_eti_fbe_v5_0.underlying_stip_grp_comp.dissect(buffer, index, packet, parent, underlying_stip_grp_comp_index)
    end
  end

  return index
end

-- Dissect: Tes Broadcast
eurex_t7_eti_fbe_v5_0.tes_broadcast.dissect = function(buffer, offset, packet, parent, size_of_tes_broadcast)
  local size_of_tes_broadcast = eurex_t7_eti_fbe_v5_0.tes_broadcast.size(buffer, offset)
  local index = offset + size_of_tes_broadcast

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.tes_broadcast, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.tes_broadcast.fields(buffer, offset, packet, parent, size_of_tes_broadcast)
    tree.set_len(parent, size_of_tes_broadcast)
    local display = eurex_t7_eti_fbe_v5_0.tes_broadcast.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.tes_broadcast.fields(buffer, offset, packet, parent, size_of_tes_broadcast)

    return index
  end
end

-----------------------------------------------------------------------
-- Tes Approve Broadcast

eurex_t7_eti_fbe_v5_0.tes_approve_broadcast = {}

-- Read runtime size of: Tes Approve Broadcast
eurex_t7_eti_fbe_v5_0.tes_approve_broadcast.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Tes Approve Broadcast
eurex_t7_eti_fbe_v5_0.tes_approve_broadcast.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tes Approve Broadcast
eurex_t7_eti_fbe_v5_0.tes_approve_broadcast.fields = function(buffer, offset, packet, parent, size_of_tes_approve_broadcast)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Rbc Header Comp: Struct of 8 fields
  index, rbc_header_comp = eurex_t7_eti_fbe_v5_0.rbc_header_comp.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Last Px: PriceType
  index, last_px = eurex_t7_eti_fbe_v5_0.last_px.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestamp
  index, transact_time = eurex_t7_eti_fbe_v5_0.transact_time.dissect(buffer, index, packet, parent)

  -- Underlying Px: PriceType
  index, underlying_px = eurex_t7_eti_fbe_v5_0.underlying_px.dissect(buffer, index, packet, parent)

  -- Underlying Qty: PriceType
  index, underlying_qty = eurex_t7_eti_fbe_v5_0.underlying_qty.dissect(buffer, index, packet, parent)

  -- Trans Bkd Time: UTCTimestamp
  index, trans_bkd_time = eurex_t7_eti_fbe_v5_0.trans_bkd_time.dissect(buffer, index, packet, parent)

  -- Related Close Price: floatDecimal6
  index, related_close_price = eurex_t7_eti_fbe_v5_0.related_close_price.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Package Id: int
  index, package_id = eurex_t7_eti_fbe_v5_0.package_id.dissect(buffer, index, packet, parent)

  -- Tes Exec Id: int
  index, tes_exec_id = eurex_t7_eti_fbe_v5_0.tes_exec_id.dissect(buffer, index, packet, parent)

  -- Alloc Qty: Qty
  index, alloc_qty = eurex_t7_eti_fbe_v5_0.alloc_qty.dissect(buffer, index, packet, parent)

  -- Alloc Id: int
  index, alloc_id = eurex_t7_eti_fbe_v5_0.alloc_id.dissect(buffer, index, packet, parent)

  -- Underlying Settlement Date: LocalMktDate
  index, underlying_settlement_date = eurex_t7_eti_fbe_v5_0.underlying_settlement_date.dissect(buffer, index, packet, parent)

  -- Underlying Maturity Date: LocalMktDate
  index, underlying_maturity_date = eurex_t7_eti_fbe_v5_0.underlying_maturity_date.dissect(buffer, index, packet, parent)

  -- Related Trade Id: int
  index, related_trade_id = eurex_t7_eti_fbe_v5_0.related_trade_id.dissect(buffer, index, packet, parent)

  -- Related Market Segment Id: int
  index, related_market_segment_id = eurex_t7_eti_fbe_v5_0.related_market_segment_id.dissect(buffer, index, packet, parent)

  -- Related Trade Quantity: Qty
  index, related_trade_quantity = eurex_t7_eti_fbe_v5_0.related_trade_quantity.dissect(buffer, index, packet, parent)

  -- Trd Type: int
  index, trd_type = eurex_t7_eti_fbe_v5_0.trd_type.dissect(buffer, index, packet, parent)

  -- Side: int
  index, side = eurex_t7_eti_fbe_v5_0.side.dissect(buffer, index, packet, parent)

  -- Trade Publish Indicator: int
  index, trade_publish_indicator = eurex_t7_eti_fbe_v5_0.trade_publish_indicator.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eurex_t7_eti_fbe_v5_0.product_complex.dissect(buffer, index, packet, parent)

  -- Trade Report Type: int
  index, trade_report_type = eurex_t7_eti_fbe_v5_0.trade_report_type.dissect(buffer, index, packet, parent)

  -- Trading Capacity: int
  index, trading_capacity = eurex_t7_eti_fbe_v5_0.trading_capacity.dissect(buffer, index, packet, parent)

  -- Party Id Settlement Location: int
  index, party_id_settlement_location = eurex_t7_eti_fbe_v5_0.party_id_settlement_location.dissect(buffer, index, packet, parent)

  -- Trade Alloc Status: int
  index, trade_alloc_status = eurex_t7_eti_fbe_v5_0.trade_alloc_status.dissect(buffer, index, packet, parent)

  -- Hedge Type: int
  index, hedge_type = eurex_t7_eti_fbe_v5_0.hedge_type.dissect(buffer, index, packet, parent)

  -- No Events: Counter
  index, no_events = eurex_t7_eti_fbe_v5_0.no_events.dissect(buffer, index, packet, parent)

  -- No Instr Attrib: Counter
  index, no_instr_attrib = eurex_t7_eti_fbe_v5_0.no_instr_attrib.dissect(buffer, index, packet, parent)

  -- No Underlying Stips: Counter
  index, no_underlying_stips = eurex_t7_eti_fbe_v5_0.no_underlying_stips.dissect(buffer, index, packet, parent)

  -- Message Event Source: char
  index, message_event_source = eurex_t7_eti_fbe_v5_0.message_event_source.dissect(buffer, index, packet, parent)

  -- Trade Report Id: String
  index, trade_report_id = eurex_t7_eti_fbe_v5_0.trade_report_id.dissect(buffer, index, packet, parent)

  -- Party Executing Firm: AlphaNumeric
  index, party_executing_firm = eurex_t7_eti_fbe_v5_0.party_executing_firm.dissect(buffer, index, packet, parent)

  -- Party Executing Trader: AlphaNumeric
  index, party_executing_trader = eurex_t7_eti_fbe_v5_0.party_executing_trader.dissect(buffer, index, packet, parent)

  -- Party Id Entering Firm: int
  index, party_id_entering_firm = eurex_t7_eti_fbe_v5_0.party_id_entering_firm.dissect(buffer, index, packet, parent)

  -- Party Entering Trader: AlphaNumeric
  index, party_entering_trader = eurex_t7_eti_fbe_v5_0.party_entering_trader.dissect(buffer, index, packet, parent)

  -- Position Effect: char
  index, position_effect = eurex_t7_eti_fbe_v5_0.position_effect.dissect(buffer, index, packet, parent)

  -- Root Party Executing Firm: Freetext
  index, root_party_executing_firm = eurex_t7_eti_fbe_v5_0.root_party_executing_firm.dissect(buffer, index, packet, parent)

  -- Root Party Executing Trader: Freetext
  index, root_party_executing_trader = eurex_t7_eti_fbe_v5_0.root_party_executing_trader.dissect(buffer, index, packet, parent)

  -- Free Text 1: Freetext
  index, free_text_1 = eurex_t7_eti_fbe_v5_0.free_text_1.dissect(buffer, index, packet, parent)

  -- Free Text 2: Freetext
  index, free_text_2 = eurex_t7_eti_fbe_v5_0.free_text_2.dissect(buffer, index, packet, parent)

  -- Free Text 3: Freetext
  index, free_text_3 = eurex_t7_eti_fbe_v5_0.free_text_3.dissect(buffer, index, packet, parent)

  -- Party Id Take Up Trading Firm: AlphaNumeric
  index, party_id_take_up_trading_firm = eurex_t7_eti_fbe_v5_0.party_id_take_up_trading_firm.dissect(buffer, index, packet, parent)

  -- Account: String
  index, account = eurex_t7_eti_fbe_v5_0.account.dissect(buffer, index, packet, parent)

  -- Party Id Position Account: String
  index, party_id_position_account = eurex_t7_eti_fbe_v5_0.party_id_position_account.dissect(buffer, index, packet, parent)

  -- Party Id Order Origination Firm: AlphaNumeric
  index, party_id_order_origination_firm = eurex_t7_eti_fbe_v5_0.party_id_order_origination_firm.dissect(buffer, index, packet, parent)

  -- Party Id Beneficiary: AlphaNumeric
  index, party_id_beneficiary = eurex_t7_eti_fbe_v5_0.party_id_beneficiary.dissect(buffer, index, packet, parent)

  -- Party Id Location Id: String
  index, party_id_location_id = eurex_t7_eti_fbe_v5_0.party_id_location_id.dissect(buffer, index, packet, parent)

  -- Cust Order Handling Inst: Freetext
  index, cust_order_handling_inst = eurex_t7_eti_fbe_v5_0.cust_order_handling_inst.dissect(buffer, index, packet, parent)

  -- Compliance Text: Freetext
  index, compliance_text = eurex_t7_eti_fbe_v5_0.compliance_text.dissect(buffer, index, packet, parent)

  -- Underlying Security Id: ISIN
  index, underlying_security_id = eurex_t7_eti_fbe_v5_0.underlying_security_id.dissect(buffer, index, packet, parent)

  -- Underlying Security Desc: String
  index, underlying_security_desc = eurex_t7_eti_fbe_v5_0.underlying_security_desc.dissect(buffer, index, packet, parent)

  -- Underlying Currency: CurrencyType
  index, underlying_currency = eurex_t7_eti_fbe_v5_0.underlying_currency.dissect(buffer, index, packet, parent)

  -- Underlying Issuer: String
  index, underlying_issuer = eurex_t7_eti_fbe_v5_0.underlying_issuer.dissect(buffer, index, packet, parent)

  -- Pad3: String
  if show.padding then
    index, pad3 = eurex_t7_eti_fbe_v5_0.pad3.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad3.size
  end

  -- Repeating: Instrument Event Grp Comp
  if no_events ~= 0xFF then
    for instrument_event_grp_comp_index = 1, no_events do
      index, instrument_event_grp_comp = eurex_t7_eti_fbe_v5_0.instrument_event_grp_comp.dissect(buffer, index, packet, parent, instrument_event_grp_comp_index)
    end
  end

  -- Repeating: Instrument Attribute Grp Comp
  if no_instr_attrib ~= 0xFF then
    for instrument_attribute_grp_comp_index = 1, no_instr_attrib do
      index, instrument_attribute_grp_comp = eurex_t7_eti_fbe_v5_0.instrument_attribute_grp_comp.dissect(buffer, index, packet, parent, instrument_attribute_grp_comp_index)
    end
  end

  -- Repeating: Underlying Stip Grp Comp
  if no_underlying_stips ~= 0xFF then
    for underlying_stip_grp_comp_index = 1, no_underlying_stips do
      index, underlying_stip_grp_comp = eurex_t7_eti_fbe_v5_0.underlying_stip_grp_comp.dissect(buffer, index, packet, parent, underlying_stip_grp_comp_index)
    end
  end

  return index
end

-- Dissect: Tes Approve Broadcast
eurex_t7_eti_fbe_v5_0.tes_approve_broadcast.dissect = function(buffer, offset, packet, parent, size_of_tes_approve_broadcast)
  local size_of_tes_approve_broadcast = eurex_t7_eti_fbe_v5_0.tes_approve_broadcast.size(buffer, offset)
  local index = offset + size_of_tes_approve_broadcast

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.tes_approve_broadcast, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.tes_approve_broadcast.fields(buffer, offset, packet, parent, size_of_tes_approve_broadcast)
    tree.set_len(parent, size_of_tes_approve_broadcast)
    local display = eurex_t7_eti_fbe_v5_0.tes_approve_broadcast.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.tes_approve_broadcast.fields(buffer, offset, packet, parent, size_of_tes_approve_broadcast)

    return index
  end
end

-----------------------------------------------------------------------
-- Subscribe Response

eurex_t7_eti_fbe_v5_0.subscribe_response = {}

-- Read runtime size of: Subscribe Response
eurex_t7_eti_fbe_v5_0.subscribe_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Subscribe Response
eurex_t7_eti_fbe_v5_0.subscribe_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Subscribe Response
eurex_t7_eti_fbe_v5_0.subscribe_response.fields = function(buffer, offset, packet, parent, size_of_subscribe_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Response Header Comp: Struct of 4 fields
  index, response_header_comp = eurex_t7_eti_fbe_v5_0.response_header_comp.dissect(buffer, index, packet, parent)

  -- Appl Sub Id: int
  index, appl_sub_id = eurex_t7_eti_fbe_v5_0.appl_sub_id.dissect(buffer, index, packet, parent)

  -- Pad4: String
  if show.padding then
    index, pad4 = eurex_t7_eti_fbe_v5_0.pad4.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad4.size
  end

  return index
end

-- Dissect: Subscribe Response
eurex_t7_eti_fbe_v5_0.subscribe_response.dissect = function(buffer, offset, packet, parent, size_of_subscribe_response)
  local size_of_subscribe_response = eurex_t7_eti_fbe_v5_0.subscribe_response.size(buffer, offset)
  local index = offset + size_of_subscribe_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.subscribe_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.subscribe_response.fields(buffer, offset, packet, parent, size_of_subscribe_response)
    tree.set_len(parent, size_of_subscribe_response)
    local display = eurex_t7_eti_fbe_v5_0.subscribe_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.subscribe_response.fields(buffer, offset, packet, parent, size_of_subscribe_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Nrbc Header Comp

eurex_t7_eti_fbe_v5_0.nrbc_header_comp = {}

-- Size: Nrbc Header Comp
eurex_t7_eti_fbe_v5_0.nrbc_header_comp.size =
  eurex_t7_eti_fbe_v5_0.sending_time.size + 
  eurex_t7_eti_fbe_v5_0.appl_sub_id.size + 
  eurex_t7_eti_fbe_v5_0.appl_id.size + 
  eurex_t7_eti_fbe_v5_0.last_fragment.size + 
  eurex_t7_eti_fbe_v5_0.pad2.size

-- Display: Nrbc Header Comp
eurex_t7_eti_fbe_v5_0.nrbc_header_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Nrbc Header Comp
eurex_t7_eti_fbe_v5_0.nrbc_header_comp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sending Time: UTCTimestamp
  index, sending_time = eurex_t7_eti_fbe_v5_0.sending_time.dissect(buffer, index, packet, parent)

  -- Appl Sub Id: int
  index, appl_sub_id = eurex_t7_eti_fbe_v5_0.appl_sub_id.dissect(buffer, index, packet, parent)

  -- Appl Id: int
  index, appl_id = eurex_t7_eti_fbe_v5_0.appl_id.dissect(buffer, index, packet, parent)

  -- Last Fragment: int
  index, last_fragment = eurex_t7_eti_fbe_v5_0.last_fragment.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  return index
end

-- Dissect: Nrbc Header Comp
eurex_t7_eti_fbe_v5_0.nrbc_header_comp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.nrbc_header_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.nrbc_header_comp.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.nrbc_header_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.nrbc_header_comp.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Service Availability Broadcast

eurex_t7_eti_fbe_v5_0.service_availability_broadcast = {}

-- Read runtime size of: Service Availability Broadcast
eurex_t7_eti_fbe_v5_0.service_availability_broadcast.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Service Availability Broadcast
eurex_t7_eti_fbe_v5_0.service_availability_broadcast.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Service Availability Broadcast
eurex_t7_eti_fbe_v5_0.service_availability_broadcast.fields = function(buffer, offset, packet, parent, size_of_service_availability_broadcast)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Nrbc Header Comp: Struct of 5 fields
  index, nrbc_header_comp = eurex_t7_eti_fbe_v5_0.nrbc_header_comp.dissect(buffer, index, packet, parent)

  -- Matching Engine Trade Date: LocalMktDate
  index, matching_engine_trade_date = eurex_t7_eti_fbe_v5_0.matching_engine_trade_date.dissect(buffer, index, packet, parent)

  -- Trade Manager Trade Date: LocalMktDate
  index, trade_manager_trade_date = eurex_t7_eti_fbe_v5_0.trade_manager_trade_date.dissect(buffer, index, packet, parent)

  -- Appl Seq Trade Date: LocalMktDate
  index, appl_seq_trade_date = eurex_t7_eti_fbe_v5_0.appl_seq_trade_date.dissect(buffer, index, packet, parent)

  -- T 7 Entry Service Trade Date: LocalMktDate
  index, t_7_entry_service_trade_date = eurex_t7_eti_fbe_v5_0.t_7_entry_service_trade_date.dissect(buffer, index, packet, parent)

  -- T 7 Entry Service Rtm Trade Date: LocalMktDate
  index, t_7_entry_service_rtm_trade_date = eurex_t7_eti_fbe_v5_0.t_7_entry_service_rtm_trade_date.dissect(buffer, index, packet, parent)

  -- Partition Id: int
  index, partition_id = eurex_t7_eti_fbe_v5_0.partition_id.dissect(buffer, index, packet, parent)

  -- Matching Engine Status: int
  index, matching_engine_status = eurex_t7_eti_fbe_v5_0.matching_engine_status.dissect(buffer, index, packet, parent)

  -- Trade Manager Status: int
  index, trade_manager_status = eurex_t7_eti_fbe_v5_0.trade_manager_status.dissect(buffer, index, packet, parent)

  -- Appl Seq Status: int
  index, appl_seq_status = eurex_t7_eti_fbe_v5_0.appl_seq_status.dissect(buffer, index, packet, parent)

  -- T 7 Entry Service Status: int
  index, t_7_entry_service_status = eurex_t7_eti_fbe_v5_0.t_7_entry_service_status.dissect(buffer, index, packet, parent)

  -- T 7 Entry Service Rtm Status: int
  index, t_7_entry_service_rtm_status = eurex_t7_eti_fbe_v5_0.t_7_entry_service_rtm_status.dissect(buffer, index, packet, parent)

  -- Pad5: String
  if show.padding then
    index, pad5 = eurex_t7_eti_fbe_v5_0.pad5.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad5.size
  end

  return index
end

-- Dissect: Service Availability Broadcast
eurex_t7_eti_fbe_v5_0.service_availability_broadcast.dissect = function(buffer, offset, packet, parent, size_of_service_availability_broadcast)
  local size_of_service_availability_broadcast = eurex_t7_eti_fbe_v5_0.service_availability_broadcast.size(buffer, offset)
  local index = offset + size_of_service_availability_broadcast

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.service_availability_broadcast, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.service_availability_broadcast.fields(buffer, offset, packet, parent, size_of_service_availability_broadcast)
    tree.set_len(parent, size_of_service_availability_broadcast)
    local display = eurex_t7_eti_fbe_v5_0.service_availability_broadcast.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.service_availability_broadcast.fields(buffer, offset, packet, parent, size_of_service_availability_broadcast)

    return index
  end
end

-----------------------------------------------------------------------
-- Risk Notification Broadcast

eurex_t7_eti_fbe_v5_0.risk_notification_broadcast = {}

-- Read runtime size of: Risk Notification Broadcast
eurex_t7_eti_fbe_v5_0.risk_notification_broadcast.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Risk Notification Broadcast
eurex_t7_eti_fbe_v5_0.risk_notification_broadcast.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Risk Notification Broadcast
eurex_t7_eti_fbe_v5_0.risk_notification_broadcast.fields = function(buffer, offset, packet, parent, size_of_risk_notification_broadcast)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Rbc Header Comp: Struct of 8 fields
  index, rbc_header_comp = eurex_t7_eti_fbe_v5_0.rbc_header_comp.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestamp
  index, transact_time = eurex_t7_eti_fbe_v5_0.transact_time.dissect(buffer, index, packet, parent)

  -- Trade Date: LocalMktDate
  index, trade_date = eurex_t7_eti_fbe_v5_0.trade_date.dissect(buffer, index, packet, parent)

  -- Party Detail Id Executing Unit: int
  index, party_detail_id_executing_unit = eurex_t7_eti_fbe_v5_0.party_detail_id_executing_unit.dissect(buffer, index, packet, parent)

  -- Requesting Party Id Executing System: int
  index, requesting_party_id_executing_system = eurex_t7_eti_fbe_v5_0.requesting_party_id_executing_system.dissect(buffer, index, packet, parent)

  -- Market Id: int
  index, market_id = eurex_t7_eti_fbe_v5_0.market_id.dissect(buffer, index, packet, parent)

  -- List Update Action: char
  index, list_update_action = eurex_t7_eti_fbe_v5_0.list_update_action.dissect(buffer, index, packet, parent)

  -- Risk Limit Action: int
  index, risk_limit_action = eurex_t7_eti_fbe_v5_0.risk_limit_action.dissect(buffer, index, packet, parent)

  -- Requesting Party Entering Firm: AlphaNumeric
  index, requesting_party_entering_firm = eurex_t7_eti_fbe_v5_0.requesting_party_entering_firm.dissect(buffer, index, packet, parent)

  -- Requesting Party Clearing Firm: AlphaNumeric
  index, requesting_party_clearing_firm = eurex_t7_eti_fbe_v5_0.requesting_party_clearing_firm.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eurex_t7_eti_fbe_v5_0.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad6.size
  end

  return index
end

-- Dissect: Risk Notification Broadcast
eurex_t7_eti_fbe_v5_0.risk_notification_broadcast.dissect = function(buffer, offset, packet, parent, size_of_risk_notification_broadcast)
  local size_of_risk_notification_broadcast = eurex_t7_eti_fbe_v5_0.risk_notification_broadcast.size(buffer, offset)
  local index = offset + size_of_risk_notification_broadcast

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.risk_notification_broadcast, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.risk_notification_broadcast.fields(buffer, offset, packet, parent, size_of_risk_notification_broadcast)
    tree.set_len(parent, size_of_risk_notification_broadcast)
    local display = eurex_t7_eti_fbe_v5_0.risk_notification_broadcast.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.risk_notification_broadcast.fields(buffer, offset, packet, parent, size_of_risk_notification_broadcast)

    return index
  end
end

-----------------------------------------------------------------------
-- Retransmit Response

eurex_t7_eti_fbe_v5_0.retransmit_response = {}

-- Read runtime size of: Retransmit Response
eurex_t7_eti_fbe_v5_0.retransmit_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Retransmit Response
eurex_t7_eti_fbe_v5_0.retransmit_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmit Response
eurex_t7_eti_fbe_v5_0.retransmit_response.fields = function(buffer, offset, packet, parent, size_of_retransmit_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Response Header Comp: Struct of 4 fields
  index, response_header_comp = eurex_t7_eti_fbe_v5_0.response_header_comp.dissect(buffer, index, packet, parent)

  -- Appl End Seq Num: SeqNum
  index, appl_end_seq_num = eurex_t7_eti_fbe_v5_0.appl_end_seq_num.dissect(buffer, index, packet, parent)

  -- Ref Appl Last Seq Num: SeqNum
  index, ref_appl_last_seq_num = eurex_t7_eti_fbe_v5_0.ref_appl_last_seq_num.dissect(buffer, index, packet, parent)

  -- Appl Total Message Count: int
  index, appl_total_message_count = eurex_t7_eti_fbe_v5_0.appl_total_message_count.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eurex_t7_eti_fbe_v5_0.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad6.size
  end

  return index
end

-- Dissect: Retransmit Response
eurex_t7_eti_fbe_v5_0.retransmit_response.dissect = function(buffer, offset, packet, parent, size_of_retransmit_response)
  local size_of_retransmit_response = eurex_t7_eti_fbe_v5_0.retransmit_response.size(buffer, offset)
  local index = offset + size_of_retransmit_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.retransmit_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.retransmit_response.fields(buffer, offset, packet, parent, size_of_retransmit_response)
    tree.set_len(parent, size_of_retransmit_response)
    local display = eurex_t7_eti_fbe_v5_0.retransmit_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.retransmit_response.fields(buffer, offset, packet, parent, size_of_retransmit_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Retransmit Me Message Response

eurex_t7_eti_fbe_v5_0.retransmit_me_message_response = {}

-- Read runtime size of: Retransmit Me Message Response
eurex_t7_eti_fbe_v5_0.retransmit_me_message_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Retransmit Me Message Response
eurex_t7_eti_fbe_v5_0.retransmit_me_message_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmit Me Message Response
eurex_t7_eti_fbe_v5_0.retransmit_me_message_response.fields = function(buffer, offset, packet, parent, size_of_retransmit_me_message_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Response Header Comp: Struct of 4 fields
  index, response_header_comp = eurex_t7_eti_fbe_v5_0.response_header_comp.dissect(buffer, index, packet, parent)

  -- Appl Total Message Count: int
  index, appl_total_message_count = eurex_t7_eti_fbe_v5_0.appl_total_message_count.dissect(buffer, index, packet, parent)

  -- Appl End Msg Id: data
  index, appl_end_msg_id = eurex_t7_eti_fbe_v5_0.appl_end_msg_id.dissect(buffer, index, packet, parent)

  -- Ref Appl Last Msg Id: data
  index, ref_appl_last_msg_id = eurex_t7_eti_fbe_v5_0.ref_appl_last_msg_id.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eurex_t7_eti_fbe_v5_0.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad6.size
  end

  return index
end

-- Dissect: Retransmit Me Message Response
eurex_t7_eti_fbe_v5_0.retransmit_me_message_response.dissect = function(buffer, offset, packet, parent, size_of_retransmit_me_message_response)
  local size_of_retransmit_me_message_response = eurex_t7_eti_fbe_v5_0.retransmit_me_message_response.size(buffer, offset)
  local index = offset + size_of_retransmit_me_message_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.retransmit_me_message_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.retransmit_me_message_response.fields(buffer, offset, packet, parent, size_of_retransmit_me_message_response)
    tree.set_len(parent, size_of_retransmit_me_message_response)
    local display = eurex_t7_eti_fbe_v5_0.retransmit_me_message_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.retransmit_me_message_response.fields(buffer, offset, packet, parent, size_of_retransmit_me_message_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Nr Response Header Me Comp

eurex_t7_eti_fbe_v5_0.nr_response_header_me_comp = {}

-- Size: Nr Response Header Me Comp
eurex_t7_eti_fbe_v5_0.nr_response_header_me_comp.size =
  eurex_t7_eti_fbe_v5_0.request_time.size + 
  eurex_t7_eti_fbe_v5_0.request_out.size + 
  eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_in.size + 
  eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_out.size + 
  eurex_t7_eti_fbe_v5_0.response_in.size + 
  eurex_t7_eti_fbe_v5_0.sending_time.size + 
  eurex_t7_eti_fbe_v5_0.msg_seq_num.size + 
  eurex_t7_eti_fbe_v5_0.last_fragment.size + 
  eurex_t7_eti_fbe_v5_0.pad3.size

-- Display: Nr Response Header Me Comp
eurex_t7_eti_fbe_v5_0.nr_response_header_me_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Nr Response Header Me Comp
eurex_t7_eti_fbe_v5_0.nr_response_header_me_comp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Time: UTCTimestamp
  index, request_time = eurex_t7_eti_fbe_v5_0.request_time.dissect(buffer, index, packet, parent)

  -- Request Out: UTCTimestamp
  index, request_out = eurex_t7_eti_fbe_v5_0.request_out.dissect(buffer, index, packet, parent)

  -- Trd Reg Ts Time In: UTCTimestamp
  index, trd_reg_ts_time_in = eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_in.dissect(buffer, index, packet, parent)

  -- Trd Reg Ts Time Out: UTCTimestamp
  index, trd_reg_ts_time_out = eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_out.dissect(buffer, index, packet, parent)

  -- Response In: UTCTimestamp
  index, response_in = eurex_t7_eti_fbe_v5_0.response_in.dissect(buffer, index, packet, parent)

  -- Sending Time: UTCTimestamp
  index, sending_time = eurex_t7_eti_fbe_v5_0.sending_time.dissect(buffer, index, packet, parent)

  -- Msg Seq Num: int
  index, msg_seq_num = eurex_t7_eti_fbe_v5_0.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Last Fragment: int
  index, last_fragment = eurex_t7_eti_fbe_v5_0.last_fragment.dissect(buffer, index, packet, parent)

  -- Pad3: String
  if show.padding then
    index, pad3 = eurex_t7_eti_fbe_v5_0.pad3.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad3.size
  end

  return index
end

-- Dissect: Nr Response Header Me Comp
eurex_t7_eti_fbe_v5_0.nr_response_header_me_comp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.nr_response_header_me_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.nr_response_header_me_comp.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.nr_response_header_me_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.nr_response_header_me_comp.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Reject

eurex_t7_eti_fbe_v5_0.reject = {}

-- Read runtime size of: Reject
eurex_t7_eti_fbe_v5_0.reject.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Reject
eurex_t7_eti_fbe_v5_0.reject.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reject
eurex_t7_eti_fbe_v5_0.reject.fields = function(buffer, offset, packet, parent, size_of_reject)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Nr Response Header Me Comp: Struct of 9 fields
  index, nr_response_header_me_comp = eurex_t7_eti_fbe_v5_0.nr_response_header_me_comp.dissect(buffer, index, packet, parent)

  -- Session Reject Reason: int
  index, session_reject_reason = eurex_t7_eti_fbe_v5_0.session_reject_reason.dissect(buffer, index, packet, parent)

  -- Var Text Len: Counter
  index, var_text_len = eurex_t7_eti_fbe_v5_0.var_text_len.dissect(buffer, index, packet, parent)

  -- Session Status: int
  index, session_status = eurex_t7_eti_fbe_v5_0.session_status.dissect(buffer, index, packet, parent)

  -- Pad1: String
  if show.padding then
    index, pad1 = eurex_t7_eti_fbe_v5_0.pad1.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad1.size
  end

  -- Runtime Size Of: Var Text
  if var_text_len ~= 0xFFFF then
    index, var_text = eurex_t7_eti_fbe_v5_0.var_text.dissect(buffer, index, packet, parent, var_text_len)
  end

  -- Runtime optional field: Alignment Padding
  local alignment_padding = nil

  local alignment_padding_exists = (index % 8 ~= 0)

  if alignment_padding_exists then

    -- Runtime Size Of: Alignment Padding
    local size_of_alignment_padding = ((8 - index % 8) % 8)

    -- Alignment Padding: 0 Byte
    index, alignment_padding = eurex_t7_eti_fbe_v5_0.alignment_padding.dissect(buffer, index, packet, parent, size_of_alignment_padding)
  end

  return index
end

-- Dissect: Reject
eurex_t7_eti_fbe_v5_0.reject.dissect = function(buffer, offset, packet, parent, size_of_reject)
  local size_of_reject = eurex_t7_eti_fbe_v5_0.reject.size(buffer, offset)
  local index = offset + size_of_reject

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.reject, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.reject.fields(buffer, offset, packet, parent, size_of_reject)
    tree.set_len(parent, size_of_reject)
    local display = eurex_t7_eti_fbe_v5_0.reject.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.reject.fields(buffer, offset, packet, parent, size_of_reject)

    return index
  end
end

-----------------------------------------------------------------------
-- Rfq Response

eurex_t7_eti_fbe_v5_0.rfq_response = {}

-- Read runtime size of: Rfq Response
eurex_t7_eti_fbe_v5_0.rfq_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Rfq Response
eurex_t7_eti_fbe_v5_0.rfq_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Rfq Response
eurex_t7_eti_fbe_v5_0.rfq_response.fields = function(buffer, offset, packet, parent, size_of_rfq_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Nr Response Header Me Comp: Struct of 9 fields
  index, nr_response_header_me_comp = eurex_t7_eti_fbe_v5_0.nr_response_header_me_comp.dissect(buffer, index, packet, parent)

  -- Exec Id: UTCTimestamp
  index, exec_id = eurex_t7_eti_fbe_v5_0.exec_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Rfq Response
eurex_t7_eti_fbe_v5_0.rfq_response.dissect = function(buffer, offset, packet, parent, size_of_rfq_response)
  local size_of_rfq_response = eurex_t7_eti_fbe_v5_0.rfq_response.size(buffer, offset)
  local index = offset + size_of_rfq_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.rfq_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.rfq_response.fields(buffer, offset, packet, parent, size_of_rfq_response)
    tree.set_len(parent, size_of_rfq_response)
    local display = eurex_t7_eti_fbe_v5_0.rfq_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.rfq_response.fields(buffer, offset, packet, parent, size_of_rfq_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Quote Leg Exec Grp Comp

eurex_t7_eti_fbe_v5_0.quote_leg_exec_grp_comp = {}

-- Size: Quote Leg Exec Grp Comp
eurex_t7_eti_fbe_v5_0.quote_leg_exec_grp_comp.size =
  eurex_t7_eti_fbe_v5_0.leg_security_id.size + 
  eurex_t7_eti_fbe_v5_0.leg_last_px.size + 
  eurex_t7_eti_fbe_v5_0.leg_last_qty.size + 
  eurex_t7_eti_fbe_v5_0.leg_exec_id.size + 
  eurex_t7_eti_fbe_v5_0.leg_side.size + 
  eurex_t7_eti_fbe_v5_0.no_quote_events_index.size + 
  eurex_t7_eti_fbe_v5_0.pad6.size

-- Display: Quote Leg Exec Grp Comp
eurex_t7_eti_fbe_v5_0.quote_leg_exec_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Leg Exec Grp Comp
eurex_t7_eti_fbe_v5_0.quote_leg_exec_grp_comp.fields = function(buffer, offset, packet, parent, quote_leg_exec_grp_comp_index)
  local index = offset

  -- Implicit Quote Leg Exec Grp Comp Index
  if quote_leg_exec_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.quote_leg_exec_grp_comp_index, quote_leg_exec_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Leg Security Id: int
  index, leg_security_id = eurex_t7_eti_fbe_v5_0.leg_security_id.dissect(buffer, index, packet, parent)

  -- Leg Last Px: PriceType
  index, leg_last_px = eurex_t7_eti_fbe_v5_0.leg_last_px.dissect(buffer, index, packet, parent)

  -- Leg Last Qty: Qty
  index, leg_last_qty = eurex_t7_eti_fbe_v5_0.leg_last_qty.dissect(buffer, index, packet, parent)

  -- Leg Exec Id: int
  index, leg_exec_id = eurex_t7_eti_fbe_v5_0.leg_exec_id.dissect(buffer, index, packet, parent)

  -- Leg Side: int
  index, leg_side = eurex_t7_eti_fbe_v5_0.leg_side.dissect(buffer, index, packet, parent)

  -- No Quote Events Index: int
  index, no_quote_events_index = eurex_t7_eti_fbe_v5_0.no_quote_events_index.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eurex_t7_eti_fbe_v5_0.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad6.size
  end

  return index
end

-- Dissect: Quote Leg Exec Grp Comp
eurex_t7_eti_fbe_v5_0.quote_leg_exec_grp_comp.dissect = function(buffer, offset, packet, parent, quote_leg_exec_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.quote_leg_exec_grp_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.quote_leg_exec_grp_comp.fields(buffer, offset, packet, parent, quote_leg_exec_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.quote_leg_exec_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.quote_leg_exec_grp_comp.fields(buffer, offset, packet, parent, quote_leg_exec_grp_comp_index)
  end
end

-----------------------------------------------------------------------
-- Quote Event Grp Comp

eurex_t7_eti_fbe_v5_0.quote_event_grp_comp = {}

-- Size: Quote Event Grp Comp
eurex_t7_eti_fbe_v5_0.quote_event_grp_comp.size =
  eurex_t7_eti_fbe_v5_0.security_id.size + 
  eurex_t7_eti_fbe_v5_0.quote_event_px.size + 
  eurex_t7_eti_fbe_v5_0.quote_msg_id.size + 
  eurex_t7_eti_fbe_v5_0.quote_event_match_id.size + 
  eurex_t7_eti_fbe_v5_0.quote_event_exec_id.size + 
  eurex_t7_eti_fbe_v5_0.quote_event_qty.size + 
  eurex_t7_eti_fbe_v5_0.quote_event_type.size + 
  eurex_t7_eti_fbe_v5_0.quote_event_side.size + 
  eurex_t7_eti_fbe_v5_0.quote_event_liquidity_ind.size + 
  eurex_t7_eti_fbe_v5_0.quote_event_reason.size

-- Display: Quote Event Grp Comp
eurex_t7_eti_fbe_v5_0.quote_event_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Event Grp Comp
eurex_t7_eti_fbe_v5_0.quote_event_grp_comp.fields = function(buffer, offset, packet, parent, quote_event_grp_comp_index)
  local index = offset

  -- Implicit Quote Event Grp Comp Index
  if quote_event_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.quote_event_grp_comp_index, quote_event_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Quote Event Px: PriceType
  index, quote_event_px = eurex_t7_eti_fbe_v5_0.quote_event_px.dissect(buffer, index, packet, parent)

  -- Quote Msg Id: int
  index, quote_msg_id = eurex_t7_eti_fbe_v5_0.quote_msg_id.dissect(buffer, index, packet, parent)

  -- Quote Event Match Id: int
  index, quote_event_match_id = eurex_t7_eti_fbe_v5_0.quote_event_match_id.dissect(buffer, index, packet, parent)

  -- Quote Event Exec Id: int
  index, quote_event_exec_id = eurex_t7_eti_fbe_v5_0.quote_event_exec_id.dissect(buffer, index, packet, parent)

  -- Quote Event Qty: Qty
  index, quote_event_qty = eurex_t7_eti_fbe_v5_0.quote_event_qty.dissect(buffer, index, packet, parent)

  -- Quote Event Type: int
  index, quote_event_type = eurex_t7_eti_fbe_v5_0.quote_event_type.dissect(buffer, index, packet, parent)

  -- Quote Event Side: int
  index, quote_event_side = eurex_t7_eti_fbe_v5_0.quote_event_side.dissect(buffer, index, packet, parent)

  -- Quote Event Liquidity Ind: int
  index, quote_event_liquidity_ind = eurex_t7_eti_fbe_v5_0.quote_event_liquidity_ind.dissect(buffer, index, packet, parent)

  -- Quote Event Reason: int
  index, quote_event_reason = eurex_t7_eti_fbe_v5_0.quote_event_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Event Grp Comp
eurex_t7_eti_fbe_v5_0.quote_event_grp_comp.dissect = function(buffer, offset, packet, parent, quote_event_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.quote_event_grp_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.quote_event_grp_comp.fields(buffer, offset, packet, parent, quote_event_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.quote_event_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.quote_event_grp_comp.fields(buffer, offset, packet, parent, quote_event_grp_comp_index)
  end
end

-----------------------------------------------------------------------
-- Quote Execution Report

eurex_t7_eti_fbe_v5_0.quote_execution_report = {}

-- Read runtime size of: Quote Execution Report
eurex_t7_eti_fbe_v5_0.quote_execution_report.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Quote Execution Report
eurex_t7_eti_fbe_v5_0.quote_execution_report.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Execution Report
eurex_t7_eti_fbe_v5_0.quote_execution_report.fields = function(buffer, offset, packet, parent, size_of_quote_execution_report)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Rbc Header Me Comp: Struct of 10 fields
  index, rbc_header_me_comp = eurex_t7_eti_fbe_v5_0.rbc_header_me_comp.dissect(buffer, index, packet, parent)

  -- Exec Id: UTCTimestamp
  index, exec_id = eurex_t7_eti_fbe_v5_0.exec_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- No Leg Execs: Counter
  index, no_leg_execs = eurex_t7_eti_fbe_v5_0.no_leg_execs.dissect(buffer, index, packet, parent)

  -- No Quote Events: Counter
  index, no_quote_events = eurex_t7_eti_fbe_v5_0.no_quote_events.dissect(buffer, index, packet, parent)

  -- Pad1: String
  if show.padding then
    index, pad1 = eurex_t7_eti_fbe_v5_0.pad1.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad1.size
  end

  -- Repeating: Quote Event Grp Comp
  if no_quote_events ~= 0xFF then
    for quote_event_grp_comp_index = 1, no_quote_events do
      index, quote_event_grp_comp = eurex_t7_eti_fbe_v5_0.quote_event_grp_comp.dissect(buffer, index, packet, parent, quote_event_grp_comp_index)
    end
  end

  -- Repeating: Quote Leg Exec Grp Comp
  if no_leg_execs ~= 0xFFFF then
    for quote_leg_exec_grp_comp_index = 1, no_leg_execs do
      index, quote_leg_exec_grp_comp = eurex_t7_eti_fbe_v5_0.quote_leg_exec_grp_comp.dissect(buffer, index, packet, parent, quote_leg_exec_grp_comp_index)
    end
  end

  return index
end

-- Dissect: Quote Execution Report
eurex_t7_eti_fbe_v5_0.quote_execution_report.dissect = function(buffer, offset, packet, parent, size_of_quote_execution_report)
  local size_of_quote_execution_report = eurex_t7_eti_fbe_v5_0.quote_execution_report.size(buffer, offset)
  local index = offset + size_of_quote_execution_report

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.quote_execution_report, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.quote_execution_report.fields(buffer, offset, packet, parent, size_of_quote_execution_report)
    tree.set_len(parent, size_of_quote_execution_report)
    local display = eurex_t7_eti_fbe_v5_0.quote_execution_report.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.quote_execution_report.fields(buffer, offset, packet, parent, size_of_quote_execution_report)

    return index
  end
end

-----------------------------------------------------------------------
-- Not Affected Securities Grp Comp

eurex_t7_eti_fbe_v5_0.not_affected_securities_grp_comp = {}

-- Size: Not Affected Securities Grp Comp
eurex_t7_eti_fbe_v5_0.not_affected_securities_grp_comp.size =
  eurex_t7_eti_fbe_v5_0.not_affected_security_id.size

-- Display: Not Affected Securities Grp Comp
eurex_t7_eti_fbe_v5_0.not_affected_securities_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Not Affected Securities Grp Comp
eurex_t7_eti_fbe_v5_0.not_affected_securities_grp_comp.fields = function(buffer, offset, packet, parent, not_affected_securities_grp_comp_index)
  local index = offset

  -- Implicit Not Affected Securities Grp Comp Index
  if not_affected_securities_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.not_affected_securities_grp_comp_index, not_affected_securities_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Not Affected Security Id: int
  index, not_affected_security_id = eurex_t7_eti_fbe_v5_0.not_affected_security_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Not Affected Securities Grp Comp
eurex_t7_eti_fbe_v5_0.not_affected_securities_grp_comp.dissect = function(buffer, offset, packet, parent, not_affected_securities_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.not_affected_securities_grp_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.not_affected_securities_grp_comp.fields(buffer, offset, packet, parent, not_affected_securities_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.not_affected_securities_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.not_affected_securities_grp_comp.fields(buffer, offset, packet, parent, not_affected_securities_grp_comp_index)
  end
end

-----------------------------------------------------------------------
-- Quote Activation Response

eurex_t7_eti_fbe_v5_0.quote_activation_response = {}

-- Read runtime size of: Quote Activation Response
eurex_t7_eti_fbe_v5_0.quote_activation_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Quote Activation Response
eurex_t7_eti_fbe_v5_0.quote_activation_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Activation Response
eurex_t7_eti_fbe_v5_0.quote_activation_response.fields = function(buffer, offset, packet, parent, size_of_quote_activation_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Nr Response Header Me Comp: Struct of 9 fields
  index, nr_response_header_me_comp = eurex_t7_eti_fbe_v5_0.nr_response_header_me_comp.dissect(buffer, index, packet, parent)

  -- Mass Action Report Id: UTCTimestamp
  index, mass_action_report_id = eurex_t7_eti_fbe_v5_0.mass_action_report_id.dissect(buffer, index, packet, parent)

  -- No Not Affected Securities: Counter
  index, no_not_affected_securities = eurex_t7_eti_fbe_v5_0.no_not_affected_securities.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eurex_t7_eti_fbe_v5_0.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad6.size
  end

  -- Repeating: Not Affected Securities Grp Comp
  if no_not_affected_securities ~= 0xFFFF then
    for not_affected_securities_grp_comp_index = 1, no_not_affected_securities do
      index, not_affected_securities_grp_comp = eurex_t7_eti_fbe_v5_0.not_affected_securities_grp_comp.dissect(buffer, index, packet, parent, not_affected_securities_grp_comp_index)
    end
  end

  return index
end

-- Dissect: Quote Activation Response
eurex_t7_eti_fbe_v5_0.quote_activation_response.dissect = function(buffer, offset, packet, parent, size_of_quote_activation_response)
  local size_of_quote_activation_response = eurex_t7_eti_fbe_v5_0.quote_activation_response.size(buffer, offset)
  local index = offset + size_of_quote_activation_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.quote_activation_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.quote_activation_response.fields(buffer, offset, packet, parent, size_of_quote_activation_response)
    tree.set_len(parent, size_of_quote_activation_response)
    local display = eurex_t7_eti_fbe_v5_0.quote_activation_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.quote_activation_response.fields(buffer, offset, packet, parent, size_of_quote_activation_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Quote Activation Notification

eurex_t7_eti_fbe_v5_0.quote_activation_notification = {}

-- Read runtime size of: Quote Activation Notification
eurex_t7_eti_fbe_v5_0.quote_activation_notification.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Quote Activation Notification
eurex_t7_eti_fbe_v5_0.quote_activation_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Activation Notification
eurex_t7_eti_fbe_v5_0.quote_activation_notification.fields = function(buffer, offset, packet, parent, size_of_quote_activation_notification)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Rbc Header Me Comp: Struct of 10 fields
  index, rbc_header_me_comp = eurex_t7_eti_fbe_v5_0.rbc_header_me_comp.dissect(buffer, index, packet, parent)

  -- Mass Action Report Id: UTCTimestamp
  index, mass_action_report_id = eurex_t7_eti_fbe_v5_0.mass_action_report_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Party Id Entering Trader: int
  index, party_id_entering_trader = eurex_t7_eti_fbe_v5_0.party_id_entering_trader.dissect(buffer, index, packet, parent)

  -- No Not Affected Securities: Counter
  index, no_not_affected_securities = eurex_t7_eti_fbe_v5_0.no_not_affected_securities.dissect(buffer, index, packet, parent)

  -- Party Id Entering Firm: int
  index, party_id_entering_firm = eurex_t7_eti_fbe_v5_0.party_id_entering_firm.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eurex_t7_eti_fbe_v5_0.product_complex.dissect(buffer, index, packet, parent)

  -- Mass Action Type: int
  index, mass_action_type = eurex_t7_eti_fbe_v5_0.mass_action_type.dissect(buffer, index, packet, parent)

  -- Mass Action Reason: int
  index, mass_action_reason = eurex_t7_eti_fbe_v5_0.mass_action_reason.dissect(buffer, index, packet, parent)

  -- Pad2v2: String
  if show.padding then
    index, pad2v2 = eurex_t7_eti_fbe_v5_0.pad2v2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2v2.size
  end

  -- Repeating: Not Affected Securities Grp Comp
  if no_not_affected_securities ~= 0xFFFF then
    for not_affected_securities_grp_comp_index = 1, no_not_affected_securities do
      index, not_affected_securities_grp_comp = eurex_t7_eti_fbe_v5_0.not_affected_securities_grp_comp.dissect(buffer, index, packet, parent, not_affected_securities_grp_comp_index)
    end
  end

  return index
end

-- Dissect: Quote Activation Notification
eurex_t7_eti_fbe_v5_0.quote_activation_notification.dissect = function(buffer, offset, packet, parent, size_of_quote_activation_notification)
  local size_of_quote_activation_notification = eurex_t7_eti_fbe_v5_0.quote_activation_notification.size(buffer, offset)
  local index = offset + size_of_quote_activation_notification

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.quote_activation_notification, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.quote_activation_notification.fields(buffer, offset, packet, parent, size_of_quote_activation_notification)
    tree.set_len(parent, size_of_quote_activation_notification)
    local display = eurex_t7_eti_fbe_v5_0.quote_activation_notification.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.quote_activation_notification.fields(buffer, offset, packet, parent, size_of_quote_activation_notification)

    return index
  end
end

-----------------------------------------------------------------------
-- Party Entitlements Update Report

eurex_t7_eti_fbe_v5_0.party_entitlements_update_report = {}

-- Read runtime size of: Party Entitlements Update Report
eurex_t7_eti_fbe_v5_0.party_entitlements_update_report.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Party Entitlements Update Report
eurex_t7_eti_fbe_v5_0.party_entitlements_update_report.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Party Entitlements Update Report
eurex_t7_eti_fbe_v5_0.party_entitlements_update_report.fields = function(buffer, offset, packet, parent, size_of_party_entitlements_update_report)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Rbc Header Comp: Struct of 8 fields
  index, rbc_header_comp = eurex_t7_eti_fbe_v5_0.rbc_header_comp.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestamp
  index, transact_time = eurex_t7_eti_fbe_v5_0.transact_time.dissect(buffer, index, packet, parent)

  -- Trade Date: LocalMktDate
  index, trade_date = eurex_t7_eti_fbe_v5_0.trade_date.dissect(buffer, index, packet, parent)

  -- Party Detail Id Executing Unit: int
  index, party_detail_id_executing_unit = eurex_t7_eti_fbe_v5_0.party_detail_id_executing_unit.dissect(buffer, index, packet, parent)

  -- Requesting Party Id Executing System: int
  index, requesting_party_id_executing_system = eurex_t7_eti_fbe_v5_0.requesting_party_id_executing_system.dissect(buffer, index, packet, parent)

  -- Market Id: int
  index, market_id = eurex_t7_eti_fbe_v5_0.market_id.dissect(buffer, index, packet, parent)

  -- List Update Action: char
  index, list_update_action = eurex_t7_eti_fbe_v5_0.list_update_action.dissect(buffer, index, packet, parent)

  -- Requesting Party Entering Firm: AlphaNumeric
  index, requesting_party_entering_firm = eurex_t7_eti_fbe_v5_0.requesting_party_entering_firm.dissect(buffer, index, packet, parent)

  -- Requesting Party Clearing Firm: AlphaNumeric
  index, requesting_party_clearing_firm = eurex_t7_eti_fbe_v5_0.requesting_party_clearing_firm.dissect(buffer, index, packet, parent)

  -- Party Detail Status: int
  index, party_detail_status = eurex_t7_eti_fbe_v5_0.party_detail_status.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eurex_t7_eti_fbe_v5_0.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad6.size
  end

  return index
end

-- Dissect: Party Entitlements Update Report
eurex_t7_eti_fbe_v5_0.party_entitlements_update_report.dissect = function(buffer, offset, packet, parent, size_of_party_entitlements_update_report)
  local size_of_party_entitlements_update_report = eurex_t7_eti_fbe_v5_0.party_entitlements_update_report.size(buffer, offset)
  local index = offset + size_of_party_entitlements_update_report

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.party_entitlements_update_report, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.party_entitlements_update_report.fields(buffer, offset, packet, parent, size_of_party_entitlements_update_report)
    tree.set_len(parent, size_of_party_entitlements_update_report)
    local display = eurex_t7_eti_fbe_v5_0.party_entitlements_update_report.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.party_entitlements_update_report.fields(buffer, offset, packet, parent, size_of_party_entitlements_update_report)

    return index
  end
end

-----------------------------------------------------------------------
-- Party Action Report

eurex_t7_eti_fbe_v5_0.party_action_report = {}

-- Read runtime size of: Party Action Report
eurex_t7_eti_fbe_v5_0.party_action_report.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Party Action Report
eurex_t7_eti_fbe_v5_0.party_action_report.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Party Action Report
eurex_t7_eti_fbe_v5_0.party_action_report.fields = function(buffer, offset, packet, parent, size_of_party_action_report)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Rbc Header Comp: Struct of 8 fields
  index, rbc_header_comp = eurex_t7_eti_fbe_v5_0.rbc_header_comp.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestamp
  index, transact_time = eurex_t7_eti_fbe_v5_0.transact_time.dissect(buffer, index, packet, parent)

  -- Trade Date: LocalMktDate
  index, trade_date = eurex_t7_eti_fbe_v5_0.trade_date.dissect(buffer, index, packet, parent)

  -- Requesting Party Id Executing Trader: int
  index, requesting_party_id_executing_trader = eurex_t7_eti_fbe_v5_0.requesting_party_id_executing_trader.dissect(buffer, index, packet, parent)

  -- Party Id Executing Unit: int
  index, party_id_executing_unit = eurex_t7_eti_fbe_v5_0.party_id_executing_unit.dissect(buffer, index, packet, parent)

  -- Party Id Executing Trader: int
  index, party_id_executing_trader = eurex_t7_eti_fbe_v5_0.party_id_executing_trader.dissect(buffer, index, packet, parent)

  -- Requesting Party Id Executing System: int
  index, requesting_party_id_executing_system = eurex_t7_eti_fbe_v5_0.requesting_party_id_executing_system.dissect(buffer, index, packet, parent)

  -- Market Id: int
  index, market_id = eurex_t7_eti_fbe_v5_0.market_id.dissect(buffer, index, packet, parent)

  -- Party Action Type: int
  index, party_action_type = eurex_t7_eti_fbe_v5_0.party_action_type.dissect(buffer, index, packet, parent)

  -- Requesting Party Id Entering Firm: int
  index, requesting_party_id_entering_firm = eurex_t7_eti_fbe_v5_0.requesting_party_id_entering_firm.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Party Action Report
eurex_t7_eti_fbe_v5_0.party_action_report.dissect = function(buffer, offset, packet, parent, size_of_party_action_report)
  local size_of_party_action_report = eurex_t7_eti_fbe_v5_0.party_action_report.size(buffer, offset)
  local index = offset + size_of_party_action_report

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.party_action_report, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.party_action_report.fields(buffer, offset, packet, parent, size_of_party_action_report)
    tree.set_len(parent, size_of_party_action_report)
    local display = eurex_t7_eti_fbe_v5_0.party_action_report.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.party_action_report.fields(buffer, offset, packet, parent, size_of_party_action_report)

    return index
  end
end

-----------------------------------------------------------------------
-- Instrmnt Leg Exec Grp Comp

eurex_t7_eti_fbe_v5_0.instrmnt_leg_exec_grp_comp = {}

-- Size: Instrmnt Leg Exec Grp Comp
eurex_t7_eti_fbe_v5_0.instrmnt_leg_exec_grp_comp.size =
  eurex_t7_eti_fbe_v5_0.leg_security_id.size + 
  eurex_t7_eti_fbe_v5_0.leg_last_px.size + 
  eurex_t7_eti_fbe_v5_0.leg_last_qty.size + 
  eurex_t7_eti_fbe_v5_0.leg_exec_id.size + 
  eurex_t7_eti_fbe_v5_0.leg_side.size + 
  eurex_t7_eti_fbe_v5_0.fill_ref_id.size + 
  eurex_t7_eti_fbe_v5_0.pad6.size

-- Display: Instrmnt Leg Exec Grp Comp
eurex_t7_eti_fbe_v5_0.instrmnt_leg_exec_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrmnt Leg Exec Grp Comp
eurex_t7_eti_fbe_v5_0.instrmnt_leg_exec_grp_comp.fields = function(buffer, offset, packet, parent, instrmnt_leg_exec_grp_comp_index)
  local index = offset

  -- Implicit Instrmnt Leg Exec Grp Comp Index
  if instrmnt_leg_exec_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.instrmnt_leg_exec_grp_comp_index, instrmnt_leg_exec_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Leg Security Id: int
  index, leg_security_id = eurex_t7_eti_fbe_v5_0.leg_security_id.dissect(buffer, index, packet, parent)

  -- Leg Last Px: PriceType
  index, leg_last_px = eurex_t7_eti_fbe_v5_0.leg_last_px.dissect(buffer, index, packet, parent)

  -- Leg Last Qty: Qty
  index, leg_last_qty = eurex_t7_eti_fbe_v5_0.leg_last_qty.dissect(buffer, index, packet, parent)

  -- Leg Exec Id: int
  index, leg_exec_id = eurex_t7_eti_fbe_v5_0.leg_exec_id.dissect(buffer, index, packet, parent)

  -- Leg Side: int
  index, leg_side = eurex_t7_eti_fbe_v5_0.leg_side.dissect(buffer, index, packet, parent)

  -- Fill Ref Id: int
  index, fill_ref_id = eurex_t7_eti_fbe_v5_0.fill_ref_id.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eurex_t7_eti_fbe_v5_0.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad6.size
  end

  return index
end

-- Dissect: Instrmnt Leg Exec Grp Comp
eurex_t7_eti_fbe_v5_0.instrmnt_leg_exec_grp_comp.dissect = function(buffer, offset, packet, parent, instrmnt_leg_exec_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.instrmnt_leg_exec_grp_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.instrmnt_leg_exec_grp_comp.fields(buffer, offset, packet, parent, instrmnt_leg_exec_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.instrmnt_leg_exec_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.instrmnt_leg_exec_grp_comp.fields(buffer, offset, packet, parent, instrmnt_leg_exec_grp_comp_index)
  end
end

-----------------------------------------------------------------------
-- Fills Grp Comp

eurex_t7_eti_fbe_v5_0.fills_grp_comp = {}

-- Size: Fills Grp Comp
eurex_t7_eti_fbe_v5_0.fills_grp_comp.size =
  eurex_t7_eti_fbe_v5_0.fill_px.size + 
  eurex_t7_eti_fbe_v5_0.fill_qty.size + 
  eurex_t7_eti_fbe_v5_0.fill_match_id.size + 
  eurex_t7_eti_fbe_v5_0.fill_exec_id.size + 
  eurex_t7_eti_fbe_v5_0.fill_liquidity_ind.size + 
  eurex_t7_eti_fbe_v5_0.pad3.size

-- Display: Fills Grp Comp
eurex_t7_eti_fbe_v5_0.fills_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fills Grp Comp
eurex_t7_eti_fbe_v5_0.fills_grp_comp.fields = function(buffer, offset, packet, parent, fills_grp_comp_index)
  local index = offset

  -- Implicit Fills Grp Comp Index
  if fills_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.fills_grp_comp_index, fills_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Fill Px: PriceType
  index, fill_px = eurex_t7_eti_fbe_v5_0.fill_px.dissect(buffer, index, packet, parent)

  -- Fill Qty: Qty
  index, fill_qty = eurex_t7_eti_fbe_v5_0.fill_qty.dissect(buffer, index, packet, parent)

  -- Fill Match Id: int
  index, fill_match_id = eurex_t7_eti_fbe_v5_0.fill_match_id.dissect(buffer, index, packet, parent)

  -- Fill Exec Id: int
  index, fill_exec_id = eurex_t7_eti_fbe_v5_0.fill_exec_id.dissect(buffer, index, packet, parent)

  -- Fill Liquidity Ind: int
  index, fill_liquidity_ind = eurex_t7_eti_fbe_v5_0.fill_liquidity_ind.dissect(buffer, index, packet, parent)

  -- Pad3: String
  if show.padding then
    index, pad3 = eurex_t7_eti_fbe_v5_0.pad3.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad3.size
  end

  return index
end

-- Dissect: Fills Grp Comp
eurex_t7_eti_fbe_v5_0.fills_grp_comp.dissect = function(buffer, offset, packet, parent, fills_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.fills_grp_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.fills_grp_comp.fields(buffer, offset, packet, parent, fills_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.fills_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.fills_grp_comp.fields(buffer, offset, packet, parent, fills_grp_comp_index)
  end
end

-----------------------------------------------------------------------
-- Response Header Me Comp

eurex_t7_eti_fbe_v5_0.response_header_me_comp = {}

-- Size: Response Header Me Comp
eurex_t7_eti_fbe_v5_0.response_header_me_comp.size =
  eurex_t7_eti_fbe_v5_0.request_time.size + 
  eurex_t7_eti_fbe_v5_0.request_out.size + 
  eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_in.size + 
  eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_out.size + 
  eurex_t7_eti_fbe_v5_0.response_in.size + 
  eurex_t7_eti_fbe_v5_0.sending_time.size + 
  eurex_t7_eti_fbe_v5_0.msg_seq_num.size + 
  eurex_t7_eti_fbe_v5_0.partition_id.size + 
  eurex_t7_eti_fbe_v5_0.appl_id.size + 
  eurex_t7_eti_fbe_v5_0.appl_msg_id.size + 
  eurex_t7_eti_fbe_v5_0.last_fragment.size

-- Display: Response Header Me Comp
eurex_t7_eti_fbe_v5_0.response_header_me_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Response Header Me Comp
eurex_t7_eti_fbe_v5_0.response_header_me_comp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Time: UTCTimestamp
  index, request_time = eurex_t7_eti_fbe_v5_0.request_time.dissect(buffer, index, packet, parent)

  -- Request Out: UTCTimestamp
  index, request_out = eurex_t7_eti_fbe_v5_0.request_out.dissect(buffer, index, packet, parent)

  -- Trd Reg Ts Time In: UTCTimestamp
  index, trd_reg_ts_time_in = eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_in.dissect(buffer, index, packet, parent)

  -- Trd Reg Ts Time Out: UTCTimestamp
  index, trd_reg_ts_time_out = eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_out.dissect(buffer, index, packet, parent)

  -- Response In: UTCTimestamp
  index, response_in = eurex_t7_eti_fbe_v5_0.response_in.dissect(buffer, index, packet, parent)

  -- Sending Time: UTCTimestamp
  index, sending_time = eurex_t7_eti_fbe_v5_0.sending_time.dissect(buffer, index, packet, parent)

  -- Msg Seq Num: int
  index, msg_seq_num = eurex_t7_eti_fbe_v5_0.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Partition Id: int
  index, partition_id = eurex_t7_eti_fbe_v5_0.partition_id.dissect(buffer, index, packet, parent)

  -- Appl Id: int
  index, appl_id = eurex_t7_eti_fbe_v5_0.appl_id.dissect(buffer, index, packet, parent)

  -- Appl Msg Id: data
  index, appl_msg_id = eurex_t7_eti_fbe_v5_0.appl_msg_id.dissect(buffer, index, packet, parent)

  -- Last Fragment: int
  index, last_fragment = eurex_t7_eti_fbe_v5_0.last_fragment.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Response Header Me Comp
eurex_t7_eti_fbe_v5_0.response_header_me_comp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.response_header_me_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.response_header_me_comp.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.response_header_me_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.response_header_me_comp.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Exec Response

eurex_t7_eti_fbe_v5_0.order_exec_response = {}

-- Read runtime size of: Order Exec Response
eurex_t7_eti_fbe_v5_0.order_exec_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Order Exec Response
eurex_t7_eti_fbe_v5_0.order_exec_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Exec Response
eurex_t7_eti_fbe_v5_0.order_exec_response.fields = function(buffer, offset, packet, parent, size_of_order_exec_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Response Header Me Comp: Struct of 11 fields
  index, response_header_me_comp = eurex_t7_eti_fbe_v5_0.response_header_me_comp.dissect(buffer, index, packet, parent)

  -- Order Id: int
  index, order_id = eurex_t7_eti_fbe_v5_0.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int
  index, cl_ord_id = eurex_t7_eti_fbe_v5_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: int
  index, orig_cl_ord_id = eurex_t7_eti_fbe_v5_0.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Exec Id: UTCTimestamp
  index, exec_id = eurex_t7_eti_fbe_v5_0.exec_id.dissect(buffer, index, packet, parent)

  -- Trd Reg Ts Entry Time: UTCTimestamp
  index, trd_reg_ts_entry_time = eurex_t7_eti_fbe_v5_0.trd_reg_ts_entry_time.dissect(buffer, index, packet, parent)

  -- Trd Reg Ts Time Priority: UTCTimestamp
  index, trd_reg_ts_time_priority = eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_priority.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Qty
  index, leaves_qty = eurex_t7_eti_fbe_v5_0.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: Qty
  index, cum_qty = eurex_t7_eti_fbe_v5_0.cum_qty.dissect(buffer, index, packet, parent)

  -- Cxl Qty: Qty
  index, cxl_qty = eurex_t7_eti_fbe_v5_0.cxl_qty.dissect(buffer, index, packet, parent)

  -- No Leg Execs: Counter
  index, no_leg_execs = eurex_t7_eti_fbe_v5_0.no_leg_execs.dissect(buffer, index, packet, parent)

  -- Exec Restatement Reason: int
  index, exec_restatement_reason = eurex_t7_eti_fbe_v5_0.exec_restatement_reason.dissect(buffer, index, packet, parent)

  -- Side: int
  index, side = eurex_t7_eti_fbe_v5_0.side.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eurex_t7_eti_fbe_v5_0.product_complex.dissect(buffer, index, packet, parent)

  -- Ord Status: char
  index, ord_status = eurex_t7_eti_fbe_v5_0.ord_status.dissect(buffer, index, packet, parent)

  -- Exec Type: char
  index, exec_type = eurex_t7_eti_fbe_v5_0.exec_type.dissect(buffer, index, packet, parent)

  -- Triggered: int
  index, triggered = eurex_t7_eti_fbe_v5_0.triggered.dissect(buffer, index, packet, parent)

  -- Crossed: int
  index, crossed = eurex_t7_eti_fbe_v5_0.crossed.dissect(buffer, index, packet, parent)

  -- No Fills: Counter
  index, no_fills = eurex_t7_eti_fbe_v5_0.no_fills.dissect(buffer, index, packet, parent)

  -- Pad5: String
  if show.padding then
    index, pad5 = eurex_t7_eti_fbe_v5_0.pad5.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad5.size
  end

  -- Repeating: Fills Grp Comp
  if no_fills ~= 0xFF then
    for fills_grp_comp_index = 1, no_fills do
      index, fills_grp_comp = eurex_t7_eti_fbe_v5_0.fills_grp_comp.dissect(buffer, index, packet, parent, fills_grp_comp_index)
    end
  end

  -- Repeating: Instrmnt Leg Exec Grp Comp
  if no_leg_execs ~= 0xFFFF then
    for instrmnt_leg_exec_grp_comp_index = 1, no_leg_execs do
      index, instrmnt_leg_exec_grp_comp = eurex_t7_eti_fbe_v5_0.instrmnt_leg_exec_grp_comp.dissect(buffer, index, packet, parent, instrmnt_leg_exec_grp_comp_index)
    end
  end

  return index
end

-- Dissect: Order Exec Response
eurex_t7_eti_fbe_v5_0.order_exec_response.dissect = function(buffer, offset, packet, parent, size_of_order_exec_response)
  local size_of_order_exec_response = eurex_t7_eti_fbe_v5_0.order_exec_response.size(buffer, offset)
  local index = offset + size_of_order_exec_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.order_exec_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.order_exec_response.fields(buffer, offset, packet, parent, size_of_order_exec_response)
    tree.set_len(parent, size_of_order_exec_response)
    local display = eurex_t7_eti_fbe_v5_0.order_exec_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.order_exec_response.fields(buffer, offset, packet, parent, size_of_order_exec_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Leg Ord Grp Comp

eurex_t7_eti_fbe_v5_0.leg_ord_grp_comp = {}

-- Size: Leg Ord Grp Comp
eurex_t7_eti_fbe_v5_0.leg_ord_grp_comp.size =
  eurex_t7_eti_fbe_v5_0.leg_account.size + 
  eurex_t7_eti_fbe_v5_0.leg_position_effect.size + 
  eurex_t7_eti_fbe_v5_0.pad5.size

-- Display: Leg Ord Grp Comp
eurex_t7_eti_fbe_v5_0.leg_ord_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Leg Ord Grp Comp
eurex_t7_eti_fbe_v5_0.leg_ord_grp_comp.fields = function(buffer, offset, packet, parent, leg_ord_grp_comp_index)
  local index = offset

  -- Implicit Leg Ord Grp Comp Index
  if leg_ord_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.leg_ord_grp_comp_index, leg_ord_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Leg Account: String
  index, leg_account = eurex_t7_eti_fbe_v5_0.leg_account.dissect(buffer, index, packet, parent)

  -- Leg Position Effect: char
  index, leg_position_effect = eurex_t7_eti_fbe_v5_0.leg_position_effect.dissect(buffer, index, packet, parent)

  -- Pad5: String
  if show.padding then
    index, pad5 = eurex_t7_eti_fbe_v5_0.pad5.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad5.size
  end

  return index
end

-- Dissect: Leg Ord Grp Comp
eurex_t7_eti_fbe_v5_0.leg_ord_grp_comp.dissect = function(buffer, offset, packet, parent, leg_ord_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.leg_ord_grp_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.leg_ord_grp_comp.fields(buffer, offset, packet, parent, leg_ord_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.leg_ord_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.leg_ord_grp_comp.fields(buffer, offset, packet, parent, leg_ord_grp_comp_index)
  end
end

-----------------------------------------------------------------------
-- Order Exec Report Broadcast

eurex_t7_eti_fbe_v5_0.order_exec_report_broadcast = {}

-- Read runtime size of: Order Exec Report Broadcast
eurex_t7_eti_fbe_v5_0.order_exec_report_broadcast.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Order Exec Report Broadcast
eurex_t7_eti_fbe_v5_0.order_exec_report_broadcast.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Exec Report Broadcast
eurex_t7_eti_fbe_v5_0.order_exec_report_broadcast.fields = function(buffer, offset, packet, parent, size_of_order_exec_report_broadcast)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Rbc Header Me Comp: Struct of 10 fields
  index, rbc_header_me_comp = eurex_t7_eti_fbe_v5_0.rbc_header_me_comp.dissect(buffer, index, packet, parent)

  -- Order Id: int
  index, order_id = eurex_t7_eti_fbe_v5_0.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int
  index, cl_ord_id = eurex_t7_eti_fbe_v5_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: int
  index, orig_cl_ord_id = eurex_t7_eti_fbe_v5_0.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Exec Id: UTCTimestamp
  index, exec_id = eurex_t7_eti_fbe_v5_0.exec_id.dissect(buffer, index, packet, parent)

  -- Trd Reg Ts Entry Time: UTCTimestamp
  index, trd_reg_ts_entry_time = eurex_t7_eti_fbe_v5_0.trd_reg_ts_entry_time.dissect(buffer, index, packet, parent)

  -- Trd Reg Ts Time Priority: UTCTimestamp
  index, trd_reg_ts_time_priority = eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_priority.dissect(buffer, index, packet, parent)

  -- Price: PriceType
  index, price = eurex_t7_eti_fbe_v5_0.price.dissect(buffer, index, packet, parent)

  -- Stop Px: PriceType
  index, stop_px = eurex_t7_eti_fbe_v5_0.stop_px.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Qty
  index, leaves_qty = eurex_t7_eti_fbe_v5_0.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: Qty
  index, cum_qty = eurex_t7_eti_fbe_v5_0.cum_qty.dissect(buffer, index, packet, parent)

  -- Cxl Qty: Qty
  index, cxl_qty = eurex_t7_eti_fbe_v5_0.cxl_qty.dissect(buffer, index, packet, parent)

  -- Order Qty: Qty
  index, order_qty = eurex_t7_eti_fbe_v5_0.order_qty.dissect(buffer, index, packet, parent)

  -- Expire Date: LocalMktDate
  index, expire_date = eurex_t7_eti_fbe_v5_0.expire_date.dissect(buffer, index, packet, parent)

  -- Match Inst Cross Id: int
  index, match_inst_cross_id = eurex_t7_eti_fbe_v5_0.match_inst_cross_id.dissect(buffer, index, packet, parent)

  -- Party Id Executing Unit: int
  index, party_id_executing_unit = eurex_t7_eti_fbe_v5_0.party_id_executing_unit.dissect(buffer, index, packet, parent)

  -- Party Id Session Id: int
  index, party_id_session_id = eurex_t7_eti_fbe_v5_0.party_id_session_id.dissect(buffer, index, packet, parent)

  -- Party Id Executing Trader: int
  index, party_id_executing_trader = eurex_t7_eti_fbe_v5_0.party_id_executing_trader.dissect(buffer, index, packet, parent)

  -- Party Id Entering Trader: int
  index, party_id_entering_trader = eurex_t7_eti_fbe_v5_0.party_id_entering_trader.dissect(buffer, index, packet, parent)

  -- No Leg Execs: Counter
  index, no_leg_execs = eurex_t7_eti_fbe_v5_0.no_leg_execs.dissect(buffer, index, packet, parent)

  -- Exec Restatement Reason: int
  index, exec_restatement_reason = eurex_t7_eti_fbe_v5_0.exec_restatement_reason.dissect(buffer, index, packet, parent)

  -- Party Id Entering Firm: int
  index, party_id_entering_firm = eurex_t7_eti_fbe_v5_0.party_id_entering_firm.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eurex_t7_eti_fbe_v5_0.product_complex.dissect(buffer, index, packet, parent)

  -- Ord Status: char
  index, ord_status = eurex_t7_eti_fbe_v5_0.ord_status.dissect(buffer, index, packet, parent)

  -- Exec Type: char
  index, exec_type = eurex_t7_eti_fbe_v5_0.exec_type.dissect(buffer, index, packet, parent)

  -- Side: int
  index, side = eurex_t7_eti_fbe_v5_0.side.dissect(buffer, index, packet, parent)

  -- Ord Type: int
  index, ord_type = eurex_t7_eti_fbe_v5_0.ord_type.dissect(buffer, index, packet, parent)

  -- Trading Capacity: int
  index, trading_capacity = eurex_t7_eti_fbe_v5_0.trading_capacity.dissect(buffer, index, packet, parent)

  -- Time In Force: int
  index, time_in_force = eurex_t7_eti_fbe_v5_0.time_in_force.dissect(buffer, index, packet, parent)

  -- Exec Inst: int
  index, exec_inst = eurex_t7_eti_fbe_v5_0.exec_inst.dissect(buffer, index, packet, parent)

  -- Trading Session Sub Id: int
  index, trading_session_sub_id = eurex_t7_eti_fbe_v5_0.trading_session_sub_id.dissect(buffer, index, packet, parent)

  -- Appl Seq Indicator: int
  index, appl_seq_indicator = eurex_t7_eti_fbe_v5_0.appl_seq_indicator.dissect(buffer, index, packet, parent)

  -- Account: String
  index, account = eurex_t7_eti_fbe_v5_0.account.dissect(buffer, index, packet, parent)

  -- Party Id Position Account: String
  index, party_id_position_account = eurex_t7_eti_fbe_v5_0.party_id_position_account.dissect(buffer, index, packet, parent)

  -- Position Effect: char
  index, position_effect = eurex_t7_eti_fbe_v5_0.position_effect.dissect(buffer, index, packet, parent)

  -- Party Id Take Up Trading Firm: AlphaNumeric
  index, party_id_take_up_trading_firm = eurex_t7_eti_fbe_v5_0.party_id_take_up_trading_firm.dissect(buffer, index, packet, parent)

  -- Party Id Order Origination Firm: AlphaNumeric
  index, party_id_order_origination_firm = eurex_t7_eti_fbe_v5_0.party_id_order_origination_firm.dissect(buffer, index, packet, parent)

  -- Party Id Beneficiary: AlphaNumeric
  index, party_id_beneficiary = eurex_t7_eti_fbe_v5_0.party_id_beneficiary.dissect(buffer, index, packet, parent)

  -- Party Id Location Id: String
  index, party_id_location_id = eurex_t7_eti_fbe_v5_0.party_id_location_id.dissect(buffer, index, packet, parent)

  -- Cust Order Handling Inst: Freetext
  index, cust_order_handling_inst = eurex_t7_eti_fbe_v5_0.cust_order_handling_inst.dissect(buffer, index, packet, parent)

  -- Compliance Text: Freetext
  index, compliance_text = eurex_t7_eti_fbe_v5_0.compliance_text.dissect(buffer, index, packet, parent)

  -- Free Text 1: Freetext
  index, free_text_1 = eurex_t7_eti_fbe_v5_0.free_text_1.dissect(buffer, index, packet, parent)

  -- Free Text 2: Freetext
  index, free_text_2 = eurex_t7_eti_fbe_v5_0.free_text_2.dissect(buffer, index, packet, parent)

  -- Free Text 3: Freetext
  index, free_text_3 = eurex_t7_eti_fbe_v5_0.free_text_3.dissect(buffer, index, packet, parent)

  -- No Fills: Counter
  index, no_fills = eurex_t7_eti_fbe_v5_0.no_fills.dissect(buffer, index, packet, parent)

  -- No Legs: Counter
  index, no_legs = eurex_t7_eti_fbe_v5_0.no_legs.dissect(buffer, index, packet, parent)

  -- Triggered: int
  index, triggered = eurex_t7_eti_fbe_v5_0.triggered.dissect(buffer, index, packet, parent)

  -- Crossed: int
  index, crossed = eurex_t7_eti_fbe_v5_0.crossed.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eurex_t7_eti_fbe_v5_0.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad6.size
  end

  -- Repeating: Leg Ord Grp Comp
  if no_legs ~= 0xFF then
    for leg_ord_grp_comp_index = 1, no_legs do
      index, leg_ord_grp_comp = eurex_t7_eti_fbe_v5_0.leg_ord_grp_comp.dissect(buffer, index, packet, parent, leg_ord_grp_comp_index)
    end
  end

  -- Repeating: Fills Grp Comp
  if no_fills ~= 0xFF then
    for fills_grp_comp_index = 1, no_fills do
      index, fills_grp_comp = eurex_t7_eti_fbe_v5_0.fills_grp_comp.dissect(buffer, index, packet, parent, fills_grp_comp_index)
    end
  end

  -- Repeating: Instrmnt Leg Exec Grp Comp
  if no_leg_execs ~= 0xFFFF then
    for instrmnt_leg_exec_grp_comp_index = 1, no_leg_execs do
      index, instrmnt_leg_exec_grp_comp = eurex_t7_eti_fbe_v5_0.instrmnt_leg_exec_grp_comp.dissect(buffer, index, packet, parent, instrmnt_leg_exec_grp_comp_index)
    end
  end

  return index
end

-- Dissect: Order Exec Report Broadcast
eurex_t7_eti_fbe_v5_0.order_exec_report_broadcast.dissect = function(buffer, offset, packet, parent, size_of_order_exec_report_broadcast)
  local size_of_order_exec_report_broadcast = eurex_t7_eti_fbe_v5_0.order_exec_report_broadcast.size(buffer, offset)
  local index = offset + size_of_order_exec_report_broadcast

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.order_exec_report_broadcast, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.order_exec_report_broadcast.fields(buffer, offset, packet, parent, size_of_order_exec_report_broadcast)
    tree.set_len(parent, size_of_order_exec_report_broadcast)
    local display = eurex_t7_eti_fbe_v5_0.order_exec_report_broadcast.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.order_exec_report_broadcast.fields(buffer, offset, packet, parent, size_of_order_exec_report_broadcast)

    return index
  end
end

-----------------------------------------------------------------------
-- Order Exec Notification

eurex_t7_eti_fbe_v5_0.order_exec_notification = {}

-- Read runtime size of: Order Exec Notification
eurex_t7_eti_fbe_v5_0.order_exec_notification.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Order Exec Notification
eurex_t7_eti_fbe_v5_0.order_exec_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Exec Notification
eurex_t7_eti_fbe_v5_0.order_exec_notification.fields = function(buffer, offset, packet, parent, size_of_order_exec_notification)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Rbc Header Me Comp: Struct of 10 fields
  index, rbc_header_me_comp = eurex_t7_eti_fbe_v5_0.rbc_header_me_comp.dissect(buffer, index, packet, parent)

  -- Order Id: int
  index, order_id = eurex_t7_eti_fbe_v5_0.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int
  index, cl_ord_id = eurex_t7_eti_fbe_v5_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: int
  index, orig_cl_ord_id = eurex_t7_eti_fbe_v5_0.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Exec Id: UTCTimestamp
  index, exec_id = eurex_t7_eti_fbe_v5_0.exec_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Qty
  index, leaves_qty = eurex_t7_eti_fbe_v5_0.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: Qty
  index, cum_qty = eurex_t7_eti_fbe_v5_0.cum_qty.dissect(buffer, index, packet, parent)

  -- Cxl Qty: Qty
  index, cxl_qty = eurex_t7_eti_fbe_v5_0.cxl_qty.dissect(buffer, index, packet, parent)

  -- No Leg Execs: Counter
  index, no_leg_execs = eurex_t7_eti_fbe_v5_0.no_leg_execs.dissect(buffer, index, packet, parent)

  -- Exec Restatement Reason: int
  index, exec_restatement_reason = eurex_t7_eti_fbe_v5_0.exec_restatement_reason.dissect(buffer, index, packet, parent)

  -- Side: int
  index, side = eurex_t7_eti_fbe_v5_0.side.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eurex_t7_eti_fbe_v5_0.product_complex.dissect(buffer, index, packet, parent)

  -- Ord Status: char
  index, ord_status = eurex_t7_eti_fbe_v5_0.ord_status.dissect(buffer, index, packet, parent)

  -- Exec Type: char
  index, exec_type = eurex_t7_eti_fbe_v5_0.exec_type.dissect(buffer, index, packet, parent)

  -- Triggered: int
  index, triggered = eurex_t7_eti_fbe_v5_0.triggered.dissect(buffer, index, packet, parent)

  -- Crossed: int
  index, crossed = eurex_t7_eti_fbe_v5_0.crossed.dissect(buffer, index, packet, parent)

  -- No Fills: Counter
  index, no_fills = eurex_t7_eti_fbe_v5_0.no_fills.dissect(buffer, index, packet, parent)

  -- Pad5: String
  if show.padding then
    index, pad5 = eurex_t7_eti_fbe_v5_0.pad5.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad5.size
  end

  -- Repeating: Fills Grp Comp
  if no_fills ~= 0xFF then
    for fills_grp_comp_index = 1, no_fills do
      index, fills_grp_comp = eurex_t7_eti_fbe_v5_0.fills_grp_comp.dissect(buffer, index, packet, parent, fills_grp_comp_index)
    end
  end

  -- Repeating: Instrmnt Leg Exec Grp Comp
  if no_leg_execs ~= 0xFFFF then
    for instrmnt_leg_exec_grp_comp_index = 1, no_leg_execs do
      index, instrmnt_leg_exec_grp_comp = eurex_t7_eti_fbe_v5_0.instrmnt_leg_exec_grp_comp.dissect(buffer, index, packet, parent, instrmnt_leg_exec_grp_comp_index)
    end
  end

  return index
end

-- Dissect: Order Exec Notification
eurex_t7_eti_fbe_v5_0.order_exec_notification.dissect = function(buffer, offset, packet, parent, size_of_order_exec_notification)
  local size_of_order_exec_notification = eurex_t7_eti_fbe_v5_0.order_exec_notification.size(buffer, offset)
  local index = offset + size_of_order_exec_notification

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.order_exec_notification, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.order_exec_notification.fields(buffer, offset, packet, parent, size_of_order_exec_notification)
    tree.set_len(parent, size_of_order_exec_notification)
    local display = eurex_t7_eti_fbe_v5_0.order_exec_notification.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.order_exec_notification.fields(buffer, offset, packet, parent, size_of_order_exec_notification)

    return index
  end
end

-----------------------------------------------------------------------
-- News Broadcast

eurex_t7_eti_fbe_v5_0.news_broadcast = {}

-- Read runtime size of: News Broadcast
eurex_t7_eti_fbe_v5_0.news_broadcast.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: News Broadcast
eurex_t7_eti_fbe_v5_0.news_broadcast.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: News Broadcast
eurex_t7_eti_fbe_v5_0.news_broadcast.fields = function(buffer, offset, packet, parent, size_of_news_broadcast)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Rbc Header Comp: Struct of 8 fields
  index, rbc_header_comp = eurex_t7_eti_fbe_v5_0.rbc_header_comp.dissect(buffer, index, packet, parent)

  -- Orig Time: UTCTimestamp
  index, orig_time = eurex_t7_eti_fbe_v5_0.orig_time.dissect(buffer, index, packet, parent)

  -- Var Text Len: Counter
  index, var_text_len = eurex_t7_eti_fbe_v5_0.var_text_len.dissect(buffer, index, packet, parent)

  -- Headline: Freetext
  index, headline = eurex_t7_eti_fbe_v5_0.headline.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eurex_t7_eti_fbe_v5_0.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad6.size
  end

  -- Runtime Size Of: Var Text
  if var_text_len ~= 0xFFFF then
    index, var_text = eurex_t7_eti_fbe_v5_0.var_text.dissect(buffer, index, packet, parent, var_text_len)
  end

  -- Runtime optional field: Alignment Padding
  local alignment_padding = nil

  local alignment_padding_exists = (index % 8 ~= 0)

  if alignment_padding_exists then

    -- Runtime Size Of: Alignment Padding
    local size_of_alignment_padding = ((8 - index % 8) % 8)

    -- Alignment Padding: 0 Byte
    index, alignment_padding = eurex_t7_eti_fbe_v5_0.alignment_padding.dissect(buffer, index, packet, parent, size_of_alignment_padding)
  end

  return index
end

-- Dissect: News Broadcast
eurex_t7_eti_fbe_v5_0.news_broadcast.dissect = function(buffer, offset, packet, parent, size_of_news_broadcast)
  local size_of_news_broadcast = eurex_t7_eti_fbe_v5_0.news_broadcast.size(buffer, offset)
  local index = offset + size_of_news_broadcast

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.news_broadcast, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.news_broadcast.fields(buffer, offset, packet, parent, size_of_news_broadcast)
    tree.set_len(parent, size_of_news_broadcast)
    local display = eurex_t7_eti_fbe_v5_0.news_broadcast.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.news_broadcast.fields(buffer, offset, packet, parent, size_of_news_broadcast)

    return index
  end
end

-----------------------------------------------------------------------
-- New Order Response

eurex_t7_eti_fbe_v5_0.new_order_response = {}

-- Read runtime size of: New Order Response
eurex_t7_eti_fbe_v5_0.new_order_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: New Order Response
eurex_t7_eti_fbe_v5_0.new_order_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Response
eurex_t7_eti_fbe_v5_0.new_order_response.fields = function(buffer, offset, packet, parent, size_of_new_order_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Response Header Me Comp: Struct of 11 fields
  index, response_header_me_comp = eurex_t7_eti_fbe_v5_0.response_header_me_comp.dissect(buffer, index, packet, parent)

  -- Order Id: int
  index, order_id = eurex_t7_eti_fbe_v5_0.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int
  index, cl_ord_id = eurex_t7_eti_fbe_v5_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Exec Id: UTCTimestamp
  index, exec_id = eurex_t7_eti_fbe_v5_0.exec_id.dissect(buffer, index, packet, parent)

  -- Trd Reg Ts Entry Time: UTCTimestamp
  index, trd_reg_ts_entry_time = eurex_t7_eti_fbe_v5_0.trd_reg_ts_entry_time.dissect(buffer, index, packet, parent)

  -- Trd Reg Ts Time Priority: UTCTimestamp
  index, trd_reg_ts_time_priority = eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_priority.dissect(buffer, index, packet, parent)

  -- Ord Status: char
  index, ord_status = eurex_t7_eti_fbe_v5_0.ord_status.dissect(buffer, index, packet, parent)

  -- Exec Type: char
  index, exec_type = eurex_t7_eti_fbe_v5_0.exec_type.dissect(buffer, index, packet, parent)

  -- Exec Restatement Reason: int
  index, exec_restatement_reason = eurex_t7_eti_fbe_v5_0.exec_restatement_reason.dissect(buffer, index, packet, parent)

  -- Crossed: int
  index, crossed = eurex_t7_eti_fbe_v5_0.crossed.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eurex_t7_eti_fbe_v5_0.product_complex.dissect(buffer, index, packet, parent)

  -- Triggered: int
  index, triggered = eurex_t7_eti_fbe_v5_0.triggered.dissect(buffer, index, packet, parent)

  -- Pad1: String
  if show.padding then
    index, pad1 = eurex_t7_eti_fbe_v5_0.pad1.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad1.size
  end

  return index
end

-- Dissect: New Order Response
eurex_t7_eti_fbe_v5_0.new_order_response.dissect = function(buffer, offset, packet, parent, size_of_new_order_response)
  local size_of_new_order_response = eurex_t7_eti_fbe_v5_0.new_order_response.size(buffer, offset)
  local index = offset + size_of_new_order_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.new_order_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.new_order_response.fields(buffer, offset, packet, parent, size_of_new_order_response)
    tree.set_len(parent, size_of_new_order_response)
    local display = eurex_t7_eti_fbe_v5_0.new_order_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.new_order_response.fields(buffer, offset, packet, parent, size_of_new_order_response)

    return index
  end
end

-----------------------------------------------------------------------
-- New Order Nr Response

eurex_t7_eti_fbe_v5_0.new_order_nr_response = {}

-- Read runtime size of: New Order Nr Response
eurex_t7_eti_fbe_v5_0.new_order_nr_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: New Order Nr Response
eurex_t7_eti_fbe_v5_0.new_order_nr_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Nr Response
eurex_t7_eti_fbe_v5_0.new_order_nr_response.fields = function(buffer, offset, packet, parent, size_of_new_order_nr_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Nr Response Header Me Comp: Struct of 9 fields
  index, nr_response_header_me_comp = eurex_t7_eti_fbe_v5_0.nr_response_header_me_comp.dissect(buffer, index, packet, parent)

  -- Order Id: int
  index, order_id = eurex_t7_eti_fbe_v5_0.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int
  index, cl_ord_id = eurex_t7_eti_fbe_v5_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Exec Id: UTCTimestamp
  index, exec_id = eurex_t7_eti_fbe_v5_0.exec_id.dissect(buffer, index, packet, parent)

  -- Ord Status: char
  index, ord_status = eurex_t7_eti_fbe_v5_0.ord_status.dissect(buffer, index, packet, parent)

  -- Exec Type: char
  index, exec_type = eurex_t7_eti_fbe_v5_0.exec_type.dissect(buffer, index, packet, parent)

  -- Exec Restatement Reason: int
  index, exec_restatement_reason = eurex_t7_eti_fbe_v5_0.exec_restatement_reason.dissect(buffer, index, packet, parent)

  -- Crossed: int
  index, crossed = eurex_t7_eti_fbe_v5_0.crossed.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eurex_t7_eti_fbe_v5_0.product_complex.dissect(buffer, index, packet, parent)

  -- Triggered: int
  index, triggered = eurex_t7_eti_fbe_v5_0.triggered.dissect(buffer, index, packet, parent)

  -- Pad1: String
  if show.padding then
    index, pad1 = eurex_t7_eti_fbe_v5_0.pad1.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad1.size
  end

  return index
end

-- Dissect: New Order Nr Response
eurex_t7_eti_fbe_v5_0.new_order_nr_response.dissect = function(buffer, offset, packet, parent, size_of_new_order_nr_response)
  local size_of_new_order_nr_response = eurex_t7_eti_fbe_v5_0.new_order_nr_response.size(buffer, offset)
  local index = offset + size_of_new_order_nr_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.new_order_nr_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.new_order_nr_response.fields(buffer, offset, packet, parent, size_of_new_order_nr_response)
    tree.set_len(parent, size_of_new_order_nr_response)
    local display = eurex_t7_eti_fbe_v5_0.new_order_nr_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.new_order_nr_response.fields(buffer, offset, packet, parent, size_of_new_order_nr_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Modify Order Response

eurex_t7_eti_fbe_v5_0.modify_order_response = {}

-- Read runtime size of: Modify Order Response
eurex_t7_eti_fbe_v5_0.modify_order_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Modify Order Response
eurex_t7_eti_fbe_v5_0.modify_order_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Response
eurex_t7_eti_fbe_v5_0.modify_order_response.fields = function(buffer, offset, packet, parent, size_of_modify_order_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Response Header Me Comp: Struct of 11 fields
  index, response_header_me_comp = eurex_t7_eti_fbe_v5_0.response_header_me_comp.dissect(buffer, index, packet, parent)

  -- Order Id: int
  index, order_id = eurex_t7_eti_fbe_v5_0.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int
  index, cl_ord_id = eurex_t7_eti_fbe_v5_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: int
  index, orig_cl_ord_id = eurex_t7_eti_fbe_v5_0.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Exec Id: UTCTimestamp
  index, exec_id = eurex_t7_eti_fbe_v5_0.exec_id.dissect(buffer, index, packet, parent)

  -- Trd Reg Ts Time Priority: UTCTimestamp
  index, trd_reg_ts_time_priority = eurex_t7_eti_fbe_v5_0.trd_reg_ts_time_priority.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Qty
  index, leaves_qty = eurex_t7_eti_fbe_v5_0.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: Qty
  index, cum_qty = eurex_t7_eti_fbe_v5_0.cum_qty.dissect(buffer, index, packet, parent)

  -- Cxl Qty: Qty
  index, cxl_qty = eurex_t7_eti_fbe_v5_0.cxl_qty.dissect(buffer, index, packet, parent)

  -- Ord Status: char
  index, ord_status = eurex_t7_eti_fbe_v5_0.ord_status.dissect(buffer, index, packet, parent)

  -- Exec Type: char
  index, exec_type = eurex_t7_eti_fbe_v5_0.exec_type.dissect(buffer, index, packet, parent)

  -- Exec Restatement Reason: int
  index, exec_restatement_reason = eurex_t7_eti_fbe_v5_0.exec_restatement_reason.dissect(buffer, index, packet, parent)

  -- Crossed: int
  index, crossed = eurex_t7_eti_fbe_v5_0.crossed.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eurex_t7_eti_fbe_v5_0.product_complex.dissect(buffer, index, packet, parent)

  -- Triggered: int
  index, triggered = eurex_t7_eti_fbe_v5_0.triggered.dissect(buffer, index, packet, parent)

  -- Pad5: String
  if show.padding then
    index, pad5 = eurex_t7_eti_fbe_v5_0.pad5.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad5.size
  end

  return index
end

-- Dissect: Modify Order Response
eurex_t7_eti_fbe_v5_0.modify_order_response.dissect = function(buffer, offset, packet, parent, size_of_modify_order_response)
  local size_of_modify_order_response = eurex_t7_eti_fbe_v5_0.modify_order_response.size(buffer, offset)
  local index = offset + size_of_modify_order_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.modify_order_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.modify_order_response.fields(buffer, offset, packet, parent, size_of_modify_order_response)
    tree.set_len(parent, size_of_modify_order_response)
    local display = eurex_t7_eti_fbe_v5_0.modify_order_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.modify_order_response.fields(buffer, offset, packet, parent, size_of_modify_order_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Modify Order Nr Response

eurex_t7_eti_fbe_v5_0.modify_order_nr_response = {}

-- Read runtime size of: Modify Order Nr Response
eurex_t7_eti_fbe_v5_0.modify_order_nr_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Modify Order Nr Response
eurex_t7_eti_fbe_v5_0.modify_order_nr_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Nr Response
eurex_t7_eti_fbe_v5_0.modify_order_nr_response.fields = function(buffer, offset, packet, parent, size_of_modify_order_nr_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Nr Response Header Me Comp: Struct of 9 fields
  index, nr_response_header_me_comp = eurex_t7_eti_fbe_v5_0.nr_response_header_me_comp.dissect(buffer, index, packet, parent)

  -- Order Id: int
  index, order_id = eurex_t7_eti_fbe_v5_0.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int
  index, cl_ord_id = eurex_t7_eti_fbe_v5_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: int
  index, orig_cl_ord_id = eurex_t7_eti_fbe_v5_0.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Exec Id: UTCTimestamp
  index, exec_id = eurex_t7_eti_fbe_v5_0.exec_id.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Qty
  index, leaves_qty = eurex_t7_eti_fbe_v5_0.leaves_qty.dissect(buffer, index, packet, parent)

  -- Cum Qty: Qty
  index, cum_qty = eurex_t7_eti_fbe_v5_0.cum_qty.dissect(buffer, index, packet, parent)

  -- Cxl Qty: Qty
  index, cxl_qty = eurex_t7_eti_fbe_v5_0.cxl_qty.dissect(buffer, index, packet, parent)

  -- Ord Status: char
  index, ord_status = eurex_t7_eti_fbe_v5_0.ord_status.dissect(buffer, index, packet, parent)

  -- Exec Type: char
  index, exec_type = eurex_t7_eti_fbe_v5_0.exec_type.dissect(buffer, index, packet, parent)

  -- Exec Restatement Reason: int
  index, exec_restatement_reason = eurex_t7_eti_fbe_v5_0.exec_restatement_reason.dissect(buffer, index, packet, parent)

  -- Crossed: int
  index, crossed = eurex_t7_eti_fbe_v5_0.crossed.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eurex_t7_eti_fbe_v5_0.product_complex.dissect(buffer, index, packet, parent)

  -- Triggered: int
  index, triggered = eurex_t7_eti_fbe_v5_0.triggered.dissect(buffer, index, packet, parent)

  -- Pad5: String
  if show.padding then
    index, pad5 = eurex_t7_eti_fbe_v5_0.pad5.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad5.size
  end

  return index
end

-- Dissect: Modify Order Nr Response
eurex_t7_eti_fbe_v5_0.modify_order_nr_response.dissect = function(buffer, offset, packet, parent, size_of_modify_order_nr_response)
  local size_of_modify_order_nr_response = eurex_t7_eti_fbe_v5_0.modify_order_nr_response.size(buffer, offset)
  local index = offset + size_of_modify_order_nr_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.modify_order_nr_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.modify_order_nr_response.fields(buffer, offset, packet, parent, size_of_modify_order_nr_response)
    tree.set_len(parent, size_of_modify_order_nr_response)
    local display = eurex_t7_eti_fbe_v5_0.modify_order_nr_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.modify_order_nr_response.fields(buffer, offset, packet, parent, size_of_modify_order_nr_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Quote Entry Ack Grp Comp

eurex_t7_eti_fbe_v5_0.quote_entry_ack_grp_comp = {}

-- Size: Quote Entry Ack Grp Comp
eurex_t7_eti_fbe_v5_0.quote_entry_ack_grp_comp.size =
  eurex_t7_eti_fbe_v5_0.security_id.size + 
  eurex_t7_eti_fbe_v5_0.bid_cxl_size.size + 
  eurex_t7_eti_fbe_v5_0.offer_cxl_size.size + 
  eurex_t7_eti_fbe_v5_0.quote_entry_reject_reason.size + 
  eurex_t7_eti_fbe_v5_0.quote_entry_status.size + 
  eurex_t7_eti_fbe_v5_0.pad3.size

-- Display: Quote Entry Ack Grp Comp
eurex_t7_eti_fbe_v5_0.quote_entry_ack_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Entry Ack Grp Comp
eurex_t7_eti_fbe_v5_0.quote_entry_ack_grp_comp.fields = function(buffer, offset, packet, parent, quote_entry_ack_grp_comp_index)
  local index = offset

  -- Implicit Quote Entry Ack Grp Comp Index
  if quote_entry_ack_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.quote_entry_ack_grp_comp_index, quote_entry_ack_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Bid Cxl Size: Qty
  index, bid_cxl_size = eurex_t7_eti_fbe_v5_0.bid_cxl_size.dissect(buffer, index, packet, parent)

  -- Offer Cxl Size: Qty
  index, offer_cxl_size = eurex_t7_eti_fbe_v5_0.offer_cxl_size.dissect(buffer, index, packet, parent)

  -- Quote Entry Reject Reason: int
  index, quote_entry_reject_reason = eurex_t7_eti_fbe_v5_0.quote_entry_reject_reason.dissect(buffer, index, packet, parent)

  -- Quote Entry Status: int
  index, quote_entry_status = eurex_t7_eti_fbe_v5_0.quote_entry_status.dissect(buffer, index, packet, parent)

  -- Pad3: String
  if show.padding then
    index, pad3 = eurex_t7_eti_fbe_v5_0.pad3.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad3.size
  end

  return index
end

-- Dissect: Quote Entry Ack Grp Comp
eurex_t7_eti_fbe_v5_0.quote_entry_ack_grp_comp.dissect = function(buffer, offset, packet, parent, quote_entry_ack_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.quote_entry_ack_grp_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.quote_entry_ack_grp_comp.fields(buffer, offset, packet, parent, quote_entry_ack_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.quote_entry_ack_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.quote_entry_ack_grp_comp.fields(buffer, offset, packet, parent, quote_entry_ack_grp_comp_index)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Response

eurex_t7_eti_fbe_v5_0.mass_quote_response = {}

-- Read runtime size of: Mass Quote Response
eurex_t7_eti_fbe_v5_0.mass_quote_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Mass Quote Response
eurex_t7_eti_fbe_v5_0.mass_quote_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Response
eurex_t7_eti_fbe_v5_0.mass_quote_response.fields = function(buffer, offset, packet, parent, size_of_mass_quote_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Nr Response Header Me Comp: Struct of 9 fields
  index, nr_response_header_me_comp = eurex_t7_eti_fbe_v5_0.nr_response_header_me_comp.dissect(buffer, index, packet, parent)

  -- Quote Id: int
  index, quote_id = eurex_t7_eti_fbe_v5_0.quote_id.dissect(buffer, index, packet, parent)

  -- Quote Response Id: UTCTimestamp
  index, quote_response_id = eurex_t7_eti_fbe_v5_0.quote_response_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- No Quote Entries: Counter
  index, no_quote_entries = eurex_t7_eti_fbe_v5_0.no_quote_entries.dissect(buffer, index, packet, parent)

  -- Pad3: String
  if show.padding then
    index, pad3 = eurex_t7_eti_fbe_v5_0.pad3.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad3.size
  end

  -- Repeating: Quote Entry Ack Grp Comp
  if no_quote_entries ~= 0xFF then
    for quote_entry_ack_grp_comp_index = 1, no_quote_entries do
      index, quote_entry_ack_grp_comp = eurex_t7_eti_fbe_v5_0.quote_entry_ack_grp_comp.dissect(buffer, index, packet, parent, quote_entry_ack_grp_comp_index)
    end
  end

  return index
end

-- Dissect: Mass Quote Response
eurex_t7_eti_fbe_v5_0.mass_quote_response.dissect = function(buffer, offset, packet, parent, size_of_mass_quote_response)
  local size_of_mass_quote_response = eurex_t7_eti_fbe_v5_0.mass_quote_response.size(buffer, offset)
  local index = offset + size_of_mass_quote_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.mass_quote_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.mass_quote_response.fields(buffer, offset, packet, parent, size_of_mass_quote_response)
    tree.set_len(parent, size_of_mass_quote_response)
    local display = eurex_t7_eti_fbe_v5_0.mass_quote_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.mass_quote_response.fields(buffer, offset, packet, parent, size_of_mass_quote_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Mm Parameter Definition Response

eurex_t7_eti_fbe_v5_0.mm_parameter_definition_response = {}

-- Read runtime size of: Mm Parameter Definition Response
eurex_t7_eti_fbe_v5_0.mm_parameter_definition_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Mm Parameter Definition Response
eurex_t7_eti_fbe_v5_0.mm_parameter_definition_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mm Parameter Definition Response
eurex_t7_eti_fbe_v5_0.mm_parameter_definition_response.fields = function(buffer, offset, packet, parent, size_of_mm_parameter_definition_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Nr Response Header Me Comp: Struct of 9 fields
  index, nr_response_header_me_comp = eurex_t7_eti_fbe_v5_0.nr_response_header_me_comp.dissect(buffer, index, packet, parent)

  -- Exec Id: UTCTimestamp
  index, exec_id = eurex_t7_eti_fbe_v5_0.exec_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mm Parameter Definition Response
eurex_t7_eti_fbe_v5_0.mm_parameter_definition_response.dissect = function(buffer, offset, packet, parent, size_of_mm_parameter_definition_response)
  local size_of_mm_parameter_definition_response = eurex_t7_eti_fbe_v5_0.mm_parameter_definition_response.size(buffer, offset)
  local index = offset + size_of_mm_parameter_definition_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.mm_parameter_definition_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.mm_parameter_definition_response.fields(buffer, offset, packet, parent, size_of_mm_parameter_definition_response)
    tree.set_len(parent, size_of_mm_parameter_definition_response)
    local display = eurex_t7_eti_fbe_v5_0.mm_parameter_definition_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.mm_parameter_definition_response.fields(buffer, offset, packet, parent, size_of_mm_parameter_definition_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Logout Response

eurex_t7_eti_fbe_v5_0.logout_response = {}

-- Read runtime size of: Logout Response
eurex_t7_eti_fbe_v5_0.logout_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Logout Response
eurex_t7_eti_fbe_v5_0.logout_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Response
eurex_t7_eti_fbe_v5_0.logout_response.fields = function(buffer, offset, packet, parent, size_of_logout_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Response Header Comp: Struct of 4 fields
  index, response_header_comp = eurex_t7_eti_fbe_v5_0.response_header_comp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logout Response
eurex_t7_eti_fbe_v5_0.logout_response.dissect = function(buffer, offset, packet, parent, size_of_logout_response)
  local size_of_logout_response = eurex_t7_eti_fbe_v5_0.logout_response.size(buffer, offset)
  local index = offset + size_of_logout_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.logout_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.logout_response.fields(buffer, offset, packet, parent, size_of_logout_response)
    tree.set_len(parent, size_of_logout_response)
    local display = eurex_t7_eti_fbe_v5_0.logout_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.logout_response.fields(buffer, offset, packet, parent, size_of_logout_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Logon Response

eurex_t7_eti_fbe_v5_0.logon_response = {}

-- Read runtime size of: Logon Response
eurex_t7_eti_fbe_v5_0.logon_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Logon Response
eurex_t7_eti_fbe_v5_0.logon_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Response
eurex_t7_eti_fbe_v5_0.logon_response.fields = function(buffer, offset, packet, parent, size_of_logon_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Response Header Comp: Struct of 4 fields
  index, response_header_comp = eurex_t7_eti_fbe_v5_0.response_header_comp.dissect(buffer, index, packet, parent)

  -- Throttle Time Interval: int
  index, throttle_time_interval = eurex_t7_eti_fbe_v5_0.throttle_time_interval.dissect(buffer, index, packet, parent)

  -- Throttle No Msgs: int
  index, throttle_no_msgs = eurex_t7_eti_fbe_v5_0.throttle_no_msgs.dissect(buffer, index, packet, parent)

  -- Throttle Disconnect Limit: int
  index, throttle_disconnect_limit = eurex_t7_eti_fbe_v5_0.throttle_disconnect_limit.dissect(buffer, index, packet, parent)

  -- Heart Bt Int: int
  index, heart_bt_int = eurex_t7_eti_fbe_v5_0.heart_bt_int.dissect(buffer, index, packet, parent)

  -- Session Instance Id: int
  index, session_instance_id = eurex_t7_eti_fbe_v5_0.session_instance_id.dissect(buffer, index, packet, parent)

  -- Market Id: int
  index, market_id = eurex_t7_eti_fbe_v5_0.market_id.dissect(buffer, index, packet, parent)

  -- Trad Ses Mode: int
  index, trad_ses_mode = eurex_t7_eti_fbe_v5_0.trad_ses_mode.dissect(buffer, index, packet, parent)

  -- Default Cstm Appl Ver Id: Freetext
  index, default_cstm_appl_ver_id = eurex_t7_eti_fbe_v5_0.default_cstm_appl_ver_id.dissect(buffer, index, packet, parent)

  -- Pad7: String
  if show.padding then
    index, pad7 = eurex_t7_eti_fbe_v5_0.pad7.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad7.size
  end

  return index
end

-- Dissect: Logon Response
eurex_t7_eti_fbe_v5_0.logon_response.dissect = function(buffer, offset, packet, parent, size_of_logon_response)
  local size_of_logon_response = eurex_t7_eti_fbe_v5_0.logon_response.size(buffer, offset)
  local index = offset + size_of_logon_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.logon_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.logon_response.fields(buffer, offset, packet, parent, size_of_logon_response)
    tree.set_len(parent, size_of_logon_response)
    local display = eurex_t7_eti_fbe_v5_0.logon_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.logon_response.fields(buffer, offset, packet, parent, size_of_logon_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Legal Notification Broadcast

eurex_t7_eti_fbe_v5_0.legal_notification_broadcast = {}

-- Read runtime size of: Legal Notification Broadcast
eurex_t7_eti_fbe_v5_0.legal_notification_broadcast.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Legal Notification Broadcast
eurex_t7_eti_fbe_v5_0.legal_notification_broadcast.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Legal Notification Broadcast
eurex_t7_eti_fbe_v5_0.legal_notification_broadcast.fields = function(buffer, offset, packet, parent, size_of_legal_notification_broadcast)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Rbc Header Comp: Struct of 8 fields
  index, rbc_header_comp = eurex_t7_eti_fbe_v5_0.rbc_header_comp.dissect(buffer, index, packet, parent)

  -- Transact Time: UTCTimestamp
  index, transact_time = eurex_t7_eti_fbe_v5_0.transact_time.dissect(buffer, index, packet, parent)

  -- Var Text Len: Counter
  index, var_text_len = eurex_t7_eti_fbe_v5_0.var_text_len.dissect(buffer, index, packet, parent)

  -- User Status: int
  index, user_status = eurex_t7_eti_fbe_v5_0.user_status.dissect(buffer, index, packet, parent)

  -- Pad5: String
  if show.padding then
    index, pad5 = eurex_t7_eti_fbe_v5_0.pad5.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad5.size
  end

  -- Runtime Size Of: Var Text
  if var_text_len ~= 0xFFFF then
    index, var_text = eurex_t7_eti_fbe_v5_0.var_text.dissect(buffer, index, packet, parent, var_text_len)
  end

  -- Runtime optional field: Alignment Padding
  local alignment_padding = nil

  local alignment_padding_exists = (index % 8 ~= 0)

  if alignment_padding_exists then

    -- Runtime Size Of: Alignment Padding
    local size_of_alignment_padding = ((8 - index % 8) % 8)

    -- Alignment Padding: 0 Byte
    index, alignment_padding = eurex_t7_eti_fbe_v5_0.alignment_padding.dissect(buffer, index, packet, parent, size_of_alignment_padding)
  end

  return index
end

-- Dissect: Legal Notification Broadcast
eurex_t7_eti_fbe_v5_0.legal_notification_broadcast.dissect = function(buffer, offset, packet, parent, size_of_legal_notification_broadcast)
  local size_of_legal_notification_broadcast = eurex_t7_eti_fbe_v5_0.legal_notification_broadcast.size(buffer, offset)
  local index = offset + size_of_legal_notification_broadcast

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.legal_notification_broadcast, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.legal_notification_broadcast.fields(buffer, offset, packet, parent, size_of_legal_notification_broadcast)
    tree.set_len(parent, size_of_legal_notification_broadcast)
    local display = eurex_t7_eti_fbe_v5_0.legal_notification_broadcast.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.legal_notification_broadcast.fields(buffer, offset, packet, parent, size_of_legal_notification_broadcast)

    return index
  end
end

-----------------------------------------------------------------------
-- Party Details Grp Comp

eurex_t7_eti_fbe_v5_0.party_details_grp_comp = {}

-- Size: Party Details Grp Comp
eurex_t7_eti_fbe_v5_0.party_details_grp_comp.size =
  eurex_t7_eti_fbe_v5_0.party_detail_id_executing_trader.size + 
  eurex_t7_eti_fbe_v5_0.party_detail_executing_trader.size + 
  eurex_t7_eti_fbe_v5_0.party_detail_role_qualifier.size + 
  eurex_t7_eti_fbe_v5_0.party_detail_status.size + 
  eurex_t7_eti_fbe_v5_0.party_detail_desk_id.size + 
  eurex_t7_eti_fbe_v5_0.pad1.size

-- Display: Party Details Grp Comp
eurex_t7_eti_fbe_v5_0.party_details_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Party Details Grp Comp
eurex_t7_eti_fbe_v5_0.party_details_grp_comp.fields = function(buffer, offset, packet, parent, party_details_grp_comp_index)
  local index = offset

  -- Implicit Party Details Grp Comp Index
  if party_details_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.party_details_grp_comp_index, party_details_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Party Detail Id Executing Trader: int
  index, party_detail_id_executing_trader = eurex_t7_eti_fbe_v5_0.party_detail_id_executing_trader.dissect(buffer, index, packet, parent)

  -- Party Detail Executing Trader: Freetext
  index, party_detail_executing_trader = eurex_t7_eti_fbe_v5_0.party_detail_executing_trader.dissect(buffer, index, packet, parent)

  -- Party Detail Role Qualifier: int
  index, party_detail_role_qualifier = eurex_t7_eti_fbe_v5_0.party_detail_role_qualifier.dissect(buffer, index, packet, parent)

  -- Party Detail Status: int
  index, party_detail_status = eurex_t7_eti_fbe_v5_0.party_detail_status.dissect(buffer, index, packet, parent)

  -- Party Detail Desk Id: AlphaNumeric
  index, party_detail_desk_id = eurex_t7_eti_fbe_v5_0.party_detail_desk_id.dissect(buffer, index, packet, parent)

  -- Pad1: String
  if show.padding then
    index, pad1 = eurex_t7_eti_fbe_v5_0.pad1.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad1.size
  end

  return index
end

-- Dissect: Party Details Grp Comp
eurex_t7_eti_fbe_v5_0.party_details_grp_comp.dissect = function(buffer, offset, packet, parent, party_details_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.party_details_grp_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.party_details_grp_comp.fields(buffer, offset, packet, parent, party_details_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.party_details_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.party_details_grp_comp.fields(buffer, offset, packet, parent, party_details_grp_comp_index)
  end
end

-----------------------------------------------------------------------
-- Inquire User Response

eurex_t7_eti_fbe_v5_0.inquire_user_response = {}

-- Read runtime size of: Inquire User Response
eurex_t7_eti_fbe_v5_0.inquire_user_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Inquire User Response
eurex_t7_eti_fbe_v5_0.inquire_user_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Inquire User Response
eurex_t7_eti_fbe_v5_0.inquire_user_response.fields = function(buffer, offset, packet, parent, size_of_inquire_user_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Response Header Comp: Struct of 4 fields
  index, response_header_comp = eurex_t7_eti_fbe_v5_0.response_header_comp.dissect(buffer, index, packet, parent)

  -- Last Entity Processed: data
  index, last_entity_processed = eurex_t7_eti_fbe_v5_0.last_entity_processed.dissect(buffer, index, packet, parent)

  -- No Party Details: Counter
  index, no_party_details = eurex_t7_eti_fbe_v5_0.no_party_details.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eurex_t7_eti_fbe_v5_0.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad6.size
  end

  -- Repeating: Party Details Grp Comp
  if no_party_details ~= 0xFFFF then
    for party_details_grp_comp_index = 1, no_party_details do
      index, party_details_grp_comp = eurex_t7_eti_fbe_v5_0.party_details_grp_comp.dissect(buffer, index, packet, parent, party_details_grp_comp_index)
    end
  end

  return index
end

-- Dissect: Inquire User Response
eurex_t7_eti_fbe_v5_0.inquire_user_response.dissect = function(buffer, offset, packet, parent, size_of_inquire_user_response)
  local size_of_inquire_user_response = eurex_t7_eti_fbe_v5_0.inquire_user_response.size(buffer, offset)
  local index = offset + size_of_inquire_user_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.inquire_user_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.inquire_user_response.fields(buffer, offset, packet, parent, size_of_inquire_user_response)
    tree.set_len(parent, size_of_inquire_user_response)
    local display = eurex_t7_eti_fbe_v5_0.inquire_user_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.inquire_user_response.fields(buffer, offset, packet, parent, size_of_inquire_user_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Sessions Grp Comp

eurex_t7_eti_fbe_v5_0.sessions_grp_comp = {}

-- Size: Sessions Grp Comp
eurex_t7_eti_fbe_v5_0.sessions_grp_comp.size =
  eurex_t7_eti_fbe_v5_0.party_id_session_id.size + 
  eurex_t7_eti_fbe_v5_0.session_mode.size + 
  eurex_t7_eti_fbe_v5_0.session_sub_mode.size + 
  eurex_t7_eti_fbe_v5_0.pad2.size

-- Display: Sessions Grp Comp
eurex_t7_eti_fbe_v5_0.sessions_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sessions Grp Comp
eurex_t7_eti_fbe_v5_0.sessions_grp_comp.fields = function(buffer, offset, packet, parent, sessions_grp_comp_index)
  local index = offset

  -- Implicit Sessions Grp Comp Index
  if sessions_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.sessions_grp_comp_index, sessions_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Party Id Session Id: int
  index, party_id_session_id = eurex_t7_eti_fbe_v5_0.party_id_session_id.dissect(buffer, index, packet, parent)

  -- Session Mode: int
  index, session_mode = eurex_t7_eti_fbe_v5_0.session_mode.dissect(buffer, index, packet, parent)

  -- Session Sub Mode: int
  index, session_sub_mode = eurex_t7_eti_fbe_v5_0.session_sub_mode.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  return index
end

-- Dissect: Sessions Grp Comp
eurex_t7_eti_fbe_v5_0.sessions_grp_comp.dissect = function(buffer, offset, packet, parent, sessions_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.sessions_grp_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.sessions_grp_comp.fields(buffer, offset, packet, parent, sessions_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.sessions_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.sessions_grp_comp.fields(buffer, offset, packet, parent, sessions_grp_comp_index)
  end
end

-----------------------------------------------------------------------
-- Inquire Session List Response

eurex_t7_eti_fbe_v5_0.inquire_session_list_response = {}

-- Read runtime size of: Inquire Session List Response
eurex_t7_eti_fbe_v5_0.inquire_session_list_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Inquire Session List Response
eurex_t7_eti_fbe_v5_0.inquire_session_list_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Inquire Session List Response
eurex_t7_eti_fbe_v5_0.inquire_session_list_response.fields = function(buffer, offset, packet, parent, size_of_inquire_session_list_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Response Header Comp: Struct of 4 fields
  index, response_header_comp = eurex_t7_eti_fbe_v5_0.response_header_comp.dissect(buffer, index, packet, parent)

  -- No Sessions: Counter
  index, no_sessions = eurex_t7_eti_fbe_v5_0.no_sessions.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eurex_t7_eti_fbe_v5_0.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad6.size
  end

  -- Repeating: Sessions Grp Comp
  if no_sessions ~= 0xFFFF then
    for sessions_grp_comp_index = 1, no_sessions do
      index, sessions_grp_comp = eurex_t7_eti_fbe_v5_0.sessions_grp_comp.dissect(buffer, index, packet, parent, sessions_grp_comp_index)
    end
  end

  return index
end

-- Dissect: Inquire Session List Response
eurex_t7_eti_fbe_v5_0.inquire_session_list_response.dissect = function(buffer, offset, packet, parent, size_of_inquire_session_list_response)
  local size_of_inquire_session_list_response = eurex_t7_eti_fbe_v5_0.inquire_session_list_response.size(buffer, offset)
  local index = offset + size_of_inquire_session_list_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.inquire_session_list_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.inquire_session_list_response.fields(buffer, offset, packet, parent, size_of_inquire_session_list_response)
    tree.set_len(parent, size_of_inquire_session_list_response)
    local display = eurex_t7_eti_fbe_v5_0.inquire_session_list_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.inquire_session_list_response.fields(buffer, offset, packet, parent, size_of_inquire_session_list_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Mm Parameter Grp Comp

eurex_t7_eti_fbe_v5_0.mm_parameter_grp_comp = {}

-- Size: Mm Parameter Grp Comp
eurex_t7_eti_fbe_v5_0.mm_parameter_grp_comp.size =
  eurex_t7_eti_fbe_v5_0.exposure_duration.size + 
  eurex_t7_eti_fbe_v5_0.cum_qty.size + 
  eurex_t7_eti_fbe_v5_0.pct_count.size + 
  eurex_t7_eti_fbe_v5_0.delta.size + 
  eurex_t7_eti_fbe_v5_0.vega.size + 
  eurex_t7_eti_fbe_v5_0.product_complex.size + 
  eurex_t7_eti_fbe_v5_0.pad7.size

-- Display: Mm Parameter Grp Comp
eurex_t7_eti_fbe_v5_0.mm_parameter_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mm Parameter Grp Comp
eurex_t7_eti_fbe_v5_0.mm_parameter_grp_comp.fields = function(buffer, offset, packet, parent, mm_parameter_grp_comp_index)
  local index = offset

  -- Implicit Mm Parameter Grp Comp Index
  if mm_parameter_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.mm_parameter_grp_comp_index, mm_parameter_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Exposure Duration: int
  index, exposure_duration = eurex_t7_eti_fbe_v5_0.exposure_duration.dissect(buffer, index, packet, parent)

  -- Cum Qty: Qty
  index, cum_qty = eurex_t7_eti_fbe_v5_0.cum_qty.dissect(buffer, index, packet, parent)

  -- Pct Count: int
  index, pct_count = eurex_t7_eti_fbe_v5_0.pct_count.dissect(buffer, index, packet, parent)

  -- Delta: int
  index, delta = eurex_t7_eti_fbe_v5_0.delta.dissect(buffer, index, packet, parent)

  -- Vega: int
  index, vega = eurex_t7_eti_fbe_v5_0.vega.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eurex_t7_eti_fbe_v5_0.product_complex.dissect(buffer, index, packet, parent)

  -- Pad7: String
  if show.padding then
    index, pad7 = eurex_t7_eti_fbe_v5_0.pad7.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad7.size
  end

  return index
end

-- Dissect: Mm Parameter Grp Comp
eurex_t7_eti_fbe_v5_0.mm_parameter_grp_comp.dissect = function(buffer, offset, packet, parent, mm_parameter_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.mm_parameter_grp_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.mm_parameter_grp_comp.fields(buffer, offset, packet, parent, mm_parameter_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.mm_parameter_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.mm_parameter_grp_comp.fields(buffer, offset, packet, parent, mm_parameter_grp_comp_index)
  end
end

-----------------------------------------------------------------------
-- Inquire Mm Parameter Response

eurex_t7_eti_fbe_v5_0.inquire_mm_parameter_response = {}

-- Read runtime size of: Inquire Mm Parameter Response
eurex_t7_eti_fbe_v5_0.inquire_mm_parameter_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Inquire Mm Parameter Response
eurex_t7_eti_fbe_v5_0.inquire_mm_parameter_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Inquire Mm Parameter Response
eurex_t7_eti_fbe_v5_0.inquire_mm_parameter_response.fields = function(buffer, offset, packet, parent, size_of_inquire_mm_parameter_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Nr Response Header Me Comp: Struct of 9 fields
  index, nr_response_header_me_comp = eurex_t7_eti_fbe_v5_0.nr_response_header_me_comp.dissect(buffer, index, packet, parent)

  -- Mm Parameter Report Id: UTCTimestamp
  index, mm_parameter_report_id = eurex_t7_eti_fbe_v5_0.mm_parameter_report_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- No Mm Parameters: Counter
  index, no_mm_parameters = eurex_t7_eti_fbe_v5_0.no_mm_parameters.dissect(buffer, index, packet, parent)

  -- Pad3: String
  if show.padding then
    index, pad3 = eurex_t7_eti_fbe_v5_0.pad3.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad3.size
  end

  -- Repeating: Mm Parameter Grp Comp
  if no_mm_parameters ~= 0xFF then
    for mm_parameter_grp_comp_index = 1, no_mm_parameters do
      index, mm_parameter_grp_comp = eurex_t7_eti_fbe_v5_0.mm_parameter_grp_comp.dissect(buffer, index, packet, parent, mm_parameter_grp_comp_index)
    end
  end

  return index
end

-- Dissect: Inquire Mm Parameter Response
eurex_t7_eti_fbe_v5_0.inquire_mm_parameter_response.dissect = function(buffer, offset, packet, parent, size_of_inquire_mm_parameter_response)
  local size_of_inquire_mm_parameter_response = eurex_t7_eti_fbe_v5_0.inquire_mm_parameter_response.size(buffer, offset)
  local index = offset + size_of_inquire_mm_parameter_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.inquire_mm_parameter_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.inquire_mm_parameter_response.fields(buffer, offset, packet, parent, size_of_inquire_mm_parameter_response)
    tree.set_len(parent, size_of_inquire_mm_parameter_response)
    local display = eurex_t7_eti_fbe_v5_0.inquire_mm_parameter_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.inquire_mm_parameter_response.fields(buffer, offset, packet, parent, size_of_inquire_mm_parameter_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Enrichment Rules Grp Comp

eurex_t7_eti_fbe_v5_0.enrichment_rules_grp_comp = {}

-- Size: Enrichment Rules Grp Comp
eurex_t7_eti_fbe_v5_0.enrichment_rules_grp_comp.size =
  eurex_t7_eti_fbe_v5_0.enrichment_rule_id.size + 
  eurex_t7_eti_fbe_v5_0.party_id_origination_market.size + 
  eurex_t7_eti_fbe_v5_0.account.size + 
  eurex_t7_eti_fbe_v5_0.position_effect.size + 
  eurex_t7_eti_fbe_v5_0.party_id_take_up_trading_firm.size + 
  eurex_t7_eti_fbe_v5_0.party_id_order_origination_firm.size + 
  eurex_t7_eti_fbe_v5_0.party_id_beneficiary.size + 
  eurex_t7_eti_fbe_v5_0.free_text_1.size + 
  eurex_t7_eti_fbe_v5_0.free_text_2.size + 
  eurex_t7_eti_fbe_v5_0.free_text_3.size + 
  eurex_t7_eti_fbe_v5_0.pad1.size

-- Display: Enrichment Rules Grp Comp
eurex_t7_eti_fbe_v5_0.enrichment_rules_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enrichment Rules Grp Comp
eurex_t7_eti_fbe_v5_0.enrichment_rules_grp_comp.fields = function(buffer, offset, packet, parent, enrichment_rules_grp_comp_index)
  local index = offset

  -- Implicit Enrichment Rules Grp Comp Index
  if enrichment_rules_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.enrichment_rules_grp_comp_index, enrichment_rules_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Enrichment Rule Id: int
  index, enrichment_rule_id = eurex_t7_eti_fbe_v5_0.enrichment_rule_id.dissect(buffer, index, packet, parent)

  -- Party Id Origination Market: int
  index, party_id_origination_market = eurex_t7_eti_fbe_v5_0.party_id_origination_market.dissect(buffer, index, packet, parent)

  -- Account: String
  index, account = eurex_t7_eti_fbe_v5_0.account.dissect(buffer, index, packet, parent)

  -- Position Effect: char
  index, position_effect = eurex_t7_eti_fbe_v5_0.position_effect.dissect(buffer, index, packet, parent)

  -- Party Id Take Up Trading Firm: AlphaNumeric
  index, party_id_take_up_trading_firm = eurex_t7_eti_fbe_v5_0.party_id_take_up_trading_firm.dissect(buffer, index, packet, parent)

  -- Party Id Order Origination Firm: AlphaNumeric
  index, party_id_order_origination_firm = eurex_t7_eti_fbe_v5_0.party_id_order_origination_firm.dissect(buffer, index, packet, parent)

  -- Party Id Beneficiary: AlphaNumeric
  index, party_id_beneficiary = eurex_t7_eti_fbe_v5_0.party_id_beneficiary.dissect(buffer, index, packet, parent)

  -- Free Text 1: Freetext
  index, free_text_1 = eurex_t7_eti_fbe_v5_0.free_text_1.dissect(buffer, index, packet, parent)

  -- Free Text 2: Freetext
  index, free_text_2 = eurex_t7_eti_fbe_v5_0.free_text_2.dissect(buffer, index, packet, parent)

  -- Free Text 3: Freetext
  index, free_text_3 = eurex_t7_eti_fbe_v5_0.free_text_3.dissect(buffer, index, packet, parent)

  -- Pad1: String
  if show.padding then
    index, pad1 = eurex_t7_eti_fbe_v5_0.pad1.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad1.size
  end

  return index
end

-- Dissect: Enrichment Rules Grp Comp
eurex_t7_eti_fbe_v5_0.enrichment_rules_grp_comp.dissect = function(buffer, offset, packet, parent, enrichment_rules_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.enrichment_rules_grp_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.enrichment_rules_grp_comp.fields(buffer, offset, packet, parent, enrichment_rules_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.enrichment_rules_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.enrichment_rules_grp_comp.fields(buffer, offset, packet, parent, enrichment_rules_grp_comp_index)
  end
end

-----------------------------------------------------------------------
-- Inquire Enrichment Rule Id List Response

eurex_t7_eti_fbe_v5_0.inquire_enrichment_rule_id_list_response = {}

-- Read runtime size of: Inquire Enrichment Rule Id List Response
eurex_t7_eti_fbe_v5_0.inquire_enrichment_rule_id_list_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Inquire Enrichment Rule Id List Response
eurex_t7_eti_fbe_v5_0.inquire_enrichment_rule_id_list_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Inquire Enrichment Rule Id List Response
eurex_t7_eti_fbe_v5_0.inquire_enrichment_rule_id_list_response.fields = function(buffer, offset, packet, parent, size_of_inquire_enrichment_rule_id_list_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Response Header Comp: Struct of 4 fields
  index, response_header_comp = eurex_t7_eti_fbe_v5_0.response_header_comp.dissect(buffer, index, packet, parent)

  -- Last Entity Processed: data
  index, last_entity_processed = eurex_t7_eti_fbe_v5_0.last_entity_processed.dissect(buffer, index, packet, parent)

  -- No Enrichment Rules: Counter
  index, no_enrichment_rules = eurex_t7_eti_fbe_v5_0.no_enrichment_rules.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eurex_t7_eti_fbe_v5_0.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad6.size
  end

  -- Repeating: Enrichment Rules Grp Comp
  if no_enrichment_rules ~= 0xFFFF then
    for enrichment_rules_grp_comp_index = 1, no_enrichment_rules do
      index, enrichment_rules_grp_comp = eurex_t7_eti_fbe_v5_0.enrichment_rules_grp_comp.dissect(buffer, index, packet, parent, enrichment_rules_grp_comp_index)
    end
  end

  return index
end

-- Dissect: Inquire Enrichment Rule Id List Response
eurex_t7_eti_fbe_v5_0.inquire_enrichment_rule_id_list_response.dissect = function(buffer, offset, packet, parent, size_of_inquire_enrichment_rule_id_list_response)
  local size_of_inquire_enrichment_rule_id_list_response = eurex_t7_eti_fbe_v5_0.inquire_enrichment_rule_id_list_response.size(buffer, offset)
  local index = offset + size_of_inquire_enrichment_rule_id_list_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.inquire_enrichment_rule_id_list_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.inquire_enrichment_rule_id_list_response.fields(buffer, offset, packet, parent, size_of_inquire_enrichment_rule_id_list_response)
    tree.set_len(parent, size_of_inquire_enrichment_rule_id_list_response)
    local display = eurex_t7_eti_fbe_v5_0.inquire_enrichment_rule_id_list_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.inquire_enrichment_rule_id_list_response.fields(buffer, offset, packet, parent, size_of_inquire_enrichment_rule_id_list_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Heartbeat Notification

eurex_t7_eti_fbe_v5_0.heartbeat_notification = {}

-- Read runtime size of: Heartbeat Notification
eurex_t7_eti_fbe_v5_0.heartbeat_notification.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Heartbeat Notification
eurex_t7_eti_fbe_v5_0.heartbeat_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat Notification
eurex_t7_eti_fbe_v5_0.heartbeat_notification.fields = function(buffer, offset, packet, parent, size_of_heartbeat_notification)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Notif Header Comp: Struct of 1 fields
  index, notif_header_comp = eurex_t7_eti_fbe_v5_0.notif_header_comp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heartbeat Notification
eurex_t7_eti_fbe_v5_0.heartbeat_notification.dissect = function(buffer, offset, packet, parent, size_of_heartbeat_notification)
  local size_of_heartbeat_notification = eurex_t7_eti_fbe_v5_0.heartbeat_notification.size(buffer, offset)
  local index = offset + size_of_heartbeat_notification

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.heartbeat_notification, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.heartbeat_notification.fields(buffer, offset, packet, parent, size_of_heartbeat_notification)
    tree.set_len(parent, size_of_heartbeat_notification)
    local display = eurex_t7_eti_fbe_v5_0.heartbeat_notification.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.heartbeat_notification.fields(buffer, offset, packet, parent, size_of_heartbeat_notification)

    return index
  end
end

-----------------------------------------------------------------------
-- Gateway Response

eurex_t7_eti_fbe_v5_0.gateway_response = {}

-- Read runtime size of: Gateway Response
eurex_t7_eti_fbe_v5_0.gateway_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Gateway Response
eurex_t7_eti_fbe_v5_0.gateway_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Gateway Response
eurex_t7_eti_fbe_v5_0.gateway_response.fields = function(buffer, offset, packet, parent, size_of_gateway_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Response Header Comp: Struct of 4 fields
  index, response_header_comp = eurex_t7_eti_fbe_v5_0.response_header_comp.dissect(buffer, index, packet, parent)

  -- Gateway Id: int
  index, gateway_id = eurex_t7_eti_fbe_v5_0.gateway_id.dissect(buffer, index, packet, parent)

  -- Gateway Sub Id: int
  index, gateway_sub_id = eurex_t7_eti_fbe_v5_0.gateway_sub_id.dissect(buffer, index, packet, parent)

  -- Secondary Gateway Id: int
  index, secondary_gateway_id = eurex_t7_eti_fbe_v5_0.secondary_gateway_id.dissect(buffer, index, packet, parent)

  -- Secondary Gateway Sub Id: int
  index, secondary_gateway_sub_id = eurex_t7_eti_fbe_v5_0.secondary_gateway_sub_id.dissect(buffer, index, packet, parent)

  -- Session Mode: int
  index, session_mode = eurex_t7_eti_fbe_v5_0.session_mode.dissect(buffer, index, packet, parent)

  -- Trad Ses Mode: int
  index, trad_ses_mode = eurex_t7_eti_fbe_v5_0.trad_ses_mode.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eurex_t7_eti_fbe_v5_0.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad6.size
  end

  return index
end

-- Dissect: Gateway Response
eurex_t7_eti_fbe_v5_0.gateway_response.dissect = function(buffer, offset, packet, parent, size_of_gateway_response)
  local size_of_gateway_response = eurex_t7_eti_fbe_v5_0.gateway_response.size(buffer, offset)
  local index = offset + size_of_gateway_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.gateway_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.gateway_response.fields(buffer, offset, packet, parent, size_of_gateway_response)
    tree.set_len(parent, size_of_gateway_response)
    local display = eurex_t7_eti_fbe_v5_0.gateway_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.gateway_response.fields(buffer, offset, packet, parent, size_of_gateway_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Forced User Logout Notification

eurex_t7_eti_fbe_v5_0.forced_user_logout_notification = {}

-- Read runtime size of: Forced User Logout Notification
eurex_t7_eti_fbe_v5_0.forced_user_logout_notification.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Forced User Logout Notification
eurex_t7_eti_fbe_v5_0.forced_user_logout_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Forced User Logout Notification
eurex_t7_eti_fbe_v5_0.forced_user_logout_notification.fields = function(buffer, offset, packet, parent, size_of_forced_user_logout_notification)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Notif Header Comp: Struct of 1 fields
  index, notif_header_comp = eurex_t7_eti_fbe_v5_0.notif_header_comp.dissect(buffer, index, packet, parent)

  -- User Status: int
  index, user_status = eurex_t7_eti_fbe_v5_0.user_status.dissect(buffer, index, packet, parent)

  -- Pad3: String
  if show.padding then
    index, pad3 = eurex_t7_eti_fbe_v5_0.pad3.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad3.size
  end

  -- Username: int
  index, username = eurex_t7_eti_fbe_v5_0.username.dissect(buffer, index, packet, parent)

  -- Var Text Len: Counter
  index, var_text_len = eurex_t7_eti_fbe_v5_0.var_text_len.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eurex_t7_eti_fbe_v5_0.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad6.size
  end

  -- Runtime Size Of: Var Text
  if var_text_len ~= 0xFFFF then
    index, var_text = eurex_t7_eti_fbe_v5_0.var_text.dissect(buffer, index, packet, parent, var_text_len)
  end

  -- Runtime optional field: Alignment Padding
  local alignment_padding = nil

  local alignment_padding_exists = (index % 8 ~= 0)

  if alignment_padding_exists then

    -- Runtime Size Of: Alignment Padding
    local size_of_alignment_padding = ((8 - index % 8) % 8)

    -- Alignment Padding: 0 Byte
    index, alignment_padding = eurex_t7_eti_fbe_v5_0.alignment_padding.dissect(buffer, index, packet, parent, size_of_alignment_padding)
  end

  return index
end

-- Dissect: Forced User Logout Notification
eurex_t7_eti_fbe_v5_0.forced_user_logout_notification.dissect = function(buffer, offset, packet, parent, size_of_forced_user_logout_notification)
  local size_of_forced_user_logout_notification = eurex_t7_eti_fbe_v5_0.forced_user_logout_notification.size(buffer, offset)
  local index = offset + size_of_forced_user_logout_notification

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.forced_user_logout_notification, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.forced_user_logout_notification.fields(buffer, offset, packet, parent, size_of_forced_user_logout_notification)
    tree.set_len(parent, size_of_forced_user_logout_notification)
    local display = eurex_t7_eti_fbe_v5_0.forced_user_logout_notification.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.forced_user_logout_notification.fields(buffer, offset, packet, parent, size_of_forced_user_logout_notification)

    return index
  end
end

-----------------------------------------------------------------------
-- Forced Logout Notification

eurex_t7_eti_fbe_v5_0.forced_logout_notification = {}

-- Read runtime size of: Forced Logout Notification
eurex_t7_eti_fbe_v5_0.forced_logout_notification.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Forced Logout Notification
eurex_t7_eti_fbe_v5_0.forced_logout_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Forced Logout Notification
eurex_t7_eti_fbe_v5_0.forced_logout_notification.fields = function(buffer, offset, packet, parent, size_of_forced_logout_notification)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Notif Header Comp: Struct of 1 fields
  index, notif_header_comp = eurex_t7_eti_fbe_v5_0.notif_header_comp.dissect(buffer, index, packet, parent)

  -- Var Text Len: Counter
  index, var_text_len = eurex_t7_eti_fbe_v5_0.var_text_len.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eurex_t7_eti_fbe_v5_0.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad6.size
  end

  -- Runtime Size Of: Var Text
  if var_text_len ~= 0xFFFF then
    index, var_text = eurex_t7_eti_fbe_v5_0.var_text.dissect(buffer, index, packet, parent, var_text_len)
  end

  -- Runtime optional field: Alignment Padding
  local alignment_padding = nil

  local alignment_padding_exists = (index % 8 ~= 0)

  if alignment_padding_exists then

    -- Runtime Size Of: Alignment Padding
    local size_of_alignment_padding = ((8 - index % 8) % 8)

    -- Alignment Padding: 0 Byte
    index, alignment_padding = eurex_t7_eti_fbe_v5_0.alignment_padding.dissect(buffer, index, packet, parent, size_of_alignment_padding)
  end

  return index
end

-- Dissect: Forced Logout Notification
eurex_t7_eti_fbe_v5_0.forced_logout_notification.dissect = function(buffer, offset, packet, parent, size_of_forced_logout_notification)
  local size_of_forced_logout_notification = eurex_t7_eti_fbe_v5_0.forced_logout_notification.size(buffer, offset)
  local index = offset + size_of_forced_logout_notification

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.forced_logout_notification, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.forced_logout_notification.fields(buffer, offset, packet, parent, size_of_forced_logout_notification)
    tree.set_len(parent, size_of_forced_logout_notification)
    local display = eurex_t7_eti_fbe_v5_0.forced_logout_notification.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.forced_logout_notification.fields(buffer, offset, packet, parent, size_of_forced_logout_notification)

    return index
  end
end

-----------------------------------------------------------------------
-- Delete Order Response

eurex_t7_eti_fbe_v5_0.delete_order_response = {}

-- Read runtime size of: Delete Order Response
eurex_t7_eti_fbe_v5_0.delete_order_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Delete Order Response
eurex_t7_eti_fbe_v5_0.delete_order_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Order Response
eurex_t7_eti_fbe_v5_0.delete_order_response.fields = function(buffer, offset, packet, parent, size_of_delete_order_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Response Header Me Comp: Struct of 11 fields
  index, response_header_me_comp = eurex_t7_eti_fbe_v5_0.response_header_me_comp.dissect(buffer, index, packet, parent)

  -- Order Id: int
  index, order_id = eurex_t7_eti_fbe_v5_0.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int
  index, cl_ord_id = eurex_t7_eti_fbe_v5_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: int
  index, orig_cl_ord_id = eurex_t7_eti_fbe_v5_0.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Exec Id: UTCTimestamp
  index, exec_id = eurex_t7_eti_fbe_v5_0.exec_id.dissect(buffer, index, packet, parent)

  -- Cum Qty: Qty
  index, cum_qty = eurex_t7_eti_fbe_v5_0.cum_qty.dissect(buffer, index, packet, parent)

  -- Cxl Qty: Qty
  index, cxl_qty = eurex_t7_eti_fbe_v5_0.cxl_qty.dissect(buffer, index, packet, parent)

  -- Ord Status: char
  index, ord_status = eurex_t7_eti_fbe_v5_0.ord_status.dissect(buffer, index, packet, parent)

  -- Exec Type: char
  index, exec_type = eurex_t7_eti_fbe_v5_0.exec_type.dissect(buffer, index, packet, parent)

  -- Exec Restatement Reason: int
  index, exec_restatement_reason = eurex_t7_eti_fbe_v5_0.exec_restatement_reason.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eurex_t7_eti_fbe_v5_0.product_complex.dissect(buffer, index, packet, parent)

  -- Pad3: String
  if show.padding then
    index, pad3 = eurex_t7_eti_fbe_v5_0.pad3.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad3.size
  end

  return index
end

-- Dissect: Delete Order Response
eurex_t7_eti_fbe_v5_0.delete_order_response.dissect = function(buffer, offset, packet, parent, size_of_delete_order_response)
  local size_of_delete_order_response = eurex_t7_eti_fbe_v5_0.delete_order_response.size(buffer, offset)
  local index = offset + size_of_delete_order_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.delete_order_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.delete_order_response.fields(buffer, offset, packet, parent, size_of_delete_order_response)
    tree.set_len(parent, size_of_delete_order_response)
    local display = eurex_t7_eti_fbe_v5_0.delete_order_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.delete_order_response.fields(buffer, offset, packet, parent, size_of_delete_order_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Delete Order Nr Response

eurex_t7_eti_fbe_v5_0.delete_order_nr_response = {}

-- Read runtime size of: Delete Order Nr Response
eurex_t7_eti_fbe_v5_0.delete_order_nr_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Delete Order Nr Response
eurex_t7_eti_fbe_v5_0.delete_order_nr_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Order Nr Response
eurex_t7_eti_fbe_v5_0.delete_order_nr_response.fields = function(buffer, offset, packet, parent, size_of_delete_order_nr_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Nr Response Header Me Comp: Struct of 9 fields
  index, nr_response_header_me_comp = eurex_t7_eti_fbe_v5_0.nr_response_header_me_comp.dissect(buffer, index, packet, parent)

  -- Order Id: int
  index, order_id = eurex_t7_eti_fbe_v5_0.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int
  index, cl_ord_id = eurex_t7_eti_fbe_v5_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: int
  index, orig_cl_ord_id = eurex_t7_eti_fbe_v5_0.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Exec Id: UTCTimestamp
  index, exec_id = eurex_t7_eti_fbe_v5_0.exec_id.dissect(buffer, index, packet, parent)

  -- Cum Qty: Qty
  index, cum_qty = eurex_t7_eti_fbe_v5_0.cum_qty.dissect(buffer, index, packet, parent)

  -- Cxl Qty: Qty
  index, cxl_qty = eurex_t7_eti_fbe_v5_0.cxl_qty.dissect(buffer, index, packet, parent)

  -- Ord Status: char
  index, ord_status = eurex_t7_eti_fbe_v5_0.ord_status.dissect(buffer, index, packet, parent)

  -- Exec Type: char
  index, exec_type = eurex_t7_eti_fbe_v5_0.exec_type.dissect(buffer, index, packet, parent)

  -- Exec Restatement Reason: int
  index, exec_restatement_reason = eurex_t7_eti_fbe_v5_0.exec_restatement_reason.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eurex_t7_eti_fbe_v5_0.product_complex.dissect(buffer, index, packet, parent)

  -- Pad3: String
  if show.padding then
    index, pad3 = eurex_t7_eti_fbe_v5_0.pad3.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad3.size
  end

  return index
end

-- Dissect: Delete Order Nr Response
eurex_t7_eti_fbe_v5_0.delete_order_nr_response.dissect = function(buffer, offset, packet, parent, size_of_delete_order_nr_response)
  local size_of_delete_order_nr_response = eurex_t7_eti_fbe_v5_0.delete_order_nr_response.size(buffer, offset)
  local index = offset + size_of_delete_order_nr_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.delete_order_nr_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.delete_order_nr_response.fields(buffer, offset, packet, parent, size_of_delete_order_nr_response)
    tree.set_len(parent, size_of_delete_order_nr_response)
    local display = eurex_t7_eti_fbe_v5_0.delete_order_nr_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.delete_order_nr_response.fields(buffer, offset, packet, parent, size_of_delete_order_nr_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Delete Order Broadcast

eurex_t7_eti_fbe_v5_0.delete_order_broadcast = {}

-- Read runtime size of: Delete Order Broadcast
eurex_t7_eti_fbe_v5_0.delete_order_broadcast.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Delete Order Broadcast
eurex_t7_eti_fbe_v5_0.delete_order_broadcast.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Order Broadcast
eurex_t7_eti_fbe_v5_0.delete_order_broadcast.fields = function(buffer, offset, packet, parent, size_of_delete_order_broadcast)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Rbc Header Me Comp: Struct of 10 fields
  index, rbc_header_me_comp = eurex_t7_eti_fbe_v5_0.rbc_header_me_comp.dissect(buffer, index, packet, parent)

  -- Order Id: int
  index, order_id = eurex_t7_eti_fbe_v5_0.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int
  index, cl_ord_id = eurex_t7_eti_fbe_v5_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: int
  index, orig_cl_ord_id = eurex_t7_eti_fbe_v5_0.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Exec Id: UTCTimestamp
  index, exec_id = eurex_t7_eti_fbe_v5_0.exec_id.dissect(buffer, index, packet, parent)

  -- Cum Qty: Qty
  index, cum_qty = eurex_t7_eti_fbe_v5_0.cum_qty.dissect(buffer, index, packet, parent)

  -- Cxl Qty: Qty
  index, cxl_qty = eurex_t7_eti_fbe_v5_0.cxl_qty.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Party Id Entering Trader: int
  index, party_id_entering_trader = eurex_t7_eti_fbe_v5_0.party_id_entering_trader.dissect(buffer, index, packet, parent)

  -- Exec Restatement Reason: int
  index, exec_restatement_reason = eurex_t7_eti_fbe_v5_0.exec_restatement_reason.dissect(buffer, index, packet, parent)

  -- Party Id Entering Firm: int
  index, party_id_entering_firm = eurex_t7_eti_fbe_v5_0.party_id_entering_firm.dissect(buffer, index, packet, parent)

  -- Ord Status: char
  index, ord_status = eurex_t7_eti_fbe_v5_0.ord_status.dissect(buffer, index, packet, parent)

  -- Exec Type: char
  index, exec_type = eurex_t7_eti_fbe_v5_0.exec_type.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eurex_t7_eti_fbe_v5_0.product_complex.dissect(buffer, index, packet, parent)

  -- Side: int
  index, side = eurex_t7_eti_fbe_v5_0.side.dissect(buffer, index, packet, parent)

  -- Pad1: String
  if show.padding then
    index, pad1 = eurex_t7_eti_fbe_v5_0.pad1.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad1.size
  end

  return index
end

-- Dissect: Delete Order Broadcast
eurex_t7_eti_fbe_v5_0.delete_order_broadcast.dissect = function(buffer, offset, packet, parent, size_of_delete_order_broadcast)
  local size_of_delete_order_broadcast = eurex_t7_eti_fbe_v5_0.delete_order_broadcast.size(buffer, offset)
  local index = offset + size_of_delete_order_broadcast

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.delete_order_broadcast, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.delete_order_broadcast.fields(buffer, offset, packet, parent, size_of_delete_order_broadcast)
    tree.set_len(parent, size_of_delete_order_broadcast)
    local display = eurex_t7_eti_fbe_v5_0.delete_order_broadcast.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.delete_order_broadcast.fields(buffer, offset, packet, parent, size_of_delete_order_broadcast)

    return index
  end
end

-----------------------------------------------------------------------
-- Delete All Quote Response

eurex_t7_eti_fbe_v5_0.delete_all_quote_response = {}

-- Read runtime size of: Delete All Quote Response
eurex_t7_eti_fbe_v5_0.delete_all_quote_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Delete All Quote Response
eurex_t7_eti_fbe_v5_0.delete_all_quote_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete All Quote Response
eurex_t7_eti_fbe_v5_0.delete_all_quote_response.fields = function(buffer, offset, packet, parent, size_of_delete_all_quote_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Nr Response Header Me Comp: Struct of 9 fields
  index, nr_response_header_me_comp = eurex_t7_eti_fbe_v5_0.nr_response_header_me_comp.dissect(buffer, index, packet, parent)

  -- Mass Action Report Id: UTCTimestamp
  index, mass_action_report_id = eurex_t7_eti_fbe_v5_0.mass_action_report_id.dissect(buffer, index, packet, parent)

  -- No Not Affected Securities: Counter
  index, no_not_affected_securities = eurex_t7_eti_fbe_v5_0.no_not_affected_securities.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eurex_t7_eti_fbe_v5_0.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad6.size
  end

  -- Repeating: Not Affected Securities Grp Comp
  if no_not_affected_securities ~= 0xFFFF then
    for not_affected_securities_grp_comp_index = 1, no_not_affected_securities do
      index, not_affected_securities_grp_comp = eurex_t7_eti_fbe_v5_0.not_affected_securities_grp_comp.dissect(buffer, index, packet, parent, not_affected_securities_grp_comp_index)
    end
  end

  return index
end

-- Dissect: Delete All Quote Response
eurex_t7_eti_fbe_v5_0.delete_all_quote_response.dissect = function(buffer, offset, packet, parent, size_of_delete_all_quote_response)
  local size_of_delete_all_quote_response = eurex_t7_eti_fbe_v5_0.delete_all_quote_response.size(buffer, offset)
  local index = offset + size_of_delete_all_quote_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.delete_all_quote_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.delete_all_quote_response.fields(buffer, offset, packet, parent, size_of_delete_all_quote_response)
    tree.set_len(parent, size_of_delete_all_quote_response)
    local display = eurex_t7_eti_fbe_v5_0.delete_all_quote_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.delete_all_quote_response.fields(buffer, offset, packet, parent, size_of_delete_all_quote_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Delete All Quote Broadcast

eurex_t7_eti_fbe_v5_0.delete_all_quote_broadcast = {}

-- Read runtime size of: Delete All Quote Broadcast
eurex_t7_eti_fbe_v5_0.delete_all_quote_broadcast.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Delete All Quote Broadcast
eurex_t7_eti_fbe_v5_0.delete_all_quote_broadcast.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete All Quote Broadcast
eurex_t7_eti_fbe_v5_0.delete_all_quote_broadcast.fields = function(buffer, offset, packet, parent, size_of_delete_all_quote_broadcast)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Rbc Header Me Comp: Struct of 10 fields
  index, rbc_header_me_comp = eurex_t7_eti_fbe_v5_0.rbc_header_me_comp.dissect(buffer, index, packet, parent)

  -- Mass Action Report Id: UTCTimestamp
  index, mass_action_report_id = eurex_t7_eti_fbe_v5_0.mass_action_report_id.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Target Party Id Session Id: int
  index, target_party_id_session_id = eurex_t7_eti_fbe_v5_0.target_party_id_session_id.dissect(buffer, index, packet, parent)

  -- Party Id Entering Trader: int
  index, party_id_entering_trader = eurex_t7_eti_fbe_v5_0.party_id_entering_trader.dissect(buffer, index, packet, parent)

  -- Target Party Id Executing Trader: int
  index, target_party_id_executing_trader = eurex_t7_eti_fbe_v5_0.target_party_id_executing_trader.dissect(buffer, index, packet, parent)

  -- No Not Affected Securities: Counter
  index, no_not_affected_securities = eurex_t7_eti_fbe_v5_0.no_not_affected_securities.dissect(buffer, index, packet, parent)

  -- Mass Action Reason: int
  index, mass_action_reason = eurex_t7_eti_fbe_v5_0.mass_action_reason.dissect(buffer, index, packet, parent)

  -- Party Id Entering Firm: int
  index, party_id_entering_firm = eurex_t7_eti_fbe_v5_0.party_id_entering_firm.dissect(buffer, index, packet, parent)

  -- Target Party Id Desk Id: AlphaNumeric
  index, target_party_id_desk_id = eurex_t7_eti_fbe_v5_0.target_party_id_desk_id.dissect(buffer, index, packet, parent)

  -- Pad1: String
  if show.padding then
    index, pad1 = eurex_t7_eti_fbe_v5_0.pad1.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad1.size
  end

  -- Repeating: Not Affected Securities Grp Comp
  if no_not_affected_securities ~= 0xFFFF then
    for not_affected_securities_grp_comp_index = 1, no_not_affected_securities do
      index, not_affected_securities_grp_comp = eurex_t7_eti_fbe_v5_0.not_affected_securities_grp_comp.dissect(buffer, index, packet, parent, not_affected_securities_grp_comp_index)
    end
  end

  return index
end

-- Dissect: Delete All Quote Broadcast
eurex_t7_eti_fbe_v5_0.delete_all_quote_broadcast.dissect = function(buffer, offset, packet, parent, size_of_delete_all_quote_broadcast)
  local size_of_delete_all_quote_broadcast = eurex_t7_eti_fbe_v5_0.delete_all_quote_broadcast.size(buffer, offset)
  local index = offset + size_of_delete_all_quote_broadcast

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.delete_all_quote_broadcast, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.delete_all_quote_broadcast.fields(buffer, offset, packet, parent, size_of_delete_all_quote_broadcast)
    tree.set_len(parent, size_of_delete_all_quote_broadcast)
    local display = eurex_t7_eti_fbe_v5_0.delete_all_quote_broadcast.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.delete_all_quote_broadcast.fields(buffer, offset, packet, parent, size_of_delete_all_quote_broadcast)

    return index
  end
end

-----------------------------------------------------------------------
-- Not Affected Orders Grp Comp

eurex_t7_eti_fbe_v5_0.not_affected_orders_grp_comp = {}

-- Size: Not Affected Orders Grp Comp
eurex_t7_eti_fbe_v5_0.not_affected_orders_grp_comp.size =
  eurex_t7_eti_fbe_v5_0.not_affected_order_id.size + 
  eurex_t7_eti_fbe_v5_0.not_aff_orig_cl_ord_id.size

-- Display: Not Affected Orders Grp Comp
eurex_t7_eti_fbe_v5_0.not_affected_orders_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Not Affected Orders Grp Comp
eurex_t7_eti_fbe_v5_0.not_affected_orders_grp_comp.fields = function(buffer, offset, packet, parent, not_affected_orders_grp_comp_index)
  local index = offset

  -- Implicit Not Affected Orders Grp Comp Index
  if not_affected_orders_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.not_affected_orders_grp_comp_index, not_affected_orders_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Not Affected Order Id: int
  index, not_affected_order_id = eurex_t7_eti_fbe_v5_0.not_affected_order_id.dissect(buffer, index, packet, parent)

  -- Not Aff Orig Cl Ord Id: int
  index, not_aff_orig_cl_ord_id = eurex_t7_eti_fbe_v5_0.not_aff_orig_cl_ord_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Not Affected Orders Grp Comp
eurex_t7_eti_fbe_v5_0.not_affected_orders_grp_comp.dissect = function(buffer, offset, packet, parent, not_affected_orders_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.not_affected_orders_grp_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.not_affected_orders_grp_comp.fields(buffer, offset, packet, parent, not_affected_orders_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.not_affected_orders_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.not_affected_orders_grp_comp.fields(buffer, offset, packet, parent, not_affected_orders_grp_comp_index)
  end
end

-----------------------------------------------------------------------
-- Delete All Order Response

eurex_t7_eti_fbe_v5_0.delete_all_order_response = {}

-- Read runtime size of: Delete All Order Response
eurex_t7_eti_fbe_v5_0.delete_all_order_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Delete All Order Response
eurex_t7_eti_fbe_v5_0.delete_all_order_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete All Order Response
eurex_t7_eti_fbe_v5_0.delete_all_order_response.fields = function(buffer, offset, packet, parent, size_of_delete_all_order_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Response Header Me Comp: Struct of 11 fields
  index, response_header_me_comp = eurex_t7_eti_fbe_v5_0.response_header_me_comp.dissect(buffer, index, packet, parent)

  -- Mass Action Report Id: UTCTimestamp
  index, mass_action_report_id = eurex_t7_eti_fbe_v5_0.mass_action_report_id.dissect(buffer, index, packet, parent)

  -- No Not Affected Orders: Counter
  index, no_not_affected_orders = eurex_t7_eti_fbe_v5_0.no_not_affected_orders.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eurex_t7_eti_fbe_v5_0.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad6.size
  end

  -- Repeating: Not Affected Orders Grp Comp
  if no_not_affected_orders ~= 0xFFFF then
    for not_affected_orders_grp_comp_index = 1, no_not_affected_orders do
      index, not_affected_orders_grp_comp = eurex_t7_eti_fbe_v5_0.not_affected_orders_grp_comp.dissect(buffer, index, packet, parent, not_affected_orders_grp_comp_index)
    end
  end

  return index
end

-- Dissect: Delete All Order Response
eurex_t7_eti_fbe_v5_0.delete_all_order_response.dissect = function(buffer, offset, packet, parent, size_of_delete_all_order_response)
  local size_of_delete_all_order_response = eurex_t7_eti_fbe_v5_0.delete_all_order_response.size(buffer, offset)
  local index = offset + size_of_delete_all_order_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.delete_all_order_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.delete_all_order_response.fields(buffer, offset, packet, parent, size_of_delete_all_order_response)
    tree.set_len(parent, size_of_delete_all_order_response)
    local display = eurex_t7_eti_fbe_v5_0.delete_all_order_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.delete_all_order_response.fields(buffer, offset, packet, parent, size_of_delete_all_order_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Delete All Order Quote Event Broadcast

eurex_t7_eti_fbe_v5_0.delete_all_order_quote_event_broadcast = {}

-- Read runtime size of: Delete All Order Quote Event Broadcast
eurex_t7_eti_fbe_v5_0.delete_all_order_quote_event_broadcast.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Delete All Order Quote Event Broadcast
eurex_t7_eti_fbe_v5_0.delete_all_order_quote_event_broadcast.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete All Order Quote Event Broadcast
eurex_t7_eti_fbe_v5_0.delete_all_order_quote_event_broadcast.fields = function(buffer, offset, packet, parent, size_of_delete_all_order_quote_event_broadcast)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Rbc Header Me Comp: Struct of 10 fields
  index, rbc_header_me_comp = eurex_t7_eti_fbe_v5_0.rbc_header_me_comp.dissect(buffer, index, packet, parent)

  -- Mass Action Report Id: UTCTimestamp
  index, mass_action_report_id = eurex_t7_eti_fbe_v5_0.mass_action_report_id.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Mass Action Reason: int
  index, mass_action_reason = eurex_t7_eti_fbe_v5_0.mass_action_reason.dissect(buffer, index, packet, parent)

  -- Exec Inst: int
  index, exec_inst = eurex_t7_eti_fbe_v5_0.exec_inst.dissect(buffer, index, packet, parent)

  -- Pad2v2: String
  if show.padding then
    index, pad2v2 = eurex_t7_eti_fbe_v5_0.pad2v2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2v2.size
  end

  return index
end

-- Dissect: Delete All Order Quote Event Broadcast
eurex_t7_eti_fbe_v5_0.delete_all_order_quote_event_broadcast.dissect = function(buffer, offset, packet, parent, size_of_delete_all_order_quote_event_broadcast)
  local size_of_delete_all_order_quote_event_broadcast = eurex_t7_eti_fbe_v5_0.delete_all_order_quote_event_broadcast.size(buffer, offset)
  local index = offset + size_of_delete_all_order_quote_event_broadcast

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.delete_all_order_quote_event_broadcast, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.delete_all_order_quote_event_broadcast.fields(buffer, offset, packet, parent, size_of_delete_all_order_quote_event_broadcast)
    tree.set_len(parent, size_of_delete_all_order_quote_event_broadcast)
    local display = eurex_t7_eti_fbe_v5_0.delete_all_order_quote_event_broadcast.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.delete_all_order_quote_event_broadcast.fields(buffer, offset, packet, parent, size_of_delete_all_order_quote_event_broadcast)

    return index
  end
end

-----------------------------------------------------------------------
-- Delete All Order Nr Response

eurex_t7_eti_fbe_v5_0.delete_all_order_nr_response = {}

-- Read runtime size of: Delete All Order Nr Response
eurex_t7_eti_fbe_v5_0.delete_all_order_nr_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Delete All Order Nr Response
eurex_t7_eti_fbe_v5_0.delete_all_order_nr_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete All Order Nr Response
eurex_t7_eti_fbe_v5_0.delete_all_order_nr_response.fields = function(buffer, offset, packet, parent, size_of_delete_all_order_nr_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Nr Response Header Me Comp: Struct of 9 fields
  index, nr_response_header_me_comp = eurex_t7_eti_fbe_v5_0.nr_response_header_me_comp.dissect(buffer, index, packet, parent)

  -- Mass Action Report Id: UTCTimestamp
  index, mass_action_report_id = eurex_t7_eti_fbe_v5_0.mass_action_report_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delete All Order Nr Response
eurex_t7_eti_fbe_v5_0.delete_all_order_nr_response.dissect = function(buffer, offset, packet, parent, size_of_delete_all_order_nr_response)
  local size_of_delete_all_order_nr_response = eurex_t7_eti_fbe_v5_0.delete_all_order_nr_response.size(buffer, offset)
  local index = offset + size_of_delete_all_order_nr_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.delete_all_order_nr_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.delete_all_order_nr_response.fields(buffer, offset, packet, parent, size_of_delete_all_order_nr_response)
    tree.set_len(parent, size_of_delete_all_order_nr_response)
    local display = eurex_t7_eti_fbe_v5_0.delete_all_order_nr_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.delete_all_order_nr_response.fields(buffer, offset, packet, parent, size_of_delete_all_order_nr_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Delete All Order Broadcast

eurex_t7_eti_fbe_v5_0.delete_all_order_broadcast = {}

-- Read runtime size of: Delete All Order Broadcast
eurex_t7_eti_fbe_v5_0.delete_all_order_broadcast.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Delete All Order Broadcast
eurex_t7_eti_fbe_v5_0.delete_all_order_broadcast.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete All Order Broadcast
eurex_t7_eti_fbe_v5_0.delete_all_order_broadcast.fields = function(buffer, offset, packet, parent, size_of_delete_all_order_broadcast)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Rbc Header Me Comp: Struct of 10 fields
  index, rbc_header_me_comp = eurex_t7_eti_fbe_v5_0.rbc_header_me_comp.dissect(buffer, index, packet, parent)

  -- Mass Action Report Id: UTCTimestamp
  index, mass_action_report_id = eurex_t7_eti_fbe_v5_0.mass_action_report_id.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Price: PriceType
  index, price = eurex_t7_eti_fbe_v5_0.price.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Target Party Id Session Id: int
  index, target_party_id_session_id = eurex_t7_eti_fbe_v5_0.target_party_id_session_id.dissect(buffer, index, packet, parent)

  -- Target Party Id Executing Trader: int
  index, target_party_id_executing_trader = eurex_t7_eti_fbe_v5_0.target_party_id_executing_trader.dissect(buffer, index, packet, parent)

  -- Party Id Entering Trader: int
  index, party_id_entering_trader = eurex_t7_eti_fbe_v5_0.party_id_entering_trader.dissect(buffer, index, packet, parent)

  -- No Not Affected Orders: Counter
  index, no_not_affected_orders = eurex_t7_eti_fbe_v5_0.no_not_affected_orders.dissect(buffer, index, packet, parent)

  -- Party Id Entering Firm: int
  index, party_id_entering_firm = eurex_t7_eti_fbe_v5_0.party_id_entering_firm.dissect(buffer, index, packet, parent)

  -- Mass Action Reason: int
  index, mass_action_reason = eurex_t7_eti_fbe_v5_0.mass_action_reason.dissect(buffer, index, packet, parent)

  -- Exec Inst: int
  index, exec_inst = eurex_t7_eti_fbe_v5_0.exec_inst.dissect(buffer, index, packet, parent)

  -- Side: int
  index, side = eurex_t7_eti_fbe_v5_0.side.dissect(buffer, index, packet, parent)

  -- Pad2v2: String
  if show.padding then
    index, pad2v2 = eurex_t7_eti_fbe_v5_0.pad2v2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2v2.size
  end

  -- Repeating: Not Affected Orders Grp Comp
  if no_not_affected_orders ~= 0xFFFF then
    for not_affected_orders_grp_comp_index = 1, no_not_affected_orders do
      index, not_affected_orders_grp_comp = eurex_t7_eti_fbe_v5_0.not_affected_orders_grp_comp.dissect(buffer, index, packet, parent, not_affected_orders_grp_comp_index)
    end
  end

  return index
end

-- Dissect: Delete All Order Broadcast
eurex_t7_eti_fbe_v5_0.delete_all_order_broadcast.dissect = function(buffer, offset, packet, parent, size_of_delete_all_order_broadcast)
  local size_of_delete_all_order_broadcast = eurex_t7_eti_fbe_v5_0.delete_all_order_broadcast.size(buffer, offset)
  local index = offset + size_of_delete_all_order_broadcast

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.delete_all_order_broadcast, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.delete_all_order_broadcast.fields(buffer, offset, packet, parent, size_of_delete_all_order_broadcast)
    tree.set_len(parent, size_of_delete_all_order_broadcast)
    local display = eurex_t7_eti_fbe_v5_0.delete_all_order_broadcast.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.delete_all_order_broadcast.fields(buffer, offset, packet, parent, size_of_delete_all_order_broadcast)

    return index
  end
end

-----------------------------------------------------------------------
-- Cross Request Response

eurex_t7_eti_fbe_v5_0.cross_request_response = {}

-- Read runtime size of: Cross Request Response
eurex_t7_eti_fbe_v5_0.cross_request_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Cross Request Response
eurex_t7_eti_fbe_v5_0.cross_request_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cross Request Response
eurex_t7_eti_fbe_v5_0.cross_request_response.fields = function(buffer, offset, packet, parent, size_of_cross_request_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Nr Response Header Me Comp: Struct of 9 fields
  index, nr_response_header_me_comp = eurex_t7_eti_fbe_v5_0.nr_response_header_me_comp.dissect(buffer, index, packet, parent)

  -- Exec Id: UTCTimestamp
  index, exec_id = eurex_t7_eti_fbe_v5_0.exec_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cross Request Response
eurex_t7_eti_fbe_v5_0.cross_request_response.dissect = function(buffer, offset, packet, parent, size_of_cross_request_response)
  local size_of_cross_request_response = eurex_t7_eti_fbe_v5_0.cross_request_response.size(buffer, offset)
  local index = offset + size_of_cross_request_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.cross_request_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.cross_request_response.fields(buffer, offset, packet, parent, size_of_cross_request_response)
    tree.set_len(parent, size_of_cross_request_response)
    local display = eurex_t7_eti_fbe_v5_0.cross_request_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.cross_request_response.fields(buffer, offset, packet, parent, size_of_cross_request_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Broadcast Error Notification

eurex_t7_eti_fbe_v5_0.broadcast_error_notification = {}

-- Read runtime size of: Broadcast Error Notification
eurex_t7_eti_fbe_v5_0.broadcast_error_notification.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Broadcast Error Notification
eurex_t7_eti_fbe_v5_0.broadcast_error_notification.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broadcast Error Notification
eurex_t7_eti_fbe_v5_0.broadcast_error_notification.fields = function(buffer, offset, packet, parent, size_of_broadcast_error_notification)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Notif Header Comp: Struct of 1 fields
  index, notif_header_comp = eurex_t7_eti_fbe_v5_0.notif_header_comp.dissect(buffer, index, packet, parent)

  -- Appl Id Status: int
  index, appl_id_status = eurex_t7_eti_fbe_v5_0.appl_id_status.dissect(buffer, index, packet, parent)

  -- Ref Appl Sub Id: int
  index, ref_appl_sub_id = eurex_t7_eti_fbe_v5_0.ref_appl_sub_id.dissect(buffer, index, packet, parent)

  -- Var Text Len: Counter
  index, var_text_len = eurex_t7_eti_fbe_v5_0.var_text_len.dissect(buffer, index, packet, parent)

  -- Ref Appl Id: int
  index, ref_appl_id = eurex_t7_eti_fbe_v5_0.ref_appl_id.dissect(buffer, index, packet, parent)

  -- Session Status: int
  index, session_status = eurex_t7_eti_fbe_v5_0.session_status.dissect(buffer, index, packet, parent)

  -- Pad4: String
  if show.padding then
    index, pad4 = eurex_t7_eti_fbe_v5_0.pad4.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad4.size
  end

  -- Runtime Size Of: Var Text
  if var_text_len ~= 0xFFFF then
    index, var_text = eurex_t7_eti_fbe_v5_0.var_text.dissect(buffer, index, packet, parent, var_text_len)
  end

  -- Runtime optional field: Alignment Padding
  local alignment_padding = nil

  local alignment_padding_exists = (index % 8 ~= 0)

  if alignment_padding_exists then

    -- Runtime Size Of: Alignment Padding
    local size_of_alignment_padding = ((8 - index % 8) % 8)

    -- Alignment Padding: 0 Byte
    index, alignment_padding = eurex_t7_eti_fbe_v5_0.alignment_padding.dissect(buffer, index, packet, parent, size_of_alignment_padding)
  end

  return index
end

-- Dissect: Broadcast Error Notification
eurex_t7_eti_fbe_v5_0.broadcast_error_notification.dissect = function(buffer, offset, packet, parent, size_of_broadcast_error_notification)
  local size_of_broadcast_error_notification = eurex_t7_eti_fbe_v5_0.broadcast_error_notification.size(buffer, offset)
  local index = offset + size_of_broadcast_error_notification

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.broadcast_error_notification, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.broadcast_error_notification.fields(buffer, offset, packet, parent, size_of_broadcast_error_notification)
    tree.set_len(parent, size_of_broadcast_error_notification)
    local display = eurex_t7_eti_fbe_v5_0.broadcast_error_notification.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.broadcast_error_notification.fields(buffer, offset, packet, parent, size_of_broadcast_error_notification)

    return index
  end
end

-----------------------------------------------------------------------
-- Add Flexible Instrument Response

eurex_t7_eti_fbe_v5_0.add_flexible_instrument_response = {}

-- Read runtime size of: Add Flexible Instrument Response
eurex_t7_eti_fbe_v5_0.add_flexible_instrument_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Add Flexible Instrument Response
eurex_t7_eti_fbe_v5_0.add_flexible_instrument_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Flexible Instrument Response
eurex_t7_eti_fbe_v5_0.add_flexible_instrument_response.fields = function(buffer, offset, packet, parent, size_of_add_flexible_instrument_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Nr Response Header Me Comp: Struct of 9 fields
  index, nr_response_header_me_comp = eurex_t7_eti_fbe_v5_0.nr_response_header_me_comp.dissect(buffer, index, packet, parent)

  -- Security Response Id: UTCTimestamp
  index, security_response_id = eurex_t7_eti_fbe_v5_0.security_response_id.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Strike Price: PriceType
  index, strike_price = eurex_t7_eti_fbe_v5_0.strike_price.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Maturity Date: LocalMktDate
  index, maturity_date = eurex_t7_eti_fbe_v5_0.maturity_date.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eurex_t7_eti_fbe_v5_0.product_complex.dissect(buffer, index, packet, parent)

  -- Settl Method: char
  index, settl_method = eurex_t7_eti_fbe_v5_0.settl_method.dissect(buffer, index, packet, parent)

  -- Opt Attribute: int
  index, opt_attribute = eurex_t7_eti_fbe_v5_0.opt_attribute.dissect(buffer, index, packet, parent)

  -- Put Or Call: int
  index, put_or_call = eurex_t7_eti_fbe_v5_0.put_or_call.dissect(buffer, index, packet, parent)

  -- Exercise Style: int
  index, exercise_style = eurex_t7_eti_fbe_v5_0.exercise_style.dissect(buffer, index, packet, parent)

  -- Symbol: AlphaNumeric
  index, symbol = eurex_t7_eti_fbe_v5_0.symbol.dissect(buffer, index, packet, parent)

  -- Pad7: String
  if show.padding then
    index, pad7 = eurex_t7_eti_fbe_v5_0.pad7.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad7.size
  end

  return index
end

-- Dissect: Add Flexible Instrument Response
eurex_t7_eti_fbe_v5_0.add_flexible_instrument_response.dissect = function(buffer, offset, packet, parent, size_of_add_flexible_instrument_response)
  local size_of_add_flexible_instrument_response = eurex_t7_eti_fbe_v5_0.add_flexible_instrument_response.size(buffer, offset)
  local index = offset + size_of_add_flexible_instrument_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.add_flexible_instrument_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.add_flexible_instrument_response.fields(buffer, offset, packet, parent, size_of_add_flexible_instrument_response)
    tree.set_len(parent, size_of_add_flexible_instrument_response)
    local display = eurex_t7_eti_fbe_v5_0.add_flexible_instrument_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.add_flexible_instrument_response.fields(buffer, offset, packet, parent, size_of_add_flexible_instrument_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Instrmt Leg Grp Comp

eurex_t7_eti_fbe_v5_0.instrmt_leg_grp_comp = {}

-- Size: Instrmt Leg Grp Comp
eurex_t7_eti_fbe_v5_0.instrmt_leg_grp_comp.size =
  eurex_t7_eti_fbe_v5_0.leg_security_id.size + 
  eurex_t7_eti_fbe_v5_0.leg_price.size + 
  eurex_t7_eti_fbe_v5_0.leg_symbol.size + 
  eurex_t7_eti_fbe_v5_0.leg_ratio_qty.size + 
  eurex_t7_eti_fbe_v5_0.leg_side.size + 
  eurex_t7_eti_fbe_v5_0.leg_security_type.size + 
  eurex_t7_eti_fbe_v5_0.pad6.size

-- Display: Instrmt Leg Grp Comp
eurex_t7_eti_fbe_v5_0.instrmt_leg_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrmt Leg Grp Comp
eurex_t7_eti_fbe_v5_0.instrmt_leg_grp_comp.fields = function(buffer, offset, packet, parent, instrmt_leg_grp_comp_index)
  local index = offset

  -- Implicit Instrmt Leg Grp Comp Index
  if instrmt_leg_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.instrmt_leg_grp_comp_index, instrmt_leg_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Leg Security Id: int
  index, leg_security_id = eurex_t7_eti_fbe_v5_0.leg_security_id.dissect(buffer, index, packet, parent)

  -- Leg Price: PriceType
  index, leg_price = eurex_t7_eti_fbe_v5_0.leg_price.dissect(buffer, index, packet, parent)

  -- Leg Symbol: int
  index, leg_symbol = eurex_t7_eti_fbe_v5_0.leg_symbol.dissect(buffer, index, packet, parent)

  -- Leg Ratio Qty: Qty
  index, leg_ratio_qty = eurex_t7_eti_fbe_v5_0.leg_ratio_qty.dissect(buffer, index, packet, parent)

  -- Leg Side: int
  index, leg_side = eurex_t7_eti_fbe_v5_0.leg_side.dissect(buffer, index, packet, parent)

  -- Leg Security Type: int
  index, leg_security_type = eurex_t7_eti_fbe_v5_0.leg_security_type.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eurex_t7_eti_fbe_v5_0.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad6.size
  end

  return index
end

-- Dissect: Instrmt Leg Grp Comp
eurex_t7_eti_fbe_v5_0.instrmt_leg_grp_comp.dissect = function(buffer, offset, packet, parent, instrmt_leg_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.instrmt_leg_grp_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.instrmt_leg_grp_comp.fields(buffer, offset, packet, parent, instrmt_leg_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.instrmt_leg_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.instrmt_leg_grp_comp.fields(buffer, offset, packet, parent, instrmt_leg_grp_comp_index)
  end
end

-----------------------------------------------------------------------
-- Add Complex Instrument Response

eurex_t7_eti_fbe_v5_0.add_complex_instrument_response = {}

-- Read runtime size of: Add Complex Instrument Response
eurex_t7_eti_fbe_v5_0.add_complex_instrument_response.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Add Complex Instrument Response
eurex_t7_eti_fbe_v5_0.add_complex_instrument_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Complex Instrument Response
eurex_t7_eti_fbe_v5_0.add_complex_instrument_response.fields = function(buffer, offset, packet, parent, size_of_add_complex_instrument_response)
  local index = offset

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Nr Response Header Me Comp: Struct of 9 fields
  index, nr_response_header_me_comp = eurex_t7_eti_fbe_v5_0.nr_response_header_me_comp.dissect(buffer, index, packet, parent)

  -- Low Limit Price: PriceType
  index, low_limit_price = eurex_t7_eti_fbe_v5_0.low_limit_price.dissect(buffer, index, packet, parent)

  -- High Limit Price: PriceType
  index, high_limit_price = eurex_t7_eti_fbe_v5_0.high_limit_price.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Last Update Time: UTCTimestamp
  index, last_update_time = eurex_t7_eti_fbe_v5_0.last_update_time.dissect(buffer, index, packet, parent)

  -- Security Response Id: UTCTimestamp
  index, security_response_id = eurex_t7_eti_fbe_v5_0.security_response_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Number Of Securities: int
  index, number_of_securities = eurex_t7_eti_fbe_v5_0.number_of_securities.dissect(buffer, index, packet, parent)

  -- Security Sub Type: int
  index, security_sub_type = eurex_t7_eti_fbe_v5_0.security_sub_type.dissect(buffer, index, packet, parent)

  -- Multileg Model: int
  index, multileg_model = eurex_t7_eti_fbe_v5_0.multileg_model.dissect(buffer, index, packet, parent)

  -- Implied Market Indicator: int
  index, implied_market_indicator = eurex_t7_eti_fbe_v5_0.implied_market_indicator.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eurex_t7_eti_fbe_v5_0.product_complex.dissect(buffer, index, packet, parent)

  -- No Legs: Counter
  index, no_legs = eurex_t7_eti_fbe_v5_0.no_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Instrmt Leg Grp Comp
  if no_legs ~= 0xFF then
    for instrmt_leg_grp_comp_index = 1, no_legs do
      index, instrmt_leg_grp_comp = eurex_t7_eti_fbe_v5_0.instrmt_leg_grp_comp.dissect(buffer, index, packet, parent, instrmt_leg_grp_comp_index)
    end
  end

  return index
end

-- Dissect: Add Complex Instrument Response
eurex_t7_eti_fbe_v5_0.add_complex_instrument_response.dissect = function(buffer, offset, packet, parent, size_of_add_complex_instrument_response)
  local size_of_add_complex_instrument_response = eurex_t7_eti_fbe_v5_0.add_complex_instrument_response.size(buffer, offset)
  local index = offset + size_of_add_complex_instrument_response

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.add_complex_instrument_response, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.add_complex_instrument_response.fields(buffer, offset, packet, parent, size_of_add_complex_instrument_response)
    tree.set_len(parent, size_of_add_complex_instrument_response)
    local display = eurex_t7_eti_fbe_v5_0.add_complex_instrument_response.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.add_complex_instrument_response.fields(buffer, offset, packet, parent, size_of_add_complex_instrument_response)

    return index
  end
end

-----------------------------------------------------------------------
-- Server Payload: Eurex T7 Eti message body sent by Eurex to the participant

eurex_t7_eti_fbe_v5_0.server_payload = {}

-- Dispatch: Server Payload
eurex_t7_eti_fbe_v5_0.server_payload.dispatch = {
  [10302] = eurex_t7_eti_fbe_v5_0.add_complex_instrument_response.dissect,
  [10310] = eurex_t7_eti_fbe_v5_0.add_flexible_instrument_response.dissect,
  [10032] = eurex_t7_eti_fbe_v5_0.broadcast_error_notification.dissect,
  [10119] = eurex_t7_eti_fbe_v5_0.cross_request_response.dissect,
  [10122] = eurex_t7_eti_fbe_v5_0.delete_all_order_broadcast.dissect,
  [10124] = eurex_t7_eti_fbe_v5_0.delete_all_order_nr_response.dissect,
  [10308] = eurex_t7_eti_fbe_v5_0.delete_all_order_quote_event_broadcast.dissect,
  [10121] = eurex_t7_eti_fbe_v5_0.delete_all_order_response.dissect,
  [10410] = eurex_t7_eti_fbe_v5_0.delete_all_quote_broadcast.dissect,
  [10409] = eurex_t7_eti_fbe_v5_0.delete_all_quote_response.dissect,
  [10112] = eurex_t7_eti_fbe_v5_0.delete_order_broadcast.dissect,
  [10111] = eurex_t7_eti_fbe_v5_0.delete_order_nr_response.dissect,
  [10110] = eurex_t7_eti_fbe_v5_0.delete_order_response.dissect,
  [10012] = eurex_t7_eti_fbe_v5_0.forced_logout_notification.dissect,
  [10043] = eurex_t7_eti_fbe_v5_0.forced_user_logout_notification.dissect,
  [10021] = eurex_t7_eti_fbe_v5_0.gateway_response.dissect,
  [10023] = eurex_t7_eti_fbe_v5_0.heartbeat_notification.dissect,
  [10041] = eurex_t7_eti_fbe_v5_0.inquire_enrichment_rule_id_list_response.dissect,
  [10306] = eurex_t7_eti_fbe_v5_0.inquire_mm_parameter_response.dissect,
  [10036] = eurex_t7_eti_fbe_v5_0.inquire_session_list_response.dissect,
  [10039] = eurex_t7_eti_fbe_v5_0.inquire_user_response.dissect,
  [10037] = eurex_t7_eti_fbe_v5_0.legal_notification_broadcast.dissect,
  [10001] = eurex_t7_eti_fbe_v5_0.logon_response.dissect,
  [10003] = eurex_t7_eti_fbe_v5_0.logout_response.dissect,
  [10304] = eurex_t7_eti_fbe_v5_0.mm_parameter_definition_response.dissect,
  [10406] = eurex_t7_eti_fbe_v5_0.mass_quote_response.dissect,
  [10108] = eurex_t7_eti_fbe_v5_0.modify_order_nr_response.dissect,
  [10107] = eurex_t7_eti_fbe_v5_0.modify_order_response.dissect,
  [10102] = eurex_t7_eti_fbe_v5_0.new_order_nr_response.dissect,
  [10101] = eurex_t7_eti_fbe_v5_0.new_order_response.dissect,
  [10031] = eurex_t7_eti_fbe_v5_0.news_broadcast.dissect,
  [10104] = eurex_t7_eti_fbe_v5_0.order_exec_notification.dissect,
  [10117] = eurex_t7_eti_fbe_v5_0.order_exec_report_broadcast.dissect,
  [10103] = eurex_t7_eti_fbe_v5_0.order_exec_response.dissect,
  [10042] = eurex_t7_eti_fbe_v5_0.party_action_report.dissect,
  [10034] = eurex_t7_eti_fbe_v5_0.party_entitlements_update_report.dissect,
  [10411] = eurex_t7_eti_fbe_v5_0.quote_activation_notification.dissect,
  [10404] = eurex_t7_eti_fbe_v5_0.quote_activation_response.dissect,
  [10407] = eurex_t7_eti_fbe_v5_0.quote_execution_report.dissect,
  [10402] = eurex_t7_eti_fbe_v5_0.rfq_response.dissect,
  [10010] = eurex_t7_eti_fbe_v5_0.reject.dissect,
  [10027] = eurex_t7_eti_fbe_v5_0.retransmit_me_message_response.dissect,
  [10009] = eurex_t7_eti_fbe_v5_0.retransmit_response.dissect,
  [10033] = eurex_t7_eti_fbe_v5_0.risk_notification_broadcast.dissect,
  [10030] = eurex_t7_eti_fbe_v5_0.service_availability_broadcast.dissect,
  [10005] = eurex_t7_eti_fbe_v5_0.subscribe_response.dissect,
  [10607] = eurex_t7_eti_fbe_v5_0.tes_approve_broadcast.dissect,
  [10604] = eurex_t7_eti_fbe_v5_0.tes_broadcast.dissect,
  [10606] = eurex_t7_eti_fbe_v5_0.tes_delete_broadcast.dissect,
  [10610] = eurex_t7_eti_fbe_v5_0.tes_execution_broadcast.dissect,
  [10611] = eurex_t7_eti_fbe_v5_0.tes_response.dissect,
  [10614] = eurex_t7_eti_fbe_v5_0.tes_trade_broadcast.dissect,
  [10615] = eurex_t7_eti_fbe_v5_0.tes_trading_session_status_broadcast.dissect,
  [10613] = eurex_t7_eti_fbe_v5_0.tes_upload_broadcast.dissect,
  [10501] = eurex_t7_eti_fbe_v5_0.tm_trading_session_status_broadcast.dissect,
  [10028] = eurex_t7_eti_fbe_v5_0.throttle_update_notification.dissect,
  [10500] = eurex_t7_eti_fbe_v5_0.trade_broadcast.dissect,
  [10307] = eurex_t7_eti_fbe_v5_0.trading_session_status_broadcast.dissect,
  [10007] = eurex_t7_eti_fbe_v5_0.unsubscribe_response.dissect,
  [10019] = eurex_t7_eti_fbe_v5_0.user_login_response.dissect,
  [10024] = eurex_t7_eti_fbe_v5_0.user_logout_response.dissect,
}

-- Dissect: Server Payload
eurex_t7_eti_fbe_v5_0.server_payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = eurex_t7_eti_fbe_v5_0.server_payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message Header: Eurex T7 Eti message header

eurex_t7_eti_fbe_v5_0.message_header = {}

-- Size: Message Header
eurex_t7_eti_fbe_v5_0.message_header.size =
  eurex_t7_eti_fbe_v5_0.body_len.size + 
  eurex_t7_eti_fbe_v5_0.template_id.size

-- Display: Message Header
eurex_t7_eti_fbe_v5_0.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
eurex_t7_eti_fbe_v5_0.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Body Len: int
  index, body_len = eurex_t7_eti_fbe_v5_0.body_len.dissect(buffer, index, packet, parent)

  -- Template Id: int
  index, template_id = eurex_t7_eti_fbe_v5_0.template_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
eurex_t7_eti_fbe_v5_0.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.message_header, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Server Message: Eurex T7 Eti Message sent by Eurex to the participant

eurex_t7_eti_fbe_v5_0.server_message = {}

-- Display: Server Message
eurex_t7_eti_fbe_v5_0.server_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Message
eurex_t7_eti_fbe_v5_0.server_message.fields = function(buffer, offset, packet, parent, size_of_server_message)
  local index = offset

  -- Message Header: Struct of 2 fields
  index, message_header = eurex_t7_eti_fbe_v5_0.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 2, 2):le_uint()

  -- Server Payload: Runtime Type with 61 branches
  index = eurex_t7_eti_fbe_v5_0.server_payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Server Message
eurex_t7_eti_fbe_v5_0.server_message.dissect = function(buffer, offset, packet, parent, size_of_server_message)
  local index = offset + size_of_server_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.server_message, buffer(offset, 0))
    local decoded, failure = pcall(eurex_t7_eti_fbe_v5_0.server_message.fields, bounded, offset, packet, parent, size_of_server_message)
    if not decoded then
      undecoded(failure, parent, omi_eurex_t7_eti_fbe_v5_0.experts.undecoded, "Server Message does not decode within its "..size_of_server_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_eurex_t7_eti_fbe_v5_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Message reads "..(failure - offset).." of its "..size_of_server_message.." bytes")
    end
    tree.set_len(parent, size_of_server_message)
    local display = eurex_t7_eti_fbe_v5_0.server_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(eurex_t7_eti_fbe_v5_0.server_message.fields, bounded, offset, packet, parent, size_of_server_message)
    if not decoded then
      undecoded(failure, parent, omi_eurex_t7_eti_fbe_v5_0.experts.undecoded, "Server Message does not decode within its "..size_of_server_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_eurex_t7_eti_fbe_v5_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Message reads "..(failure - offset).." of its "..size_of_server_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Message
local server_message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < eurex_t7_eti_fbe_v5_0.message_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 4):le_uint()

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-----------------------------------------------------------------------
-- Server Packet: T7 Tcp Message Block sent by Eurex to the participant

eurex_t7_eti_fbe_v5_0.server_packet = {}

-- Verify required size of Tcp packet
eurex_t7_eti_fbe_v5_0.server_packet.requiredsize = function(buffer)
  return buffer:len() >= eurex_t7_eti_fbe_v5_0.message_header.size
end

-- Dissect Server Packet
eurex_t7_eti_fbe_v5_0.server_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Server Message
  local end_of_payload = buffer:len()

  -- Server Message: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_message = server_message_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_message < 6 then
      parent:add_proto_expert_info(omi_eurex_t7_eti_fbe_v5_0.experts.body_len_too_small, "Server Message of "..size_of_server_message.." bytes ends inside its Message Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_message):tvb()
      index = eurex_t7_eti_fbe_v5_0.server_message.dissect(frame, index, packet, parent, size_of_server_message)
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
-- Request Header Comp

eurex_t7_eti_fbe_v5_0.request_header_comp = {}

-- Size: Request Header Comp
eurex_t7_eti_fbe_v5_0.request_header_comp.size =
  eurex_t7_eti_fbe_v5_0.msg_seq_num.size + 
  eurex_t7_eti_fbe_v5_0.sender_sub_id.size

-- Display: Request Header Comp
eurex_t7_eti_fbe_v5_0.request_header_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Request Header Comp
eurex_t7_eti_fbe_v5_0.request_header_comp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Seq Num: int
  index, msg_seq_num = eurex_t7_eti_fbe_v5_0.msg_seq_num.dissect(buffer, index, packet, parent)

  -- Sender Sub Id: int
  index, sender_sub_id = eurex_t7_eti_fbe_v5_0.sender_sub_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Request Header Comp
eurex_t7_eti_fbe_v5_0.request_header_comp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.request_header_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.request_header_comp.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.request_header_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.request_header_comp.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- User Logout Request

eurex_t7_eti_fbe_v5_0.user_logout_request = {}

-- Read runtime size of: User Logout Request
eurex_t7_eti_fbe_v5_0.user_logout_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: User Logout Request
eurex_t7_eti_fbe_v5_0.user_logout_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Logout Request
eurex_t7_eti_fbe_v5_0.user_logout_request.fields = function(buffer, offset, packet, parent, size_of_user_logout_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Username: int
  index, username = eurex_t7_eti_fbe_v5_0.username.dissect(buffer, index, packet, parent)

  -- Pad4: String
  if show.padding then
    index, pad4 = eurex_t7_eti_fbe_v5_0.pad4.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad4.size
  end

  return index
end

-- Dissect: User Logout Request
eurex_t7_eti_fbe_v5_0.user_logout_request.dissect = function(buffer, offset, packet, parent, size_of_user_logout_request)
  local size_of_user_logout_request = eurex_t7_eti_fbe_v5_0.user_logout_request.size(buffer, offset)
  local index = offset + size_of_user_logout_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.user_logout_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.user_logout_request.fields(buffer, offset, packet, parent, size_of_user_logout_request)
    tree.set_len(parent, size_of_user_logout_request)
    local display = eurex_t7_eti_fbe_v5_0.user_logout_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.user_logout_request.fields(buffer, offset, packet, parent, size_of_user_logout_request)

    return index
  end
end

-----------------------------------------------------------------------
-- User Login Request

eurex_t7_eti_fbe_v5_0.user_login_request = {}

-- Read runtime size of: User Login Request
eurex_t7_eti_fbe_v5_0.user_login_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: User Login Request
eurex_t7_eti_fbe_v5_0.user_login_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Login Request
eurex_t7_eti_fbe_v5_0.user_login_request.fields = function(buffer, offset, packet, parent, size_of_user_login_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Username: int
  index, username = eurex_t7_eti_fbe_v5_0.username.dissect(buffer, index, packet, parent)

  -- Password: String
  index, password = eurex_t7_eti_fbe_v5_0.password.dissect(buffer, index, packet, parent)

  -- Pad4: String
  if show.padding then
    index, pad4 = eurex_t7_eti_fbe_v5_0.pad4.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad4.size
  end

  return index
end

-- Dissect: User Login Request
eurex_t7_eti_fbe_v5_0.user_login_request.dissect = function(buffer, offset, packet, parent, size_of_user_login_request)
  local size_of_user_login_request = eurex_t7_eti_fbe_v5_0.user_login_request.size(buffer, offset)
  local index = offset + size_of_user_login_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.user_login_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.user_login_request.fields(buffer, offset, packet, parent, size_of_user_login_request)
    tree.set_len(parent, size_of_user_login_request)
    local display = eurex_t7_eti_fbe_v5_0.user_login_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.user_login_request.fields(buffer, offset, packet, parent, size_of_user_login_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Upload Tes Trade Request

eurex_t7_eti_fbe_v5_0.upload_tes_trade_request = {}

-- Read runtime size of: Upload Tes Trade Request
eurex_t7_eti_fbe_v5_0.upload_tes_trade_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Upload Tes Trade Request
eurex_t7_eti_fbe_v5_0.upload_tes_trade_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Upload Tes Trade Request
eurex_t7_eti_fbe_v5_0.upload_tes_trade_request.fields = function(buffer, offset, packet, parent, size_of_upload_tes_trade_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Last Px: PriceType
  index, last_px = eurex_t7_eti_fbe_v5_0.last_px.dissect(buffer, index, packet, parent)

  -- Trans Bkd Time: UTCTimestamp
  index, trans_bkd_time = eurex_t7_eti_fbe_v5_0.trans_bkd_time.dissect(buffer, index, packet, parent)

  -- Underlying Px: PriceType
  index, underlying_px = eurex_t7_eti_fbe_v5_0.underlying_px.dissect(buffer, index, packet, parent)

  -- Underlying Qty: PriceType
  index, underlying_qty = eurex_t7_eti_fbe_v5_0.underlying_qty.dissect(buffer, index, packet, parent)

  -- Related Close Price: floatDecimal6
  index, related_close_price = eurex_t7_eti_fbe_v5_0.related_close_price.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Underlying Settlement Date: LocalMktDate
  index, underlying_settlement_date = eurex_t7_eti_fbe_v5_0.underlying_settlement_date.dissect(buffer, index, packet, parent)

  -- Underlying Maturity Date: LocalMktDate
  index, underlying_maturity_date = eurex_t7_eti_fbe_v5_0.underlying_maturity_date.dissect(buffer, index, packet, parent)

  -- Related Trade Id: int
  index, related_trade_id = eurex_t7_eti_fbe_v5_0.related_trade_id.dissect(buffer, index, packet, parent)

  -- Related Market Segment Id: int
  index, related_market_segment_id = eurex_t7_eti_fbe_v5_0.related_market_segment_id.dissect(buffer, index, packet, parent)

  -- Related Trade Quantity: Qty
  index, related_trade_quantity = eurex_t7_eti_fbe_v5_0.related_trade_quantity.dissect(buffer, index, packet, parent)

  -- Trd Type: int
  index, trd_type = eurex_t7_eti_fbe_v5_0.trd_type.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eurex_t7_eti_fbe_v5_0.product_complex.dissect(buffer, index, packet, parent)

  -- Trade Report Type: int
  index, trade_report_type = eurex_t7_eti_fbe_v5_0.trade_report_type.dissect(buffer, index, packet, parent)

  -- Trade Publish Indicator: int
  index, trade_publish_indicator = eurex_t7_eti_fbe_v5_0.trade_publish_indicator.dissect(buffer, index, packet, parent)

  -- No Side Allocs: Counter
  index, no_side_allocs = eurex_t7_eti_fbe_v5_0.no_side_allocs.dissect(buffer, index, packet, parent)

  -- No Events: Counter
  index, no_events = eurex_t7_eti_fbe_v5_0.no_events.dissect(buffer, index, packet, parent)

  -- No Instr Attrib: Counter
  index, no_instr_attrib = eurex_t7_eti_fbe_v5_0.no_instr_attrib.dissect(buffer, index, packet, parent)

  -- No Underlying Stips: Counter
  index, no_underlying_stips = eurex_t7_eti_fbe_v5_0.no_underlying_stips.dissect(buffer, index, packet, parent)

  -- Skip Validations: int
  index, skip_validations = eurex_t7_eti_fbe_v5_0.skip_validations.dissect(buffer, index, packet, parent)

  -- Hedge Type: int
  index, hedge_type = eurex_t7_eti_fbe_v5_0.hedge_type.dissect(buffer, index, packet, parent)

  -- Party Id Settlement Location: int
  index, party_id_settlement_location = eurex_t7_eti_fbe_v5_0.party_id_settlement_location.dissect(buffer, index, packet, parent)

  -- Trade Report Id: String
  index, trade_report_id = eurex_t7_eti_fbe_v5_0.trade_report_id.dissect(buffer, index, packet, parent)

  -- Trade Report Text: String
  index, trade_report_text = eurex_t7_eti_fbe_v5_0.trade_report_text.dissect(buffer, index, packet, parent)

  -- Underlying Security Id: ISIN
  index, underlying_security_id = eurex_t7_eti_fbe_v5_0.underlying_security_id.dissect(buffer, index, packet, parent)

  -- Underlying Security Desc: String
  index, underlying_security_desc = eurex_t7_eti_fbe_v5_0.underlying_security_desc.dissect(buffer, index, packet, parent)

  -- Underlying Currency: CurrencyType
  index, underlying_currency = eurex_t7_eti_fbe_v5_0.underlying_currency.dissect(buffer, index, packet, parent)

  -- Underlying Issuer: String
  index, underlying_issuer = eurex_t7_eti_fbe_v5_0.underlying_issuer.dissect(buffer, index, packet, parent)

  -- Pad1: String
  if show.padding then
    index, pad1 = eurex_t7_eti_fbe_v5_0.pad1.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad1.size
  end

  -- Repeating: Side Alloc Ext Grp Comp
  if no_side_allocs ~= 0xFF then
    for side_alloc_ext_grp_comp_index = 1, no_side_allocs do
      index, side_alloc_ext_grp_comp = eurex_t7_eti_fbe_v5_0.side_alloc_ext_grp_comp.dissect(buffer, index, packet, parent, side_alloc_ext_grp_comp_index)
    end
  end

  -- Repeating: Instrument Event Grp Comp
  if no_events ~= 0xFF then
    for instrument_event_grp_comp_index = 1, no_events do
      index, instrument_event_grp_comp = eurex_t7_eti_fbe_v5_0.instrument_event_grp_comp.dissect(buffer, index, packet, parent, instrument_event_grp_comp_index)
    end
  end

  -- Repeating: Instrument Attribute Grp Comp
  if no_instr_attrib ~= 0xFF then
    for instrument_attribute_grp_comp_index = 1, no_instr_attrib do
      index, instrument_attribute_grp_comp = eurex_t7_eti_fbe_v5_0.instrument_attribute_grp_comp.dissect(buffer, index, packet, parent, instrument_attribute_grp_comp_index)
    end
  end

  -- Repeating: Underlying Stip Grp Comp
  if no_underlying_stips ~= 0xFF then
    for underlying_stip_grp_comp_index = 1, no_underlying_stips do
      index, underlying_stip_grp_comp = eurex_t7_eti_fbe_v5_0.underlying_stip_grp_comp.dissect(buffer, index, packet, parent, underlying_stip_grp_comp_index)
    end
  end

  return index
end

-- Dissect: Upload Tes Trade Request
eurex_t7_eti_fbe_v5_0.upload_tes_trade_request.dissect = function(buffer, offset, packet, parent, size_of_upload_tes_trade_request)
  local size_of_upload_tes_trade_request = eurex_t7_eti_fbe_v5_0.upload_tes_trade_request.size(buffer, offset)
  local index = offset + size_of_upload_tes_trade_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.upload_tes_trade_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.upload_tes_trade_request.fields(buffer, offset, packet, parent, size_of_upload_tes_trade_request)
    tree.set_len(parent, size_of_upload_tes_trade_request)
    local display = eurex_t7_eti_fbe_v5_0.upload_tes_trade_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.upload_tes_trade_request.fields(buffer, offset, packet, parent, size_of_upload_tes_trade_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Unsubscribe Request

eurex_t7_eti_fbe_v5_0.unsubscribe_request = {}

-- Read runtime size of: Unsubscribe Request
eurex_t7_eti_fbe_v5_0.unsubscribe_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Unsubscribe Request
eurex_t7_eti_fbe_v5_0.unsubscribe_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsubscribe Request
eurex_t7_eti_fbe_v5_0.unsubscribe_request.fields = function(buffer, offset, packet, parent, size_of_unsubscribe_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Ref Appl Sub Id: int
  index, ref_appl_sub_id = eurex_t7_eti_fbe_v5_0.ref_appl_sub_id.dissect(buffer, index, packet, parent)

  -- Pad4: String
  if show.padding then
    index, pad4 = eurex_t7_eti_fbe_v5_0.pad4.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad4.size
  end

  return index
end

-- Dissect: Unsubscribe Request
eurex_t7_eti_fbe_v5_0.unsubscribe_request.dissect = function(buffer, offset, packet, parent, size_of_unsubscribe_request)
  local size_of_unsubscribe_request = eurex_t7_eti_fbe_v5_0.unsubscribe_request.size(buffer, offset)
  local index = offset + size_of_unsubscribe_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.unsubscribe_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.unsubscribe_request.fields(buffer, offset, packet, parent, size_of_unsubscribe_request)
    tree.set_len(parent, size_of_unsubscribe_request)
    local display = eurex_t7_eti_fbe_v5_0.unsubscribe_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.unsubscribe_request.fields(buffer, offset, packet, parent, size_of_unsubscribe_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Subscribe Request

eurex_t7_eti_fbe_v5_0.subscribe_request = {}

-- Read runtime size of: Subscribe Request
eurex_t7_eti_fbe_v5_0.subscribe_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Subscribe Request
eurex_t7_eti_fbe_v5_0.subscribe_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Subscribe Request
eurex_t7_eti_fbe_v5_0.subscribe_request.fields = function(buffer, offset, packet, parent, size_of_subscribe_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Subscription Scope: int
  index, subscription_scope = eurex_t7_eti_fbe_v5_0.subscription_scope.dissect(buffer, index, packet, parent)

  -- Ref Appl Id: int
  index, ref_appl_id = eurex_t7_eti_fbe_v5_0.ref_appl_id.dissect(buffer, index, packet, parent)

  -- Pad3: String
  if show.padding then
    index, pad3 = eurex_t7_eti_fbe_v5_0.pad3.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad3.size
  end

  return index
end

-- Dissect: Subscribe Request
eurex_t7_eti_fbe_v5_0.subscribe_request.dissect = function(buffer, offset, packet, parent, size_of_subscribe_request)
  local size_of_subscribe_request = eurex_t7_eti_fbe_v5_0.subscribe_request.size(buffer, offset)
  local index = offset + size_of_subscribe_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.subscribe_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.subscribe_request.fields(buffer, offset, packet, parent, size_of_subscribe_request)
    tree.set_len(parent, size_of_subscribe_request)
    local display = eurex_t7_eti_fbe_v5_0.subscribe_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.subscribe_request.fields(buffer, offset, packet, parent, size_of_subscribe_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Retransmit Request

eurex_t7_eti_fbe_v5_0.retransmit_request = {}

-- Read runtime size of: Retransmit Request
eurex_t7_eti_fbe_v5_0.retransmit_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Retransmit Request
eurex_t7_eti_fbe_v5_0.retransmit_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmit Request
eurex_t7_eti_fbe_v5_0.retransmit_request.fields = function(buffer, offset, packet, parent, size_of_retransmit_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Appl Beg Seq Num: SeqNum
  index, appl_beg_seq_num = eurex_t7_eti_fbe_v5_0.appl_beg_seq_num.dissect(buffer, index, packet, parent)

  -- Appl End Seq Num: SeqNum
  index, appl_end_seq_num = eurex_t7_eti_fbe_v5_0.appl_end_seq_num.dissect(buffer, index, packet, parent)

  -- Partition Id: int
  index, partition_id = eurex_t7_eti_fbe_v5_0.partition_id.dissect(buffer, index, packet, parent)

  -- Ref Appl Id: int
  index, ref_appl_id = eurex_t7_eti_fbe_v5_0.ref_appl_id.dissect(buffer, index, packet, parent)

  -- Pad5: String
  if show.padding then
    index, pad5 = eurex_t7_eti_fbe_v5_0.pad5.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad5.size
  end

  return index
end

-- Dissect: Retransmit Request
eurex_t7_eti_fbe_v5_0.retransmit_request.dissect = function(buffer, offset, packet, parent, size_of_retransmit_request)
  local size_of_retransmit_request = eurex_t7_eti_fbe_v5_0.retransmit_request.size(buffer, offset)
  local index = offset + size_of_retransmit_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.retransmit_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.retransmit_request.fields(buffer, offset, packet, parent, size_of_retransmit_request)
    tree.set_len(parent, size_of_retransmit_request)
    local display = eurex_t7_eti_fbe_v5_0.retransmit_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.retransmit_request.fields(buffer, offset, packet, parent, size_of_retransmit_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Retransmit Me Message Request

eurex_t7_eti_fbe_v5_0.retransmit_me_message_request = {}

-- Read runtime size of: Retransmit Me Message Request
eurex_t7_eti_fbe_v5_0.retransmit_me_message_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Retransmit Me Message Request
eurex_t7_eti_fbe_v5_0.retransmit_me_message_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmit Me Message Request
eurex_t7_eti_fbe_v5_0.retransmit_me_message_request.fields = function(buffer, offset, packet, parent, size_of_retransmit_me_message_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Subscription Scope: int
  index, subscription_scope = eurex_t7_eti_fbe_v5_0.subscription_scope.dissect(buffer, index, packet, parent)

  -- Partition Id: int
  index, partition_id = eurex_t7_eti_fbe_v5_0.partition_id.dissect(buffer, index, packet, parent)

  -- Ref Appl Id: int
  index, ref_appl_id = eurex_t7_eti_fbe_v5_0.ref_appl_id.dissect(buffer, index, packet, parent)

  -- Appl Beg Msg Id: data
  index, appl_beg_msg_id = eurex_t7_eti_fbe_v5_0.appl_beg_msg_id.dissect(buffer, index, packet, parent)

  -- Appl End Msg Id: data
  index, appl_end_msg_id = eurex_t7_eti_fbe_v5_0.appl_end_msg_id.dissect(buffer, index, packet, parent)

  -- Pad1: String
  if show.padding then
    index, pad1 = eurex_t7_eti_fbe_v5_0.pad1.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad1.size
  end

  return index
end

-- Dissect: Retransmit Me Message Request
eurex_t7_eti_fbe_v5_0.retransmit_me_message_request.dissect = function(buffer, offset, packet, parent, size_of_retransmit_me_message_request)
  local size_of_retransmit_me_message_request = eurex_t7_eti_fbe_v5_0.retransmit_me_message_request.size(buffer, offset)
  local index = offset + size_of_retransmit_me_message_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.retransmit_me_message_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.retransmit_me_message_request.fields(buffer, offset, packet, parent, size_of_retransmit_me_message_request)
    tree.set_len(parent, size_of_retransmit_me_message_request)
    local display = eurex_t7_eti_fbe_v5_0.retransmit_me_message_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.retransmit_me_message_request.fields(buffer, offset, packet, parent, size_of_retransmit_me_message_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Rfq Request

eurex_t7_eti_fbe_v5_0.rfq_request = {}

-- Read runtime size of: Rfq Request
eurex_t7_eti_fbe_v5_0.rfq_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Rfq Request
eurex_t7_eti_fbe_v5_0.rfq_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Rfq Request
eurex_t7_eti_fbe_v5_0.rfq_request.fields = function(buffer, offset, packet, parent, size_of_rfq_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Compliance Id: int
  index, compliance_id = eurex_t7_eti_fbe_v5_0.compliance_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Order Qty: Qty
  index, order_qty = eurex_t7_eti_fbe_v5_0.order_qty.dissect(buffer, index, packet, parent)

  -- Side: int
  index, side = eurex_t7_eti_fbe_v5_0.side.dissect(buffer, index, packet, parent)

  -- Compliance Text: Freetext
  index, compliance_text = eurex_t7_eti_fbe_v5_0.compliance_text.dissect(buffer, index, packet, parent)

  -- Pad3: String
  if show.padding then
    index, pad3 = eurex_t7_eti_fbe_v5_0.pad3.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad3.size
  end

  return index
end

-- Dissect: Rfq Request
eurex_t7_eti_fbe_v5_0.rfq_request.dissect = function(buffer, offset, packet, parent, size_of_rfq_request)
  local size_of_rfq_request = eurex_t7_eti_fbe_v5_0.rfq_request.size(buffer, offset)
  local index = offset + size_of_rfq_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.rfq_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.rfq_request.fields(buffer, offset, packet, parent, size_of_rfq_request)
    tree.set_len(parent, size_of_rfq_request)
    local display = eurex_t7_eti_fbe_v5_0.rfq_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.rfq_request.fields(buffer, offset, packet, parent, size_of_rfq_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Quote Activation Request

eurex_t7_eti_fbe_v5_0.quote_activation_request = {}

-- Read runtime size of: Quote Activation Request
eurex_t7_eti_fbe_v5_0.quote_activation_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Quote Activation Request
eurex_t7_eti_fbe_v5_0.quote_activation_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Activation Request
eurex_t7_eti_fbe_v5_0.quote_activation_request.fields = function(buffer, offset, packet, parent, size_of_quote_activation_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Compliance Id: int
  index, compliance_id = eurex_t7_eti_fbe_v5_0.compliance_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Target Party Id Session Id: int
  index, target_party_id_session_id = eurex_t7_eti_fbe_v5_0.target_party_id_session_id.dissect(buffer, index, packet, parent)

  -- Mass Action Type: int
  index, mass_action_type = eurex_t7_eti_fbe_v5_0.mass_action_type.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eurex_t7_eti_fbe_v5_0.product_complex.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eurex_t7_eti_fbe_v5_0.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad6.size
  end

  return index
end

-- Dissect: Quote Activation Request
eurex_t7_eti_fbe_v5_0.quote_activation_request.dissect = function(buffer, offset, packet, parent, size_of_quote_activation_request)
  local size_of_quote_activation_request = eurex_t7_eti_fbe_v5_0.quote_activation_request.size(buffer, offset)
  local index = offset + size_of_quote_activation_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.quote_activation_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.quote_activation_request.fields(buffer, offset, packet, parent, size_of_quote_activation_request)
    tree.set_len(parent, size_of_quote_activation_request)
    local display = eurex_t7_eti_fbe_v5_0.quote_activation_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.quote_activation_request.fields(buffer, offset, packet, parent, size_of_quote_activation_request)

    return index
  end
end

-----------------------------------------------------------------------
-- New Order Single Short Request

eurex_t7_eti_fbe_v5_0.new_order_single_short_request = {}

-- Read runtime size of: New Order Single Short Request
eurex_t7_eti_fbe_v5_0.new_order_single_short_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: New Order Single Short Request
eurex_t7_eti_fbe_v5_0.new_order_single_short_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Single Short Request
eurex_t7_eti_fbe_v5_0.new_order_single_short_request.fields = function(buffer, offset, packet, parent, size_of_new_order_single_short_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Price: PriceType
  index, price = eurex_t7_eti_fbe_v5_0.price.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int
  index, cl_ord_id = eurex_t7_eti_fbe_v5_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Compliance Id: int
  index, compliance_id = eurex_t7_eti_fbe_v5_0.compliance_id.dissect(buffer, index, packet, parent)

  -- Order Qty: Qty
  index, order_qty = eurex_t7_eti_fbe_v5_0.order_qty.dissect(buffer, index, packet, parent)

  -- Simple Security Id: int
  index, simple_security_id = eurex_t7_eti_fbe_v5_0.simple_security_id.dissect(buffer, index, packet, parent)

  -- Match Inst Cross Id: int
  index, match_inst_cross_id = eurex_t7_eti_fbe_v5_0.match_inst_cross_id.dissect(buffer, index, packet, parent)

  -- Enrichment Rule Id: int
  index, enrichment_rule_id = eurex_t7_eti_fbe_v5_0.enrichment_rule_id.dissect(buffer, index, packet, parent)

  -- Side: int
  index, side = eurex_t7_eti_fbe_v5_0.side.dissect(buffer, index, packet, parent)

  -- Price Validity Check Type: int
  index, price_validity_check_type = eurex_t7_eti_fbe_v5_0.price_validity_check_type.dissect(buffer, index, packet, parent)

  -- Time In Force: int
  index, time_in_force = eurex_t7_eti_fbe_v5_0.time_in_force.dissect(buffer, index, packet, parent)

  -- Exec Inst: int
  index, exec_inst = eurex_t7_eti_fbe_v5_0.exec_inst.dissect(buffer, index, packet, parent)

  -- Trading Capacity: int
  index, trading_capacity = eurex_t7_eti_fbe_v5_0.trading_capacity.dissect(buffer, index, packet, parent)

  -- Pad5: String
  if show.padding then
    index, pad5 = eurex_t7_eti_fbe_v5_0.pad5.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad5.size
  end

  return index
end

-- Dissect: New Order Single Short Request
eurex_t7_eti_fbe_v5_0.new_order_single_short_request.dissect = function(buffer, offset, packet, parent, size_of_new_order_single_short_request)
  local size_of_new_order_single_short_request = eurex_t7_eti_fbe_v5_0.new_order_single_short_request.size(buffer, offset)
  local index = offset + size_of_new_order_single_short_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.new_order_single_short_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.new_order_single_short_request.fields(buffer, offset, packet, parent, size_of_new_order_single_short_request)
    tree.set_len(parent, size_of_new_order_single_short_request)
    local display = eurex_t7_eti_fbe_v5_0.new_order_single_short_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.new_order_single_short_request.fields(buffer, offset, packet, parent, size_of_new_order_single_short_request)

    return index
  end
end

-----------------------------------------------------------------------
-- New Order Single Request

eurex_t7_eti_fbe_v5_0.new_order_single_request = {}

-- Read runtime size of: New Order Single Request
eurex_t7_eti_fbe_v5_0.new_order_single_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: New Order Single Request
eurex_t7_eti_fbe_v5_0.new_order_single_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Single Request
eurex_t7_eti_fbe_v5_0.new_order_single_request.fields = function(buffer, offset, packet, parent, size_of_new_order_single_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Price: PriceType
  index, price = eurex_t7_eti_fbe_v5_0.price.dissect(buffer, index, packet, parent)

  -- Stop Px: PriceType
  index, stop_px = eurex_t7_eti_fbe_v5_0.stop_px.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int
  index, cl_ord_id = eurex_t7_eti_fbe_v5_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Compliance Id: int
  index, compliance_id = eurex_t7_eti_fbe_v5_0.compliance_id.dissect(buffer, index, packet, parent)

  -- Order Qty: Qty
  index, order_qty = eurex_t7_eti_fbe_v5_0.order_qty.dissect(buffer, index, packet, parent)

  -- Expire Date: LocalMktDate
  index, expire_date = eurex_t7_eti_fbe_v5_0.expire_date.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Simple Security Id: int
  index, simple_security_id = eurex_t7_eti_fbe_v5_0.simple_security_id.dissect(buffer, index, packet, parent)

  -- Match Inst Cross Id: int
  index, match_inst_cross_id = eurex_t7_eti_fbe_v5_0.match_inst_cross_id.dissect(buffer, index, packet, parent)

  -- Party Id Take Up Trading Firm: AlphaNumeric
  index, party_id_take_up_trading_firm = eurex_t7_eti_fbe_v5_0.party_id_take_up_trading_firm.dissect(buffer, index, packet, parent)

  -- Party Id Order Origination Firm: AlphaNumeric
  index, party_id_order_origination_firm = eurex_t7_eti_fbe_v5_0.party_id_order_origination_firm.dissect(buffer, index, packet, parent)

  -- Party Id Beneficiary: AlphaNumeric
  index, party_id_beneficiary = eurex_t7_eti_fbe_v5_0.party_id_beneficiary.dissect(buffer, index, packet, parent)

  -- Appl Seq Indicator: int
  index, appl_seq_indicator = eurex_t7_eti_fbe_v5_0.appl_seq_indicator.dissect(buffer, index, packet, parent)

  -- Side: int
  index, side = eurex_t7_eti_fbe_v5_0.side.dissect(buffer, index, packet, parent)

  -- Ord Type: int
  index, ord_type = eurex_t7_eti_fbe_v5_0.ord_type.dissect(buffer, index, packet, parent)

  -- Price Validity Check Type: int
  index, price_validity_check_type = eurex_t7_eti_fbe_v5_0.price_validity_check_type.dissect(buffer, index, packet, parent)

  -- Time In Force: int
  index, time_in_force = eurex_t7_eti_fbe_v5_0.time_in_force.dissect(buffer, index, packet, parent)

  -- Exec Inst: int
  index, exec_inst = eurex_t7_eti_fbe_v5_0.exec_inst.dissect(buffer, index, packet, parent)

  -- Trading Session Sub Id: int
  index, trading_session_sub_id = eurex_t7_eti_fbe_v5_0.trading_session_sub_id.dissect(buffer, index, packet, parent)

  -- Trading Capacity: int
  index, trading_capacity = eurex_t7_eti_fbe_v5_0.trading_capacity.dissect(buffer, index, packet, parent)

  -- Account: String
  index, account = eurex_t7_eti_fbe_v5_0.account.dissect(buffer, index, packet, parent)

  -- Party Id Position Account: String
  index, party_id_position_account = eurex_t7_eti_fbe_v5_0.party_id_position_account.dissect(buffer, index, packet, parent)

  -- Position Effect: char
  index, position_effect = eurex_t7_eti_fbe_v5_0.position_effect.dissect(buffer, index, packet, parent)

  -- Party Id Location Id: String
  index, party_id_location_id = eurex_t7_eti_fbe_v5_0.party_id_location_id.dissect(buffer, index, packet, parent)

  -- Cust Order Handling Inst: Freetext
  index, cust_order_handling_inst = eurex_t7_eti_fbe_v5_0.cust_order_handling_inst.dissect(buffer, index, packet, parent)

  -- Compliance Text: Freetext
  index, compliance_text = eurex_t7_eti_fbe_v5_0.compliance_text.dissect(buffer, index, packet, parent)

  -- Free Text 1: Freetext
  index, free_text_1 = eurex_t7_eti_fbe_v5_0.free_text_1.dissect(buffer, index, packet, parent)

  -- Free Text 2: Freetext
  index, free_text_2 = eurex_t7_eti_fbe_v5_0.free_text_2.dissect(buffer, index, packet, parent)

  -- Free Text 3: Freetext
  index, free_text_3 = eurex_t7_eti_fbe_v5_0.free_text_3.dissect(buffer, index, packet, parent)

  -- Pad1: String
  if show.padding then
    index, pad1 = eurex_t7_eti_fbe_v5_0.pad1.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad1.size
  end

  return index
end

-- Dissect: New Order Single Request
eurex_t7_eti_fbe_v5_0.new_order_single_request.dissect = function(buffer, offset, packet, parent, size_of_new_order_single_request)
  local size_of_new_order_single_request = eurex_t7_eti_fbe_v5_0.new_order_single_request.size(buffer, offset)
  local index = offset + size_of_new_order_single_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.new_order_single_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.new_order_single_request.fields(buffer, offset, packet, parent, size_of_new_order_single_request)
    tree.set_len(parent, size_of_new_order_single_request)
    local display = eurex_t7_eti_fbe_v5_0.new_order_single_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.new_order_single_request.fields(buffer, offset, packet, parent, size_of_new_order_single_request)

    return index
  end
end

-----------------------------------------------------------------------
-- New Order Complex Request

eurex_t7_eti_fbe_v5_0.new_order_complex_request = {}

-- Read runtime size of: New Order Complex Request
eurex_t7_eti_fbe_v5_0.new_order_complex_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: New Order Complex Request
eurex_t7_eti_fbe_v5_0.new_order_complex_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Complex Request
eurex_t7_eti_fbe_v5_0.new_order_complex_request.fields = function(buffer, offset, packet, parent, size_of_new_order_complex_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int
  index, cl_ord_id = eurex_t7_eti_fbe_v5_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Price: PriceType
  index, price = eurex_t7_eti_fbe_v5_0.price.dissect(buffer, index, packet, parent)

  -- Compliance Id: int
  index, compliance_id = eurex_t7_eti_fbe_v5_0.compliance_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Order Qty: Qty
  index, order_qty = eurex_t7_eti_fbe_v5_0.order_qty.dissect(buffer, index, packet, parent)

  -- Expire Date: LocalMktDate
  index, expire_date = eurex_t7_eti_fbe_v5_0.expire_date.dissect(buffer, index, packet, parent)

  -- Match Inst Cross Id: int
  index, match_inst_cross_id = eurex_t7_eti_fbe_v5_0.match_inst_cross_id.dissect(buffer, index, packet, parent)

  -- Party Id Take Up Trading Firm: AlphaNumeric
  index, party_id_take_up_trading_firm = eurex_t7_eti_fbe_v5_0.party_id_take_up_trading_firm.dissect(buffer, index, packet, parent)

  -- Party Id Order Origination Firm: AlphaNumeric
  index, party_id_order_origination_firm = eurex_t7_eti_fbe_v5_0.party_id_order_origination_firm.dissect(buffer, index, packet, parent)

  -- Party Id Beneficiary: AlphaNumeric
  index, party_id_beneficiary = eurex_t7_eti_fbe_v5_0.party_id_beneficiary.dissect(buffer, index, packet, parent)

  -- Appl Seq Indicator: int
  index, appl_seq_indicator = eurex_t7_eti_fbe_v5_0.appl_seq_indicator.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eurex_t7_eti_fbe_v5_0.product_complex.dissect(buffer, index, packet, parent)

  -- Side: int
  index, side = eurex_t7_eti_fbe_v5_0.side.dissect(buffer, index, packet, parent)

  -- Ord Type: int
  index, ord_type = eurex_t7_eti_fbe_v5_0.ord_type.dissect(buffer, index, packet, parent)

  -- Price Validity Check Type: int
  index, price_validity_check_type = eurex_t7_eti_fbe_v5_0.price_validity_check_type.dissect(buffer, index, packet, parent)

  -- Exec Inst: int
  index, exec_inst = eurex_t7_eti_fbe_v5_0.exec_inst.dissect(buffer, index, packet, parent)

  -- Time In Force: int
  index, time_in_force = eurex_t7_eti_fbe_v5_0.time_in_force.dissect(buffer, index, packet, parent)

  -- Trading Capacity: int
  index, trading_capacity = eurex_t7_eti_fbe_v5_0.trading_capacity.dissect(buffer, index, packet, parent)

  -- Party Id Location Id: String
  index, party_id_location_id = eurex_t7_eti_fbe_v5_0.party_id_location_id.dissect(buffer, index, packet, parent)

  -- Compliance Text: Freetext
  index, compliance_text = eurex_t7_eti_fbe_v5_0.compliance_text.dissect(buffer, index, packet, parent)

  -- Cust Order Handling Inst: Freetext
  index, cust_order_handling_inst = eurex_t7_eti_fbe_v5_0.cust_order_handling_inst.dissect(buffer, index, packet, parent)

  -- Party Id Position Account: String
  index, party_id_position_account = eurex_t7_eti_fbe_v5_0.party_id_position_account.dissect(buffer, index, packet, parent)

  -- Free Text 1: Freetext
  index, free_text_1 = eurex_t7_eti_fbe_v5_0.free_text_1.dissect(buffer, index, packet, parent)

  -- Free Text 2: Freetext
  index, free_text_2 = eurex_t7_eti_fbe_v5_0.free_text_2.dissect(buffer, index, packet, parent)

  -- Free Text 3: Freetext
  index, free_text_3 = eurex_t7_eti_fbe_v5_0.free_text_3.dissect(buffer, index, packet, parent)

  -- No Legs: Counter
  index, no_legs = eurex_t7_eti_fbe_v5_0.no_legs.dissect(buffer, index, packet, parent)

  -- Pad7: String
  if show.padding then
    index, pad7 = eurex_t7_eti_fbe_v5_0.pad7.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad7.size
  end

  -- Repeating: Leg Ord Grp Comp
  if no_legs ~= 0xFF then
    for leg_ord_grp_comp_index = 1, no_legs do
      index, leg_ord_grp_comp = eurex_t7_eti_fbe_v5_0.leg_ord_grp_comp.dissect(buffer, index, packet, parent, leg_ord_grp_comp_index)
    end
  end

  return index
end

-- Dissect: New Order Complex Request
eurex_t7_eti_fbe_v5_0.new_order_complex_request.dissect = function(buffer, offset, packet, parent, size_of_new_order_complex_request)
  local size_of_new_order_complex_request = eurex_t7_eti_fbe_v5_0.new_order_complex_request.size(buffer, offset)
  local index = offset + size_of_new_order_complex_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.new_order_complex_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.new_order_complex_request.fields(buffer, offset, packet, parent, size_of_new_order_complex_request)
    tree.set_len(parent, size_of_new_order_complex_request)
    local display = eurex_t7_eti_fbe_v5_0.new_order_complex_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.new_order_complex_request.fields(buffer, offset, packet, parent, size_of_new_order_complex_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Side Alloc Grp Comp

eurex_t7_eti_fbe_v5_0.side_alloc_grp_comp = {}

-- Size: Side Alloc Grp Comp
eurex_t7_eti_fbe_v5_0.side_alloc_grp_comp.size =
  eurex_t7_eti_fbe_v5_0.individual_alloc_id.size + 
  eurex_t7_eti_fbe_v5_0.alloc_qty.size + 
  eurex_t7_eti_fbe_v5_0.side.size + 
  eurex_t7_eti_fbe_v5_0.party_executing_firm.size + 
  eurex_t7_eti_fbe_v5_0.party_executing_trader.size + 
  eurex_t7_eti_fbe_v5_0.pad4.size

-- Display: Side Alloc Grp Comp
eurex_t7_eti_fbe_v5_0.side_alloc_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Side Alloc Grp Comp
eurex_t7_eti_fbe_v5_0.side_alloc_grp_comp.fields = function(buffer, offset, packet, parent, side_alloc_grp_comp_index)
  local index = offset

  -- Implicit Side Alloc Grp Comp Index
  if side_alloc_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.side_alloc_grp_comp_index, side_alloc_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Individual Alloc Id: int
  index, individual_alloc_id = eurex_t7_eti_fbe_v5_0.individual_alloc_id.dissect(buffer, index, packet, parent)

  -- Alloc Qty: Qty
  index, alloc_qty = eurex_t7_eti_fbe_v5_0.alloc_qty.dissect(buffer, index, packet, parent)

  -- Side: int
  index, side = eurex_t7_eti_fbe_v5_0.side.dissect(buffer, index, packet, parent)

  -- Party Executing Firm: AlphaNumeric
  index, party_executing_firm = eurex_t7_eti_fbe_v5_0.party_executing_firm.dissect(buffer, index, packet, parent)

  -- Party Executing Trader: AlphaNumeric
  index, party_executing_trader = eurex_t7_eti_fbe_v5_0.party_executing_trader.dissect(buffer, index, packet, parent)

  -- Pad4: String
  if show.padding then
    index, pad4 = eurex_t7_eti_fbe_v5_0.pad4.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad4.size
  end

  return index
end

-- Dissect: Side Alloc Grp Comp
eurex_t7_eti_fbe_v5_0.side_alloc_grp_comp.dissect = function(buffer, offset, packet, parent, side_alloc_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.side_alloc_grp_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.side_alloc_grp_comp.fields(buffer, offset, packet, parent, side_alloc_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.side_alloc_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.side_alloc_grp_comp.fields(buffer, offset, packet, parent, side_alloc_grp_comp_index)
  end
end

-----------------------------------------------------------------------
-- Modify Tes Trade Request

eurex_t7_eti_fbe_v5_0.modify_tes_trade_request = {}

-- Read runtime size of: Modify Tes Trade Request
eurex_t7_eti_fbe_v5_0.modify_tes_trade_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Modify Tes Trade Request
eurex_t7_eti_fbe_v5_0.modify_tes_trade_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Tes Trade Request
eurex_t7_eti_fbe_v5_0.modify_tes_trade_request.fields = function(buffer, offset, packet, parent, size_of_modify_tes_trade_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Last Px: PriceType
  index, last_px = eurex_t7_eti_fbe_v5_0.last_px.dissect(buffer, index, packet, parent)

  -- Trans Bkd Time: UTCTimestamp
  index, trans_bkd_time = eurex_t7_eti_fbe_v5_0.trans_bkd_time.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Package Id: int
  index, package_id = eurex_t7_eti_fbe_v5_0.package_id.dissect(buffer, index, packet, parent)

  -- Tes Exec Id: int
  index, tes_exec_id = eurex_t7_eti_fbe_v5_0.tes_exec_id.dissect(buffer, index, packet, parent)

  -- Related Market Segment Id: int
  index, related_market_segment_id = eurex_t7_eti_fbe_v5_0.related_market_segment_id.dissect(buffer, index, packet, parent)

  -- Trd Type: int
  index, trd_type = eurex_t7_eti_fbe_v5_0.trd_type.dissect(buffer, index, packet, parent)

  -- Trade Report Type: int
  index, trade_report_type = eurex_t7_eti_fbe_v5_0.trade_report_type.dissect(buffer, index, packet, parent)

  -- Trade Publish Indicator: int
  index, trade_publish_indicator = eurex_t7_eti_fbe_v5_0.trade_publish_indicator.dissect(buffer, index, packet, parent)

  -- No Side Allocs: Counter
  index, no_side_allocs = eurex_t7_eti_fbe_v5_0.no_side_allocs.dissect(buffer, index, packet, parent)

  -- Trade Report Text: String
  index, trade_report_text = eurex_t7_eti_fbe_v5_0.trade_report_text.dissect(buffer, index, packet, parent)

  -- Trade Report Id: String
  index, trade_report_id = eurex_t7_eti_fbe_v5_0.trade_report_id.dissect(buffer, index, packet, parent)

  -- Pad3: String
  if show.padding then
    index, pad3 = eurex_t7_eti_fbe_v5_0.pad3.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad3.size
  end

  -- Repeating: Side Alloc Grp Comp
  if no_side_allocs ~= 0xFF then
    for side_alloc_grp_comp_index = 1, no_side_allocs do
      index, side_alloc_grp_comp = eurex_t7_eti_fbe_v5_0.side_alloc_grp_comp.dissect(buffer, index, packet, parent, side_alloc_grp_comp_index)
    end
  end

  return index
end

-- Dissect: Modify Tes Trade Request
eurex_t7_eti_fbe_v5_0.modify_tes_trade_request.dissect = function(buffer, offset, packet, parent, size_of_modify_tes_trade_request)
  local size_of_modify_tes_trade_request = eurex_t7_eti_fbe_v5_0.modify_tes_trade_request.size(buffer, offset)
  local index = offset + size_of_modify_tes_trade_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.modify_tes_trade_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.modify_tes_trade_request.fields(buffer, offset, packet, parent, size_of_modify_tes_trade_request)
    tree.set_len(parent, size_of_modify_tes_trade_request)
    local display = eurex_t7_eti_fbe_v5_0.modify_tes_trade_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.modify_tes_trade_request.fields(buffer, offset, packet, parent, size_of_modify_tes_trade_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Modify Order Single Short Request

eurex_t7_eti_fbe_v5_0.modify_order_single_short_request = {}

-- Read runtime size of: Modify Order Single Short Request
eurex_t7_eti_fbe_v5_0.modify_order_single_short_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Modify Order Single Short Request
eurex_t7_eti_fbe_v5_0.modify_order_single_short_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Single Short Request
eurex_t7_eti_fbe_v5_0.modify_order_single_short_request.fields = function(buffer, offset, packet, parent, size_of_modify_order_single_short_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int
  index, cl_ord_id = eurex_t7_eti_fbe_v5_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: int
  index, orig_cl_ord_id = eurex_t7_eti_fbe_v5_0.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Price: PriceType
  index, price = eurex_t7_eti_fbe_v5_0.price.dissect(buffer, index, packet, parent)

  -- Compliance Id: int
  index, compliance_id = eurex_t7_eti_fbe_v5_0.compliance_id.dissect(buffer, index, packet, parent)

  -- Order Qty: Qty
  index, order_qty = eurex_t7_eti_fbe_v5_0.order_qty.dissect(buffer, index, packet, parent)

  -- Simple Security Id: int
  index, simple_security_id = eurex_t7_eti_fbe_v5_0.simple_security_id.dissect(buffer, index, packet, parent)

  -- Match Inst Cross Id: int
  index, match_inst_cross_id = eurex_t7_eti_fbe_v5_0.match_inst_cross_id.dissect(buffer, index, packet, parent)

  -- Enrichment Rule Id: int
  index, enrichment_rule_id = eurex_t7_eti_fbe_v5_0.enrichment_rule_id.dissect(buffer, index, packet, parent)

  -- Side: int
  index, side = eurex_t7_eti_fbe_v5_0.side.dissect(buffer, index, packet, parent)

  -- Price Validity Check Type: int
  index, price_validity_check_type = eurex_t7_eti_fbe_v5_0.price_validity_check_type.dissect(buffer, index, packet, parent)

  -- Time In Force: int
  index, time_in_force = eurex_t7_eti_fbe_v5_0.time_in_force.dissect(buffer, index, packet, parent)

  -- Exec Inst: int
  index, exec_inst = eurex_t7_eti_fbe_v5_0.exec_inst.dissect(buffer, index, packet, parent)

  -- Trading Capacity: int
  index, trading_capacity = eurex_t7_eti_fbe_v5_0.trading_capacity.dissect(buffer, index, packet, parent)

  -- Pad5: String
  if show.padding then
    index, pad5 = eurex_t7_eti_fbe_v5_0.pad5.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad5.size
  end

  return index
end

-- Dissect: Modify Order Single Short Request
eurex_t7_eti_fbe_v5_0.modify_order_single_short_request.dissect = function(buffer, offset, packet, parent, size_of_modify_order_single_short_request)
  local size_of_modify_order_single_short_request = eurex_t7_eti_fbe_v5_0.modify_order_single_short_request.size(buffer, offset)
  local index = offset + size_of_modify_order_single_short_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.modify_order_single_short_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.modify_order_single_short_request.fields(buffer, offset, packet, parent, size_of_modify_order_single_short_request)
    tree.set_len(parent, size_of_modify_order_single_short_request)
    local display = eurex_t7_eti_fbe_v5_0.modify_order_single_short_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.modify_order_single_short_request.fields(buffer, offset, packet, parent, size_of_modify_order_single_short_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Modify Order Single Request

eurex_t7_eti_fbe_v5_0.modify_order_single_request = {}

-- Read runtime size of: Modify Order Single Request
eurex_t7_eti_fbe_v5_0.modify_order_single_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Modify Order Single Request
eurex_t7_eti_fbe_v5_0.modify_order_single_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Single Request
eurex_t7_eti_fbe_v5_0.modify_order_single_request.fields = function(buffer, offset, packet, parent, size_of_modify_order_single_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Order Id: int
  index, order_id = eurex_t7_eti_fbe_v5_0.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int
  index, cl_ord_id = eurex_t7_eti_fbe_v5_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: int
  index, orig_cl_ord_id = eurex_t7_eti_fbe_v5_0.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Price: PriceType
  index, price = eurex_t7_eti_fbe_v5_0.price.dissect(buffer, index, packet, parent)

  -- Stop Px: PriceType
  index, stop_px = eurex_t7_eti_fbe_v5_0.stop_px.dissect(buffer, index, packet, parent)

  -- Compliance Id: int
  index, compliance_id = eurex_t7_eti_fbe_v5_0.compliance_id.dissect(buffer, index, packet, parent)

  -- Order Qty: Qty
  index, order_qty = eurex_t7_eti_fbe_v5_0.order_qty.dissect(buffer, index, packet, parent)

  -- Expire Date: LocalMktDate
  index, expire_date = eurex_t7_eti_fbe_v5_0.expire_date.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Simple Security Id: int
  index, simple_security_id = eurex_t7_eti_fbe_v5_0.simple_security_id.dissect(buffer, index, packet, parent)

  -- Match Inst Cross Id: int
  index, match_inst_cross_id = eurex_t7_eti_fbe_v5_0.match_inst_cross_id.dissect(buffer, index, packet, parent)

  -- Target Party Id Session Id: int
  index, target_party_id_session_id = eurex_t7_eti_fbe_v5_0.target_party_id_session_id.dissect(buffer, index, packet, parent)

  -- Party Id Take Up Trading Firm: AlphaNumeric
  index, party_id_take_up_trading_firm = eurex_t7_eti_fbe_v5_0.party_id_take_up_trading_firm.dissect(buffer, index, packet, parent)

  -- Party Id Order Origination Firm: AlphaNumeric
  index, party_id_order_origination_firm = eurex_t7_eti_fbe_v5_0.party_id_order_origination_firm.dissect(buffer, index, packet, parent)

  -- Party Id Beneficiary: AlphaNumeric
  index, party_id_beneficiary = eurex_t7_eti_fbe_v5_0.party_id_beneficiary.dissect(buffer, index, packet, parent)

  -- Appl Seq Indicator: int
  index, appl_seq_indicator = eurex_t7_eti_fbe_v5_0.appl_seq_indicator.dissect(buffer, index, packet, parent)

  -- Side: int
  index, side = eurex_t7_eti_fbe_v5_0.side.dissect(buffer, index, packet, parent)

  -- Ord Type: int
  index, ord_type = eurex_t7_eti_fbe_v5_0.ord_type.dissect(buffer, index, packet, parent)

  -- Price Validity Check Type: int
  index, price_validity_check_type = eurex_t7_eti_fbe_v5_0.price_validity_check_type.dissect(buffer, index, packet, parent)

  -- Time In Force: int
  index, time_in_force = eurex_t7_eti_fbe_v5_0.time_in_force.dissect(buffer, index, packet, parent)

  -- Exec Inst: int
  index, exec_inst = eurex_t7_eti_fbe_v5_0.exec_inst.dissect(buffer, index, packet, parent)

  -- Trading Session Sub Id: int
  index, trading_session_sub_id = eurex_t7_eti_fbe_v5_0.trading_session_sub_id.dissect(buffer, index, packet, parent)

  -- Trading Capacity: int
  index, trading_capacity = eurex_t7_eti_fbe_v5_0.trading_capacity.dissect(buffer, index, packet, parent)

  -- Account: String
  index, account = eurex_t7_eti_fbe_v5_0.account.dissect(buffer, index, packet, parent)

  -- Party Id Position Account: String
  index, party_id_position_account = eurex_t7_eti_fbe_v5_0.party_id_position_account.dissect(buffer, index, packet, parent)

  -- Position Effect: char
  index, position_effect = eurex_t7_eti_fbe_v5_0.position_effect.dissect(buffer, index, packet, parent)

  -- Ownership Indicator: int
  index, ownership_indicator = eurex_t7_eti_fbe_v5_0.ownership_indicator.dissect(buffer, index, packet, parent)

  -- Party Id Location Id: String
  index, party_id_location_id = eurex_t7_eti_fbe_v5_0.party_id_location_id.dissect(buffer, index, packet, parent)

  -- Cust Order Handling Inst: Freetext
  index, cust_order_handling_inst = eurex_t7_eti_fbe_v5_0.cust_order_handling_inst.dissect(buffer, index, packet, parent)

  -- Compliance Text: Freetext
  index, compliance_text = eurex_t7_eti_fbe_v5_0.compliance_text.dissect(buffer, index, packet, parent)

  -- Free Text 1: Freetext
  index, free_text_1 = eurex_t7_eti_fbe_v5_0.free_text_1.dissect(buffer, index, packet, parent)

  -- Free Text 2: Freetext
  index, free_text_2 = eurex_t7_eti_fbe_v5_0.free_text_2.dissect(buffer, index, packet, parent)

  -- Free Text 3: Freetext
  index, free_text_3 = eurex_t7_eti_fbe_v5_0.free_text_3.dissect(buffer, index, packet, parent)

  -- Pad4: String
  if show.padding then
    index, pad4 = eurex_t7_eti_fbe_v5_0.pad4.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad4.size
  end

  return index
end

-- Dissect: Modify Order Single Request
eurex_t7_eti_fbe_v5_0.modify_order_single_request.dissect = function(buffer, offset, packet, parent, size_of_modify_order_single_request)
  local size_of_modify_order_single_request = eurex_t7_eti_fbe_v5_0.modify_order_single_request.size(buffer, offset)
  local index = offset + size_of_modify_order_single_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.modify_order_single_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.modify_order_single_request.fields(buffer, offset, packet, parent, size_of_modify_order_single_request)
    tree.set_len(parent, size_of_modify_order_single_request)
    local display = eurex_t7_eti_fbe_v5_0.modify_order_single_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.modify_order_single_request.fields(buffer, offset, packet, parent, size_of_modify_order_single_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Modify Order Complex Request

eurex_t7_eti_fbe_v5_0.modify_order_complex_request = {}

-- Read runtime size of: Modify Order Complex Request
eurex_t7_eti_fbe_v5_0.modify_order_complex_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Modify Order Complex Request
eurex_t7_eti_fbe_v5_0.modify_order_complex_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Complex Request
eurex_t7_eti_fbe_v5_0.modify_order_complex_request.fields = function(buffer, offset, packet, parent, size_of_modify_order_complex_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Order Id: int
  index, order_id = eurex_t7_eti_fbe_v5_0.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int
  index, cl_ord_id = eurex_t7_eti_fbe_v5_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: int
  index, orig_cl_ord_id = eurex_t7_eti_fbe_v5_0.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Price: PriceType
  index, price = eurex_t7_eti_fbe_v5_0.price.dissect(buffer, index, packet, parent)

  -- Compliance Id: int
  index, compliance_id = eurex_t7_eti_fbe_v5_0.compliance_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Order Qty: Qty
  index, order_qty = eurex_t7_eti_fbe_v5_0.order_qty.dissect(buffer, index, packet, parent)

  -- Expire Date: LocalMktDate
  index, expire_date = eurex_t7_eti_fbe_v5_0.expire_date.dissect(buffer, index, packet, parent)

  -- Match Inst Cross Id: int
  index, match_inst_cross_id = eurex_t7_eti_fbe_v5_0.match_inst_cross_id.dissect(buffer, index, packet, parent)

  -- Target Party Id Session Id: int
  index, target_party_id_session_id = eurex_t7_eti_fbe_v5_0.target_party_id_session_id.dissect(buffer, index, packet, parent)

  -- Party Id Take Up Trading Firm: AlphaNumeric
  index, party_id_take_up_trading_firm = eurex_t7_eti_fbe_v5_0.party_id_take_up_trading_firm.dissect(buffer, index, packet, parent)

  -- Party Id Order Origination Firm: AlphaNumeric
  index, party_id_order_origination_firm = eurex_t7_eti_fbe_v5_0.party_id_order_origination_firm.dissect(buffer, index, packet, parent)

  -- Party Id Beneficiary: AlphaNumeric
  index, party_id_beneficiary = eurex_t7_eti_fbe_v5_0.party_id_beneficiary.dissect(buffer, index, packet, parent)

  -- Appl Seq Indicator: int
  index, appl_seq_indicator = eurex_t7_eti_fbe_v5_0.appl_seq_indicator.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eurex_t7_eti_fbe_v5_0.product_complex.dissect(buffer, index, packet, parent)

  -- Side: int
  index, side = eurex_t7_eti_fbe_v5_0.side.dissect(buffer, index, packet, parent)

  -- Ord Type: int
  index, ord_type = eurex_t7_eti_fbe_v5_0.ord_type.dissect(buffer, index, packet, parent)

  -- Price Validity Check Type: int
  index, price_validity_check_type = eurex_t7_eti_fbe_v5_0.price_validity_check_type.dissect(buffer, index, packet, parent)

  -- Exec Inst: int
  index, exec_inst = eurex_t7_eti_fbe_v5_0.exec_inst.dissect(buffer, index, packet, parent)

  -- Time In Force: int
  index, time_in_force = eurex_t7_eti_fbe_v5_0.time_in_force.dissect(buffer, index, packet, parent)

  -- Trading Capacity: int
  index, trading_capacity = eurex_t7_eti_fbe_v5_0.trading_capacity.dissect(buffer, index, packet, parent)

  -- Ownership Indicator: int
  index, ownership_indicator = eurex_t7_eti_fbe_v5_0.ownership_indicator.dissect(buffer, index, packet, parent)

  -- Party Id Location Id: String
  index, party_id_location_id = eurex_t7_eti_fbe_v5_0.party_id_location_id.dissect(buffer, index, packet, parent)

  -- Cust Order Handling Inst: Freetext
  index, cust_order_handling_inst = eurex_t7_eti_fbe_v5_0.cust_order_handling_inst.dissect(buffer, index, packet, parent)

  -- Compliance Text: Freetext
  index, compliance_text = eurex_t7_eti_fbe_v5_0.compliance_text.dissect(buffer, index, packet, parent)

  -- Party Id Position Account: String
  index, party_id_position_account = eurex_t7_eti_fbe_v5_0.party_id_position_account.dissect(buffer, index, packet, parent)

  -- Free Text 1: Freetext
  index, free_text_1 = eurex_t7_eti_fbe_v5_0.free_text_1.dissect(buffer, index, packet, parent)

  -- Free Text 2: Freetext
  index, free_text_2 = eurex_t7_eti_fbe_v5_0.free_text_2.dissect(buffer, index, packet, parent)

  -- Free Text 3: Freetext
  index, free_text_3 = eurex_t7_eti_fbe_v5_0.free_text_3.dissect(buffer, index, packet, parent)

  -- No Legs: Counter
  index, no_legs = eurex_t7_eti_fbe_v5_0.no_legs.dissect(buffer, index, packet, parent)

  -- Pad2v2: String
  if show.padding then
    index, pad2v2 = eurex_t7_eti_fbe_v5_0.pad2v2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2v2.size
  end

  -- Repeating: Leg Ord Grp Comp
  if no_legs ~= 0xFF then
    for leg_ord_grp_comp_index = 1, no_legs do
      index, leg_ord_grp_comp = eurex_t7_eti_fbe_v5_0.leg_ord_grp_comp.dissect(buffer, index, packet, parent, leg_ord_grp_comp_index)
    end
  end

  return index
end

-- Dissect: Modify Order Complex Request
eurex_t7_eti_fbe_v5_0.modify_order_complex_request.dissect = function(buffer, offset, packet, parent, size_of_modify_order_complex_request)
  local size_of_modify_order_complex_request = eurex_t7_eti_fbe_v5_0.modify_order_complex_request.size(buffer, offset)
  local index = offset + size_of_modify_order_complex_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.modify_order_complex_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.modify_order_complex_request.fields(buffer, offset, packet, parent, size_of_modify_order_complex_request)
    tree.set_len(parent, size_of_modify_order_complex_request)
    local display = eurex_t7_eti_fbe_v5_0.modify_order_complex_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.modify_order_complex_request.fields(buffer, offset, packet, parent, size_of_modify_order_complex_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Quote Entry Grp Comp

eurex_t7_eti_fbe_v5_0.quote_entry_grp_comp = {}

-- Size: Quote Entry Grp Comp
eurex_t7_eti_fbe_v5_0.quote_entry_grp_comp.size =
  eurex_t7_eti_fbe_v5_0.security_id.size + 
  eurex_t7_eti_fbe_v5_0.bid_px.size + 
  eurex_t7_eti_fbe_v5_0.offer_px.size + 
  eurex_t7_eti_fbe_v5_0.bid_size.size + 
  eurex_t7_eti_fbe_v5_0.offer_size.size

-- Display: Quote Entry Grp Comp
eurex_t7_eti_fbe_v5_0.quote_entry_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Entry Grp Comp
eurex_t7_eti_fbe_v5_0.quote_entry_grp_comp.fields = function(buffer, offset, packet, parent, quote_entry_grp_comp_index)
  local index = offset

  -- Implicit Quote Entry Grp Comp Index
  if quote_entry_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.quote_entry_grp_comp_index, quote_entry_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Bid Px: PriceType
  index, bid_px = eurex_t7_eti_fbe_v5_0.bid_px.dissect(buffer, index, packet, parent)

  -- Offer Px: PriceType
  index, offer_px = eurex_t7_eti_fbe_v5_0.offer_px.dissect(buffer, index, packet, parent)

  -- Bid Size: Qty
  index, bid_size = eurex_t7_eti_fbe_v5_0.bid_size.dissect(buffer, index, packet, parent)

  -- Offer Size: Qty
  index, offer_size = eurex_t7_eti_fbe_v5_0.offer_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Entry Grp Comp
eurex_t7_eti_fbe_v5_0.quote_entry_grp_comp.dissect = function(buffer, offset, packet, parent, quote_entry_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.quote_entry_grp_comp, buffer(offset, 0))
    local index = eurex_t7_eti_fbe_v5_0.quote_entry_grp_comp.fields(buffer, offset, packet, parent, quote_entry_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eurex_t7_eti_fbe_v5_0.quote_entry_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eurex_t7_eti_fbe_v5_0.quote_entry_grp_comp.fields(buffer, offset, packet, parent, quote_entry_grp_comp_index)
  end
end

-----------------------------------------------------------------------
-- Mass Quote Request

eurex_t7_eti_fbe_v5_0.mass_quote_request = {}

-- Read runtime size of: Mass Quote Request
eurex_t7_eti_fbe_v5_0.mass_quote_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Mass Quote Request
eurex_t7_eti_fbe_v5_0.mass_quote_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Quote Request
eurex_t7_eti_fbe_v5_0.mass_quote_request.fields = function(buffer, offset, packet, parent, size_of_mass_quote_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Quote Id: int
  index, quote_id = eurex_t7_eti_fbe_v5_0.quote_id.dissect(buffer, index, packet, parent)

  -- Compliance Id: int
  index, compliance_id = eurex_t7_eti_fbe_v5_0.compliance_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Match Inst Cross Id: int
  index, match_inst_cross_id = eurex_t7_eti_fbe_v5_0.match_inst_cross_id.dissect(buffer, index, packet, parent)

  -- Enrichment Rule Id: int
  index, enrichment_rule_id = eurex_t7_eti_fbe_v5_0.enrichment_rule_id.dissect(buffer, index, packet, parent)

  -- Price Validity Check Type: int
  index, price_validity_check_type = eurex_t7_eti_fbe_v5_0.price_validity_check_type.dissect(buffer, index, packet, parent)

  -- Quote Size Type: int
  index, quote_size_type = eurex_t7_eti_fbe_v5_0.quote_size_type.dissect(buffer, index, packet, parent)

  -- No Quote Entries: Counter
  index, no_quote_entries = eurex_t7_eti_fbe_v5_0.no_quote_entries.dissect(buffer, index, packet, parent)

  -- Pad3: String
  if show.padding then
    index, pad3 = eurex_t7_eti_fbe_v5_0.pad3.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad3.size
  end

  -- Repeating: Quote Entry Grp Comp
  if no_quote_entries ~= 0xFF then
    for quote_entry_grp_comp_index = 1, no_quote_entries do
      index, quote_entry_grp_comp = eurex_t7_eti_fbe_v5_0.quote_entry_grp_comp.dissect(buffer, index, packet, parent, quote_entry_grp_comp_index)
    end
  end

  return index
end

-- Dissect: Mass Quote Request
eurex_t7_eti_fbe_v5_0.mass_quote_request.dissect = function(buffer, offset, packet, parent, size_of_mass_quote_request)
  local size_of_mass_quote_request = eurex_t7_eti_fbe_v5_0.mass_quote_request.size(buffer, offset)
  local index = offset + size_of_mass_quote_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.mass_quote_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.mass_quote_request.fields(buffer, offset, packet, parent, size_of_mass_quote_request)
    tree.set_len(parent, size_of_mass_quote_request)
    local display = eurex_t7_eti_fbe_v5_0.mass_quote_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.mass_quote_request.fields(buffer, offset, packet, parent, size_of_mass_quote_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Mm Parameter Definition Request

eurex_t7_eti_fbe_v5_0.mm_parameter_definition_request = {}

-- Read runtime size of: Mm Parameter Definition Request
eurex_t7_eti_fbe_v5_0.mm_parameter_definition_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Mm Parameter Definition Request
eurex_t7_eti_fbe_v5_0.mm_parameter_definition_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mm Parameter Definition Request
eurex_t7_eti_fbe_v5_0.mm_parameter_definition_request.fields = function(buffer, offset, packet, parent, size_of_mm_parameter_definition_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Exposure Duration: int
  index, exposure_duration = eurex_t7_eti_fbe_v5_0.exposure_duration.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Target Party Id Session Id: int
  index, target_party_id_session_id = eurex_t7_eti_fbe_v5_0.target_party_id_session_id.dissect(buffer, index, packet, parent)

  -- Cum Qty: Qty
  index, cum_qty = eurex_t7_eti_fbe_v5_0.cum_qty.dissect(buffer, index, packet, parent)

  -- Pct Count: int
  index, pct_count = eurex_t7_eti_fbe_v5_0.pct_count.dissect(buffer, index, packet, parent)

  -- Delta: int
  index, delta = eurex_t7_eti_fbe_v5_0.delta.dissect(buffer, index, packet, parent)

  -- Vega: int
  index, vega = eurex_t7_eti_fbe_v5_0.vega.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eurex_t7_eti_fbe_v5_0.product_complex.dissect(buffer, index, packet, parent)

  -- Pad7: String
  if show.padding then
    index, pad7 = eurex_t7_eti_fbe_v5_0.pad7.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad7.size
  end

  return index
end

-- Dissect: Mm Parameter Definition Request
eurex_t7_eti_fbe_v5_0.mm_parameter_definition_request.dissect = function(buffer, offset, packet, parent, size_of_mm_parameter_definition_request)
  local size_of_mm_parameter_definition_request = eurex_t7_eti_fbe_v5_0.mm_parameter_definition_request.size(buffer, offset)
  local index = offset + size_of_mm_parameter_definition_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.mm_parameter_definition_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.mm_parameter_definition_request.fields(buffer, offset, packet, parent, size_of_mm_parameter_definition_request)
    tree.set_len(parent, size_of_mm_parameter_definition_request)
    local display = eurex_t7_eti_fbe_v5_0.mm_parameter_definition_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.mm_parameter_definition_request.fields(buffer, offset, packet, parent, size_of_mm_parameter_definition_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Logout Request

eurex_t7_eti_fbe_v5_0.logout_request = {}

-- Read runtime size of: Logout Request
eurex_t7_eti_fbe_v5_0.logout_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Logout Request
eurex_t7_eti_fbe_v5_0.logout_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Request
eurex_t7_eti_fbe_v5_0.logout_request.fields = function(buffer, offset, packet, parent, size_of_logout_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logout Request
eurex_t7_eti_fbe_v5_0.logout_request.dissect = function(buffer, offset, packet, parent, size_of_logout_request)
  local size_of_logout_request = eurex_t7_eti_fbe_v5_0.logout_request.size(buffer, offset)
  local index = offset + size_of_logout_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.logout_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.logout_request.fields(buffer, offset, packet, parent, size_of_logout_request)
    tree.set_len(parent, size_of_logout_request)
    local display = eurex_t7_eti_fbe_v5_0.logout_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.logout_request.fields(buffer, offset, packet, parent, size_of_logout_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Logon Request

eurex_t7_eti_fbe_v5_0.logon_request = {}

-- Read runtime size of: Logon Request
eurex_t7_eti_fbe_v5_0.logon_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Logon Request
eurex_t7_eti_fbe_v5_0.logon_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Request
eurex_t7_eti_fbe_v5_0.logon_request.fields = function(buffer, offset, packet, parent, size_of_logon_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Heart Bt Int: int
  index, heart_bt_int = eurex_t7_eti_fbe_v5_0.heart_bt_int.dissect(buffer, index, packet, parent)

  -- Party Id Session Id: int
  index, party_id_session_id = eurex_t7_eti_fbe_v5_0.party_id_session_id.dissect(buffer, index, packet, parent)

  -- Default Cstm Appl Ver Id: Freetext
  index, default_cstm_appl_ver_id = eurex_t7_eti_fbe_v5_0.default_cstm_appl_ver_id.dissect(buffer, index, packet, parent)

  -- Password: String
  index, password = eurex_t7_eti_fbe_v5_0.password.dissect(buffer, index, packet, parent)

  -- Appl Usage Orders: char
  index, appl_usage_orders = eurex_t7_eti_fbe_v5_0.appl_usage_orders.dissect(buffer, index, packet, parent)

  -- Appl Usage Quotes: char
  index, appl_usage_quotes = eurex_t7_eti_fbe_v5_0.appl_usage_quotes.dissect(buffer, index, packet, parent)

  -- Order Routing Indicator: char
  index, order_routing_indicator = eurex_t7_eti_fbe_v5_0.order_routing_indicator.dissect(buffer, index, packet, parent)

  -- Fix Engine Name: Freetext
  index, fix_engine_name = eurex_t7_eti_fbe_v5_0.fix_engine_name.dissect(buffer, index, packet, parent)

  -- Fix Engine Version: Freetext
  index, fix_engine_version = eurex_t7_eti_fbe_v5_0.fix_engine_version.dissect(buffer, index, packet, parent)

  -- Fix Engine Vendor: Freetext
  index, fix_engine_vendor = eurex_t7_eti_fbe_v5_0.fix_engine_vendor.dissect(buffer, index, packet, parent)

  -- Application System Name: Freetext
  index, application_system_name = eurex_t7_eti_fbe_v5_0.application_system_name.dissect(buffer, index, packet, parent)

  -- Application System Version: Freetext
  index, application_system_version = eurex_t7_eti_fbe_v5_0.application_system_version.dissect(buffer, index, packet, parent)

  -- Application System Vendor: Freetext
  index, application_system_vendor = eurex_t7_eti_fbe_v5_0.application_system_vendor.dissect(buffer, index, packet, parent)

  -- Pad3: String
  if show.padding then
    index, pad3 = eurex_t7_eti_fbe_v5_0.pad3.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad3.size
  end

  return index
end

-- Dissect: Logon Request
eurex_t7_eti_fbe_v5_0.logon_request.dissect = function(buffer, offset, packet, parent, size_of_logon_request)
  local size_of_logon_request = eurex_t7_eti_fbe_v5_0.logon_request.size(buffer, offset)
  local index = offset + size_of_logon_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.logon_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.logon_request.fields(buffer, offset, packet, parent, size_of_logon_request)
    tree.set_len(parent, size_of_logon_request)
    local display = eurex_t7_eti_fbe_v5_0.logon_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.logon_request.fields(buffer, offset, packet, parent, size_of_logon_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Inquire User Request

eurex_t7_eti_fbe_v5_0.inquire_user_request = {}

-- Read runtime size of: Inquire User Request
eurex_t7_eti_fbe_v5_0.inquire_user_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Inquire User Request
eurex_t7_eti_fbe_v5_0.inquire_user_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Inquire User Request
eurex_t7_eti_fbe_v5_0.inquire_user_request.fields = function(buffer, offset, packet, parent, size_of_inquire_user_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Last Entity Processed: data
  index, last_entity_processed = eurex_t7_eti_fbe_v5_0.last_entity_processed.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Inquire User Request
eurex_t7_eti_fbe_v5_0.inquire_user_request.dissect = function(buffer, offset, packet, parent, size_of_inquire_user_request)
  local size_of_inquire_user_request = eurex_t7_eti_fbe_v5_0.inquire_user_request.size(buffer, offset)
  local index = offset + size_of_inquire_user_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.inquire_user_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.inquire_user_request.fields(buffer, offset, packet, parent, size_of_inquire_user_request)
    tree.set_len(parent, size_of_inquire_user_request)
    local display = eurex_t7_eti_fbe_v5_0.inquire_user_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.inquire_user_request.fields(buffer, offset, packet, parent, size_of_inquire_user_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Inquire Session List Request

eurex_t7_eti_fbe_v5_0.inquire_session_list_request = {}

-- Read runtime size of: Inquire Session List Request
eurex_t7_eti_fbe_v5_0.inquire_session_list_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Inquire Session List Request
eurex_t7_eti_fbe_v5_0.inquire_session_list_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Inquire Session List Request
eurex_t7_eti_fbe_v5_0.inquire_session_list_request.fields = function(buffer, offset, packet, parent, size_of_inquire_session_list_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Inquire Session List Request
eurex_t7_eti_fbe_v5_0.inquire_session_list_request.dissect = function(buffer, offset, packet, parent, size_of_inquire_session_list_request)
  local size_of_inquire_session_list_request = eurex_t7_eti_fbe_v5_0.inquire_session_list_request.size(buffer, offset)
  local index = offset + size_of_inquire_session_list_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.inquire_session_list_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.inquire_session_list_request.fields(buffer, offset, packet, parent, size_of_inquire_session_list_request)
    tree.set_len(parent, size_of_inquire_session_list_request)
    local display = eurex_t7_eti_fbe_v5_0.inquire_session_list_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.inquire_session_list_request.fields(buffer, offset, packet, parent, size_of_inquire_session_list_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Inquire Mm Parameter Request

eurex_t7_eti_fbe_v5_0.inquire_mm_parameter_request = {}

-- Read runtime size of: Inquire Mm Parameter Request
eurex_t7_eti_fbe_v5_0.inquire_mm_parameter_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Inquire Mm Parameter Request
eurex_t7_eti_fbe_v5_0.inquire_mm_parameter_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Inquire Mm Parameter Request
eurex_t7_eti_fbe_v5_0.inquire_mm_parameter_request.fields = function(buffer, offset, packet, parent, size_of_inquire_mm_parameter_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Target Party Id Session Id: int
  index, target_party_id_session_id = eurex_t7_eti_fbe_v5_0.target_party_id_session_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Inquire Mm Parameter Request
eurex_t7_eti_fbe_v5_0.inquire_mm_parameter_request.dissect = function(buffer, offset, packet, parent, size_of_inquire_mm_parameter_request)
  local size_of_inquire_mm_parameter_request = eurex_t7_eti_fbe_v5_0.inquire_mm_parameter_request.size(buffer, offset)
  local index = offset + size_of_inquire_mm_parameter_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.inquire_mm_parameter_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.inquire_mm_parameter_request.fields(buffer, offset, packet, parent, size_of_inquire_mm_parameter_request)
    tree.set_len(parent, size_of_inquire_mm_parameter_request)
    local display = eurex_t7_eti_fbe_v5_0.inquire_mm_parameter_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.inquire_mm_parameter_request.fields(buffer, offset, packet, parent, size_of_inquire_mm_parameter_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Inquire Enrichment Rule Id List Request

eurex_t7_eti_fbe_v5_0.inquire_enrichment_rule_id_list_request = {}

-- Read runtime size of: Inquire Enrichment Rule Id List Request
eurex_t7_eti_fbe_v5_0.inquire_enrichment_rule_id_list_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Inquire Enrichment Rule Id List Request
eurex_t7_eti_fbe_v5_0.inquire_enrichment_rule_id_list_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Inquire Enrichment Rule Id List Request
eurex_t7_eti_fbe_v5_0.inquire_enrichment_rule_id_list_request.fields = function(buffer, offset, packet, parent, size_of_inquire_enrichment_rule_id_list_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Last Entity Processed: data
  index, last_entity_processed = eurex_t7_eti_fbe_v5_0.last_entity_processed.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Inquire Enrichment Rule Id List Request
eurex_t7_eti_fbe_v5_0.inquire_enrichment_rule_id_list_request.dissect = function(buffer, offset, packet, parent, size_of_inquire_enrichment_rule_id_list_request)
  local size_of_inquire_enrichment_rule_id_list_request = eurex_t7_eti_fbe_v5_0.inquire_enrichment_rule_id_list_request.size(buffer, offset)
  local index = offset + size_of_inquire_enrichment_rule_id_list_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.inquire_enrichment_rule_id_list_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.inquire_enrichment_rule_id_list_request.fields(buffer, offset, packet, parent, size_of_inquire_enrichment_rule_id_list_request)
    tree.set_len(parent, size_of_inquire_enrichment_rule_id_list_request)
    local display = eurex_t7_eti_fbe_v5_0.inquire_enrichment_rule_id_list_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.inquire_enrichment_rule_id_list_request.fields(buffer, offset, packet, parent, size_of_inquire_enrichment_rule_id_list_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Heartbeat

eurex_t7_eti_fbe_v5_0.heartbeat = {}

-- Read runtime size of: Heartbeat
eurex_t7_eti_fbe_v5_0.heartbeat.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Heartbeat
eurex_t7_eti_fbe_v5_0.heartbeat.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat
eurex_t7_eti_fbe_v5_0.heartbeat.fields = function(buffer, offset, packet, parent, size_of_heartbeat)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  return index
end

-- Dissect: Heartbeat
eurex_t7_eti_fbe_v5_0.heartbeat.dissect = function(buffer, offset, packet, parent, size_of_heartbeat)
  local size_of_heartbeat = eurex_t7_eti_fbe_v5_0.heartbeat.size(buffer, offset)
  local index = offset + size_of_heartbeat

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.heartbeat, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.heartbeat.fields(buffer, offset, packet, parent, size_of_heartbeat)
    tree.set_len(parent, size_of_heartbeat)
    local display = eurex_t7_eti_fbe_v5_0.heartbeat.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.heartbeat.fields(buffer, offset, packet, parent, size_of_heartbeat)

    return index
  end
end

-----------------------------------------------------------------------
-- Gateway Request

eurex_t7_eti_fbe_v5_0.gateway_request = {}

-- Read runtime size of: Gateway Request
eurex_t7_eti_fbe_v5_0.gateway_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Gateway Request
eurex_t7_eti_fbe_v5_0.gateway_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Gateway Request
eurex_t7_eti_fbe_v5_0.gateway_request.fields = function(buffer, offset, packet, parent, size_of_gateway_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Party Id Session Id: int
  index, party_id_session_id = eurex_t7_eti_fbe_v5_0.party_id_session_id.dissect(buffer, index, packet, parent)

  -- Default Cstm Appl Ver Id: Freetext
  index, default_cstm_appl_ver_id = eurex_t7_eti_fbe_v5_0.default_cstm_appl_ver_id.dissect(buffer, index, packet, parent)

  -- Password: String
  index, password = eurex_t7_eti_fbe_v5_0.password.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eurex_t7_eti_fbe_v5_0.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad6.size
  end

  return index
end

-- Dissect: Gateway Request
eurex_t7_eti_fbe_v5_0.gateway_request.dissect = function(buffer, offset, packet, parent, size_of_gateway_request)
  local size_of_gateway_request = eurex_t7_eti_fbe_v5_0.gateway_request.size(buffer, offset)
  local index = offset + size_of_gateway_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.gateway_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.gateway_request.fields(buffer, offset, packet, parent, size_of_gateway_request)
    tree.set_len(parent, size_of_gateway_request)
    local display = eurex_t7_eti_fbe_v5_0.gateway_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.gateway_request.fields(buffer, offset, packet, parent, size_of_gateway_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Enter Tes Trade Request

eurex_t7_eti_fbe_v5_0.enter_tes_trade_request = {}

-- Read runtime size of: Enter Tes Trade Request
eurex_t7_eti_fbe_v5_0.enter_tes_trade_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Enter Tes Trade Request
eurex_t7_eti_fbe_v5_0.enter_tes_trade_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enter Tes Trade Request
eurex_t7_eti_fbe_v5_0.enter_tes_trade_request.fields = function(buffer, offset, packet, parent, size_of_enter_tes_trade_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Last Px: PriceType
  index, last_px = eurex_t7_eti_fbe_v5_0.last_px.dissect(buffer, index, packet, parent)

  -- Trans Bkd Time: UTCTimestamp
  index, trans_bkd_time = eurex_t7_eti_fbe_v5_0.trans_bkd_time.dissect(buffer, index, packet, parent)

  -- Underlying Px: PriceType
  index, underlying_px = eurex_t7_eti_fbe_v5_0.underlying_px.dissect(buffer, index, packet, parent)

  -- Underlying Qty: PriceType
  index, underlying_qty = eurex_t7_eti_fbe_v5_0.underlying_qty.dissect(buffer, index, packet, parent)

  -- Related Close Price: floatDecimal6
  index, related_close_price = eurex_t7_eti_fbe_v5_0.related_close_price.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Underlying Settlement Date: LocalMktDate
  index, underlying_settlement_date = eurex_t7_eti_fbe_v5_0.underlying_settlement_date.dissect(buffer, index, packet, parent)

  -- Underlying Maturity Date: LocalMktDate
  index, underlying_maturity_date = eurex_t7_eti_fbe_v5_0.underlying_maturity_date.dissect(buffer, index, packet, parent)

  -- Related Trade Id: int
  index, related_trade_id = eurex_t7_eti_fbe_v5_0.related_trade_id.dissect(buffer, index, packet, parent)

  -- Related Market Segment Id: int
  index, related_market_segment_id = eurex_t7_eti_fbe_v5_0.related_market_segment_id.dissect(buffer, index, packet, parent)

  -- Related Trade Quantity: Qty
  index, related_trade_quantity = eurex_t7_eti_fbe_v5_0.related_trade_quantity.dissect(buffer, index, packet, parent)

  -- Trd Type: int
  index, trd_type = eurex_t7_eti_fbe_v5_0.trd_type.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eurex_t7_eti_fbe_v5_0.product_complex.dissect(buffer, index, packet, parent)

  -- Trade Report Type: int
  index, trade_report_type = eurex_t7_eti_fbe_v5_0.trade_report_type.dissect(buffer, index, packet, parent)

  -- Trade Publish Indicator: int
  index, trade_publish_indicator = eurex_t7_eti_fbe_v5_0.trade_publish_indicator.dissect(buffer, index, packet, parent)

  -- No Side Allocs: Counter
  index, no_side_allocs = eurex_t7_eti_fbe_v5_0.no_side_allocs.dissect(buffer, index, packet, parent)

  -- No Events: Counter
  index, no_events = eurex_t7_eti_fbe_v5_0.no_events.dissect(buffer, index, packet, parent)

  -- No Instr Attrib: Counter
  index, no_instr_attrib = eurex_t7_eti_fbe_v5_0.no_instr_attrib.dissect(buffer, index, packet, parent)

  -- No Underlying Stips: Counter
  index, no_underlying_stips = eurex_t7_eti_fbe_v5_0.no_underlying_stips.dissect(buffer, index, packet, parent)

  -- Party Id Settlement Location: int
  index, party_id_settlement_location = eurex_t7_eti_fbe_v5_0.party_id_settlement_location.dissect(buffer, index, packet, parent)

  -- Hedge Type: int
  index, hedge_type = eurex_t7_eti_fbe_v5_0.hedge_type.dissect(buffer, index, packet, parent)

  -- Trade Report Text: String
  index, trade_report_text = eurex_t7_eti_fbe_v5_0.trade_report_text.dissect(buffer, index, packet, parent)

  -- Trade Report Id: String
  index, trade_report_id = eurex_t7_eti_fbe_v5_0.trade_report_id.dissect(buffer, index, packet, parent)

  -- Underlying Security Id: ISIN
  index, underlying_security_id = eurex_t7_eti_fbe_v5_0.underlying_security_id.dissect(buffer, index, packet, parent)

  -- Underlying Security Desc: String
  index, underlying_security_desc = eurex_t7_eti_fbe_v5_0.underlying_security_desc.dissect(buffer, index, packet, parent)

  -- Underlying Currency: CurrencyType
  index, underlying_currency = eurex_t7_eti_fbe_v5_0.underlying_currency.dissect(buffer, index, packet, parent)

  -- Underlying Issuer: String
  index, underlying_issuer = eurex_t7_eti_fbe_v5_0.underlying_issuer.dissect(buffer, index, packet, parent)

  -- Pad2v2: String
  if show.padding then
    index, pad2v2 = eurex_t7_eti_fbe_v5_0.pad2v2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2v2.size
  end

  -- Repeating: Side Alloc Grp Comp
  if no_side_allocs ~= 0xFF then
    for side_alloc_grp_comp_index = 1, no_side_allocs do
      index, side_alloc_grp_comp = eurex_t7_eti_fbe_v5_0.side_alloc_grp_comp.dissect(buffer, index, packet, parent, side_alloc_grp_comp_index)
    end
  end

  -- Repeating: Instrument Event Grp Comp
  if no_events ~= 0xFF then
    for instrument_event_grp_comp_index = 1, no_events do
      index, instrument_event_grp_comp = eurex_t7_eti_fbe_v5_0.instrument_event_grp_comp.dissect(buffer, index, packet, parent, instrument_event_grp_comp_index)
    end
  end

  -- Repeating: Instrument Attribute Grp Comp
  if no_instr_attrib ~= 0xFF then
    for instrument_attribute_grp_comp_index = 1, no_instr_attrib do
      index, instrument_attribute_grp_comp = eurex_t7_eti_fbe_v5_0.instrument_attribute_grp_comp.dissect(buffer, index, packet, parent, instrument_attribute_grp_comp_index)
    end
  end

  -- Repeating: Underlying Stip Grp Comp
  if no_underlying_stips ~= 0xFF then
    for underlying_stip_grp_comp_index = 1, no_underlying_stips do
      index, underlying_stip_grp_comp = eurex_t7_eti_fbe_v5_0.underlying_stip_grp_comp.dissect(buffer, index, packet, parent, underlying_stip_grp_comp_index)
    end
  end

  return index
end

-- Dissect: Enter Tes Trade Request
eurex_t7_eti_fbe_v5_0.enter_tes_trade_request.dissect = function(buffer, offset, packet, parent, size_of_enter_tes_trade_request)
  local size_of_enter_tes_trade_request = eurex_t7_eti_fbe_v5_0.enter_tes_trade_request.size(buffer, offset)
  local index = offset + size_of_enter_tes_trade_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.enter_tes_trade_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.enter_tes_trade_request.fields(buffer, offset, packet, parent, size_of_enter_tes_trade_request)
    tree.set_len(parent, size_of_enter_tes_trade_request)
    local display = eurex_t7_eti_fbe_v5_0.enter_tes_trade_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.enter_tes_trade_request.fields(buffer, offset, packet, parent, size_of_enter_tes_trade_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Delete Tes Trade Request

eurex_t7_eti_fbe_v5_0.delete_tes_trade_request = {}

-- Read runtime size of: Delete Tes Trade Request
eurex_t7_eti_fbe_v5_0.delete_tes_trade_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Delete Tes Trade Request
eurex_t7_eti_fbe_v5_0.delete_tes_trade_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Tes Trade Request
eurex_t7_eti_fbe_v5_0.delete_tes_trade_request.fields = function(buffer, offset, packet, parent, size_of_delete_tes_trade_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Package Id: int
  index, package_id = eurex_t7_eti_fbe_v5_0.package_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Tes Exec Id: int
  index, tes_exec_id = eurex_t7_eti_fbe_v5_0.tes_exec_id.dissect(buffer, index, packet, parent)

  -- Related Market Segment Id: int
  index, related_market_segment_id = eurex_t7_eti_fbe_v5_0.related_market_segment_id.dissect(buffer, index, packet, parent)

  -- Trd Type: int
  index, trd_type = eurex_t7_eti_fbe_v5_0.trd_type.dissect(buffer, index, packet, parent)

  -- Trade Report Type: int
  index, trade_report_type = eurex_t7_eti_fbe_v5_0.trade_report_type.dissect(buffer, index, packet, parent)

  -- Trade Report Id: String
  index, trade_report_id = eurex_t7_eti_fbe_v5_0.trade_report_id.dissect(buffer, index, packet, parent)

  -- Pad1: String
  if show.padding then
    index, pad1 = eurex_t7_eti_fbe_v5_0.pad1.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad1.size
  end

  return index
end

-- Dissect: Delete Tes Trade Request
eurex_t7_eti_fbe_v5_0.delete_tes_trade_request.dissect = function(buffer, offset, packet, parent, size_of_delete_tes_trade_request)
  local size_of_delete_tes_trade_request = eurex_t7_eti_fbe_v5_0.delete_tes_trade_request.size(buffer, offset)
  local index = offset + size_of_delete_tes_trade_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.delete_tes_trade_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.delete_tes_trade_request.fields(buffer, offset, packet, parent, size_of_delete_tes_trade_request)
    tree.set_len(parent, size_of_delete_tes_trade_request)
    local display = eurex_t7_eti_fbe_v5_0.delete_tes_trade_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.delete_tes_trade_request.fields(buffer, offset, packet, parent, size_of_delete_tes_trade_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Delete Order Single Request

eurex_t7_eti_fbe_v5_0.delete_order_single_request = {}

-- Read runtime size of: Delete Order Single Request
eurex_t7_eti_fbe_v5_0.delete_order_single_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Delete Order Single Request
eurex_t7_eti_fbe_v5_0.delete_order_single_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Order Single Request
eurex_t7_eti_fbe_v5_0.delete_order_single_request.fields = function(buffer, offset, packet, parent, size_of_delete_order_single_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Order Id: int
  index, order_id = eurex_t7_eti_fbe_v5_0.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int
  index, cl_ord_id = eurex_t7_eti_fbe_v5_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: int
  index, orig_cl_ord_id = eurex_t7_eti_fbe_v5_0.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Compliance Id: int
  index, compliance_id = eurex_t7_eti_fbe_v5_0.compliance_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Simple Security Id: int
  index, simple_security_id = eurex_t7_eti_fbe_v5_0.simple_security_id.dissect(buffer, index, packet, parent)

  -- Target Party Id Session Id: int
  index, target_party_id_session_id = eurex_t7_eti_fbe_v5_0.target_party_id_session_id.dissect(buffer, index, packet, parent)

  -- Pad4: String
  if show.padding then
    index, pad4 = eurex_t7_eti_fbe_v5_0.pad4.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad4.size
  end

  return index
end

-- Dissect: Delete Order Single Request
eurex_t7_eti_fbe_v5_0.delete_order_single_request.dissect = function(buffer, offset, packet, parent, size_of_delete_order_single_request)
  local size_of_delete_order_single_request = eurex_t7_eti_fbe_v5_0.delete_order_single_request.size(buffer, offset)
  local index = offset + size_of_delete_order_single_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.delete_order_single_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.delete_order_single_request.fields(buffer, offset, packet, parent, size_of_delete_order_single_request)
    tree.set_len(parent, size_of_delete_order_single_request)
    local display = eurex_t7_eti_fbe_v5_0.delete_order_single_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.delete_order_single_request.fields(buffer, offset, packet, parent, size_of_delete_order_single_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Delete Order Complex Request

eurex_t7_eti_fbe_v5_0.delete_order_complex_request = {}

-- Read runtime size of: Delete Order Complex Request
eurex_t7_eti_fbe_v5_0.delete_order_complex_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Delete Order Complex Request
eurex_t7_eti_fbe_v5_0.delete_order_complex_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Order Complex Request
eurex_t7_eti_fbe_v5_0.delete_order_complex_request.fields = function(buffer, offset, packet, parent, size_of_delete_order_complex_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Order Id: int
  index, order_id = eurex_t7_eti_fbe_v5_0.order_id.dissect(buffer, index, packet, parent)

  -- Cl Ord Id: int
  index, cl_ord_id = eurex_t7_eti_fbe_v5_0.cl_ord_id.dissect(buffer, index, packet, parent)

  -- Orig Cl Ord Id: int
  index, orig_cl_ord_id = eurex_t7_eti_fbe_v5_0.orig_cl_ord_id.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Compliance Id: int
  index, compliance_id = eurex_t7_eti_fbe_v5_0.compliance_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Target Party Id Session Id: int
  index, target_party_id_session_id = eurex_t7_eti_fbe_v5_0.target_party_id_session_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delete Order Complex Request
eurex_t7_eti_fbe_v5_0.delete_order_complex_request.dissect = function(buffer, offset, packet, parent, size_of_delete_order_complex_request)
  local size_of_delete_order_complex_request = eurex_t7_eti_fbe_v5_0.delete_order_complex_request.size(buffer, offset)
  local index = offset + size_of_delete_order_complex_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.delete_order_complex_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.delete_order_complex_request.fields(buffer, offset, packet, parent, size_of_delete_order_complex_request)
    tree.set_len(parent, size_of_delete_order_complex_request)
    local display = eurex_t7_eti_fbe_v5_0.delete_order_complex_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.delete_order_complex_request.fields(buffer, offset, packet, parent, size_of_delete_order_complex_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Delete All Quote Request

eurex_t7_eti_fbe_v5_0.delete_all_quote_request = {}

-- Read runtime size of: Delete All Quote Request
eurex_t7_eti_fbe_v5_0.delete_all_quote_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Delete All Quote Request
eurex_t7_eti_fbe_v5_0.delete_all_quote_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete All Quote Request
eurex_t7_eti_fbe_v5_0.delete_all_quote_request.fields = function(buffer, offset, packet, parent, size_of_delete_all_quote_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Compliance Id: int
  index, compliance_id = eurex_t7_eti_fbe_v5_0.compliance_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Target Party Id Session Id: int
  index, target_party_id_session_id = eurex_t7_eti_fbe_v5_0.target_party_id_session_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delete All Quote Request
eurex_t7_eti_fbe_v5_0.delete_all_quote_request.dissect = function(buffer, offset, packet, parent, size_of_delete_all_quote_request)
  local size_of_delete_all_quote_request = eurex_t7_eti_fbe_v5_0.delete_all_quote_request.size(buffer, offset)
  local index = offset + size_of_delete_all_quote_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.delete_all_quote_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.delete_all_quote_request.fields(buffer, offset, packet, parent, size_of_delete_all_quote_request)
    tree.set_len(parent, size_of_delete_all_quote_request)
    local display = eurex_t7_eti_fbe_v5_0.delete_all_quote_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.delete_all_quote_request.fields(buffer, offset, packet, parent, size_of_delete_all_quote_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Delete All Order Request

eurex_t7_eti_fbe_v5_0.delete_all_order_request = {}

-- Read runtime size of: Delete All Order Request
eurex_t7_eti_fbe_v5_0.delete_all_order_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Delete All Order Request
eurex_t7_eti_fbe_v5_0.delete_all_order_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete All Order Request
eurex_t7_eti_fbe_v5_0.delete_all_order_request.fields = function(buffer, offset, packet, parent, size_of_delete_all_order_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Price: PriceType
  index, price = eurex_t7_eti_fbe_v5_0.price.dissect(buffer, index, packet, parent)

  -- Compliance Id: int
  index, compliance_id = eurex_t7_eti_fbe_v5_0.compliance_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Target Party Id Session Id: int
  index, target_party_id_session_id = eurex_t7_eti_fbe_v5_0.target_party_id_session_id.dissect(buffer, index, packet, parent)

  -- Target Party Id Executing Trader: int
  index, target_party_id_executing_trader = eurex_t7_eti_fbe_v5_0.target_party_id_executing_trader.dissect(buffer, index, packet, parent)

  -- Side: int
  index, side = eurex_t7_eti_fbe_v5_0.side.dissect(buffer, index, packet, parent)

  -- Pad3: String
  if show.padding then
    index, pad3 = eurex_t7_eti_fbe_v5_0.pad3.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad3.size
  end

  return index
end

-- Dissect: Delete All Order Request
eurex_t7_eti_fbe_v5_0.delete_all_order_request.dissect = function(buffer, offset, packet, parent, size_of_delete_all_order_request)
  local size_of_delete_all_order_request = eurex_t7_eti_fbe_v5_0.delete_all_order_request.size(buffer, offset)
  local index = offset + size_of_delete_all_order_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.delete_all_order_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.delete_all_order_request.fields(buffer, offset, packet, parent, size_of_delete_all_order_request)
    tree.set_len(parent, size_of_delete_all_order_request)
    local display = eurex_t7_eti_fbe_v5_0.delete_all_order_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.delete_all_order_request.fields(buffer, offset, packet, parent, size_of_delete_all_order_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Cross Request

eurex_t7_eti_fbe_v5_0.cross_request = {}

-- Read runtime size of: Cross Request
eurex_t7_eti_fbe_v5_0.cross_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Cross Request
eurex_t7_eti_fbe_v5_0.cross_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cross Request
eurex_t7_eti_fbe_v5_0.cross_request.fields = function(buffer, offset, packet, parent, size_of_cross_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eurex_t7_eti_fbe_v5_0.security_id.dissect(buffer, index, packet, parent)

  -- Compliance Id: int
  index, compliance_id = eurex_t7_eti_fbe_v5_0.compliance_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Order Qty: Qty
  index, order_qty = eurex_t7_eti_fbe_v5_0.order_qty.dissect(buffer, index, packet, parent)

  -- Compliance Text: Freetext
  index, compliance_text = eurex_t7_eti_fbe_v5_0.compliance_text.dissect(buffer, index, packet, parent)

  -- Pad4: String
  if show.padding then
    index, pad4 = eurex_t7_eti_fbe_v5_0.pad4.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad4.size
  end

  return index
end

-- Dissect: Cross Request
eurex_t7_eti_fbe_v5_0.cross_request.dissect = function(buffer, offset, packet, parent, size_of_cross_request)
  local size_of_cross_request = eurex_t7_eti_fbe_v5_0.cross_request.size(buffer, offset)
  local index = offset + size_of_cross_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.cross_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.cross_request.fields(buffer, offset, packet, parent, size_of_cross_request)
    tree.set_len(parent, size_of_cross_request)
    local display = eurex_t7_eti_fbe_v5_0.cross_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.cross_request.fields(buffer, offset, packet, parent, size_of_cross_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Approve Tes Trade Request

eurex_t7_eti_fbe_v5_0.approve_tes_trade_request = {}

-- Read runtime size of: Approve Tes Trade Request
eurex_t7_eti_fbe_v5_0.approve_tes_trade_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Approve Tes Trade Request
eurex_t7_eti_fbe_v5_0.approve_tes_trade_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Approve Tes Trade Request
eurex_t7_eti_fbe_v5_0.approve_tes_trade_request.fields = function(buffer, offset, packet, parent, size_of_approve_tes_trade_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Compliance Id: int
  index, compliance_id = eurex_t7_eti_fbe_v5_0.compliance_id.dissect(buffer, index, packet, parent)

  -- Package Id: int
  index, package_id = eurex_t7_eti_fbe_v5_0.package_id.dissect(buffer, index, packet, parent)

  -- Alloc Id: int
  index, alloc_id = eurex_t7_eti_fbe_v5_0.alloc_id.dissect(buffer, index, packet, parent)

  -- Alloc Qty: Qty
  index, alloc_qty = eurex_t7_eti_fbe_v5_0.alloc_qty.dissect(buffer, index, packet, parent)

  -- Tes Exec Id: int
  index, tes_exec_id = eurex_t7_eti_fbe_v5_0.tes_exec_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Related Market Segment Id: int
  index, related_market_segment_id = eurex_t7_eti_fbe_v5_0.related_market_segment_id.dissect(buffer, index, packet, parent)

  -- Trd Type: int
  index, trd_type = eurex_t7_eti_fbe_v5_0.trd_type.dissect(buffer, index, packet, parent)

  -- Trading Capacity: int
  index, trading_capacity = eurex_t7_eti_fbe_v5_0.trading_capacity.dissect(buffer, index, packet, parent)

  -- Trade Report Type: int
  index, trade_report_type = eurex_t7_eti_fbe_v5_0.trade_report_type.dissect(buffer, index, packet, parent)

  -- Side: int
  index, side = eurex_t7_eti_fbe_v5_0.side.dissect(buffer, index, packet, parent)

  -- Trade Report Id: String
  index, trade_report_id = eurex_t7_eti_fbe_v5_0.trade_report_id.dissect(buffer, index, packet, parent)

  -- Position Effect: char
  index, position_effect = eurex_t7_eti_fbe_v5_0.position_effect.dissect(buffer, index, packet, parent)

  -- Party Executing Firm: AlphaNumeric
  index, party_executing_firm = eurex_t7_eti_fbe_v5_0.party_executing_firm.dissect(buffer, index, packet, parent)

  -- Party Executing Trader: AlphaNumeric
  index, party_executing_trader = eurex_t7_eti_fbe_v5_0.party_executing_trader.dissect(buffer, index, packet, parent)

  -- Account: String
  index, account = eurex_t7_eti_fbe_v5_0.account.dissect(buffer, index, packet, parent)

  -- Free Text 1: Freetext
  index, free_text_1 = eurex_t7_eti_fbe_v5_0.free_text_1.dissect(buffer, index, packet, parent)

  -- Free Text 2: Freetext
  index, free_text_2 = eurex_t7_eti_fbe_v5_0.free_text_2.dissect(buffer, index, packet, parent)

  -- Free Text 3: Freetext
  index, free_text_3 = eurex_t7_eti_fbe_v5_0.free_text_3.dissect(buffer, index, packet, parent)

  -- Party Id Take Up Trading Firm: AlphaNumeric
  index, party_id_take_up_trading_firm = eurex_t7_eti_fbe_v5_0.party_id_take_up_trading_firm.dissect(buffer, index, packet, parent)

  -- Party Id Position Account: String
  index, party_id_position_account = eurex_t7_eti_fbe_v5_0.party_id_position_account.dissect(buffer, index, packet, parent)

  -- Party Id Order Origination Firm: AlphaNumeric
  index, party_id_order_origination_firm = eurex_t7_eti_fbe_v5_0.party_id_order_origination_firm.dissect(buffer, index, packet, parent)

  -- Party Id Beneficiary: AlphaNumeric
  index, party_id_beneficiary = eurex_t7_eti_fbe_v5_0.party_id_beneficiary.dissect(buffer, index, packet, parent)

  -- Party Id Location Id: String
  index, party_id_location_id = eurex_t7_eti_fbe_v5_0.party_id_location_id.dissect(buffer, index, packet, parent)

  -- Cust Order Handling Inst: Freetext
  index, cust_order_handling_inst = eurex_t7_eti_fbe_v5_0.cust_order_handling_inst.dissect(buffer, index, packet, parent)

  -- Compliance Text: Freetext
  index, compliance_text = eurex_t7_eti_fbe_v5_0.compliance_text.dissect(buffer, index, packet, parent)

  -- Pad1: String
  if show.padding then
    index, pad1 = eurex_t7_eti_fbe_v5_0.pad1.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad1.size
  end

  return index
end

-- Dissect: Approve Tes Trade Request
eurex_t7_eti_fbe_v5_0.approve_tes_trade_request.dissect = function(buffer, offset, packet, parent, size_of_approve_tes_trade_request)
  local size_of_approve_tes_trade_request = eurex_t7_eti_fbe_v5_0.approve_tes_trade_request.size(buffer, offset)
  local index = offset + size_of_approve_tes_trade_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.approve_tes_trade_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.approve_tes_trade_request.fields(buffer, offset, packet, parent, size_of_approve_tes_trade_request)
    tree.set_len(parent, size_of_approve_tes_trade_request)
    local display = eurex_t7_eti_fbe_v5_0.approve_tes_trade_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.approve_tes_trade_request.fields(buffer, offset, packet, parent, size_of_approve_tes_trade_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Add Flexible Instrument Request

eurex_t7_eti_fbe_v5_0.add_flexible_instrument_request = {}

-- Read runtime size of: Add Flexible Instrument Request
eurex_t7_eti_fbe_v5_0.add_flexible_instrument_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Add Flexible Instrument Request
eurex_t7_eti_fbe_v5_0.add_flexible_instrument_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Flexible Instrument Request
eurex_t7_eti_fbe_v5_0.add_flexible_instrument_request.fields = function(buffer, offset, packet, parent, size_of_add_flexible_instrument_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Compliance Id: int
  index, compliance_id = eurex_t7_eti_fbe_v5_0.compliance_id.dissect(buffer, index, packet, parent)

  -- Strike Price: PriceType
  index, strike_price = eurex_t7_eti_fbe_v5_0.strike_price.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Maturity Date: LocalMktDate
  index, maturity_date = eurex_t7_eti_fbe_v5_0.maturity_date.dissect(buffer, index, packet, parent)

  -- Settl Method: char
  index, settl_method = eurex_t7_eti_fbe_v5_0.settl_method.dissect(buffer, index, packet, parent)

  -- Opt Attribute: int
  index, opt_attribute = eurex_t7_eti_fbe_v5_0.opt_attribute.dissect(buffer, index, packet, parent)

  -- Put Or Call: int
  index, put_or_call = eurex_t7_eti_fbe_v5_0.put_or_call.dissect(buffer, index, packet, parent)

  -- Exercise Style: int
  index, exercise_style = eurex_t7_eti_fbe_v5_0.exercise_style.dissect(buffer, index, packet, parent)

  -- Compliance Text: Freetext
  index, compliance_text = eurex_t7_eti_fbe_v5_0.compliance_text.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Flexible Instrument Request
eurex_t7_eti_fbe_v5_0.add_flexible_instrument_request.dissect = function(buffer, offset, packet, parent, size_of_add_flexible_instrument_request)
  local size_of_add_flexible_instrument_request = eurex_t7_eti_fbe_v5_0.add_flexible_instrument_request.size(buffer, offset)
  local index = offset + size_of_add_flexible_instrument_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.add_flexible_instrument_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.add_flexible_instrument_request.fields(buffer, offset, packet, parent, size_of_add_flexible_instrument_request)
    tree.set_len(parent, size_of_add_flexible_instrument_request)
    local display = eurex_t7_eti_fbe_v5_0.add_flexible_instrument_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.add_flexible_instrument_request.fields(buffer, offset, packet, parent, size_of_add_flexible_instrument_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Add Complex Instrument Request

eurex_t7_eti_fbe_v5_0.add_complex_instrument_request = {}

-- Read runtime size of: Add Complex Instrument Request
eurex_t7_eti_fbe_v5_0.add_complex_instrument_request.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Body Len
  local body_len = buffer(offset - 6, 4):le_uint()

  return body_len - 6
end

-- Display: Add Complex Instrument Request
eurex_t7_eti_fbe_v5_0.add_complex_instrument_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Complex Instrument Request
eurex_t7_eti_fbe_v5_0.add_complex_instrument_request.fields = function(buffer, offset, packet, parent, size_of_add_complex_instrument_request)
  local index = offset

  -- Network Msg Id: String
  index, network_msg_id = eurex_t7_eti_fbe_v5_0.network_msg_id.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eurex_t7_eti_fbe_v5_0.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2.size
  end

  -- Request Header Comp: Struct of 2 fields
  index, request_header_comp = eurex_t7_eti_fbe_v5_0.request_header_comp.dissect(buffer, index, packet, parent)

  -- Compliance Id: int
  index, compliance_id = eurex_t7_eti_fbe_v5_0.compliance_id.dissect(buffer, index, packet, parent)

  -- Market Segment Id: int
  index, market_segment_id = eurex_t7_eti_fbe_v5_0.market_segment_id.dissect(buffer, index, packet, parent)

  -- Security Sub Type: int
  index, security_sub_type = eurex_t7_eti_fbe_v5_0.security_sub_type.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eurex_t7_eti_fbe_v5_0.product_complex.dissect(buffer, index, packet, parent)

  -- No Legs: Counter
  index, no_legs = eurex_t7_eti_fbe_v5_0.no_legs.dissect(buffer, index, packet, parent)

  -- Compliance Text: Freetext
  index, compliance_text = eurex_t7_eti_fbe_v5_0.compliance_text.dissect(buffer, index, packet, parent)

  -- Pad2v2: String
  if show.padding then
    index, pad2v2 = eurex_t7_eti_fbe_v5_0.pad2v2.dissect(buffer, index, packet, parent)
  else
    index = index + eurex_t7_eti_fbe_v5_0.pad2v2.size
  end

  -- Repeating: Instrmt Leg Grp Comp
  if no_legs ~= 0xFF then
    for instrmt_leg_grp_comp_index = 1, no_legs do
      index, instrmt_leg_grp_comp = eurex_t7_eti_fbe_v5_0.instrmt_leg_grp_comp.dissect(buffer, index, packet, parent, instrmt_leg_grp_comp_index)
    end
  end

  return index
end

-- Dissect: Add Complex Instrument Request
eurex_t7_eti_fbe_v5_0.add_complex_instrument_request.dissect = function(buffer, offset, packet, parent, size_of_add_complex_instrument_request)
  local size_of_add_complex_instrument_request = eurex_t7_eti_fbe_v5_0.add_complex_instrument_request.size(buffer, offset)
  local index = offset + size_of_add_complex_instrument_request

  -- Optionally add group/struct element to protocol tree
  if show.application_messages then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.add_complex_instrument_request, buffer(offset, 0))
    local current = eurex_t7_eti_fbe_v5_0.add_complex_instrument_request.fields(buffer, offset, packet, parent, size_of_add_complex_instrument_request)
    tree.set_len(parent, size_of_add_complex_instrument_request)
    local display = eurex_t7_eti_fbe_v5_0.add_complex_instrument_request.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    eurex_t7_eti_fbe_v5_0.add_complex_instrument_request.fields(buffer, offset, packet, parent, size_of_add_complex_instrument_request)

    return index
  end
end

-----------------------------------------------------------------------
-- Client Payload: Eurex T7 Eti message body sent by the participant to Eurex

eurex_t7_eti_fbe_v5_0.client_payload = {}

-- Dispatch: Client Payload
eurex_t7_eti_fbe_v5_0.client_payload.dispatch = {
  [10301] = eurex_t7_eti_fbe_v5_0.add_complex_instrument_request.dissect,
  [10309] = eurex_t7_eti_fbe_v5_0.add_flexible_instrument_request.dissect,
  [10603] = eurex_t7_eti_fbe_v5_0.approve_tes_trade_request.dissect,
  [10118] = eurex_t7_eti_fbe_v5_0.cross_request.dissect,
  [10120] = eurex_t7_eti_fbe_v5_0.delete_all_order_request.dissect,
  [10408] = eurex_t7_eti_fbe_v5_0.delete_all_quote_request.dissect,
  [10123] = eurex_t7_eti_fbe_v5_0.delete_order_complex_request.dissect,
  [10109] = eurex_t7_eti_fbe_v5_0.delete_order_single_request.dissect,
  [10602] = eurex_t7_eti_fbe_v5_0.delete_tes_trade_request.dissect,
  [10600] = eurex_t7_eti_fbe_v5_0.enter_tes_trade_request.dissect,
  [10020] = eurex_t7_eti_fbe_v5_0.gateway_request.dissect,
  [10011] = eurex_t7_eti_fbe_v5_0.heartbeat.dissect,
  [10040] = eurex_t7_eti_fbe_v5_0.inquire_enrichment_rule_id_list_request.dissect,
  [10305] = eurex_t7_eti_fbe_v5_0.inquire_mm_parameter_request.dissect,
  [10035] = eurex_t7_eti_fbe_v5_0.inquire_session_list_request.dissect,
  [10038] = eurex_t7_eti_fbe_v5_0.inquire_user_request.dissect,
  [10000] = eurex_t7_eti_fbe_v5_0.logon_request.dissect,
  [10002] = eurex_t7_eti_fbe_v5_0.logout_request.dissect,
  [10303] = eurex_t7_eti_fbe_v5_0.mm_parameter_definition_request.dissect,
  [10405] = eurex_t7_eti_fbe_v5_0.mass_quote_request.dissect,
  [10114] = eurex_t7_eti_fbe_v5_0.modify_order_complex_request.dissect,
  [10106] = eurex_t7_eti_fbe_v5_0.modify_order_single_request.dissect,
  [10126] = eurex_t7_eti_fbe_v5_0.modify_order_single_short_request.dissect,
  [10601] = eurex_t7_eti_fbe_v5_0.modify_tes_trade_request.dissect,
  [10113] = eurex_t7_eti_fbe_v5_0.new_order_complex_request.dissect,
  [10100] = eurex_t7_eti_fbe_v5_0.new_order_single_request.dissect,
  [10125] = eurex_t7_eti_fbe_v5_0.new_order_single_short_request.dissect,
  [10403] = eurex_t7_eti_fbe_v5_0.quote_activation_request.dissect,
  [10401] = eurex_t7_eti_fbe_v5_0.rfq_request.dissect,
  [10026] = eurex_t7_eti_fbe_v5_0.retransmit_me_message_request.dissect,
  [10008] = eurex_t7_eti_fbe_v5_0.retransmit_request.dissect,
  [10025] = eurex_t7_eti_fbe_v5_0.subscribe_request.dissect,
  [10006] = eurex_t7_eti_fbe_v5_0.unsubscribe_request.dissect,
  [10612] = eurex_t7_eti_fbe_v5_0.upload_tes_trade_request.dissect,
  [10018] = eurex_t7_eti_fbe_v5_0.user_login_request.dissect,
  [10029] = eurex_t7_eti_fbe_v5_0.user_logout_request.dissect,
}

-- Dissect: Client Payload
eurex_t7_eti_fbe_v5_0.client_payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = eurex_t7_eti_fbe_v5_0.client_payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Client Message: Eurex T7 Eti Message sent by the participant to Eurex

eurex_t7_eti_fbe_v5_0.client_message = {}

-- Display: Client Message
eurex_t7_eti_fbe_v5_0.client_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Message
eurex_t7_eti_fbe_v5_0.client_message.fields = function(buffer, offset, packet, parent, size_of_client_message)
  local index = offset

  -- Message Header: Struct of 2 fields
  index, message_header = eurex_t7_eti_fbe_v5_0.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 2, 2):le_uint()

  -- Client Payload: Runtime Type with 36 branches
  index = eurex_t7_eti_fbe_v5_0.client_payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Client Message
eurex_t7_eti_fbe_v5_0.client_message.dissect = function(buffer, offset, packet, parent, size_of_client_message)
  local index = offset + size_of_client_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0.fields.client_message, buffer(offset, 0))
    local decoded, failure = pcall(eurex_t7_eti_fbe_v5_0.client_message.fields, bounded, offset, packet, parent, size_of_client_message)
    if not decoded then
      undecoded(failure, parent, omi_eurex_t7_eti_fbe_v5_0.experts.undecoded, "Client Message does not decode within its "..size_of_client_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_eurex_t7_eti_fbe_v5_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Message reads "..(failure - offset).." of its "..size_of_client_message.." bytes")
    end
    tree.set_len(parent, size_of_client_message)
    local display = eurex_t7_eti_fbe_v5_0.client_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(eurex_t7_eti_fbe_v5_0.client_message.fields, bounded, offset, packet, parent, size_of_client_message)
    if not decoded then
      undecoded(failure, parent, omi_eurex_t7_eti_fbe_v5_0.experts.undecoded, "Client Message does not decode within its "..size_of_client_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_eurex_t7_eti_fbe_v5_0.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Message reads "..(failure - offset).." of its "..size_of_client_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Message
local client_message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < eurex_t7_eti_fbe_v5_0.message_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 4):le_uint()

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-----------------------------------------------------------------------
-- Client Packet: T7 Tcp Message Block sent by the participant to Eurex

eurex_t7_eti_fbe_v5_0.client_packet = {}

-- Verify required size of Tcp packet
eurex_t7_eti_fbe_v5_0.client_packet.requiredsize = function(buffer)
  return buffer:len() >= eurex_t7_eti_fbe_v5_0.message_header.size
end

-- Dissect Client Packet
eurex_t7_eti_fbe_v5_0.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Message
  local end_of_payload = buffer:len()

  -- Client Message: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_message = client_message_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_message < 6 then
      parent:add_proto_expert_info(omi_eurex_t7_eti_fbe_v5_0.experts.body_len_too_small, "Client Message of "..size_of_client_message.." bytes ends inside its Message Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_message):tvb()
      index = eurex_t7_eti_fbe_v5_0.client_message.dissect(frame, index, packet, parent, size_of_client_message)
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
function omi_eurex_t7_eti_fbe_v5_0.init()
end

-- Connection roles for Eurex T7 Eti Fbe 5.0: Client is the initiator, Server is the acceptor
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
eurex_t7_eti_fbe_v5_0.role = function(packet, buffer)
  if omi_eurex_t7_eti_fbe_v5_0.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_eurex_t7_eti_fbe_v5_0.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_eurex_t7_eti_fbe_v5_0.prefs.acceptor_port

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
    if buffer ~= nil and not eurex_t7_eti_fbe_v5_0.client_packet.fingerprint(buffer) and eurex_t7_eti_fbe_v5_0.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_eurex_t7_eti_fbe_v5_0.prefs.swap_sides then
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
eurex_t7_eti_fbe_v5_0.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Eurex T7 Eti Fbe 5.0
function omi_eurex_t7_eti_fbe_v5_0.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_eurex_t7_eti_fbe_v5_0.name

  local role = eurex_t7_eti_fbe_v5_0.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0, buffer(), omi_eurex_t7_eti_fbe_v5_0.description, "("..buffer:len().." Bytes)")
    return eurex_t7_eti_fbe_v5_0.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_eurex_t7_eti_fbe_v5_0, buffer(), omi_eurex_t7_eti_fbe_v5_0.description, "("..buffer:len().." Bytes)")
  return eurex_t7_eti_fbe_v5_0.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
eurex_t7_eti_fbe_v5_0.client_packet.fingerprint = function(buffer)
  if buffer:len() < 6 then
    return false
  end

  local template_id = buffer(4, 2):le_uint()
  local body_len = buffer(0, 4):le_uint()

  -- Add Complex Instrument Request
  if template_id == 10301 then
    if body_len >= 64 and body_len <= 8224 then
      return true
    end
  end

  -- Add Flexible Instrument Request
  if template_id == 10309 then
    if body_len == 72 then
      return true
    end
  end

  -- Approve Tes Trade Request
  if template_id == 10603 then
    if body_len == 208 then
      return true
    end
  end

  -- Cross Request
  if template_id == 10118 then
    if body_len == 72 then
      return true
    end
  end

  -- Delete All Order Request
  if template_id == 10120 then
    if body_len == 64 then
      return true
    end
  end

  -- Delete All Quote Request
  if template_id == 10408 then
    if body_len == 40 then
      return true
    end
  end

  -- Delete Order Complex Request
  if template_id == 10123 then
    if body_len == 72 then
      return true
    end
  end

  -- Delete Order Single Request
  if template_id == 10109 then
    if body_len == 72 then
      return true
    end
  end

  -- Delete Tes Trade Request
  if template_id == 10602 then
    if body_len == 64 then
      return true
    end
  end

  -- Enter Tes Trade Request
  if template_id == 10600 then
    if body_len >= 224 and body_len <= 28784 then
      return true
    end
  end

  -- Gateway Request
  if template_id == 10020 then
    if body_len == 96 then
      return true
    end
  end

  -- Heartbeat
  if template_id == 10011 then
    if body_len == 16 then
      return true
    end
  end

  -- Inquire Enrichment Rule Id List Request
  if template_id == 10040 then
    if body_len == 40 then
      return true
    end
  end

  -- Inquire Mm Parameter Request
  if template_id == 10305 then
    if body_len == 32 then
      return true
    end
  end

  -- Inquire Session List Request
  if template_id == 10035 then
    if body_len == 24 then
      return true
    end
  end

  -- Inquire User Request
  if template_id == 10038 then
    if body_len == 40 then
      return true
    end
  end

  -- Logon Request
  if template_id == 10000 then
    if body_len == 280 then
      return true
    end
  end

  -- Logout Request
  if template_id == 10002 then
    if body_len == 24 then
      return true
    end
  end

  -- Mm Parameter Definition Request
  if template_id == 10303 then
    if body_len == 64 then
      return true
    end
  end

  -- Mass Quote Request
  if template_id == 10405 then
    if body_len >= 56 and body_len <= 8216 then
      return true
    end
  end

  -- Modify Order Complex Request
  if template_id == 10114 then
    if body_len >= 216 and body_len <= 2256 then
      return true
    end
  end

  -- Modify Order Single Request
  if template_id == 10106 then
    if body_len == 224 then
      return true
    end
  end

  -- Modify Order Single Short Request
  if template_id == 10126 then
    if body_len == 80 then
      return true
    end
  end

  -- Modify Tes Trade Request
  if template_id == 10601 then
    if body_len >= 104 and body_len <= 6224 then
      return true
    end
  end

  -- New Order Complex Request
  if template_id == 10113 then
    if body_len >= 200 and body_len <= 2240 then
      return true
    end
  end

  -- New Order Single Request
  if template_id == 10100 then
    if body_len == 200 then
      return true
    end
  end

  -- New Order Single Short Request
  if template_id == 10125 then
    if body_len == 72 then
      return true
    end
  end

  -- Quote Activation Request
  if template_id == 10403 then
    if body_len == 48 then
      return true
    end
  end

  -- Rfq Request
  if template_id == 10401 then
    if body_len == 72 then
      return true
    end
  end

  -- Retransmit Me Message Request
  if template_id == 10026 then
    if body_len == 64 then
      return true
    end
  end

  -- Retransmit Request
  if template_id == 10008 then
    if body_len == 48 then
      return true
    end
  end

  -- Subscribe Request
  if template_id == 10025 then
    if body_len == 32 then
      return true
    end
  end

  -- Unsubscribe Request
  if template_id == 10006 then
    if body_len == 32 then
      return true
    end
  end

  -- Upload Tes Trade Request
  if template_id == 10612 then
    if body_len >= 224 and body_len <= 61424 then
      return true
    end
  end

  -- User Login Request
  if template_id == 10018 then
    if body_len == 64 then
      return true
    end
  end

  -- User Logout Request
  if template_id == 10029 then
    if body_len == 32 then
      return true
    end
  end

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
eurex_t7_eti_fbe_v5_0.server_packet.fingerprint = function(buffer)
  if buffer:len() < 6 then
    return false
  end

  local template_id = buffer(4, 2):le_uint()
  local body_len = buffer(0, 4):le_uint()

  -- Add Complex Instrument Response
  if template_id == 10302 then
    if body_len >= 120 and body_len <= 8280 then
      return true
    end
  end

  -- Add Flexible Instrument Response
  if template_id == 10310 then
    if body_len == 112 then
      return true
    end
  end

  -- Broadcast Error Notification
  if template_id == 10032 then
    return true
  end

  -- Cross Request Response
  if template_id == 10119 then
    if body_len == 72 then
      return true
    end
  end

  -- Delete All Order Broadcast
  if template_id == 10122 then
    if body_len >= 112 and body_len <= 1048672 then
      return true
    end
  end

  -- Delete All Order Nr Response
  if template_id == 10124 then
    if body_len == 72 then
      return true
    end
  end

  -- Delete All Order Quote Event Broadcast
  if template_id == 10308 then
    if body_len == 88 then
      return true
    end
  end

  -- Delete All Order Response
  if template_id == 10121 then
    if body_len >= 96 and body_len <= 1048656 then
      return true
    end
  end

  -- Delete All Quote Broadcast
  if template_id == 10410 then
    if body_len >= 104 and body_len <= 524384 then
      return true
    end
  end

  -- Delete All Quote Response
  if template_id == 10409 then
    if body_len >= 80 and body_len <= 524360 then
      return true
    end
  end

  -- Delete Order Broadcast
  if template_id == 10112 then
    if body_len == 128 then
      return true
    end
  end

  -- Delete Order Nr Response
  if template_id == 10111 then
    if body_len == 120 then
      return true
    end
  end

  -- Delete Order Response
  if template_id == 10110 then
    if body_len == 136 then
      return true
    end
  end

  -- Forced Logout Notification
  if template_id == 10012 then
    return true
  end

  -- Forced User Logout Notification
  if template_id == 10043 then
    return true
  end

  -- Gateway Response
  if template_id == 10021 then
    if body_len == 56 then
      return true
    end
  end

  -- Heartbeat Notification
  if template_id == 10023 then
    if body_len == 16 then
      return true
    end
  end

  -- Inquire Enrichment Rule Id List Response
  if template_id == 10041 then
    if body_len >= 56 and body_len <= 4194296 then
      return true
    end
  end

  -- Inquire Mm Parameter Response
  if template_id == 10306 then
    if body_len >= 80 and body_len <= 8240 then
      return true
    end
  end

  -- Inquire Session List Response
  if template_id == 10036 then
    if body_len >= 40 and body_len <= 524320 then
      return true
    end
  end

  -- Inquire User Response
  if template_id == 10039 then
    if body_len >= 56 and body_len <= 1048616 then
      return true
    end
  end

  -- Legal Notification Broadcast
  if template_id == 10037 then
    return true
  end

  -- Logon Response
  if template_id == 10001 then
    if body_len == 96 then
      return true
    end
  end

  -- Logout Response
  if template_id == 10003 then
    if body_len == 32 then
      return true
    end
  end

  -- Mm Parameter Definition Response
  if template_id == 10304 then
    if body_len == 72 then
      return true
    end
  end

  -- Mass Quote Response
  if template_id == 10406 then
    if body_len >= 88 and body_len <= 6208 then
      return true
    end
  end

  -- Modify Order Nr Response
  if template_id == 10108 then
    if body_len == 128 then
      return true
    end
  end

  -- Modify Order Response
  if template_id == 10107 then
    if body_len == 152 then
      return true
    end
  end

  -- New Order Nr Response
  if template_id == 10102 then
    if body_len == 104 then
      return true
    end
  end

  -- New Order Response
  if template_id == 10101 then
    if body_len == 136 then
      return true
    end
  end

  -- News Broadcast
  if template_id == 10031 then
    return true
  end

  -- Order Exec Notification
  if template_id == 10104 then
    if body_len >= 136 and body_len <= 2103376 then
      return true
    end
  end

  -- Order Exec Report Broadcast
  if template_id == 10117 then
    if body_len >= 320 and body_len <= 2105600 then
      return true
    end
  end

  -- Order Exec Response
  if template_id == 10103 then
    if body_len >= 168 and body_len <= 2103408 then
      return true
    end
  end

  -- Party Action Report
  if template_id == 10042 then
    if body_len == 72 then
      return true
    end
  end

  -- Party Entitlements Update Report
  if template_id == 10034 then
    if body_len == 88 then
      return true
    end
  end

  -- Quote Activation Notification
  if template_id == 10411 then
    if body_len >= 88 and body_len <= 524368 then
      return true
    end
  end

  -- Quote Activation Response
  if template_id == 10404 then
    if body_len >= 80 and body_len <= 524360 then
      return true
    end
  end

  -- Quote Execution Report
  if template_id == 10407 then
    if body_len >= 80 and body_len <= 2107400 then
      return true
    end
  end

  -- Rfq Response
  if template_id == 10402 then
    if body_len == 72 then
      return true
    end
  end

  -- Reject
  if template_id == 10010 then
    return true
  end

  -- Retransmit Me Message Response
  if template_id == 10027 then
    if body_len == 72 then
      return true
    end
  end

  -- Retransmit Response
  if template_id == 10009 then
    if body_len == 56 then
      return true
    end
  end

  -- Risk Notification Broadcast
  if template_id == 10033 then
    if body_len == 88 then
      return true
    end
  end

  -- Service Availability Broadcast
  if template_id == 10030 then
    if body_len == 56 then
      return true
    end
  end

  -- Subscribe Response
  if template_id == 10005 then
    if body_len == 40 then
      return true
    end
  end

  -- Tes Approve Broadcast
  if template_id == 10607 then
    if body_len >= 392 and body_len <= 22832 then
      return true
    end
  end

  -- Tes Broadcast
  if template_id == 10604 then
    if body_len >= 272 and body_len <= 28832 then
      return true
    end
  end

  -- Tes Delete Broadcast
  if template_id == 10606 then
    if body_len == 88 then
      return true
    end
  end

  -- Tes Execution Broadcast
  if template_id == 10610 then
    if body_len == 72 then
      return true
    end
  end

  -- Tes Response
  if template_id == 10611 then
    if body_len == 56 then
      return true
    end
  end

  -- Tes Trade Broadcast
  if template_id == 10614 then
    if body_len == 264 then
      return true
    end
  end

  -- Tes Trading Session Status Broadcast
  if template_id == 10615 then
    if body_len == 48 then
      return true
    end
  end

  -- Tes Upload Broadcast
  if template_id == 10613 then
    if body_len >= 248 and body_len <= 61448 then
      return true
    end
  end

  -- Tm Trading Session Status Broadcast
  if template_id == 10501 then
    if body_len == 48 then
      return true
    end
  end

  -- Throttle Update Notification
  if template_id == 10028 then
    if body_len == 32 then
      return true
    end
  end

  -- Trade Broadcast
  if template_id == 10500 then
    if body_len == 312 then
      return true
    end
  end

  -- Trading Session Status Broadcast
  if template_id == 10307 then
    if body_len == 96 then
      return true
    end
  end

  -- Unsubscribe Response
  if template_id == 10007 then
    if body_len == 32 then
      return true
    end
  end

  -- User Login Response
  if template_id == 10019 then
    if body_len == 32 then
      return true
    end
  end

  -- User Logout Response
  if template_id == 10024 then
    if body_len == 32 then
      return true
    end
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Eurex T7 Eti Fbe 5.0 (Tcp)
local function omi_eurex_t7_eti_fbe_v5_0_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not eurex_t7_eti_fbe_v5_0.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not eurex_t7_eti_fbe_v5_0.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_eurex_t7_eti_fbe_v5_0
  omi_eurex_t7_eti_fbe_v5_0.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Eurex T7 Eti Fbe 5.0 (Tcp)
local function omi_eurex_t7_eti_fbe_v5_0_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not eurex_t7_eti_fbe_v5_0.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not eurex_t7_eti_fbe_v5_0.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_eurex_t7_eti_fbe_v5_0
  omi_eurex_t7_eti_fbe_v5_0.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Eurex T7 Eti Fbe 5.0 (Tcp): apply the heuristic of the sender's connection role
local function omi_eurex_t7_eti_fbe_v5_0_tcp_heuristic(buffer, packet, parent)
  local role = eurex_t7_eti_fbe_v5_0.role(packet)
  local initiator = omi_eurex_t7_eti_fbe_v5_0_tcp_initiator_heuristic
  local acceptor = omi_eurex_t7_eti_fbe_v5_0_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  eurex_t7_eti_fbe_v5_0.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  eurex_t7_eti_fbe_v5_0.swap(packet)

  return false
end

-- Register Heuristics for Eurex T7 Eti Fbe 5.0
omi_eurex_t7_eti_fbe_v5_0:register_heuristic("tcp", omi_eurex_t7_eti_fbe_v5_0_tcp_heuristic)

-- Register Eurex T7 Eti Fbe 5.0 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_eurex_t7_eti_fbe_v5_0)
