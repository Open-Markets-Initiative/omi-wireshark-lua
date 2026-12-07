-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Eex EexDerivatives Eobi Fbe 14.1 Protocol
local omi_eex_eexderivatives_eobi_fbe_v14_1 = Proto("Omi.Eex.EexDerivatives.Eobi.Fbe.v14.1", "Eex EexDerivatives Eobi Fbe 14.1")

-- Protocol table
local eex_eexderivatives_eobi_fbe_v14_1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Eex EexDerivatives Eobi Fbe 14.1 Fields
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.aggressor_side = ProtoField.new("Aggressor Side", "eex.eexderivatives.eobi.fbe.v14.1.aggressorside", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.aggressor_time_utc = ProtoField.new("Aggressor Time", "eex.eexderivatives.eobi.fbe.v14.1.aggressortime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.aggressor_time = ProtoField.new("Aggressor Time", "eex.eexderivatives.eobi.fbe.v14.1.aggressortime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.algorithmic_trade_indicator = ProtoField.new("Algorithmic Trade Indicator", "eex.eexderivatives.eobi.fbe.v14.1.algorithmictradeindicator", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.appl_seq_num = ProtoField.new("Appl Seq Num", "eex.eexderivatives.eobi.fbe.v14.1.applseqnum", ftypes.UINT32, nil, nil, nil, "Application sequence number per Market Segment / Partition")
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.appl_seq_reset_indicator = ProtoField.new("Appl Seq Reset Indicator", "eex.eexderivatives.eobi.fbe.v14.1.applseqresetindicator", ftypes.UINT8, nil, nil, nil, "Indicates whether Application Sequence Number was reset for this Market Segment")
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.bid_ord_type = ProtoField.new("Bid Ord Type", "eex.eexderivatives.eobi.fbe.v14.1.bidordtype", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.bid_px = ProtoField.new("Bid Px", "eex.eexderivatives.eobi.fbe.v14.1.bidpx", ftypes.DOUBLE)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.bid_size = ProtoField.new("Bid Size", "eex.eexderivatives.eobi.fbe.v14.1.bidsize", ftypes.DOUBLE)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.body_len = ProtoField.new("Body Len", "eex.eexderivatives.eobi.fbe.v14.1.bodylen", ftypes.UINT16, nil, nil, nil, "Total packet body length in bytes (header + messages)")
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.completion_indicator = ProtoField.new("Completion Indicator", "eex.eexderivatives.eobi.fbe.v14.1.completionindicator", ftypes.UINT8, nil, nil, nil, "End-of-event marker (0 = more to follow, 1 = last packet of event)")
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.contract_date = ProtoField.new("Contract Date", "eex.eexderivatives.eobi.fbe.v14.1.contractdate", ftypes.UINT32)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.cross_request_type = ProtoField.new("Cross Request Type", "eex.eexderivatives.eobi.fbe.v14.1.crossrequesttype", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.display_qty = ProtoField.new("Display Qty", "eex.eexderivatives.eobi.fbe.v14.1.displayqty", ftypes.DOUBLE)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.dscp = ProtoField.new("DSCP", "eex.eexderivatives.eobi.fbe.v14.1.dscp", ftypes.UINT8, nil, nil, nil, "Copy of DSCP from IP protocol header")
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.eobi_header = ProtoField.new("Eobi Header", "eex.eexderivatives.eobi.fbe.v14.1.eobiheader", ftypes.STRING, nil, nil, nil, "EOBI PacketHeader MessageHeaderComp (BodyLen + TemplateID + MsgSeqNum) — first 8 bytes of every Eurex T7 EOBI packet.")
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.exec_id_utc = ProtoField.new("Exec Id", "eex.eexderivatives.eobi.fbe.v14.1.execid.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.exec_id = ProtoField.new("Exec Id", "eex.eexderivatives.eobi.fbe.v14.1.execid", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.exercise_style = ProtoField.new("Exercise Style", "eex.eexderivatives.eobi.fbe.v14.1.exercisestyle", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.fast_market_indicator = ProtoField.new("Fast Market Indicator", "eex.eexderivatives.eobi.fbe.v14.1.fastmarketindicator", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.hhi_indicator = ProtoField.new("Hhi Indicator", "eex.eexderivatives.eobi.fbe.v14.1.hhiindicator", ftypes.INT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.high_px = ProtoField.new("High Px", "eex.eexderivatives.eobi.fbe.v14.1.highpx", ftypes.DOUBLE)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.imbalance_qty = ProtoField.new("Imbalance Qty", "eex.eexderivatives.eobi.fbe.v14.1.imbalanceqty", ftypes.DOUBLE)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.implied_market_indicator = ProtoField.new("Implied Market Indicator", "eex.eexderivatives.eobi.fbe.v14.1.impliedmarketindicator", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.input_source = ProtoField.new("Input Source", "eex.eexderivatives.eobi.fbe.v14.1.inputsource", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.instrmt_leg_grp_comp = ProtoField.new("Instrmt Leg Grp Comp", "eex.eexderivatives.eobi.fbe.v14.1.instrmtleggrpcomp", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.instrument_scope_product_complex = ProtoField.new("Instrument Scope Product Complex", "eex.eexderivatives.eobi.fbe.v14.1.instrumentscopeproductcomplex", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.last_fragment = ProtoField.new("Last Fragment", "eex.eexderivatives.eobi.fbe.v14.1.lastfragment", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.last_msg_seq_num_processed = ProtoField.new("Last Msg Seq Num Processed", "eex.eexderivatives.eobi.fbe.v14.1.lastmsgseqnumprocessed", ftypes.UINT32, nil, nil, nil, "Last message sequence number that was processed, regardless of message type")
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.last_px = ProtoField.new("Last Px", "eex.eexderivatives.eobi.fbe.v14.1.lastpx", ftypes.DOUBLE)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.last_qty = ProtoField.new("Last Qty", "eex.eexderivatives.eobi.fbe.v14.1.lastqty", ftypes.DOUBLE, nil, nil, nil, "Total executed matched quantity of this match event")
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.last_update_time_utc = ProtoField.new("Last Update Time", "eex.eexderivatives.eobi.fbe.v14.1.lastupdatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.last_update_time = ProtoField.new("Last Update Time", "eex.eexderivatives.eobi.fbe.v14.1.lastupdatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.leg_price = ProtoField.new("Leg Price", "eex.eexderivatives.eobi.fbe.v14.1.legprice", ftypes.DOUBLE)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.leg_ratio_multiplier = ProtoField.new("Leg Ratio Multiplier", "eex.eexderivatives.eobi.fbe.v14.1.legratiomultiplier", ftypes.UINT32)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.leg_ratio_qty = ProtoField.new("Leg Ratio Qty", "eex.eexderivatives.eobi.fbe.v14.1.legratioqty", ftypes.INT32)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.leg_security_id = ProtoField.new("Leg Security Id", "eex.eexderivatives.eobi.fbe.v14.1.legsecurityid", ftypes.INT64)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.leg_security_type = ProtoField.new("Leg Security Type", "eex.eexderivatives.eobi.fbe.v14.1.legsecuritytype", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.leg_side = ProtoField.new("Leg Side", "eex.eexderivatives.eobi.fbe.v14.1.legside", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.leg_symbol = ProtoField.new("Leg Symbol", "eex.eexderivatives.eobi.fbe.v14.1.legsymbol", ftypes.INT32)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.low_px = ProtoField.new("Low Px", "eex.eexderivatives.eobi.fbe.v14.1.lowpx", ftypes.DOUBLE)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.market_condition = ProtoField.new("Market Condition", "eex.eexderivatives.eobi.fbe.v14.1.marketcondition", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.market_segment_id = ProtoField.new("Market Segment Id", "eex.eexderivatives.eobi.fbe.v14.1.marketsegmentid", ftypes.INT32, nil, nil, nil, "Market Segment identifier for the partition")
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.mass_market_condition = ProtoField.new("Mass Market Condition", "eex.eexderivatives.eobi.fbe.v14.1.massmarketcondition", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.mass_sold_out_indicator = ProtoField.new("Mass Sold Out Indicator", "eex.eexderivatives.eobi.fbe.v14.1.masssoldoutindicator", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.match_sub_type = ProtoField.new("Match Sub Type", "eex.eexderivatives.eobi.fbe.v14.1.matchsubtype", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.match_type = ProtoField.new("Match Type", "eex.eexderivatives.eobi.fbe.v14.1.matchtype", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.maturity_date = ProtoField.new("Maturity Date", "eex.eexderivatives.eobi.fbe.v14.1.maturitydate", ftypes.UINT32)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.md_entry_px = ProtoField.new("Md Entry Px", "eex.eexderivatives.eobi.fbe.v14.1.mdentrypx", ftypes.DOUBLE)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.md_entry_size = ProtoField.new("Md Entry Size", "eex.eexderivatives.eobi.fbe.v14.1.mdentrysize", ftypes.DOUBLE)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.md_entry_type = ProtoField.new("Md Entry Type", "eex.eexderivatives.eobi.fbe.v14.1.mdentrytype", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.md_instrument_entry_grp_comp = ProtoField.new("Md Instrument Entry Grp Comp", "eex.eexderivatives.eobi.fbe.v14.1.mdinstrumententrygrpcomp", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.md_origin_type = ProtoField.new("Md Origin Type", "eex.eexderivatives.eobi.fbe.v14.1.mdorigintype", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.md_trade_entry_grp_comp = ProtoField.new("Md Trade Entry Grp Comp", "eex.eexderivatives.eobi.fbe.v14.1.mdtradeentrygrpcomp", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.message_header_comp = ProtoField.new("Message Header Comp", "eex.eexderivatives.eobi.fbe.v14.1.messageheadercomp", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.msg_seq_num = ProtoField.new("Msg Seq Num", "eex.eexderivatives.eobi.fbe.v14.1.msgseqnum", ftypes.UINT32, nil, nil, nil, "Per-packet sequence number; 0xFFFFFFFF for unsequenced packets (heartbeats)")
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.multi_leg_price_model = ProtoField.new("Multi Leg Price Model", "eex.eexderivatives.eobi.fbe.v14.1.multilegpricemodel", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.multi_leg_reporting_type = ProtoField.new("Multi Leg Reporting Type", "eex.eexderivatives.eobi.fbe.v14.1.multilegreportingtype", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.no_legs = ProtoField.new("No Legs", "eex.eexderivatives.eobi.fbe.v14.1.nolegs", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.no_md_entries = ProtoField.new("No Md Entries", "eex.eexderivatives.eobi.fbe.v14.1.nomdentries", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.no_related_sym = ProtoField.new("No Related Sym", "eex.eexderivatives.eobi.fbe.v14.1.norelatedsym", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.non_disclosed_trade_volume = ProtoField.new("Non Disclosed Trade Volume", "eex.eexderivatives.eobi.fbe.v14.1.nondisclosedtradevolume", ftypes.DOUBLE)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.number_of_buy_orders = ProtoField.new("Number Of Buy Orders", "eex.eexderivatives.eobi.fbe.v14.1.numberofbuyorders", ftypes.UINT16)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.number_of_buy_sides = ProtoField.new("Number Of Buy Sides", "eex.eexderivatives.eobi.fbe.v14.1.numberofbuysides", ftypes.UINT16)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.number_of_sell_orders = ProtoField.new("Number Of Sell Orders", "eex.eexderivatives.eobi.fbe.v14.1.numberofsellorders", ftypes.UINT16)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.number_of_sell_sides = ProtoField.new("Number Of Sell Sides", "eex.eexderivatives.eobi.fbe.v14.1.numberofsellsides", ftypes.UINT16)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.offer_ord_type = ProtoField.new("Offer Ord Type", "eex.eexderivatives.eobi.fbe.v14.1.offerordtype", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.offer_px = ProtoField.new("Offer Px", "eex.eexderivatives.eobi.fbe.v14.1.offerpx", ftypes.DOUBLE)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.offer_size = ProtoField.new("Offer Size", "eex.eexderivatives.eobi.fbe.v14.1.offersize", ftypes.DOUBLE)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.opt_attribute = ProtoField.new("Opt Attribute", "eex.eexderivatives.eobi.fbe.v14.1.optattribute", ftypes.UINT32)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.ord_type = ProtoField.new("Ord Type", "eex.eexderivatives.eobi.fbe.v14.1.ordtype", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.order_details_comp = ProtoField.new("Order Details Comp", "eex.eexderivatives.eobi.fbe.v14.1.orderdetailscomp", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.pad1 = ProtoField.new("Pad1", "eex.eexderivatives.eobi.fbe.v14.1.pad1", ftypes.BYTES)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.pad2 = ProtoField.new("Pad2", "eex.eexderivatives.eobi.fbe.v14.1.pad2", ftypes.BYTES)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.pad3 = ProtoField.new("Pad3", "eex.eexderivatives.eobi.fbe.v14.1.pad3", ftypes.BYTES)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.pad4 = ProtoField.new("Pad4", "eex.eexderivatives.eobi.fbe.v14.1.pad4", ftypes.BYTES)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.pad5 = ProtoField.new("Pad5", "eex.eexderivatives.eobi.fbe.v14.1.pad5", ftypes.BYTES)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.pad6 = ProtoField.new("Pad6", "eex.eexderivatives.eobi.fbe.v14.1.pad6", ftypes.BYTES)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.pad7 = ProtoField.new("Pad7", "eex.eexderivatives.eobi.fbe.v14.1.pad7", ftypes.BYTES)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.partition_id = ProtoField.new("Partition Id", "eex.eexderivatives.eobi.fbe.v14.1.partitionid", ftypes.UINT8, nil, nil, nil, "Partition identifier within the market segment")
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.potential_security_trading_event = ProtoField.new("Potential Security Trading Event", "eex.eexderivatives.eobi.fbe.v14.1.potentialsecuritytradingevent", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.prev_display_qty = ProtoField.new("Prev Display Qty", "eex.eexderivatives.eobi.fbe.v14.1.prevdisplayqty", ftypes.DOUBLE)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.prev_price = ProtoField.new("Prev Price", "eex.eexderivatives.eobi.fbe.v14.1.prevprice", ftypes.DOUBLE)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.prev_price_hhi_indicator = ProtoField.new("Prev Price Hhi Indicator", "eex.eexderivatives.eobi.fbe.v14.1.prevpricehhiindicator", ftypes.INT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.price = ProtoField.new("Price", "eex.eexderivatives.eobi.fbe.v14.1.price", ftypes.DOUBLE)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.product_complex = ProtoField.new("Product Complex", "eex.eexderivatives.eobi.fbe.v14.1.productcomplex", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.put_or_call = ProtoField.new("Put Or Call", "eex.eexderivatives.eobi.fbe.v14.1.putorcall", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.quantity_scaling_factor = ProtoField.new("Quantity Scaling Factor", "eex.eexderivatives.eobi.fbe.v14.1.quantityscalingfactor", ftypes.UINT16)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.related_instrument_grp_comp = ProtoField.new("Related Instrument Grp Comp", "eex.eexderivatives.eobi.fbe.v14.1.relatedinstrumentgrpcomp", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.related_price = ProtoField.new("Related Price", "eex.eexderivatives.eobi.fbe.v14.1.relatedprice", ftypes.DOUBLE)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.related_price_type = ProtoField.new("Related Price Type", "eex.eexderivatives.eobi.fbe.v14.1.relatedpricetype", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.related_security_id = ProtoField.new("Related Security Id", "eex.eexderivatives.eobi.fbe.v14.1.relatedsecurityid", ftypes.INT64)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.remaining_order_details_comp = ProtoField.new("Remaining Order Details Comp", "eex.eexderivatives.eobi.fbe.v14.1.remainingorderdetailscomp", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.request_time_utc = ProtoField.new("Request Time", "eex.eexderivatives.eobi.fbe.v14.1.requesttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.request_time = ProtoField.new("Request Time", "eex.eexderivatives.eobi.fbe.v14.1.requesttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.resting_cxl_qty = ProtoField.new("Resting Cxl Qty", "eex.eexderivatives.eobi.fbe.v14.1.restingcxlqty", ftypes.DOUBLE)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.resting_hidden_qty = ProtoField.new("Resting Hidden Qty", "eex.eexderivatives.eobi.fbe.v14.1.restinghiddenqty", ftypes.DOUBLE)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.sec_mass_stat_grp_comp = ProtoField.new("Sec Mass Stat Grp Comp", "eex.eexderivatives.eobi.fbe.v14.1.secmassstatgrpcomp", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.security_desc = ProtoField.new("Security Desc", "eex.eexderivatives.eobi.fbe.v14.1.securitydesc", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.security_id = ProtoField.new("Security Id", "eex.eexderivatives.eobi.fbe.v14.1.securityid", ftypes.INT64, nil, nil, nil, "Unique instrument identifier")
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.security_mass_status = ProtoField.new("Security Mass Status", "eex.eexderivatives.eobi.fbe.v14.1.securitymassstatus", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.security_mass_trading_event = ProtoField.new("Security Mass Trading Event", "eex.eexderivatives.eobi.fbe.v14.1.securitymasstradingevent", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.security_mass_trading_status = ProtoField.new("Security Mass Trading Status", "eex.eexderivatives.eobi.fbe.v14.1.securitymasstradingstatus", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.security_reference_data_supplement = ProtoField.new("Security Reference Data Supplement", "eex.eexderivatives.eobi.fbe.v14.1.securityreferencedatasupplement", ftypes.UINT32)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.security_status = ProtoField.new("Security Status", "eex.eexderivatives.eobi.fbe.v14.1.securitystatus", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.security_sub_type = ProtoField.new("Security Sub Type", "eex.eexderivatives.eobi.fbe.v14.1.securitysubtype", ftypes.INT32)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.security_trading_event = ProtoField.new("Security Trading Event", "eex.eexderivatives.eobi.fbe.v14.1.securitytradingevent", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.security_trading_status = ProtoField.new("Security Trading Status", "eex.eexderivatives.eobi.fbe.v14.1.securitytradingstatus", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.security_type = ProtoField.new("Security Type", "eex.eexderivatives.eobi.fbe.v14.1.securitytype", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.settl_method = ProtoField.new("Settl Method", "eex.eexderivatives.eobi.fbe.v14.1.settlmethod", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.side = ProtoField.new("Side", "eex.eexderivatives.eobi.fbe.v14.1.side", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.sold_out_indicator = ProtoField.new("Sold Out Indicator", "eex.eexderivatives.eobi.fbe.v14.1.soldoutindicator", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.strike_price = ProtoField.new("Strike Price", "eex.eexderivatives.eobi.fbe.v14.1.strikeprice", ftypes.DOUBLE)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.template_id = ProtoField.new("Template Id", "eex.eexderivatives.eobi.fbe.v14.1.templateid", ftypes.UINT16, nil, nil, nil, "SBE template identifier of the packet header (e.g., 13004 RefreshHeader / 13005 BeaconMessage)")
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.tes_security_mass_status = ProtoField.new("Tes Security Mass Status", "eex.eexderivatives.eobi.fbe.v14.1.tessecuritymassstatus", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.tes_security_status = ProtoField.new("Tes Security Status", "eex.eexderivatives.eobi.fbe.v14.1.tessecuritystatus", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.tes_trad_ses_status = ProtoField.new("Tes Trad Ses Status", "eex.eexderivatives.eobi.fbe.v14.1.testradsesstatus", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.tot_no_orders = ProtoField.new("Tot No Orders", "eex.eexderivatives.eobi.fbe.v14.1.totnoorders", ftypes.UINT16)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trad_ses_status = ProtoField.new("Trad Ses Status", "eex.eexderivatives.eobi.fbe.v14.1.tradsesstatus", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trade_condition = ProtoField.new("Trade Condition", "eex.eexderivatives.eobi.fbe.v14.1.tradecondition", ftypes.UINT16)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trading_hhi_indicator = ProtoField.new("Trading Hhi Indicator", "eex.eexderivatives.eobi.fbe.v14.1.tradinghhiindicator", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trading_session_id = ProtoField.new("Trading Session Id", "eex.eexderivatives.eobi.fbe.v14.1.tradingsessionid", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trading_session_sub_id = ProtoField.new("Trading Session Sub Id", "eex.eexderivatives.eobi.fbe.v14.1.tradingsessionsubid", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trading_style = ProtoField.new("Trading Style", "eex.eexderivatives.eobi.fbe.v14.1.tradingstyle", ftypes.UINT8)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trans_bkd_time_utc = ProtoField.new("Trans Bkd Time", "eex.eexderivatives.eobi.fbe.v14.1.transbkdtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trans_bkd_time = ProtoField.new("Trans Bkd Time", "eex.eexderivatives.eobi.fbe.v14.1.transbkdtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.transact_time_utc = ProtoField.new("Transact Time", "eex.eexderivatives.eobi.fbe.v14.1.transacttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Matching-engine transaction time in nanoseconds since Unix epoch")
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.transact_time = ProtoField.new("Transact Time", "eex.eexderivatives.eobi.fbe.v14.1.transacttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Matching-engine transaction time in nanoseconds since Unix epoch")
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trd_match_id = ProtoField.new("Trd Match Id", "eex.eexderivatives.eobi.fbe.v14.1.trdmatchid", ftypes.UINT32)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trd_reg_ts_execution_time_utc = ProtoField.new("Trd Reg Ts Execution Time", "eex.eexderivatives.eobi.fbe.v14.1.trdregtsexecutiontime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trd_reg_ts_execution_time = ProtoField.new("Trd Reg Ts Execution Time", "eex.eexderivatives.eobi.fbe.v14.1.trdregtsexecutiontime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trd_reg_ts_prev_time_priority_utc = ProtoField.new("Trd Reg Ts Prev Time Priority", "eex.eexderivatives.eobi.fbe.v14.1.trdregtsprevtimepriority.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trd_reg_ts_prev_time_priority = ProtoField.new("Trd Reg Ts Prev Time Priority", "eex.eexderivatives.eobi.fbe.v14.1.trdregtsprevtimepriority", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trd_reg_ts_time_priority_utc = ProtoField.new("Trd Reg Ts Time Priority", "eex.eexderivatives.eobi.fbe.v14.1.trdregtstimepriority.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trd_reg_ts_time_priority = ProtoField.new("Trd Reg Ts Time Priority", "eex.eexderivatives.eobi.fbe.v14.1.trdregtstimepriority", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trd_type = ProtoField.new("Trd Type", "eex.eexderivatives.eobi.fbe.v14.1.trdtype", ftypes.UINT16)

-- Eex EexDerivatives Eobi Fbe 14.1 Framing
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.message = ProtoField.new("Message", "eex.eexderivatives.eobi.fbe.v14.1.message", ftypes.STRING, nil, nil, nil, "Eurex Eobi Message")
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.packet = ProtoField.new("Packet", "eex.eexderivatives.eobi.fbe.v14.1.packet", ftypes.STRING, nil, nil, nil, "Eurex Eobi Packet")
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.packet_header = ProtoField.new("Packet Header", "eex.eexderivatives.eobi.fbe.v14.1.packetheader", ftypes.STRING, nil, nil, nil, "Eurex Eobi Packet Header")

-- Eex EexDerivatives Eobi 14.1 Application Messages
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.add_complex_instrument = ProtoField.new("Add Complex Instrument", "eex.eexderivatives.eobi.fbe.v14.1.addcomplexinstrument", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.add_flexible_instrument = ProtoField.new("Add Flexible Instrument", "eex.eexderivatives.eobi.fbe.v14.1.addflexibleinstrument", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.add_scaled_simple_instrument = ProtoField.new("Add Scaled Simple Instrument", "eex.eexderivatives.eobi.fbe.v14.1.addscaledsimpleinstrument", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.auction_bbo = ProtoField.new("Auction Bbo", "eex.eexderivatives.eobi.fbe.v14.1.auctionbbo", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.auction_clearing_price = ProtoField.new("Auction Clearing Price", "eex.eexderivatives.eobi.fbe.v14.1.auctionclearingprice", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.cross_request = ProtoField.new("Cross Request", "eex.eexderivatives.eobi.fbe.v14.1.crossrequest", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.execution_summary = ProtoField.new("Execution Summary", "eex.eexderivatives.eobi.fbe.v14.1.executionsummary", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.full_order_execution = ProtoField.new("Full Order Execution", "eex.eexderivatives.eobi.fbe.v14.1.fullorderexecution", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.heartbeat = ProtoField.new("Heartbeat", "eex.eexderivatives.eobi.fbe.v14.1.heartbeat", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.instrument_state_change = ProtoField.new("Instrument State Change", "eex.eexderivatives.eobi.fbe.v14.1.instrumentstatechange", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.instrument_summary = ProtoField.new("Instrument Summary", "eex.eexderivatives.eobi.fbe.v14.1.instrumentsummary", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.mass_instrument_state_change = ProtoField.new("Mass Instrument State Change", "eex.eexderivatives.eobi.fbe.v14.1.massinstrumentstatechange", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.order_add = ProtoField.new("Order Add", "eex.eexderivatives.eobi.fbe.v14.1.orderadd", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.order_delete = ProtoField.new("Order Delete", "eex.eexderivatives.eobi.fbe.v14.1.orderdelete", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.order_mass_delete = ProtoField.new("Order Mass Delete", "eex.eexderivatives.eobi.fbe.v14.1.ordermassdelete", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.order_modify = ProtoField.new("Order Modify", "eex.eexderivatives.eobi.fbe.v14.1.ordermodify", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.order_modify_same_prio = ProtoField.new("Order Modify Same Prio", "eex.eexderivatives.eobi.fbe.v14.1.ordermodifysameprio", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.partial_order_execution = ProtoField.new("Partial Order Execution", "eex.eexderivatives.eobi.fbe.v14.1.partialorderexecution", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.product_state_change = ProtoField.new("Product State Change", "eex.eexderivatives.eobi.fbe.v14.1.productstatechange", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.product_summary = ProtoField.new("Product Summary", "eex.eexderivatives.eobi.fbe.v14.1.productsummary", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.quote_request = ProtoField.new("Quote Request", "eex.eexderivatives.eobi.fbe.v14.1.quoterequest", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.snapshot_order = ProtoField.new("Snapshot Order", "eex.eexderivatives.eobi.fbe.v14.1.snapshotorder", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.tes_trade_report = ProtoField.new("Tes Trade Report", "eex.eexderivatives.eobi.fbe.v14.1.testradereport", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.top_of_book = ProtoField.new("Top Of Book", "eex.eexderivatives.eobi.fbe.v14.1.topofbook", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trade_report = ProtoField.new("Trade Report", "eex.eexderivatives.eobi.fbe.v14.1.tradereport", ftypes.STRING)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trade_reversal = ProtoField.new("Trade Reversal", "eex.eexderivatives.eobi.fbe.v14.1.tradereversal", ftypes.STRING)

-- Eex EexDerivatives Eobi Fbe 14.1 Generated Fields
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.instrmt_leg_grp_comp_index = ProtoField.new("Instrmt Leg Grp Comp Index", "eex.eexderivatives.eobi.fbe.v14.1.instrmtleggrpcompindex", ftypes.UINT16)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.md_instrument_entry_grp_comp_index = ProtoField.new("Md Instrument Entry Grp Comp Index", "eex.eexderivatives.eobi.fbe.v14.1.mdinstrumententrygrpcompindex", ftypes.UINT16)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.md_trade_entry_grp_comp_index = ProtoField.new("Md Trade Entry Grp Comp Index", "eex.eexderivatives.eobi.fbe.v14.1.mdtradeentrygrpcompindex", ftypes.UINT16)
omi_eex_eexderivatives_eobi_fbe_v14_1.fields.sec_mass_stat_grp_comp_index = ProtoField.new("Sec Mass Stat Grp Comp Index", "eex.eexderivatives.eobi.fbe.v14.1.secmassstatgrpcompindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_eex_eexderivatives_eobi_fbe_v14_1.experts.undecoded = ProtoExpert.new("eex.eexderivatives.eobi.fbe.v14.1.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_eex_eexderivatives_eobi_fbe_v14_1.experts.trailing_bytes = ProtoExpert.new("eex.eexderivatives.eobi.fbe.v14.1.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_eex_eexderivatives_eobi_fbe_v14_1.experts.body_len_too_small = ProtoExpert.new("eex.eexderivatives.eobi.fbe.v14.1.bodylentoosmall", "Body Len too small to reach the end of its Message Header Comp", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Eex EexDerivatives Eobi Fbe 14.1 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
eex_eexderivatives_eobi_fbe_v14_1.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Eex EexDerivatives Eobi Fbe 14.1 Element Dissection Options
show.application_messages = true
show.structs = true
show.repeating_groups = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Eex EexDerivatives Eobi Fbe 14.1 Show Options
omi_eex_eexderivatives_eobi_fbe_v14_1.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_eex_eexderivatives_eobi_fbe_v14_1.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_eex_eexderivatives_eobi_fbe_v14_1.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_eex_eexderivatives_eobi_fbe_v14_1.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_eex_eexderivatives_eobi_fbe_v14_1.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_eex_eexderivatives_eobi_fbe_v14_1.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_eex_eexderivatives_eobi_fbe_v14_1.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_eex_eexderivatives_eobi_fbe_v14_1.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_eex_eexderivatives_eobi_fbe_v14_1.prefs.show_application_messages then
    show.application_messages = omi_eex_eexderivatives_eobi_fbe_v14_1.prefs.show_application_messages
  end
  if show.headers ~= omi_eex_eexderivatives_eobi_fbe_v14_1.prefs.show_headers then
    show.headers = omi_eex_eexderivatives_eobi_fbe_v14_1.prefs.show_headers
  end
  if show.padding ~= omi_eex_eexderivatives_eobi_fbe_v14_1.prefs.show_padding then
    show.padding = omi_eex_eexderivatives_eobi_fbe_v14_1.prefs.show_padding
  end
  if show.repeating_groups ~= omi_eex_eexderivatives_eobi_fbe_v14_1.prefs.show_repeating_groups then
    show.repeating_groups = omi_eex_eexderivatives_eobi_fbe_v14_1.prefs.show_repeating_groups
  end
  if show.structs ~= omi_eex_eexderivatives_eobi_fbe_v14_1.prefs.show_structs then
    show.structs = omi_eex_eexderivatives_eobi_fbe_v14_1.prefs.show_structs
  end
  if show.indexes ~= omi_eex_eexderivatives_eobi_fbe_v14_1.prefs.show_indexes then
    show.indexes = omi_eex_eexderivatives_eobi_fbe_v14_1.prefs.show_indexes
  end
  if eex_eexderivatives_eobi_fbe_v14_1.timestamp_format ~= omi_eex_eexderivatives_eobi_fbe_v14_1.prefs.timestamp_format then
    eex_eexderivatives_eobi_fbe_v14_1.timestamp_format = omi_eex_eexderivatives_eobi_fbe_v14_1.prefs.timestamp_format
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
-- Eex EexDerivatives Eobi Fbe 14.1 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Aggressor Side

eex_eexderivatives_eobi_fbe_v14_1.aggressor_side = {}

-- Size: Aggressor Side
eex_eexderivatives_eobi_fbe_v14_1.aggressor_side.size = 1

-- Parse: Aggressor Side
eex_eexderivatives_eobi_fbe_v14_1.aggressor_side.parse = TvbRange.uint

-- Display: Aggressor Side
eex_eexderivatives_eobi_fbe_v14_1.aggressor_side.display = function(value)
  if value == 1 then
    return "Aggressor Side: Buy (1)"
  end
  if value == 2 then
    return "Aggressor Side: Sell (2)"
  end
  if value == 0xFF then
    return "Aggressor Side: No Value"
  end

  return "Aggressor Side: Unknown("..value..")"
end

-- Dissect: Aggressor Side
eex_eexderivatives_eobi_fbe_v14_1.aggressor_side.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.aggressor_side.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.aggressor_side.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.aggressor_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.aggressor_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Aggressor Time

eex_eexderivatives_eobi_fbe_v14_1.aggressor_time = {}

-- Size: Aggressor Time
eex_eexderivatives_eobi_fbe_v14_1.aggressor_time.size = 8

-- Parse: Aggressor Time
eex_eexderivatives_eobi_fbe_v14_1.aggressor_time.parse = TvbRange.le_uint64

-- Dissect: Aggressor Time
eex_eexderivatives_eobi_fbe_v14_1.aggressor_time.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.aggressor_time.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.aggressor_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eex_eexderivatives_eobi_fbe_v14_1.fields.aggressor_time
  if eex_eexderivatives_eobi_fbe_v14_1.timestamp_format == 3 then field = omi_eex_eexderivatives_eobi_fbe_v14_1.fields.aggressor_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Aggressor Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Algorithmic Trade Indicator

eex_eexderivatives_eobi_fbe_v14_1.algorithmic_trade_indicator = {}

-- Size: Algorithmic Trade Indicator
eex_eexderivatives_eobi_fbe_v14_1.algorithmic_trade_indicator.size = 1

-- Parse: Algorithmic Trade Indicator
eex_eexderivatives_eobi_fbe_v14_1.algorithmic_trade_indicator.parse = TvbRange.uint

-- Display: Algorithmic Trade Indicator
eex_eexderivatives_eobi_fbe_v14_1.algorithmic_trade_indicator.display = function(value)
  if value == 1 then
    return "Algorithmic Trade Indicator: Algorithmic Trade (1)"
  end
  if value == 0xFF then
    return "Algorithmic Trade Indicator: No Value"
  end

  return "Algorithmic Trade Indicator: Unknown("..value..")"
end

-- Dissect: Algorithmic Trade Indicator
eex_eexderivatives_eobi_fbe_v14_1.algorithmic_trade_indicator.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.algorithmic_trade_indicator.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.algorithmic_trade_indicator.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.algorithmic_trade_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.algorithmic_trade_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Appl Seq Num: Application sequence number per Market Segment / Partition

eex_eexderivatives_eobi_fbe_v14_1.appl_seq_num = {}

-- Size: Appl Seq Num
eex_eexderivatives_eobi_fbe_v14_1.appl_seq_num.size = 4

-- Parse: Appl Seq Num
eex_eexderivatives_eobi_fbe_v14_1.appl_seq_num.parse = TvbRange.le_uint

-- Display: Appl Seq Num
eex_eexderivatives_eobi_fbe_v14_1.appl_seq_num.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Appl Seq Num: No Value"
  end

  return "Appl Seq Num: "..value
end

-- Dissect: Appl Seq Num
eex_eexderivatives_eobi_fbe_v14_1.appl_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.appl_seq_num.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.appl_seq_num.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.appl_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.appl_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Appl Seq Reset Indicator: Indicates whether Application Sequence Number was reset for this Market
-- Segment

eex_eexderivatives_eobi_fbe_v14_1.appl_seq_reset_indicator = {}

-- Size: Appl Seq Reset Indicator
eex_eexderivatives_eobi_fbe_v14_1.appl_seq_reset_indicator.size = 1

-- Parse: Appl Seq Reset Indicator
eex_eexderivatives_eobi_fbe_v14_1.appl_seq_reset_indicator.parse = TvbRange.uint

-- Display: Appl Seq Reset Indicator
eex_eexderivatives_eobi_fbe_v14_1.appl_seq_reset_indicator.display = function(value)
  if value == 0 then
    return "Appl Seq Reset Indicator: No Reset (0)"
  end
  if value == 1 then
    return "Appl Seq Reset Indicator: Reset (1)"
  end
  if value == 0xFF then
    return "Appl Seq Reset Indicator: No Value"
  end

  return "Appl Seq Reset Indicator: Unknown("..value..")"
end

-- Dissect: Appl Seq Reset Indicator
eex_eexderivatives_eobi_fbe_v14_1.appl_seq_reset_indicator.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.appl_seq_reset_indicator.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.appl_seq_reset_indicator.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.appl_seq_reset_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.appl_seq_reset_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Ord Type

eex_eexderivatives_eobi_fbe_v14_1.bid_ord_type = {}

-- Size: Bid Ord Type
eex_eexderivatives_eobi_fbe_v14_1.bid_ord_type.size = 1

-- Parse: Bid Ord Type
eex_eexderivatives_eobi_fbe_v14_1.bid_ord_type.parse = TvbRange.uint

-- Display: Bid Ord Type
eex_eexderivatives_eobi_fbe_v14_1.bid_ord_type.display = function(value)
  if value == 1 then
    return "Bid Ord Type: Market (1)"
  end
  if value == 0xFF then
    return "Bid Ord Type: No Value"
  end

  return "Bid Ord Type: Unknown("..value..")"
end

-- Dissect: Bid Ord Type
eex_eexderivatives_eobi_fbe_v14_1.bid_ord_type.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.bid_ord_type.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.bid_ord_type.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.bid_ord_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.bid_ord_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Px

eex_eexderivatives_eobi_fbe_v14_1.bid_px = {}

-- Size: Bid Px
eex_eexderivatives_eobi_fbe_v14_1.bid_px.size = 8

-- Parse: Bid Px
eex_eexderivatives_eobi_fbe_v14_1.bid_px.parse = TvbRange.le_int64

-- Display: Bid Px
eex_eexderivatives_eobi_fbe_v14_1.bid_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Bid Px: No Value"
  end

  return "Bid Px: "..value
end

-- Translate: Bid Px
eex_eexderivatives_eobi_fbe_v14_1.bid_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Bid Px
eex_eexderivatives_eobi_fbe_v14_1.bid_px.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.bid_px.size
  local range = buffer(offset, length)
  local raw = eex_eexderivatives_eobi_fbe_v14_1.bid_px.parse(range)
  local value = eex_eexderivatives_eobi_fbe_v14_1.bid_px.translate(raw)
  local display = eex_eexderivatives_eobi_fbe_v14_1.bid_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.bid_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size

eex_eexderivatives_eobi_fbe_v14_1.bid_size = {}

-- Size: Bid Size
eex_eexderivatives_eobi_fbe_v14_1.bid_size.size = 8

-- Parse: Bid Size
eex_eexderivatives_eobi_fbe_v14_1.bid_size.parse = TvbRange.le_int64

-- Display: Bid Size
eex_eexderivatives_eobi_fbe_v14_1.bid_size.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Bid Size: No Value"
  end

  return "Bid Size: "..value
end

-- Translate: Bid Size
eex_eexderivatives_eobi_fbe_v14_1.bid_size.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Bid Size
eex_eexderivatives_eobi_fbe_v14_1.bid_size.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.bid_size.size
  local range = buffer(offset, length)
  local raw = eex_eexderivatives_eobi_fbe_v14_1.bid_size.parse(range)
  local value = eex_eexderivatives_eobi_fbe_v14_1.bid_size.translate(raw)
  local display = eex_eexderivatives_eobi_fbe_v14_1.bid_size.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Body Len: Total packet body length in bytes (header + messages)

eex_eexderivatives_eobi_fbe_v14_1.body_len = {}

-- Size: Body Len
eex_eexderivatives_eobi_fbe_v14_1.body_len.size = 2

-- Parse: Body Len
eex_eexderivatives_eobi_fbe_v14_1.body_len.parse = TvbRange.le_uint

-- Display: Body Len
eex_eexderivatives_eobi_fbe_v14_1.body_len.display = function(value)
  -- Check if field has value
  if value == 0xFFFF then
    return "Body Len: No Value"
  end

  return "Body Len: "..value
end

-- Dissect: Body Len
eex_eexderivatives_eobi_fbe_v14_1.body_len.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.body_len.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.body_len.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.body_len.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.body_len, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Completion Indicator: End-of-event marker (0 = more to follow, 1 = last packet of event)

eex_eexderivatives_eobi_fbe_v14_1.completion_indicator = {}

-- Size: Completion Indicator
eex_eexderivatives_eobi_fbe_v14_1.completion_indicator.size = 1

-- Parse: Completion Indicator
eex_eexderivatives_eobi_fbe_v14_1.completion_indicator.parse = TvbRange.uint

-- Display: Completion Indicator
eex_eexderivatives_eobi_fbe_v14_1.completion_indicator.display = function(value)
  if value == 0 then
    return "Completion Indicator: Incomplete (0)"
  end
  if value == 1 then
    return "Completion Indicator: Complete (1)"
  end
  if value == 0xFF then
    return "Completion Indicator: No Value"
  end

  return "Completion Indicator: Unknown("..value..")"
end

-- Dissect: Completion Indicator
eex_eexderivatives_eobi_fbe_v14_1.completion_indicator.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.completion_indicator.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.completion_indicator.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.completion_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.completion_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contract Date

eex_eexderivatives_eobi_fbe_v14_1.contract_date = {}

-- Size: Contract Date
eex_eexderivatives_eobi_fbe_v14_1.contract_date.size = 4

-- Parse: Contract Date
eex_eexderivatives_eobi_fbe_v14_1.contract_date.parse = TvbRange.le_uint

-- Display: Contract Date
eex_eexderivatives_eobi_fbe_v14_1.contract_date.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Contract Date: No Value"
  end

  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Contract Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Contract Date
eex_eexderivatives_eobi_fbe_v14_1.contract_date.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.contract_date.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.contract_date.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.contract_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.contract_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Request Type

eex_eexderivatives_eobi_fbe_v14_1.cross_request_type = {}

-- Size: Cross Request Type
eex_eexderivatives_eobi_fbe_v14_1.cross_request_type.size = 1

-- Parse: Cross Request Type
eex_eexderivatives_eobi_fbe_v14_1.cross_request_type.parse = TvbRange.uint

-- Display: Cross Request Type
eex_eexderivatives_eobi_fbe_v14_1.cross_request_type.display = function(value)
  if value == 1 then
    return "Cross Request Type: Cross Announcement (1)"
  end
  if value == 2 then
    return "Cross Request Type: Liquidity Improvement Cross (2)"
  end
  if value == 0xFF then
    return "Cross Request Type: No Value"
  end

  return "Cross Request Type: Unknown("..value..")"
end

-- Dissect: Cross Request Type
eex_eexderivatives_eobi_fbe_v14_1.cross_request_type.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.cross_request_type.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.cross_request_type.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.cross_request_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.cross_request_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Display Qty

eex_eexderivatives_eobi_fbe_v14_1.display_qty = {}

-- Size: Display Qty
eex_eexderivatives_eobi_fbe_v14_1.display_qty.size = 8

-- Parse: Display Qty
eex_eexderivatives_eobi_fbe_v14_1.display_qty.parse = TvbRange.le_int64

-- Display: Display Qty
eex_eexderivatives_eobi_fbe_v14_1.display_qty.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Display Qty: No Value"
  end

  return "Display Qty: "..value
end

-- Translate: Display Qty
eex_eexderivatives_eobi_fbe_v14_1.display_qty.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Display Qty
eex_eexderivatives_eobi_fbe_v14_1.display_qty.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.display_qty.size
  local range = buffer(offset, length)
  local raw = eex_eexderivatives_eobi_fbe_v14_1.display_qty.parse(range)
  local value = eex_eexderivatives_eobi_fbe_v14_1.display_qty.translate(raw)
  local display = eex_eexderivatives_eobi_fbe_v14_1.display_qty.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.display_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- DSCP: Copy of DSCP from IP protocol header

eex_eexderivatives_eobi_fbe_v14_1.dscp = {}

-- Size: DSCP
eex_eexderivatives_eobi_fbe_v14_1.dscp.size = 1

-- Parse: DSCP
eex_eexderivatives_eobi_fbe_v14_1.dscp.parse = TvbRange.uint

-- Display: DSCP
eex_eexderivatives_eobi_fbe_v14_1.dscp.display = function(value)
  -- Check if field has value
  if value == 0xFF then
    return "DSCP: No Value"
  end

  return "DSCP: "..value
end

-- Dissect: DSCP
eex_eexderivatives_eobi_fbe_v14_1.dscp.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.dscp.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.dscp.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.dscp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.dscp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Id

eex_eexderivatives_eobi_fbe_v14_1.exec_id = {}

-- Size: Exec Id
eex_eexderivatives_eobi_fbe_v14_1.exec_id.size = 8

-- Parse: Exec Id
eex_eexderivatives_eobi_fbe_v14_1.exec_id.parse = TvbRange.le_uint64

-- Dissect: Exec Id
eex_eexderivatives_eobi_fbe_v14_1.exec_id.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.exec_id.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.exec_id.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eex_eexderivatives_eobi_fbe_v14_1.fields.exec_id
  if eex_eexderivatives_eobi_fbe_v14_1.timestamp_format == 3 then field = omi_eex_eexderivatives_eobi_fbe_v14_1.fields.exec_id_utc end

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

-- ***********************************************************************
-- Exercise Style

eex_eexderivatives_eobi_fbe_v14_1.exercise_style = {}

-- Size: Exercise Style
eex_eexderivatives_eobi_fbe_v14_1.exercise_style.size = 1

-- Parse: Exercise Style
eex_eexderivatives_eobi_fbe_v14_1.exercise_style.parse = TvbRange.uint

-- Display: Exercise Style
eex_eexderivatives_eobi_fbe_v14_1.exercise_style.display = function(value)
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
eex_eexderivatives_eobi_fbe_v14_1.exercise_style.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.exercise_style.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.exercise_style.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.exercise_style.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.exercise_style, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fast Market Indicator

eex_eexderivatives_eobi_fbe_v14_1.fast_market_indicator = {}

-- Size: Fast Market Indicator
eex_eexderivatives_eobi_fbe_v14_1.fast_market_indicator.size = 1

-- Parse: Fast Market Indicator
eex_eexderivatives_eobi_fbe_v14_1.fast_market_indicator.parse = TvbRange.uint

-- Display: Fast Market Indicator
eex_eexderivatives_eobi_fbe_v14_1.fast_market_indicator.display = function(value)
  if value == 0 then
    return "Fast Market Indicator: No (0)"
  end
  if value == 1 then
    return "Fast Market Indicator: Yes (1)"
  end
  if value == 0xFF then
    return "Fast Market Indicator: No Value"
  end

  return "Fast Market Indicator: Unknown("..value..")"
end

-- Dissect: Fast Market Indicator
eex_eexderivatives_eobi_fbe_v14_1.fast_market_indicator.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.fast_market_indicator.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.fast_market_indicator.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.fast_market_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.fast_market_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Hhi Indicator

eex_eexderivatives_eobi_fbe_v14_1.hhi_indicator = {}

-- Size: Hhi Indicator
eex_eexderivatives_eobi_fbe_v14_1.hhi_indicator.size = 1

-- Parse: Hhi Indicator
eex_eexderivatives_eobi_fbe_v14_1.hhi_indicator.parse = TvbRange.int

-- Display: Hhi Indicator
eex_eexderivatives_eobi_fbe_v14_1.hhi_indicator.display = function(value)
  if value == -1 then
    return "Hhi Indicator: No Update (-1)"
  end
  if value == 0x80 then
    return "Hhi Indicator: No Value"
  end

  return "Hhi Indicator: Unknown("..value..")"
end

-- Dissect: Hhi Indicator
eex_eexderivatives_eobi_fbe_v14_1.hhi_indicator.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.hhi_indicator.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.hhi_indicator.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.hhi_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.hhi_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Px

eex_eexderivatives_eobi_fbe_v14_1.high_px = {}

-- Size: High Px
eex_eexderivatives_eobi_fbe_v14_1.high_px.size = 8

-- Parse: High Px
eex_eexderivatives_eobi_fbe_v14_1.high_px.parse = TvbRange.le_int64

-- Display: High Px
eex_eexderivatives_eobi_fbe_v14_1.high_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "High Px: No Value"
  end

  return "High Px: "..value
end

-- Translate: High Px
eex_eexderivatives_eobi_fbe_v14_1.high_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: High Px
eex_eexderivatives_eobi_fbe_v14_1.high_px.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.high_px.size
  local range = buffer(offset, length)
  local raw = eex_eexderivatives_eobi_fbe_v14_1.high_px.parse(range)
  local value = eex_eexderivatives_eobi_fbe_v14_1.high_px.translate(raw)
  local display = eex_eexderivatives_eobi_fbe_v14_1.high_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.high_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Qty

eex_eexderivatives_eobi_fbe_v14_1.imbalance_qty = {}

-- Size: Imbalance Qty
eex_eexderivatives_eobi_fbe_v14_1.imbalance_qty.size = 8

-- Parse: Imbalance Qty
eex_eexderivatives_eobi_fbe_v14_1.imbalance_qty.parse = TvbRange.le_int64

-- Display: Imbalance Qty
eex_eexderivatives_eobi_fbe_v14_1.imbalance_qty.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Imbalance Qty: No Value"
  end

  return "Imbalance Qty: "..value
end

-- Translate: Imbalance Qty
eex_eexderivatives_eobi_fbe_v14_1.imbalance_qty.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Imbalance Qty
eex_eexderivatives_eobi_fbe_v14_1.imbalance_qty.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.imbalance_qty.size
  local range = buffer(offset, length)
  local raw = eex_eexderivatives_eobi_fbe_v14_1.imbalance_qty.parse(range)
  local value = eex_eexderivatives_eobi_fbe_v14_1.imbalance_qty.translate(raw)
  local display = eex_eexderivatives_eobi_fbe_v14_1.imbalance_qty.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.imbalance_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Implied Market Indicator

eex_eexderivatives_eobi_fbe_v14_1.implied_market_indicator = {}

-- Size: Implied Market Indicator
eex_eexderivatives_eobi_fbe_v14_1.implied_market_indicator.size = 1

-- Parse: Implied Market Indicator
eex_eexderivatives_eobi_fbe_v14_1.implied_market_indicator.parse = TvbRange.uint

-- Display: Implied Market Indicator
eex_eexderivatives_eobi_fbe_v14_1.implied_market_indicator.display = function(value)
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
eex_eexderivatives_eobi_fbe_v14_1.implied_market_indicator.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.implied_market_indicator.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.implied_market_indicator.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.implied_market_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.implied_market_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Input Source

eex_eexderivatives_eobi_fbe_v14_1.input_source = {}

-- Size: Input Source
eex_eexderivatives_eobi_fbe_v14_1.input_source.size = 1

-- Parse: Input Source
eex_eexderivatives_eobi_fbe_v14_1.input_source.parse = TvbRange.uint

-- Display: Input Source
eex_eexderivatives_eobi_fbe_v14_1.input_source.display = function(value)
  if value == 1 then
    return "Input Source: Clip Client Broker (1)"
  end
  if value == 0xFF then
    return "Input Source: No Value"
  end

  return "Input Source: Unknown("..value..")"
end

-- Dissect: Input Source
eex_eexderivatives_eobi_fbe_v14_1.input_source.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.input_source.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.input_source.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.input_source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.input_source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Scope Product Complex

eex_eexderivatives_eobi_fbe_v14_1.instrument_scope_product_complex = {}

-- Size: Instrument Scope Product Complex
eex_eexderivatives_eobi_fbe_v14_1.instrument_scope_product_complex.size = 1

-- Parse: Instrument Scope Product Complex
eex_eexderivatives_eobi_fbe_v14_1.instrument_scope_product_complex.parse = TvbRange.uint

-- Display: Instrument Scope Product Complex
eex_eexderivatives_eobi_fbe_v14_1.instrument_scope_product_complex.display = function(value)
  if value == 1 then
    return "Instrument Scope Product Complex: Simple Instrument (1)"
  end
  if value == 2 then
    return "Instrument Scope Product Complex: Standard Option Strategy (2)"
  end
  if value == 3 then
    return "Instrument Scope Product Complex: Non Standard Option Strategy (3)"
  end
  if value == 4 then
    return "Instrument Scope Product Complex: Volatility Strategy (4)"
  end
  if value == 5 then
    return "Instrument Scope Product Complex: Futures Spread (5)"
  end
  if value == 6 then
    return "Instrument Scope Product Complex: Inter Product Spread (6)"
  end
  if value == 7 then
    return "Instrument Scope Product Complex: Standard Futures Strategy (7)"
  end
  if value == 8 then
    return "Instrument Scope Product Complex: Pack And Bundle (8)"
  end
  if value == 9 then
    return "Instrument Scope Product Complex: Strip (9)"
  end
  if value == 10 then
    return "Instrument Scope Product Complex: Flexible Instrument (10)"
  end
  if value == 11 then
    return "Instrument Scope Product Complex: Commodity Strip (11)"
  end
  if value == 12 then
    return "Instrument Scope Product Complex: Scaled Simple Instrument (12)"
  end
  if value == 13 then
    return "Instrument Scope Product Complex: Non Standard Volatility Strategy (13)"
  end
  if value == 14 then
    return "Instrument Scope Product Complex: Total Return Future Strategy (14)"
  end
  if value == 0xFF then
    return "Instrument Scope Product Complex: No Value"
  end

  return "Instrument Scope Product Complex: Unknown("..value..")"
end

-- Dissect: Instrument Scope Product Complex
eex_eexderivatives_eobi_fbe_v14_1.instrument_scope_product_complex.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.instrument_scope_product_complex.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.instrument_scope_product_complex.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.instrument_scope_product_complex.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.instrument_scope_product_complex, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Fragment

eex_eexderivatives_eobi_fbe_v14_1.last_fragment = {}

-- Size: Last Fragment
eex_eexderivatives_eobi_fbe_v14_1.last_fragment.size = 1

-- Parse: Last Fragment
eex_eexderivatives_eobi_fbe_v14_1.last_fragment.parse = TvbRange.uint

-- Display: Last Fragment
eex_eexderivatives_eobi_fbe_v14_1.last_fragment.display = function(value)
  if value == 0 then
    return "Last Fragment: N (0)"
  end
  if value == 1 then
    return "Last Fragment: Y (1)"
  end
  if value == 0xFF then
    return "Last Fragment: No Value"
  end

  return "Last Fragment: Unknown("..value..")"
end

-- Dissect: Last Fragment
eex_eexderivatives_eobi_fbe_v14_1.last_fragment.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.last_fragment.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.last_fragment.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.last_fragment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.last_fragment, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Msg Seq Num Processed: Last message sequence number that was processed, regardless of
-- message type

eex_eexderivatives_eobi_fbe_v14_1.last_msg_seq_num_processed = {}

-- Size: Last Msg Seq Num Processed
eex_eexderivatives_eobi_fbe_v14_1.last_msg_seq_num_processed.size = 4

-- Parse: Last Msg Seq Num Processed
eex_eexderivatives_eobi_fbe_v14_1.last_msg_seq_num_processed.parse = TvbRange.le_uint

-- Display: Last Msg Seq Num Processed
eex_eexderivatives_eobi_fbe_v14_1.last_msg_seq_num_processed.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Last Msg Seq Num Processed: No Value"
  end

  return "Last Msg Seq Num Processed: "..value
end

-- Dissect: Last Msg Seq Num Processed
eex_eexderivatives_eobi_fbe_v14_1.last_msg_seq_num_processed.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.last_msg_seq_num_processed.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.last_msg_seq_num_processed.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.last_msg_seq_num_processed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.last_msg_seq_num_processed, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Px

eex_eexderivatives_eobi_fbe_v14_1.last_px = {}

-- Size: Last Px
eex_eexderivatives_eobi_fbe_v14_1.last_px.size = 8

-- Parse: Last Px
eex_eexderivatives_eobi_fbe_v14_1.last_px.parse = TvbRange.le_int64

-- Display: Last Px
eex_eexderivatives_eobi_fbe_v14_1.last_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Last Px: No Value"
  end

  return "Last Px: "..value
end

-- Translate: Last Px
eex_eexderivatives_eobi_fbe_v14_1.last_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Last Px
eex_eexderivatives_eobi_fbe_v14_1.last_px.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.last_px.size
  local range = buffer(offset, length)
  local raw = eex_eexderivatives_eobi_fbe_v14_1.last_px.parse(range)
  local value = eex_eexderivatives_eobi_fbe_v14_1.last_px.translate(raw)
  local display = eex_eexderivatives_eobi_fbe_v14_1.last_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.last_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Qty: Total executed matched quantity of this match event

eex_eexderivatives_eobi_fbe_v14_1.last_qty = {}

-- Size: Last Qty
eex_eexderivatives_eobi_fbe_v14_1.last_qty.size = 8

-- Parse: Last Qty
eex_eexderivatives_eobi_fbe_v14_1.last_qty.parse = TvbRange.le_int64

-- Display: Last Qty
eex_eexderivatives_eobi_fbe_v14_1.last_qty.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Last Qty: No Value"
  end

  return "Last Qty: "..value
end

-- Translate: Last Qty
eex_eexderivatives_eobi_fbe_v14_1.last_qty.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Last Qty
eex_eexderivatives_eobi_fbe_v14_1.last_qty.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.last_qty.size
  local range = buffer(offset, length)
  local raw = eex_eexderivatives_eobi_fbe_v14_1.last_qty.parse(range)
  local value = eex_eexderivatives_eobi_fbe_v14_1.last_qty.translate(raw)
  local display = eex_eexderivatives_eobi_fbe_v14_1.last_qty.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.last_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Update Time

eex_eexderivatives_eobi_fbe_v14_1.last_update_time = {}

-- Size: Last Update Time
eex_eexderivatives_eobi_fbe_v14_1.last_update_time.size = 8

-- Parse: Last Update Time
eex_eexderivatives_eobi_fbe_v14_1.last_update_time.parse = TvbRange.le_uint64

-- Dissect: Last Update Time
eex_eexderivatives_eobi_fbe_v14_1.last_update_time.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.last_update_time.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.last_update_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eex_eexderivatives_eobi_fbe_v14_1.fields.last_update_time
  if eex_eexderivatives_eobi_fbe_v14_1.timestamp_format == 3 then field = omi_eex_eexderivatives_eobi_fbe_v14_1.fields.last_update_time_utc end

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

-- ***********************************************************************
-- Leg Price

eex_eexderivatives_eobi_fbe_v14_1.leg_price = {}

-- Size: Leg Price
eex_eexderivatives_eobi_fbe_v14_1.leg_price.size = 8

-- Parse: Leg Price
eex_eexderivatives_eobi_fbe_v14_1.leg_price.parse = TvbRange.le_int64

-- Display: Leg Price
eex_eexderivatives_eobi_fbe_v14_1.leg_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Leg Price: No Value"
  end

  return "Leg Price: "..value
end

-- Translate: Leg Price
eex_eexderivatives_eobi_fbe_v14_1.leg_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Leg Price
eex_eexderivatives_eobi_fbe_v14_1.leg_price.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.leg_price.size
  local range = buffer(offset, length)
  local raw = eex_eexderivatives_eobi_fbe_v14_1.leg_price.parse(range)
  local value = eex_eexderivatives_eobi_fbe_v14_1.leg_price.translate(raw)
  local display = eex_eexderivatives_eobi_fbe_v14_1.leg_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.leg_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio Multiplier

eex_eexderivatives_eobi_fbe_v14_1.leg_ratio_multiplier = {}

-- Size: Leg Ratio Multiplier
eex_eexderivatives_eobi_fbe_v14_1.leg_ratio_multiplier.size = 4

-- Parse: Leg Ratio Multiplier
eex_eexderivatives_eobi_fbe_v14_1.leg_ratio_multiplier.parse = TvbRange.le_uint

-- Display: Leg Ratio Multiplier
eex_eexderivatives_eobi_fbe_v14_1.leg_ratio_multiplier.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Leg Ratio Multiplier: No Value"
  end

  return "Leg Ratio Multiplier: "..value
end

-- Dissect: Leg Ratio Multiplier
eex_eexderivatives_eobi_fbe_v14_1.leg_ratio_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.leg_ratio_multiplier.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.leg_ratio_multiplier.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.leg_ratio_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.leg_ratio_multiplier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio Qty

eex_eexderivatives_eobi_fbe_v14_1.leg_ratio_qty = {}

-- Size: Leg Ratio Qty
eex_eexderivatives_eobi_fbe_v14_1.leg_ratio_qty.size = 4

-- Parse: Leg Ratio Qty
eex_eexderivatives_eobi_fbe_v14_1.leg_ratio_qty.parse = TvbRange.le_int

-- Display: Leg Ratio Qty
eex_eexderivatives_eobi_fbe_v14_1.leg_ratio_qty.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Leg Ratio Qty: No Value"
  end

  return "Leg Ratio Qty: "..value
end

-- Dissect: Leg Ratio Qty
eex_eexderivatives_eobi_fbe_v14_1.leg_ratio_qty.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.leg_ratio_qty.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.leg_ratio_qty.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.leg_ratio_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.leg_ratio_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Security Id

eex_eexderivatives_eobi_fbe_v14_1.leg_security_id = {}

-- Size: Leg Security Id
eex_eexderivatives_eobi_fbe_v14_1.leg_security_id.size = 8

-- Parse: Leg Security Id
eex_eexderivatives_eobi_fbe_v14_1.leg_security_id.parse = TvbRange.le_int64

-- Display: Leg Security Id
eex_eexderivatives_eobi_fbe_v14_1.leg_security_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Leg Security Id: No Value"
  end

  return "Leg Security Id: "..value
end

-- Dissect: Leg Security Id
eex_eexderivatives_eobi_fbe_v14_1.leg_security_id.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.leg_security_id.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.leg_security_id.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.leg_security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.leg_security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Security Type

eex_eexderivatives_eobi_fbe_v14_1.leg_security_type = {}

-- Size: Leg Security Type
eex_eexderivatives_eobi_fbe_v14_1.leg_security_type.size = 1

-- Parse: Leg Security Type
eex_eexderivatives_eobi_fbe_v14_1.leg_security_type.parse = TvbRange.uint

-- Display: Leg Security Type
eex_eexderivatives_eobi_fbe_v14_1.leg_security_type.display = function(value)
  if value == 1 then
    return "Leg Security Type: Leg Security Multi Leg (1)"
  end
  if value == 2 then
    return "Leg Security Type: Leg Security Underlying Leg (2)"
  end
  if value == 0xFF then
    return "Leg Security Type: No Value"
  end

  return "Leg Security Type: Unknown("..value..")"
end

-- Dissect: Leg Security Type
eex_eexderivatives_eobi_fbe_v14_1.leg_security_type.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.leg_security_type.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.leg_security_type.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.leg_security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.leg_security_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Side

eex_eexderivatives_eobi_fbe_v14_1.leg_side = {}

-- Size: Leg Side
eex_eexderivatives_eobi_fbe_v14_1.leg_side.size = 1

-- Parse: Leg Side
eex_eexderivatives_eobi_fbe_v14_1.leg_side.parse = TvbRange.uint

-- Display: Leg Side
eex_eexderivatives_eobi_fbe_v14_1.leg_side.display = function(value)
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
eex_eexderivatives_eobi_fbe_v14_1.leg_side.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.leg_side.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.leg_side.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.leg_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.leg_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Symbol

eex_eexderivatives_eobi_fbe_v14_1.leg_symbol = {}

-- Size: Leg Symbol
eex_eexderivatives_eobi_fbe_v14_1.leg_symbol.size = 4

-- Parse: Leg Symbol
eex_eexderivatives_eobi_fbe_v14_1.leg_symbol.parse = TvbRange.le_int

-- Display: Leg Symbol
eex_eexderivatives_eobi_fbe_v14_1.leg_symbol.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Leg Symbol: No Value"
  end

  return "Leg Symbol: "..value
end

-- Dissect: Leg Symbol
eex_eexderivatives_eobi_fbe_v14_1.leg_symbol.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.leg_symbol.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.leg_symbol.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.leg_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.leg_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Px

eex_eexderivatives_eobi_fbe_v14_1.low_px = {}

-- Size: Low Px
eex_eexderivatives_eobi_fbe_v14_1.low_px.size = 8

-- Parse: Low Px
eex_eexderivatives_eobi_fbe_v14_1.low_px.parse = TvbRange.le_int64

-- Display: Low Px
eex_eexderivatives_eobi_fbe_v14_1.low_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Low Px: No Value"
  end

  return "Low Px: "..value
end

-- Translate: Low Px
eex_eexderivatives_eobi_fbe_v14_1.low_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Low Px
eex_eexderivatives_eobi_fbe_v14_1.low_px.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.low_px.size
  local range = buffer(offset, length)
  local raw = eex_eexderivatives_eobi_fbe_v14_1.low_px.parse(range)
  local value = eex_eexderivatives_eobi_fbe_v14_1.low_px.translate(raw)
  local display = eex_eexderivatives_eobi_fbe_v14_1.low_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.low_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Condition

eex_eexderivatives_eobi_fbe_v14_1.market_condition = {}

-- Size: Market Condition
eex_eexderivatives_eobi_fbe_v14_1.market_condition.size = 1

-- Parse: Market Condition
eex_eexderivatives_eobi_fbe_v14_1.market_condition.parse = TvbRange.uint

-- Display: Market Condition
eex_eexderivatives_eobi_fbe_v14_1.market_condition.display = function(value)
  if value == 0 then
    return "Market Condition: Normal (0)"
  end
  if value == 1 then
    return "Market Condition: Stressed (1)"
  end
  if value == 0xFF then
    return "Market Condition: No Value"
  end

  return "Market Condition: Unknown("..value..")"
end

-- Dissect: Market Condition
eex_eexderivatives_eobi_fbe_v14_1.market_condition.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.market_condition.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.market_condition.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.market_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.market_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Segment Id: Market Segment identifier for the partition

eex_eexderivatives_eobi_fbe_v14_1.market_segment_id = {}

-- Size: Market Segment Id
eex_eexderivatives_eobi_fbe_v14_1.market_segment_id.size = 4

-- Parse: Market Segment Id
eex_eexderivatives_eobi_fbe_v14_1.market_segment_id.parse = TvbRange.le_int

-- Display: Market Segment Id
eex_eexderivatives_eobi_fbe_v14_1.market_segment_id.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Market Segment Id: No Value"
  end

  return "Market Segment Id: "..value
end

-- Dissect: Market Segment Id
eex_eexderivatives_eobi_fbe_v14_1.market_segment_id.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.market_segment_id.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.market_segment_id.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.market_segment_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.market_segment_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mass Market Condition

eex_eexderivatives_eobi_fbe_v14_1.mass_market_condition = {}

-- Size: Mass Market Condition
eex_eexderivatives_eobi_fbe_v14_1.mass_market_condition.size = 1

-- Parse: Mass Market Condition
eex_eexderivatives_eobi_fbe_v14_1.mass_market_condition.parse = TvbRange.uint

-- Display: Mass Market Condition
eex_eexderivatives_eobi_fbe_v14_1.mass_market_condition.display = function(value)
  if value == 0 then
    return "Mass Market Condition: Normal (0)"
  end
  if value == 1 then
    return "Mass Market Condition: Stressed (1)"
  end
  if value == 0xFF then
    return "Mass Market Condition: No Value"
  end

  return "Mass Market Condition: Unknown("..value..")"
end

-- Dissect: Mass Market Condition
eex_eexderivatives_eobi_fbe_v14_1.mass_market_condition.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.mass_market_condition.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.mass_market_condition.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.mass_market_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.mass_market_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mass Sold Out Indicator

eex_eexderivatives_eobi_fbe_v14_1.mass_sold_out_indicator = {}

-- Size: Mass Sold Out Indicator
eex_eexderivatives_eobi_fbe_v14_1.mass_sold_out_indicator.size = 1

-- Parse: Mass Sold Out Indicator
eex_eexderivatives_eobi_fbe_v14_1.mass_sold_out_indicator.parse = TvbRange.uint

-- Display: Mass Sold Out Indicator
eex_eexderivatives_eobi_fbe_v14_1.mass_sold_out_indicator.display = function(value)
  if value == 1 then
    return "Mass Sold Out Indicator: Sold Out (1)"
  end
  if value == 0xFF then
    return "Mass Sold Out Indicator: No Value"
  end

  return "Mass Sold Out Indicator: Unknown("..value..")"
end

-- Dissect: Mass Sold Out Indicator
eex_eexderivatives_eobi_fbe_v14_1.mass_sold_out_indicator.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.mass_sold_out_indicator.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.mass_sold_out_indicator.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.mass_sold_out_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.mass_sold_out_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Sub Type

eex_eexderivatives_eobi_fbe_v14_1.match_sub_type = {}

-- Size: Match Sub Type
eex_eexderivatives_eobi_fbe_v14_1.match_sub_type.size = 1

-- Parse: Match Sub Type
eex_eexderivatives_eobi_fbe_v14_1.match_sub_type.parse = TvbRange.uint

-- Display: Match Sub Type
eex_eexderivatives_eobi_fbe_v14_1.match_sub_type.display = function(value)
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
  if value == 5 then
    return "Match Sub Type: Ipo Auction (5)"
  end
  if value == 6 then
    return "Match Sub Type: Retail Auction Vola Trade (6)"
  end
  if value == 0xFF then
    return "Match Sub Type: No Value"
  end

  return "Match Sub Type: Unknown("..value..")"
end

-- Dissect: Match Sub Type
eex_eexderivatives_eobi_fbe_v14_1.match_sub_type.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.match_sub_type.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.match_sub_type.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.match_sub_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.match_sub_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Type

eex_eexderivatives_eobi_fbe_v14_1.match_type = {}

-- Size: Match Type
eex_eexderivatives_eobi_fbe_v14_1.match_type.size = 1

-- Parse: Match Type
eex_eexderivatives_eobi_fbe_v14_1.match_type.parse = TvbRange.uint

-- Display: Match Type
eex_eexderivatives_eobi_fbe_v14_1.match_type.display = function(value)
  if value == 3 then
    return "Match Type: Confirmed Trade Report (3)"
  end
  if value == 5 then
    return "Match Type: Cross Auction (5)"
  end
  if value == 7 then
    return "Match Type: Call Auction (7)"
  end
  if value == 13 then
    return "Match Type: Liquidity Improvement Cross (13)"
  end
  if value == 14 then
    return "Match Type: Continuous Auction (14)"
  end
  if value == 0xFF then
    return "Match Type: No Value"
  end

  return "Match Type: Unknown("..value..")"
end

-- Dissect: Match Type
eex_eexderivatives_eobi_fbe_v14_1.match_type.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.match_type.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.match_type.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.match_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.match_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maturity Date

eex_eexderivatives_eobi_fbe_v14_1.maturity_date = {}

-- Size: Maturity Date
eex_eexderivatives_eobi_fbe_v14_1.maturity_date.size = 4

-- Parse: Maturity Date
eex_eexderivatives_eobi_fbe_v14_1.maturity_date.parse = TvbRange.le_uint

-- Display: Maturity Date
eex_eexderivatives_eobi_fbe_v14_1.maturity_date.display = function(value)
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
eex_eexderivatives_eobi_fbe_v14_1.maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.maturity_date.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.maturity_date.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.maturity_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.maturity_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Px

eex_eexderivatives_eobi_fbe_v14_1.md_entry_px = {}

-- Size: Md Entry Px
eex_eexderivatives_eobi_fbe_v14_1.md_entry_px.size = 8

-- Parse: Md Entry Px
eex_eexderivatives_eobi_fbe_v14_1.md_entry_px.parse = TvbRange.le_int64

-- Display: Md Entry Px
eex_eexderivatives_eobi_fbe_v14_1.md_entry_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Md Entry Px: No Value"
  end

  return "Md Entry Px: "..value
end

-- Translate: Md Entry Px
eex_eexderivatives_eobi_fbe_v14_1.md_entry_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Md Entry Px
eex_eexderivatives_eobi_fbe_v14_1.md_entry_px.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.md_entry_px.size
  local range = buffer(offset, length)
  local raw = eex_eexderivatives_eobi_fbe_v14_1.md_entry_px.parse(range)
  local value = eex_eexderivatives_eobi_fbe_v14_1.md_entry_px.translate(raw)
  local display = eex_eexderivatives_eobi_fbe_v14_1.md_entry_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.md_entry_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Size

eex_eexderivatives_eobi_fbe_v14_1.md_entry_size = {}

-- Size: Md Entry Size
eex_eexderivatives_eobi_fbe_v14_1.md_entry_size.size = 8

-- Parse: Md Entry Size
eex_eexderivatives_eobi_fbe_v14_1.md_entry_size.parse = TvbRange.le_int64

-- Display: Md Entry Size
eex_eexderivatives_eobi_fbe_v14_1.md_entry_size.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Md Entry Size: No Value"
  end

  return "Md Entry Size: "..value
end

-- Translate: Md Entry Size
eex_eexderivatives_eobi_fbe_v14_1.md_entry_size.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Md Entry Size
eex_eexderivatives_eobi_fbe_v14_1.md_entry_size.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.md_entry_size.size
  local range = buffer(offset, length)
  local raw = eex_eexderivatives_eobi_fbe_v14_1.md_entry_size.parse(range)
  local value = eex_eexderivatives_eobi_fbe_v14_1.md_entry_size.translate(raw)
  local display = eex_eexderivatives_eobi_fbe_v14_1.md_entry_size.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.md_entry_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Type

eex_eexderivatives_eobi_fbe_v14_1.md_entry_type = {}

-- Size: Md Entry Type
eex_eexderivatives_eobi_fbe_v14_1.md_entry_type.size = 1

-- Parse: Md Entry Type
eex_eexderivatives_eobi_fbe_v14_1.md_entry_type.parse = TvbRange.uint

-- Display: Md Entry Type
eex_eexderivatives_eobi_fbe_v14_1.md_entry_type.display = function(value)
  if value == 2 then
    return "Md Entry Type: Trade (2)"
  end
  if value == 4 then
    return "Md Entry Type: Opening Price (4)"
  end
  if value == 5 then
    return "Md Entry Type: Closing Price (5)"
  end
  if value == 7 then
    return "Md Entry Type: High Price (7)"
  end
  if value == 8 then
    return "Md Entry Type: Low Price (8)"
  end
  if value == 66 then
    return "Md Entry Type: Trade Volume (66)"
  end
  if value == 101 then
    return "Md Entry Type: Previous Closing Price (101)"
  end
  if value == 200 then
    return "Md Entry Type: Opening Auction (200)"
  end
  if value == 201 then
    return "Md Entry Type: Intraday Auction (201)"
  end
  if value == 202 then
    return "Md Entry Type: Circuit Breaker Auction (202)"
  end
  if value == 203 then
    return "Md Entry Type: Closing Auction (203)"
  end
  if value == 204 then
    return "Md Entry Type: Ipo Auction (204)"
  end
  if value == 205 then
    return "Md Entry Type: Retail Auction (205)"
  end
  if value == 0xFF then
    return "Md Entry Type: No Value"
  end

  return "Md Entry Type: Unknown("..value..")"
end

-- Dissect: Md Entry Type
eex_eexderivatives_eobi_fbe_v14_1.md_entry_type.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.md_entry_type.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.md_entry_type.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.md_entry_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.md_entry_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Origin Type

eex_eexderivatives_eobi_fbe_v14_1.md_origin_type = {}

-- Size: Md Origin Type
eex_eexderivatives_eobi_fbe_v14_1.md_origin_type.size = 1

-- Parse: Md Origin Type
eex_eexderivatives_eobi_fbe_v14_1.md_origin_type.parse = TvbRange.uint

-- Display: Md Origin Type
eex_eexderivatives_eobi_fbe_v14_1.md_origin_type.display = function(value)
  if value == 0 then
    return "Md Origin Type: Book (0)"
  end
  if value == 1 then
    return "Md Origin Type: Off Book (1)"
  end
  if value == 0xFF then
    return "Md Origin Type: No Value"
  end

  return "Md Origin Type: Unknown("..value..")"
end

-- Dissect: Md Origin Type
eex_eexderivatives_eobi_fbe_v14_1.md_origin_type.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.md_origin_type.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.md_origin_type.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.md_origin_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.md_origin_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Seq Num: Per-packet sequence number; 0xFFFFFFFF for unsequenced packets (heartbeats)

eex_eexderivatives_eobi_fbe_v14_1.msg_seq_num = {}

-- Size: Msg Seq Num
eex_eexderivatives_eobi_fbe_v14_1.msg_seq_num.size = 4

-- Parse: Msg Seq Num
eex_eexderivatives_eobi_fbe_v14_1.msg_seq_num.parse = TvbRange.le_uint

-- Display: Msg Seq Num
eex_eexderivatives_eobi_fbe_v14_1.msg_seq_num.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Msg Seq Num: No Value"
  end

  return "Msg Seq Num: "..value
end

-- Dissect: Msg Seq Num
eex_eexderivatives_eobi_fbe_v14_1.msg_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.msg_seq_num.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.msg_seq_num.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.msg_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.msg_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Multi Leg Price Model

eex_eexderivatives_eobi_fbe_v14_1.multi_leg_price_model = {}

-- Size: Multi Leg Price Model
eex_eexderivatives_eobi_fbe_v14_1.multi_leg_price_model.size = 1

-- Parse: Multi Leg Price Model
eex_eexderivatives_eobi_fbe_v14_1.multi_leg_price_model.parse = TvbRange.uint

-- Display: Multi Leg Price Model
eex_eexderivatives_eobi_fbe_v14_1.multi_leg_price_model.display = function(value)
  if value == 0 then
    return "Multi Leg Price Model: Standard (0)"
  end
  if value == 1 then
    return "Multi Leg Price Model: User Defined (1)"
  end
  if value == 0xFF then
    return "Multi Leg Price Model: No Value"
  end

  return "Multi Leg Price Model: Unknown("..value..")"
end

-- Dissect: Multi Leg Price Model
eex_eexderivatives_eobi_fbe_v14_1.multi_leg_price_model.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.multi_leg_price_model.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.multi_leg_price_model.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.multi_leg_price_model.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.multi_leg_price_model, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Multi Leg Reporting Type

eex_eexderivatives_eobi_fbe_v14_1.multi_leg_reporting_type = {}

-- Size: Multi Leg Reporting Type
eex_eexderivatives_eobi_fbe_v14_1.multi_leg_reporting_type.size = 1

-- Parse: Multi Leg Reporting Type
eex_eexderivatives_eobi_fbe_v14_1.multi_leg_reporting_type.parse = TvbRange.uint

-- Display: Multi Leg Reporting Type
eex_eexderivatives_eobi_fbe_v14_1.multi_leg_reporting_type.display = function(value)
  if value == 1 then
    return "Multi Leg Reporting Type: Single Security (1)"
  end
  if value == 2 then
    return "Multi Leg Reporting Type: Individual Leg Of A Multi Leg Security (2)"
  end
  if value == 3 then
    return "Multi Leg Reporting Type: Multi Leg Security (3)"
  end
  if value == 0xFF then
    return "Multi Leg Reporting Type: No Value"
  end

  return "Multi Leg Reporting Type: Unknown("..value..")"
end

-- Dissect: Multi Leg Reporting Type
eex_eexderivatives_eobi_fbe_v14_1.multi_leg_reporting_type.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.multi_leg_reporting_type.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.multi_leg_reporting_type.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.multi_leg_reporting_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.multi_leg_reporting_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- No Legs

eex_eexderivatives_eobi_fbe_v14_1.no_legs = {}

-- Size: No Legs
eex_eexderivatives_eobi_fbe_v14_1.no_legs.size = 1

-- Parse: No Legs
eex_eexderivatives_eobi_fbe_v14_1.no_legs.parse = TvbRange.uint

-- Display: No Legs
eex_eexderivatives_eobi_fbe_v14_1.no_legs.display = function(value)
  -- Check if field has value
  if value == 0xFF then
    return "No Legs: No Value"
  end

  return "No Legs: "..value
end

-- Dissect: No Legs
eex_eexderivatives_eobi_fbe_v14_1.no_legs.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.no_legs.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.no_legs.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.no_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.no_legs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- No Md Entries

eex_eexderivatives_eobi_fbe_v14_1.no_md_entries = {}

-- Size: No Md Entries
eex_eexderivatives_eobi_fbe_v14_1.no_md_entries.size = 1

-- Parse: No Md Entries
eex_eexderivatives_eobi_fbe_v14_1.no_md_entries.parse = TvbRange.uint

-- Display: No Md Entries
eex_eexderivatives_eobi_fbe_v14_1.no_md_entries.display = function(value)
  -- Check if field has value
  if value == 0xFF then
    return "No Md Entries: No Value"
  end

  return "No Md Entries: "..value
end

-- Dissect: No Md Entries
eex_eexderivatives_eobi_fbe_v14_1.no_md_entries.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.no_md_entries.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.no_md_entries.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.no_md_entries.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.no_md_entries, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- No Related Sym

eex_eexderivatives_eobi_fbe_v14_1.no_related_sym = {}

-- Size: No Related Sym
eex_eexderivatives_eobi_fbe_v14_1.no_related_sym.size = 1

-- Parse: No Related Sym
eex_eexderivatives_eobi_fbe_v14_1.no_related_sym.parse = TvbRange.uint

-- Display: No Related Sym
eex_eexderivatives_eobi_fbe_v14_1.no_related_sym.display = function(value)
  -- Check if field has value
  if value == 0xFF then
    return "No Related Sym: No Value"
  end

  return "No Related Sym: "..value
end

-- Dissect: No Related Sym
eex_eexderivatives_eobi_fbe_v14_1.no_related_sym.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.no_related_sym.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.no_related_sym.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.no_related_sym.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.no_related_sym, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Non Disclosed Trade Volume

eex_eexderivatives_eobi_fbe_v14_1.non_disclosed_trade_volume = {}

-- Size: Non Disclosed Trade Volume
eex_eexderivatives_eobi_fbe_v14_1.non_disclosed_trade_volume.size = 8

-- Parse: Non Disclosed Trade Volume
eex_eexderivatives_eobi_fbe_v14_1.non_disclosed_trade_volume.parse = TvbRange.le_int64

-- Display: Non Disclosed Trade Volume
eex_eexderivatives_eobi_fbe_v14_1.non_disclosed_trade_volume.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Non Disclosed Trade Volume: No Value"
  end

  return "Non Disclosed Trade Volume: "..value
end

-- Translate: Non Disclosed Trade Volume
eex_eexderivatives_eobi_fbe_v14_1.non_disclosed_trade_volume.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Non Disclosed Trade Volume
eex_eexderivatives_eobi_fbe_v14_1.non_disclosed_trade_volume.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.non_disclosed_trade_volume.size
  local range = buffer(offset, length)
  local raw = eex_eexderivatives_eobi_fbe_v14_1.non_disclosed_trade_volume.parse(range)
  local value = eex_eexderivatives_eobi_fbe_v14_1.non_disclosed_trade_volume.translate(raw)
  local display = eex_eexderivatives_eobi_fbe_v14_1.non_disclosed_trade_volume.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.non_disclosed_trade_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Buy Orders

eex_eexderivatives_eobi_fbe_v14_1.number_of_buy_orders = {}

-- Size: Number Of Buy Orders
eex_eexderivatives_eobi_fbe_v14_1.number_of_buy_orders.size = 2

-- Parse: Number Of Buy Orders
eex_eexderivatives_eobi_fbe_v14_1.number_of_buy_orders.parse = TvbRange.le_uint

-- Display: Number Of Buy Orders
eex_eexderivatives_eobi_fbe_v14_1.number_of_buy_orders.display = function(value)
  -- Check if field has value
  if value == 0xFFFF then
    return "Number Of Buy Orders: No Value"
  end

  return "Number Of Buy Orders: "..value
end

-- Dissect: Number Of Buy Orders
eex_eexderivatives_eobi_fbe_v14_1.number_of_buy_orders.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.number_of_buy_orders.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.number_of_buy_orders.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.number_of_buy_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.number_of_buy_orders, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Buy Sides

eex_eexderivatives_eobi_fbe_v14_1.number_of_buy_sides = {}

-- Size: Number Of Buy Sides
eex_eexderivatives_eobi_fbe_v14_1.number_of_buy_sides.size = 2

-- Parse: Number Of Buy Sides
eex_eexderivatives_eobi_fbe_v14_1.number_of_buy_sides.parse = TvbRange.le_uint

-- Display: Number Of Buy Sides
eex_eexderivatives_eobi_fbe_v14_1.number_of_buy_sides.display = function(value)
  -- Check if field has value
  if value == 0xFFFF then
    return "Number Of Buy Sides: No Value"
  end

  return "Number Of Buy Sides: "..value
end

-- Dissect: Number Of Buy Sides
eex_eexderivatives_eobi_fbe_v14_1.number_of_buy_sides.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.number_of_buy_sides.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.number_of_buy_sides.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.number_of_buy_sides.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.number_of_buy_sides, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Sell Orders

eex_eexderivatives_eobi_fbe_v14_1.number_of_sell_orders = {}

-- Size: Number Of Sell Orders
eex_eexderivatives_eobi_fbe_v14_1.number_of_sell_orders.size = 2

-- Parse: Number Of Sell Orders
eex_eexderivatives_eobi_fbe_v14_1.number_of_sell_orders.parse = TvbRange.le_uint

-- Display: Number Of Sell Orders
eex_eexderivatives_eobi_fbe_v14_1.number_of_sell_orders.display = function(value)
  -- Check if field has value
  if value == 0xFFFF then
    return "Number Of Sell Orders: No Value"
  end

  return "Number Of Sell Orders: "..value
end

-- Dissect: Number Of Sell Orders
eex_eexderivatives_eobi_fbe_v14_1.number_of_sell_orders.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.number_of_sell_orders.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.number_of_sell_orders.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.number_of_sell_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.number_of_sell_orders, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Sell Sides

eex_eexderivatives_eobi_fbe_v14_1.number_of_sell_sides = {}

-- Size: Number Of Sell Sides
eex_eexderivatives_eobi_fbe_v14_1.number_of_sell_sides.size = 2

-- Parse: Number Of Sell Sides
eex_eexderivatives_eobi_fbe_v14_1.number_of_sell_sides.parse = TvbRange.le_uint

-- Display: Number Of Sell Sides
eex_eexderivatives_eobi_fbe_v14_1.number_of_sell_sides.display = function(value)
  -- Check if field has value
  if value == 0xFFFF then
    return "Number Of Sell Sides: No Value"
  end

  return "Number Of Sell Sides: "..value
end

-- Dissect: Number Of Sell Sides
eex_eexderivatives_eobi_fbe_v14_1.number_of_sell_sides.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.number_of_sell_sides.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.number_of_sell_sides.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.number_of_sell_sides.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.number_of_sell_sides, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Ord Type

eex_eexderivatives_eobi_fbe_v14_1.offer_ord_type = {}

-- Size: Offer Ord Type
eex_eexderivatives_eobi_fbe_v14_1.offer_ord_type.size = 1

-- Parse: Offer Ord Type
eex_eexderivatives_eobi_fbe_v14_1.offer_ord_type.parse = TvbRange.uint

-- Display: Offer Ord Type
eex_eexderivatives_eobi_fbe_v14_1.offer_ord_type.display = function(value)
  if value == 1 then
    return "Offer Ord Type: Market (1)"
  end
  if value == 0xFF then
    return "Offer Ord Type: No Value"
  end

  return "Offer Ord Type: Unknown("..value..")"
end

-- Dissect: Offer Ord Type
eex_eexderivatives_eobi_fbe_v14_1.offer_ord_type.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.offer_ord_type.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.offer_ord_type.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.offer_ord_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.offer_ord_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Px

eex_eexderivatives_eobi_fbe_v14_1.offer_px = {}

-- Size: Offer Px
eex_eexderivatives_eobi_fbe_v14_1.offer_px.size = 8

-- Parse: Offer Px
eex_eexderivatives_eobi_fbe_v14_1.offer_px.parse = TvbRange.le_int64

-- Display: Offer Px
eex_eexderivatives_eobi_fbe_v14_1.offer_px.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Offer Px: No Value"
  end

  return "Offer Px: "..value
end

-- Translate: Offer Px
eex_eexderivatives_eobi_fbe_v14_1.offer_px.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Offer Px
eex_eexderivatives_eobi_fbe_v14_1.offer_px.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.offer_px.size
  local range = buffer(offset, length)
  local raw = eex_eexderivatives_eobi_fbe_v14_1.offer_px.parse(range)
  local value = eex_eexderivatives_eobi_fbe_v14_1.offer_px.translate(raw)
  local display = eex_eexderivatives_eobi_fbe_v14_1.offer_px.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.offer_px, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Offer Size

eex_eexderivatives_eobi_fbe_v14_1.offer_size = {}

-- Size: Offer Size
eex_eexderivatives_eobi_fbe_v14_1.offer_size.size = 8

-- Parse: Offer Size
eex_eexderivatives_eobi_fbe_v14_1.offer_size.parse = TvbRange.le_int64

-- Display: Offer Size
eex_eexderivatives_eobi_fbe_v14_1.offer_size.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Offer Size: No Value"
  end

  return "Offer Size: "..value
end

-- Translate: Offer Size
eex_eexderivatives_eobi_fbe_v14_1.offer_size.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Offer Size
eex_eexderivatives_eobi_fbe_v14_1.offer_size.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.offer_size.size
  local range = buffer(offset, length)
  local raw = eex_eexderivatives_eobi_fbe_v14_1.offer_size.parse(range)
  local value = eex_eexderivatives_eobi_fbe_v14_1.offer_size.translate(raw)
  local display = eex_eexderivatives_eobi_fbe_v14_1.offer_size.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.offer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opt Attribute

eex_eexderivatives_eobi_fbe_v14_1.opt_attribute = {}

-- Size: Opt Attribute
eex_eexderivatives_eobi_fbe_v14_1.opt_attribute.size = 4

-- Parse: Opt Attribute
eex_eexderivatives_eobi_fbe_v14_1.opt_attribute.parse = TvbRange.le_uint

-- Display: Opt Attribute
eex_eexderivatives_eobi_fbe_v14_1.opt_attribute.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Opt Attribute: No Value"
  end

  return "Opt Attribute: "..value
end

-- Dissect: Opt Attribute
eex_eexderivatives_eobi_fbe_v14_1.opt_attribute.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.opt_attribute.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.opt_attribute.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.opt_attribute.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.opt_attribute, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ord Type

eex_eexderivatives_eobi_fbe_v14_1.ord_type = {}

-- Size: Ord Type
eex_eexderivatives_eobi_fbe_v14_1.ord_type.size = 1

-- Parse: Ord Type
eex_eexderivatives_eobi_fbe_v14_1.ord_type.parse = TvbRange.uint

-- Display: Ord Type
eex_eexderivatives_eobi_fbe_v14_1.ord_type.display = function(value)
  if value == 1 then
    return "Ord Type: Market (1)"
  end
  if value == 0xFF then
    return "Ord Type: No Value"
  end

  return "Ord Type: Unknown("..value..")"
end

-- Dissect: Ord Type
eex_eexderivatives_eobi_fbe_v14_1.ord_type.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.ord_type.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.ord_type.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.ord_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.ord_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pad1

eex_eexderivatives_eobi_fbe_v14_1.pad1 = {}

-- Size: Pad1
eex_eexderivatives_eobi_fbe_v14_1.pad1.size = 1

-- Parse: Pad1
eex_eexderivatives_eobi_fbe_v14_1.pad1.parse = TvbRange.bytes

-- Display: Pad1
eex_eexderivatives_eobi_fbe_v14_1.pad1.display = function(value)
  return "Pad1: "..value
end

-- Dissect: Pad1
eex_eexderivatives_eobi_fbe_v14_1.pad1.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.pad1.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.pad1.parse(range):tohex(false, " ")
  local display = eex_eexderivatives_eobi_fbe_v14_1.pad1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.pad1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Pad2

eex_eexderivatives_eobi_fbe_v14_1.pad2 = {}

-- Size: Pad2
eex_eexderivatives_eobi_fbe_v14_1.pad2.size = 2

-- Parse: Pad2
eex_eexderivatives_eobi_fbe_v14_1.pad2.parse = TvbRange.bytes

-- Display: Pad2
eex_eexderivatives_eobi_fbe_v14_1.pad2.display = function(value)
  return "Pad2: "..value
end

-- Dissect: Pad2
eex_eexderivatives_eobi_fbe_v14_1.pad2.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.pad2.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.pad2.parse(range):tohex(false, " ")
  local display = eex_eexderivatives_eobi_fbe_v14_1.pad2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.pad2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Pad3

eex_eexderivatives_eobi_fbe_v14_1.pad3 = {}

-- Size: Pad3
eex_eexderivatives_eobi_fbe_v14_1.pad3.size = 3

-- Parse: Pad3
eex_eexderivatives_eobi_fbe_v14_1.pad3.parse = TvbRange.bytes

-- Display: Pad3
eex_eexderivatives_eobi_fbe_v14_1.pad3.display = function(value)
  return "Pad3: "..value
end

-- Dissect: Pad3
eex_eexderivatives_eobi_fbe_v14_1.pad3.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.pad3.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.pad3.parse(range):tohex(false, " ")
  local display = eex_eexderivatives_eobi_fbe_v14_1.pad3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.pad3, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Pad4

eex_eexderivatives_eobi_fbe_v14_1.pad4 = {}

-- Size: Pad4
eex_eexderivatives_eobi_fbe_v14_1.pad4.size = 4

-- Parse: Pad4
eex_eexderivatives_eobi_fbe_v14_1.pad4.parse = TvbRange.bytes

-- Display: Pad4
eex_eexderivatives_eobi_fbe_v14_1.pad4.display = function(value)
  return "Pad4: "..value
end

-- Dissect: Pad4
eex_eexderivatives_eobi_fbe_v14_1.pad4.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.pad4.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.pad4.parse(range):tohex(false, " ")
  local display = eex_eexderivatives_eobi_fbe_v14_1.pad4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.pad4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Pad5

eex_eexderivatives_eobi_fbe_v14_1.pad5 = {}

-- Size: Pad5
eex_eexderivatives_eobi_fbe_v14_1.pad5.size = 5

-- Parse: Pad5
eex_eexderivatives_eobi_fbe_v14_1.pad5.parse = TvbRange.bytes

-- Display: Pad5
eex_eexderivatives_eobi_fbe_v14_1.pad5.display = function(value)
  return "Pad5: "..value
end

-- Dissect: Pad5
eex_eexderivatives_eobi_fbe_v14_1.pad5.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.pad5.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.pad5.parse(range):tohex(false, " ")
  local display = eex_eexderivatives_eobi_fbe_v14_1.pad5.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.pad5, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Pad6

eex_eexderivatives_eobi_fbe_v14_1.pad6 = {}

-- Size: Pad6
eex_eexderivatives_eobi_fbe_v14_1.pad6.size = 6

-- Parse: Pad6
eex_eexderivatives_eobi_fbe_v14_1.pad6.parse = TvbRange.bytes

-- Display: Pad6
eex_eexderivatives_eobi_fbe_v14_1.pad6.display = function(value)
  return "Pad6: "..value
end

-- Dissect: Pad6
eex_eexderivatives_eobi_fbe_v14_1.pad6.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.pad6.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.pad6.parse(range):tohex(false, " ")
  local display = eex_eexderivatives_eobi_fbe_v14_1.pad6.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.pad6, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Pad7

eex_eexderivatives_eobi_fbe_v14_1.pad7 = {}

-- Size: Pad7
eex_eexderivatives_eobi_fbe_v14_1.pad7.size = 7

-- Parse: Pad7
eex_eexderivatives_eobi_fbe_v14_1.pad7.parse = TvbRange.bytes

-- Display: Pad7
eex_eexderivatives_eobi_fbe_v14_1.pad7.display = function(value)
  return "Pad7: "..value
end

-- Dissect: Pad7
eex_eexderivatives_eobi_fbe_v14_1.pad7.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.pad7.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.pad7.parse(range):tohex(false, " ")
  local display = eex_eexderivatives_eobi_fbe_v14_1.pad7.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.pad7, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Partition Id: Partition identifier within the market segment

eex_eexderivatives_eobi_fbe_v14_1.partition_id = {}

-- Size: Partition Id
eex_eexderivatives_eobi_fbe_v14_1.partition_id.size = 1

-- Parse: Partition Id
eex_eexderivatives_eobi_fbe_v14_1.partition_id.parse = TvbRange.uint

-- Display: Partition Id
eex_eexderivatives_eobi_fbe_v14_1.partition_id.display = function(value)
  -- Check if field has value
  if value == 0xFF then
    return "Partition Id: No Value"
  end

  return "Partition Id: "..value
end

-- Dissect: Partition Id
eex_eexderivatives_eobi_fbe_v14_1.partition_id.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.partition_id.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.partition_id.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.partition_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.partition_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Potential Security Trading Event

eex_eexderivatives_eobi_fbe_v14_1.potential_security_trading_event = {}

-- Size: Potential Security Trading Event
eex_eexderivatives_eobi_fbe_v14_1.potential_security_trading_event.size = 1

-- Parse: Potential Security Trading Event
eex_eexderivatives_eobi_fbe_v14_1.potential_security_trading_event.parse = TvbRange.uint

-- Display: Potential Security Trading Event
eex_eexderivatives_eobi_fbe_v14_1.potential_security_trading_event.display = function(value)
  if value == 0 then
    return "Potential Security Trading Event: None (0)"
  end
  if value == 10 then
    return "Potential Security Trading Event: Price Volatility Auction Is Extended (10)"
  end
  if value == 0xFF then
    return "Potential Security Trading Event: No Value"
  end

  return "Potential Security Trading Event: Unknown("..value..")"
end

-- Dissect: Potential Security Trading Event
eex_eexderivatives_eobi_fbe_v14_1.potential_security_trading_event.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.potential_security_trading_event.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.potential_security_trading_event.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.potential_security_trading_event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.potential_security_trading_event, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Prev Display Qty

eex_eexderivatives_eobi_fbe_v14_1.prev_display_qty = {}

-- Size: Prev Display Qty
eex_eexderivatives_eobi_fbe_v14_1.prev_display_qty.size = 8

-- Parse: Prev Display Qty
eex_eexderivatives_eobi_fbe_v14_1.prev_display_qty.parse = TvbRange.le_int64

-- Display: Prev Display Qty
eex_eexderivatives_eobi_fbe_v14_1.prev_display_qty.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Prev Display Qty: No Value"
  end

  return "Prev Display Qty: "..value
end

-- Translate: Prev Display Qty
eex_eexderivatives_eobi_fbe_v14_1.prev_display_qty.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Prev Display Qty
eex_eexderivatives_eobi_fbe_v14_1.prev_display_qty.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.prev_display_qty.size
  local range = buffer(offset, length)
  local raw = eex_eexderivatives_eobi_fbe_v14_1.prev_display_qty.parse(range)
  local value = eex_eexderivatives_eobi_fbe_v14_1.prev_display_qty.translate(raw)
  local display = eex_eexderivatives_eobi_fbe_v14_1.prev_display_qty.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.prev_display_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Prev Price

eex_eexderivatives_eobi_fbe_v14_1.prev_price = {}

-- Size: Prev Price
eex_eexderivatives_eobi_fbe_v14_1.prev_price.size = 8

-- Parse: Prev Price
eex_eexderivatives_eobi_fbe_v14_1.prev_price.parse = TvbRange.le_int64

-- Display: Prev Price
eex_eexderivatives_eobi_fbe_v14_1.prev_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Prev Price: No Value"
  end

  return "Prev Price: "..value
end

-- Translate: Prev Price
eex_eexderivatives_eobi_fbe_v14_1.prev_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Prev Price
eex_eexderivatives_eobi_fbe_v14_1.prev_price.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.prev_price.size
  local range = buffer(offset, length)
  local raw = eex_eexderivatives_eobi_fbe_v14_1.prev_price.parse(range)
  local value = eex_eexderivatives_eobi_fbe_v14_1.prev_price.translate(raw)
  local display = eex_eexderivatives_eobi_fbe_v14_1.prev_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.prev_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Prev Price Hhi Indicator

eex_eexderivatives_eobi_fbe_v14_1.prev_price_hhi_indicator = {}

-- Size: Prev Price Hhi Indicator
eex_eexderivatives_eobi_fbe_v14_1.prev_price_hhi_indicator.size = 1

-- Parse: Prev Price Hhi Indicator
eex_eexderivatives_eobi_fbe_v14_1.prev_price_hhi_indicator.parse = TvbRange.int

-- Display: Prev Price Hhi Indicator
eex_eexderivatives_eobi_fbe_v14_1.prev_price_hhi_indicator.display = function(value)
  if value == -1 then
    return "Prev Price Hhi Indicator: No Update (-1)"
  end
  if value == 0x80 then
    return "Prev Price Hhi Indicator: No Value"
  end

  return "Prev Price Hhi Indicator: Unknown("..value..")"
end

-- Dissect: Prev Price Hhi Indicator
eex_eexderivatives_eobi_fbe_v14_1.prev_price_hhi_indicator.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.prev_price_hhi_indicator.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.prev_price_hhi_indicator.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.prev_price_hhi_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.prev_price_hhi_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price

eex_eexderivatives_eobi_fbe_v14_1.price = {}

-- Size: Price
eex_eexderivatives_eobi_fbe_v14_1.price.size = 8

-- Parse: Price
eex_eexderivatives_eobi_fbe_v14_1.price.parse = TvbRange.le_int64

-- Display: Price
eex_eexderivatives_eobi_fbe_v14_1.price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Price: No Value"
  end

  return "Price: "..value
end

-- Translate: Price
eex_eexderivatives_eobi_fbe_v14_1.price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Price
eex_eexderivatives_eobi_fbe_v14_1.price.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.price.size
  local range = buffer(offset, length)
  local raw = eex_eexderivatives_eobi_fbe_v14_1.price.parse(range)
  local value = eex_eexderivatives_eobi_fbe_v14_1.price.translate(raw)
  local display = eex_eexderivatives_eobi_fbe_v14_1.price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Complex

eex_eexderivatives_eobi_fbe_v14_1.product_complex = {}

-- Size: Product Complex
eex_eexderivatives_eobi_fbe_v14_1.product_complex.size = 1

-- Parse: Product Complex
eex_eexderivatives_eobi_fbe_v14_1.product_complex.parse = TvbRange.uint

-- Display: Product Complex
eex_eexderivatives_eobi_fbe_v14_1.product_complex.display = function(value)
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
    return "Product Complex: Standard Futures Strategy (7)"
  end
  if value == 8 then
    return "Product Complex: Pack And Bundle (8)"
  end
  if value == 9 then
    return "Product Complex: Strip (9)"
  end
  if value == 10 then
    return "Product Complex: Flexible Instrument (10)"
  end
  if value == 11 then
    return "Product Complex: Commodity Strip (11)"
  end
  if value == 12 then
    return "Product Complex: Scaled Simple Instrument (12)"
  end
  if value == 13 then
    return "Product Complex: Non Standard Volatility Strategy (13)"
  end
  if value == 14 then
    return "Product Complex: Total Return Future Strategy (14)"
  end
  if value == 0xFF then
    return "Product Complex: No Value"
  end

  return "Product Complex: Unknown("..value..")"
end

-- Dissect: Product Complex
eex_eexderivatives_eobi_fbe_v14_1.product_complex.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.product_complex.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.product_complex.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.product_complex.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.product_complex, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Put Or Call

eex_eexderivatives_eobi_fbe_v14_1.put_or_call = {}

-- Size: Put Or Call
eex_eexderivatives_eobi_fbe_v14_1.put_or_call.size = 1

-- Parse: Put Or Call
eex_eexderivatives_eobi_fbe_v14_1.put_or_call.parse = TvbRange.uint

-- Display: Put Or Call
eex_eexderivatives_eobi_fbe_v14_1.put_or_call.display = function(value)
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
eex_eexderivatives_eobi_fbe_v14_1.put_or_call.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.put_or_call.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.put_or_call.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.put_or_call.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.put_or_call, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Scaling Factor

eex_eexderivatives_eobi_fbe_v14_1.quantity_scaling_factor = {}

-- Size: Quantity Scaling Factor
eex_eexderivatives_eobi_fbe_v14_1.quantity_scaling_factor.size = 2

-- Parse: Quantity Scaling Factor
eex_eexderivatives_eobi_fbe_v14_1.quantity_scaling_factor.parse = TvbRange.le_uint

-- Display: Quantity Scaling Factor
eex_eexderivatives_eobi_fbe_v14_1.quantity_scaling_factor.display = function(value)
  -- Check if field has value
  if value == 0xFFFF then
    return "Quantity Scaling Factor: No Value"
  end

  return "Quantity Scaling Factor: "..value
end

-- Dissect: Quantity Scaling Factor
eex_eexderivatives_eobi_fbe_v14_1.quantity_scaling_factor.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.quantity_scaling_factor.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.quantity_scaling_factor.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.quantity_scaling_factor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.quantity_scaling_factor, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Related Price

eex_eexderivatives_eobi_fbe_v14_1.related_price = {}

-- Size: Related Price
eex_eexderivatives_eobi_fbe_v14_1.related_price.size = 8

-- Parse: Related Price
eex_eexderivatives_eobi_fbe_v14_1.related_price.parse = TvbRange.le_int64

-- Display: Related Price
eex_eexderivatives_eobi_fbe_v14_1.related_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Related Price: No Value"
  end

  return "Related Price: "..value
end

-- Translate: Related Price
eex_eexderivatives_eobi_fbe_v14_1.related_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Related Price
eex_eexderivatives_eobi_fbe_v14_1.related_price.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.related_price.size
  local range = buffer(offset, length)
  local raw = eex_eexderivatives_eobi_fbe_v14_1.related_price.parse(range)
  local value = eex_eexderivatives_eobi_fbe_v14_1.related_price.translate(raw)
  local display = eex_eexderivatives_eobi_fbe_v14_1.related_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.related_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Related Price Type

eex_eexderivatives_eobi_fbe_v14_1.related_price_type = {}

-- Size: Related Price Type
eex_eexderivatives_eobi_fbe_v14_1.related_price_type.size = 1

-- Parse: Related Price Type
eex_eexderivatives_eobi_fbe_v14_1.related_price_type.parse = TvbRange.uint

-- Display: Related Price Type
eex_eexderivatives_eobi_fbe_v14_1.related_price_type.display = function(value)
  if value == 1 then
    return "Related Price Type: Basis (1)"
  end
  if value == 2 then
    return "Related Price Type: Custom Underlying Price (2)"
  end
  if value == 0xFF then
    return "Related Price Type: No Value"
  end

  return "Related Price Type: Unknown("..value..")"
end

-- Dissect: Related Price Type
eex_eexderivatives_eobi_fbe_v14_1.related_price_type.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.related_price_type.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.related_price_type.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.related_price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.related_price_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Related Security Id

eex_eexderivatives_eobi_fbe_v14_1.related_security_id = {}

-- Size: Related Security Id
eex_eexderivatives_eobi_fbe_v14_1.related_security_id.size = 8

-- Parse: Related Security Id
eex_eexderivatives_eobi_fbe_v14_1.related_security_id.parse = TvbRange.le_int64

-- Display: Related Security Id
eex_eexderivatives_eobi_fbe_v14_1.related_security_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Related Security Id: No Value"
  end

  return "Related Security Id: "..value
end

-- Dissect: Related Security Id
eex_eexderivatives_eobi_fbe_v14_1.related_security_id.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.related_security_id.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.related_security_id.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.related_security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.related_security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Request Time

eex_eexderivatives_eobi_fbe_v14_1.request_time = {}

-- Size: Request Time
eex_eexderivatives_eobi_fbe_v14_1.request_time.size = 8

-- Parse: Request Time
eex_eexderivatives_eobi_fbe_v14_1.request_time.parse = TvbRange.le_uint64

-- Dissect: Request Time
eex_eexderivatives_eobi_fbe_v14_1.request_time.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.request_time.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.request_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eex_eexderivatives_eobi_fbe_v14_1.fields.request_time
  if eex_eexderivatives_eobi_fbe_v14_1.timestamp_format == 3 then field = omi_eex_eexderivatives_eobi_fbe_v14_1.fields.request_time_utc end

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

-- ***********************************************************************
-- Resting Cxl Qty

eex_eexderivatives_eobi_fbe_v14_1.resting_cxl_qty = {}

-- Size: Resting Cxl Qty
eex_eexderivatives_eobi_fbe_v14_1.resting_cxl_qty.size = 8

-- Parse: Resting Cxl Qty
eex_eexderivatives_eobi_fbe_v14_1.resting_cxl_qty.parse = TvbRange.le_int64

-- Display: Resting Cxl Qty
eex_eexderivatives_eobi_fbe_v14_1.resting_cxl_qty.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Resting Cxl Qty: No Value"
  end

  return "Resting Cxl Qty: "..value
end

-- Translate: Resting Cxl Qty
eex_eexderivatives_eobi_fbe_v14_1.resting_cxl_qty.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Resting Cxl Qty
eex_eexderivatives_eobi_fbe_v14_1.resting_cxl_qty.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.resting_cxl_qty.size
  local range = buffer(offset, length)
  local raw = eex_eexderivatives_eobi_fbe_v14_1.resting_cxl_qty.parse(range)
  local value = eex_eexderivatives_eobi_fbe_v14_1.resting_cxl_qty.translate(raw)
  local display = eex_eexderivatives_eobi_fbe_v14_1.resting_cxl_qty.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.resting_cxl_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Resting Hidden Qty

eex_eexderivatives_eobi_fbe_v14_1.resting_hidden_qty = {}

-- Size: Resting Hidden Qty
eex_eexderivatives_eobi_fbe_v14_1.resting_hidden_qty.size = 8

-- Parse: Resting Hidden Qty
eex_eexderivatives_eobi_fbe_v14_1.resting_hidden_qty.parse = TvbRange.le_int64

-- Display: Resting Hidden Qty
eex_eexderivatives_eobi_fbe_v14_1.resting_hidden_qty.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Resting Hidden Qty: No Value"
  end

  return "Resting Hidden Qty: "..value
end

-- Translate: Resting Hidden Qty
eex_eexderivatives_eobi_fbe_v14_1.resting_hidden_qty.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Resting Hidden Qty
eex_eexderivatives_eobi_fbe_v14_1.resting_hidden_qty.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.resting_hidden_qty.size
  local range = buffer(offset, length)
  local raw = eex_eexderivatives_eobi_fbe_v14_1.resting_hidden_qty.parse(range)
  local value = eex_eexderivatives_eobi_fbe_v14_1.resting_hidden_qty.translate(raw)
  local display = eex_eexderivatives_eobi_fbe_v14_1.resting_hidden_qty.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.resting_hidden_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Desc

eex_eexderivatives_eobi_fbe_v14_1.security_desc = {}

-- Size: Security Desc
eex_eexderivatives_eobi_fbe_v14_1.security_desc.size = 40

-- Display: Security Desc
eex_eexderivatives_eobi_fbe_v14_1.security_desc.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Security Desc: No Value"
  end

  return "Security Desc: "..value
end

-- Dissect: Security Desc
eex_eexderivatives_eobi_fbe_v14_1.security_desc.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.security_desc.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = eex_eexderivatives_eobi_fbe_v14_1.security_desc.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Security Desc: No Value"
  end

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.security_desc, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Id: Unique instrument identifier

eex_eexderivatives_eobi_fbe_v14_1.security_id = {}

-- Size: Security Id
eex_eexderivatives_eobi_fbe_v14_1.security_id.size = 8

-- Parse: Security Id
eex_eexderivatives_eobi_fbe_v14_1.security_id.parse = TvbRange.le_int64

-- Display: Security Id
eex_eexderivatives_eobi_fbe_v14_1.security_id.display = function(value)
  -- Check if field has value
  if value == Int64(0x00000000, 0x80000000) then
    return "Security Id: No Value"
  end

  return "Security Id: "..value
end

-- Dissect: Security Id
eex_eexderivatives_eobi_fbe_v14_1.security_id.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.security_id.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.security_id.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Mass Status

eex_eexderivatives_eobi_fbe_v14_1.security_mass_status = {}

-- Size: Security Mass Status
eex_eexderivatives_eobi_fbe_v14_1.security_mass_status.size = 1

-- Parse: Security Mass Status
eex_eexderivatives_eobi_fbe_v14_1.security_mass_status.parse = TvbRange.uint

-- Display: Security Mass Status
eex_eexderivatives_eobi_fbe_v14_1.security_mass_status.display = function(value)
  if value == 1 then
    return "Security Mass Status: Active (1)"
  end
  if value == 2 then
    return "Security Mass Status: Inactive (2)"
  end
  if value == 4 then
    return "Security Mass Status: Expired (4)"
  end
  if value == 6 then
    return "Security Mass Status: Knocked Out (6)"
  end
  if value == 7 then
    return "Security Mass Status: Knock Out Revoked (7)"
  end
  if value == 9 then
    return "Security Mass Status: Suspended (9)"
  end
  if value == 11 then
    return "Security Mass Status: Pending Deletion (11)"
  end
  if value == 12 then
    return "Security Mass Status: Knocked Out And Suspended (12)"
  end
  if value == 0xFF then
    return "Security Mass Status: No Value"
  end

  return "Security Mass Status: Unknown("..value..")"
end

-- Dissect: Security Mass Status
eex_eexderivatives_eobi_fbe_v14_1.security_mass_status.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.security_mass_status.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.security_mass_status.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.security_mass_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.security_mass_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Mass Trading Event

eex_eexderivatives_eobi_fbe_v14_1.security_mass_trading_event = {}

-- Size: Security Mass Trading Event
eex_eexderivatives_eobi_fbe_v14_1.security_mass_trading_event.size = 1

-- Parse: Security Mass Trading Event
eex_eexderivatives_eobi_fbe_v14_1.security_mass_trading_event.parse = TvbRange.uint

-- Display: Security Mass Trading Event
eex_eexderivatives_eobi_fbe_v14_1.security_mass_trading_event.display = function(value)
  if value == 10 then
    return "Security Mass Trading Event: Price Volatility Auction Is Extended (10)"
  end
  if value == 11 then
    return "Security Mass Trading Event: Price Volatility Auction Is Extended Again (11)"
  end
  if value == 0xFF then
    return "Security Mass Trading Event: No Value"
  end

  return "Security Mass Trading Event: Unknown("..value..")"
end

-- Dissect: Security Mass Trading Event
eex_eexderivatives_eobi_fbe_v14_1.security_mass_trading_event.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.security_mass_trading_event.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.security_mass_trading_event.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.security_mass_trading_event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.security_mass_trading_event, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Mass Trading Status

eex_eexderivatives_eobi_fbe_v14_1.security_mass_trading_status = {}

-- Size: Security Mass Trading Status
eex_eexderivatives_eobi_fbe_v14_1.security_mass_trading_status.size = 1

-- Parse: Security Mass Trading Status
eex_eexderivatives_eobi_fbe_v14_1.security_mass_trading_status.parse = TvbRange.uint

-- Display: Security Mass Trading Status
eex_eexderivatives_eobi_fbe_v14_1.security_mass_trading_status.display = function(value)
  if value == 2 then
    return "Security Mass Trading Status: Trading Halt (2)"
  end
  if value == 7 then
    return "Security Mass Trading Status: Market Imbalance Buy (7)"
  end
  if value == 8 then
    return "Security Mass Trading Status: Market Imbalance Sell (8)"
  end
  if value == 200 then
    return "Security Mass Trading Status: Closed (200)"
  end
  if value == 201 then
    return "Security Mass Trading Status: Restricted (201)"
  end
  if value == 202 then
    return "Security Mass Trading Status: Book (202)"
  end
  if value == 203 then
    return "Security Mass Trading Status: Continuous (203)"
  end
  if value == 204 then
    return "Security Mass Trading Status: Opening Auction (204)"
  end
  if value == 205 then
    return "Security Mass Trading Status: Opening Auction Freeze (205)"
  end
  if value == 206 then
    return "Security Mass Trading Status: Intraday Auction (206)"
  end
  if value == 207 then
    return "Security Mass Trading Status: Intraday Auction Freeze (207)"
  end
  if value == 208 then
    return "Security Mass Trading Status: Circuit Breaker Auction (208)"
  end
  if value == 209 then
    return "Security Mass Trading Status: Circuit Breaker Auction Freeze (209)"
  end
  if value == 210 then
    return "Security Mass Trading Status: Closing Auction (210)"
  end
  if value == 211 then
    return "Security Mass Trading Status: Closing Auction Freeze (211)"
  end
  if value == 212 then
    return "Security Mass Trading Status: Ipo Auction (212)"
  end
  if value == 213 then
    return "Security Mass Trading Status: Ipo Auction Freeze (213)"
  end
  if value == 214 then
    return "Security Mass Trading Status: Pre Call (214)"
  end
  if value == 215 then
    return "Security Mass Trading Status: Call (215)"
  end
  if value == 216 then
    return "Security Mass Trading Status: Freeze (216)"
  end
  if value == 217 then
    return "Security Mass Trading Status: Trade At Close (217)"
  end
  if value == 218 then
    return "Security Mass Trading Status: Retail Pre Call (218)"
  end
  if value == 219 then
    return "Security Mass Trading Status: Retail Call (219)"
  end
  if value == 220 then
    return "Security Mass Trading Status: Circuit Breaker Auction Triggered By Static Limit Breach (220)"
  end
  if value == 221 then
    return "Security Mass Trading Status: Circuit Breaker Auction Triggered By Static Limit Breach Freeze (221)"
  end
  if value == 0xFF then
    return "Security Mass Trading Status: No Value"
  end

  return "Security Mass Trading Status: Unknown("..value..")"
end

-- Dissect: Security Mass Trading Status
eex_eexderivatives_eobi_fbe_v14_1.security_mass_trading_status.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.security_mass_trading_status.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.security_mass_trading_status.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.security_mass_trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.security_mass_trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Reference Data Supplement

eex_eexderivatives_eobi_fbe_v14_1.security_reference_data_supplement = {}

-- Size: Security Reference Data Supplement
eex_eexderivatives_eobi_fbe_v14_1.security_reference_data_supplement.size = 4

-- Parse: Security Reference Data Supplement
eex_eexderivatives_eobi_fbe_v14_1.security_reference_data_supplement.parse = TvbRange.le_uint

-- Display: Security Reference Data Supplement
eex_eexderivatives_eobi_fbe_v14_1.security_reference_data_supplement.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Security Reference Data Supplement: No Value"
  end

  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Security Reference Data Supplement: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Security Reference Data Supplement
eex_eexderivatives_eobi_fbe_v14_1.security_reference_data_supplement.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.security_reference_data_supplement.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.security_reference_data_supplement.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.security_reference_data_supplement.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.security_reference_data_supplement, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Status

eex_eexderivatives_eobi_fbe_v14_1.security_status = {}

-- Size: Security Status
eex_eexderivatives_eobi_fbe_v14_1.security_status.size = 1

-- Parse: Security Status
eex_eexderivatives_eobi_fbe_v14_1.security_status.parse = TvbRange.uint

-- Display: Security Status
eex_eexderivatives_eobi_fbe_v14_1.security_status.display = function(value)
  if value == 1 then
    return "Security Status: Active (1)"
  end
  if value == 2 then
    return "Security Status: Inactive (2)"
  end
  if value == 4 then
    return "Security Status: Expired (4)"
  end
  if value == 6 then
    return "Security Status: Knocked Out (6)"
  end
  if value == 7 then
    return "Security Status: Knock Out Revoked (7)"
  end
  if value == 9 then
    return "Security Status: Suspended (9)"
  end
  if value == 11 then
    return "Security Status: Pending Deletion (11)"
  end
  if value == 12 then
    return "Security Status: Knocked Out And Suspended (12)"
  end
  if value == 0xFF then
    return "Security Status: No Value"
  end

  return "Security Status: Unknown("..value..")"
end

-- Dissect: Security Status
eex_eexderivatives_eobi_fbe_v14_1.security_status.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.security_status.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.security_status.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.security_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.security_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Sub Type

eex_eexderivatives_eobi_fbe_v14_1.security_sub_type = {}

-- Size: Security Sub Type
eex_eexderivatives_eobi_fbe_v14_1.security_sub_type.size = 4

-- Parse: Security Sub Type
eex_eexderivatives_eobi_fbe_v14_1.security_sub_type.parse = TvbRange.le_int

-- Display: Security Sub Type
eex_eexderivatives_eobi_fbe_v14_1.security_sub_type.display = function(value)
  -- Check if field has value
  if value == 0x80000000 then
    return "Security Sub Type: No Value"
  end

  return "Security Sub Type: "..value
end

-- Dissect: Security Sub Type
eex_eexderivatives_eobi_fbe_v14_1.security_sub_type.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.security_sub_type.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.security_sub_type.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.security_sub_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.security_sub_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Trading Event

eex_eexderivatives_eobi_fbe_v14_1.security_trading_event = {}

-- Size: Security Trading Event
eex_eexderivatives_eobi_fbe_v14_1.security_trading_event.size = 1

-- Parse: Security Trading Event
eex_eexderivatives_eobi_fbe_v14_1.security_trading_event.parse = TvbRange.uint

-- Display: Security Trading Event
eex_eexderivatives_eobi_fbe_v14_1.security_trading_event.display = function(value)
  if value == 10 then
    return "Security Trading Event: Price Volatility Auction Is Extended (10)"
  end
  if value == 11 then
    return "Security Trading Event: Price Volatility Auction Is Extended Again (11)"
  end
  if value == 0xFF then
    return "Security Trading Event: No Value"
  end

  return "Security Trading Event: Unknown("..value..")"
end

-- Dissect: Security Trading Event
eex_eexderivatives_eobi_fbe_v14_1.security_trading_event.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.security_trading_event.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.security_trading_event.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.security_trading_event.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.security_trading_event, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Trading Status

eex_eexderivatives_eobi_fbe_v14_1.security_trading_status = {}

-- Size: Security Trading Status
eex_eexderivatives_eobi_fbe_v14_1.security_trading_status.size = 1

-- Parse: Security Trading Status
eex_eexderivatives_eobi_fbe_v14_1.security_trading_status.parse = TvbRange.uint

-- Display: Security Trading Status
eex_eexderivatives_eobi_fbe_v14_1.security_trading_status.display = function(value)
  if value == 2 then
    return "Security Trading Status: Trading Halt (2)"
  end
  if value == 7 then
    return "Security Trading Status: Market Imbalance Buy (7)"
  end
  if value == 8 then
    return "Security Trading Status: Market Imbalance Sell (8)"
  end
  if value == 200 then
    return "Security Trading Status: Closed (200)"
  end
  if value == 201 then
    return "Security Trading Status: Restricted (201)"
  end
  if value == 202 then
    return "Security Trading Status: Book (202)"
  end
  if value == 203 then
    return "Security Trading Status: Continuous (203)"
  end
  if value == 204 then
    return "Security Trading Status: Opening Auction (204)"
  end
  if value == 205 then
    return "Security Trading Status: Opening Auction Freeze (205)"
  end
  if value == 206 then
    return "Security Trading Status: Intraday Auction (206)"
  end
  if value == 207 then
    return "Security Trading Status: Intraday Auction Freeze (207)"
  end
  if value == 208 then
    return "Security Trading Status: Circuit Breaker Auction (208)"
  end
  if value == 209 then
    return "Security Trading Status: Circuit Breaker Auction Freeze (209)"
  end
  if value == 210 then
    return "Security Trading Status: Closing Auction (210)"
  end
  if value == 211 then
    return "Security Trading Status: Closing Auction Freeze (211)"
  end
  if value == 212 then
    return "Security Trading Status: Ipo Auction (212)"
  end
  if value == 213 then
    return "Security Trading Status: Ipo Auction Freeze (213)"
  end
  if value == 214 then
    return "Security Trading Status: Pre Call (214)"
  end
  if value == 215 then
    return "Security Trading Status: Call (215)"
  end
  if value == 216 then
    return "Security Trading Status: Freeze (216)"
  end
  if value == 217 then
    return "Security Trading Status: Trade At Close (217)"
  end
  if value == 218 then
    return "Security Trading Status: Retail Pre Call (218)"
  end
  if value == 219 then
    return "Security Trading Status: Retail Call (219)"
  end
  if value == 220 then
    return "Security Trading Status: Circuit Breaker Auction Triggered By Static Limit Breach (220)"
  end
  if value == 221 then
    return "Security Trading Status: Circuit Breaker Auction Triggered By Static Limit Breach Freeze (221)"
  end
  if value == 0xFF then
    return "Security Trading Status: No Value"
  end

  return "Security Trading Status: Unknown("..value..")"
end

-- Dissect: Security Trading Status
eex_eexderivatives_eobi_fbe_v14_1.security_trading_status.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.security_trading_status.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.security_trading_status.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.security_trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.security_trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Type

eex_eexderivatives_eobi_fbe_v14_1.security_type = {}

-- Size: Security Type
eex_eexderivatives_eobi_fbe_v14_1.security_type.size = 1

-- Parse: Security Type
eex_eexderivatives_eobi_fbe_v14_1.security_type.parse = TvbRange.uint

-- Display: Security Type
eex_eexderivatives_eobi_fbe_v14_1.security_type.display = function(value)
  if value == 1 then
    return "Security Type: Opt (1)"
  end
  if value == 2 then
    return "Security Type: Fut (2)"
  end
  if value == 3 then
    return "Security Type: Mleg (3)"
  end
  if value == 0xFF then
    return "Security Type: No Value"
  end

  return "Security Type: Unknown("..value..")"
end

-- Dissect: Security Type
eex_eexderivatives_eobi_fbe_v14_1.security_type.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.security_type.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.security_type.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.security_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settl Method

eex_eexderivatives_eobi_fbe_v14_1.settl_method = {}

-- Size: Settl Method
eex_eexderivatives_eobi_fbe_v14_1.settl_method.size = 1

-- Parse: Settl Method
eex_eexderivatives_eobi_fbe_v14_1.settl_method.parse = TvbRange.uint

-- Display: Settl Method
eex_eexderivatives_eobi_fbe_v14_1.settl_method.display = function(value)
  if value == 0 then
    return "Settl Method: Cash (0)"
  end
  if value == 1 then
    return "Settl Method: Physical (1)"
  end
  if value == 0xFF then
    return "Settl Method: No Value"
  end

  return "Settl Method: Unknown("..value..")"
end

-- Dissect: Settl Method
eex_eexderivatives_eobi_fbe_v14_1.settl_method.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.settl_method.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.settl_method.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.settl_method.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.settl_method, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side

eex_eexderivatives_eobi_fbe_v14_1.side = {}

-- Size: Side
eex_eexderivatives_eobi_fbe_v14_1.side.size = 1

-- Parse: Side
eex_eexderivatives_eobi_fbe_v14_1.side.parse = TvbRange.uint

-- Display: Side
eex_eexderivatives_eobi_fbe_v14_1.side.display = function(value)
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
eex_eexderivatives_eobi_fbe_v14_1.side.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.side.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.side.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sold Out Indicator

eex_eexderivatives_eobi_fbe_v14_1.sold_out_indicator = {}

-- Size: Sold Out Indicator
eex_eexderivatives_eobi_fbe_v14_1.sold_out_indicator.size = 1

-- Parse: Sold Out Indicator
eex_eexderivatives_eobi_fbe_v14_1.sold_out_indicator.parse = TvbRange.uint

-- Display: Sold Out Indicator
eex_eexderivatives_eobi_fbe_v14_1.sold_out_indicator.display = function(value)
  if value == 1 then
    return "Sold Out Indicator: Sold Out (1)"
  end
  if value == 0xFF then
    return "Sold Out Indicator: No Value"
  end

  return "Sold Out Indicator: Unknown("..value..")"
end

-- Dissect: Sold Out Indicator
eex_eexderivatives_eobi_fbe_v14_1.sold_out_indicator.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.sold_out_indicator.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.sold_out_indicator.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.sold_out_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.sold_out_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price

eex_eexderivatives_eobi_fbe_v14_1.strike_price = {}

-- Size: Strike Price
eex_eexderivatives_eobi_fbe_v14_1.strike_price.size = 8

-- Parse: Strike Price
eex_eexderivatives_eobi_fbe_v14_1.strike_price.parse = TvbRange.le_int64

-- Display: Strike Price
eex_eexderivatives_eobi_fbe_v14_1.strike_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return "Strike Price: No Value"
  end

  return "Strike Price: "..value
end

-- Translate: Strike Price
eex_eexderivatives_eobi_fbe_v14_1.strike_price.translate = function(raw)
  -- Check null sentinel value
  if raw == Int64(0x00000000, 0x80000000) then
    return 0/0
  end

  return raw:tonumber()/100000000
end

-- Dissect: Strike Price
eex_eexderivatives_eobi_fbe_v14_1.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.strike_price.size
  local range = buffer(offset, length)
  local raw = eex_eexderivatives_eobi_fbe_v14_1.strike_price.parse(range)
  local value = eex_eexderivatives_eobi_fbe_v14_1.strike_price.translate(raw)
  local display = eex_eexderivatives_eobi_fbe_v14_1.strike_price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Template Id: SBE template identifier of the packet header (e.g., 13004 RefreshHeader / 13005
-- BeaconMessage)

eex_eexderivatives_eobi_fbe_v14_1.template_id = {}

-- Size: Template Id
eex_eexderivatives_eobi_fbe_v14_1.template_id.size = 2

-- Parse: Template Id
eex_eexderivatives_eobi_fbe_v14_1.template_id.parse = TvbRange.le_uint

-- Display: Template Id
eex_eexderivatives_eobi_fbe_v14_1.template_id.display = function(value)
  if value == 0xFFFF then
    return "Template Id: No Value"
  end
  if value == 13400 then
    return "Template Id: Add Complex Instrument (13400)"
  end
  if value == 13401 then
    return "Template Id: Add Flexible Instrument (13401)"
  end
  if value == 13402 then
    return "Template Id: Add Scaled Simple Instrument (13402)"
  end
  if value == 13500 then
    return "Template Id: Auction Bbo (13500)"
  end
  if value == 13501 then
    return "Template Id: Auction Clearing Price (13501)"
  end
  if value == 13502 then
    return "Template Id: Cross Request (13502)"
  end
  if value == 13202 then
    return "Template Id: Execution Summary (13202)"
  end
  if value == 13104 then
    return "Template Id: Full Order Execution (13104)"
  end
  if value == 13001 then
    return "Template Id: Heartbeat (13001)"
  end
  if value == 13301 then
    return "Template Id: Instrument State Change (13301)"
  end
  if value == 13601 then
    return "Template Id: Instrument Summary (13601)"
  end
  if value == 13302 then
    return "Template Id: Mass Instrument State Change (13302)"
  end
  if value == 13100 then
    return "Template Id: Order Add (13100)"
  end
  if value == 13102 then
    return "Template Id: Order Delete (13102)"
  end
  if value == 13103 then
    return "Template Id: Order Mass Delete (13103)"
  end
  if value == 13101 then
    return "Template Id: Order Modify (13101)"
  end
  if value == 13106 then
    return "Template Id: Order Modify Same Prio (13106)"
  end
  if value == 13002 then
    return "Template Id: Packet Header (13002)"
  end
  if value == 13105 then
    return "Template Id: Partial Order Execution (13105)"
  end
  if value == 13300 then
    return "Template Id: Product State Change (13300)"
  end
  if value == 13600 then
    return "Template Id: Product Summary (13600)"
  end
  if value == 13503 then
    return "Template Id: Quote Request (13503)"
  end
  if value == 13602 then
    return "Template Id: Snapshot Order (13602)"
  end
  if value == 13203 then
    return "Template Id: Tes Trade Report (13203)"
  end
  if value == 13504 then
    return "Template Id: Top Of Book (13504)"
  end
  if value == 13201 then
    return "Template Id: Trade Report (13201)"
  end
  if value == 13200 then
    return "Template Id: Trade Reversal (13200)"
  end

  return "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
eex_eexderivatives_eobi_fbe_v14_1.template_id.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.template_id.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.template_id.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tes Security Mass Status

eex_eexderivatives_eobi_fbe_v14_1.tes_security_mass_status = {}

-- Size: Tes Security Mass Status
eex_eexderivatives_eobi_fbe_v14_1.tes_security_mass_status.size = 1

-- Parse: Tes Security Mass Status
eex_eexderivatives_eobi_fbe_v14_1.tes_security_mass_status.parse = TvbRange.uint

-- Display: Tes Security Mass Status
eex_eexderivatives_eobi_fbe_v14_1.tes_security_mass_status.display = function(value)
  if value == 1 then
    return "Tes Security Mass Status: Active (1)"
  end
  if value == 2 then
    return "Tes Security Mass Status: Inactive (2)"
  end
  if value == 4 then
    return "Tes Security Mass Status: Expired (4)"
  end
  if value == 9 then
    return "Tes Security Mass Status: Suspended (9)"
  end
  if value == 0xFF then
    return "Tes Security Mass Status: No Value"
  end

  return "Tes Security Mass Status: Unknown("..value..")"
end

-- Dissect: Tes Security Mass Status
eex_eexderivatives_eobi_fbe_v14_1.tes_security_mass_status.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.tes_security_mass_status.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.tes_security_mass_status.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.tes_security_mass_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.tes_security_mass_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tes Security Status

eex_eexderivatives_eobi_fbe_v14_1.tes_security_status = {}

-- Size: Tes Security Status
eex_eexderivatives_eobi_fbe_v14_1.tes_security_status.size = 1

-- Parse: Tes Security Status
eex_eexderivatives_eobi_fbe_v14_1.tes_security_status.parse = TvbRange.uint

-- Display: Tes Security Status
eex_eexderivatives_eobi_fbe_v14_1.tes_security_status.display = function(value)
  if value == 1 then
    return "Tes Security Status: Active (1)"
  end
  if value == 2 then
    return "Tes Security Status: Inactive (2)"
  end
  if value == 4 then
    return "Tes Security Status: Expired (4)"
  end
  if value == 9 then
    return "Tes Security Status: Suspended (9)"
  end
  if value == 0xFF then
    return "Tes Security Status: No Value"
  end

  return "Tes Security Status: Unknown("..value..")"
end

-- Dissect: Tes Security Status
eex_eexderivatives_eobi_fbe_v14_1.tes_security_status.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.tes_security_status.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.tes_security_status.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.tes_security_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.tes_security_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tes Trad Ses Status

eex_eexderivatives_eobi_fbe_v14_1.tes_trad_ses_status = {}

-- Size: Tes Trad Ses Status
eex_eexderivatives_eobi_fbe_v14_1.tes_trad_ses_status.size = 1

-- Parse: Tes Trad Ses Status
eex_eexderivatives_eobi_fbe_v14_1.tes_trad_ses_status.parse = TvbRange.uint

-- Display: Tes Trad Ses Status
eex_eexderivatives_eobi_fbe_v14_1.tes_trad_ses_status.display = function(value)
  if value == 1 then
    return "Tes Trad Ses Status: Halted (1)"
  end
  if value == 2 then
    return "Tes Trad Ses Status: Open (2)"
  end
  if value == 3 then
    return "Tes Trad Ses Status: Closed (3)"
  end
  if value == 5 then
    return "Tes Trad Ses Status: Pre Close (5)"
  end
  if value == 0xFF then
    return "Tes Trad Ses Status: No Value"
  end

  return "Tes Trad Ses Status: Unknown("..value..")"
end

-- Dissect: Tes Trad Ses Status
eex_eexderivatives_eobi_fbe_v14_1.tes_trad_ses_status.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.tes_trad_ses_status.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.tes_trad_ses_status.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.tes_trad_ses_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.tes_trad_ses_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tot No Orders

eex_eexderivatives_eobi_fbe_v14_1.tot_no_orders = {}

-- Size: Tot No Orders
eex_eexderivatives_eobi_fbe_v14_1.tot_no_orders.size = 2

-- Parse: Tot No Orders
eex_eexderivatives_eobi_fbe_v14_1.tot_no_orders.parse = TvbRange.le_uint

-- Display: Tot No Orders
eex_eexderivatives_eobi_fbe_v14_1.tot_no_orders.display = function(value)
  -- Check if field has value
  if value == 0xFFFF then
    return "Tot No Orders: No Value"
  end

  return "Tot No Orders: "..value
end

-- Dissect: Tot No Orders
eex_eexderivatives_eobi_fbe_v14_1.tot_no_orders.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.tot_no_orders.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.tot_no_orders.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.tot_no_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.tot_no_orders, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trad Ses Status

eex_eexderivatives_eobi_fbe_v14_1.trad_ses_status = {}

-- Size: Trad Ses Status
eex_eexderivatives_eobi_fbe_v14_1.trad_ses_status.size = 1

-- Parse: Trad Ses Status
eex_eexderivatives_eobi_fbe_v14_1.trad_ses_status.parse = TvbRange.uint

-- Display: Trad Ses Status
eex_eexderivatives_eobi_fbe_v14_1.trad_ses_status.display = function(value)
  if value == 1 then
    return "Trad Ses Status: Halted (1)"
  end
  if value == 2 then
    return "Trad Ses Status: Open (2)"
  end
  if value == 3 then
    return "Trad Ses Status: Closed (3)"
  end
  if value == 0xFF then
    return "Trad Ses Status: No Value"
  end

  return "Trad Ses Status: Unknown("..value..")"
end

-- Dissect: Trad Ses Status
eex_eexderivatives_eobi_fbe_v14_1.trad_ses_status.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.trad_ses_status.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.trad_ses_status.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.trad_ses_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trad_ses_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Condition

eex_eexderivatives_eobi_fbe_v14_1.trade_condition = {}

-- Size: Trade Condition
eex_eexderivatives_eobi_fbe_v14_1.trade_condition.size = 2

-- Parse: Trade Condition
eex_eexderivatives_eobi_fbe_v14_1.trade_condition.parse = TvbRange.le_uint

-- Display: Trade Condition
eex_eexderivatives_eobi_fbe_v14_1.trade_condition.display = function(value)
  if value == 1 then
    return "Trade Condition: Implied Trade (1)"
  end
  if value == 107 then
    return "Trade Condition: Out Of Sequence (107)"
  end
  if value == 155 then
    return "Trade Condition: Midpoint Price (155)"
  end
  if value == 156 then
    return "Trade Condition: Trading On Terms Of Issue (156)"
  end
  if value == 596 then
    return "Trade Condition: Special Auction (596)"
  end
  if value == 624 then
    return "Trade Condition: Trade At Close (624)"
  end
  if value == 743 then
    return "Trade Condition: Retail (743)"
  end
  if value == 206 then
    return "Trade Condition: Auction Volume Discovery (206)"
  end
  if value == 0xFFFF then
    return "Trade Condition: No Value"
  end

  return "Trade Condition: Unknown("..value..")"
end

-- Dissect: Trade Condition
eex_eexderivatives_eobi_fbe_v14_1.trade_condition.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.trade_condition.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.trade_condition.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.trade_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trade_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Hhi Indicator

eex_eexderivatives_eobi_fbe_v14_1.trading_hhi_indicator = {}

-- Size: Trading Hhi Indicator
eex_eexderivatives_eobi_fbe_v14_1.trading_hhi_indicator.size = 1

-- Parse: Trading Hhi Indicator
eex_eexderivatives_eobi_fbe_v14_1.trading_hhi_indicator.parse = TvbRange.uint

-- Display: Trading Hhi Indicator
eex_eexderivatives_eobi_fbe_v14_1.trading_hhi_indicator.display = function(value)
  -- Check if field has value
  if value == 0xFF then
    return "Trading Hhi Indicator: No Value"
  end

  return "Trading Hhi Indicator: "..value
end

-- Dissect: Trading Hhi Indicator
eex_eexderivatives_eobi_fbe_v14_1.trading_hhi_indicator.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.trading_hhi_indicator.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.trading_hhi_indicator.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.trading_hhi_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trading_hhi_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Session Id

eex_eexderivatives_eobi_fbe_v14_1.trading_session_id = {}

-- Size: Trading Session Id
eex_eexderivatives_eobi_fbe_v14_1.trading_session_id.size = 1

-- Parse: Trading Session Id
eex_eexderivatives_eobi_fbe_v14_1.trading_session_id.parse = TvbRange.uint

-- Display: Trading Session Id
eex_eexderivatives_eobi_fbe_v14_1.trading_session_id.display = function(value)
  if value == 1 then
    return "Trading Session Id: Day (1)"
  end
  if value == 3 then
    return "Trading Session Id: Morning (3)"
  end
  if value == 5 then
    return "Trading Session Id: Evening (5)"
  end
  if value == 6 then
    return "Trading Session Id: After Hours (6)"
  end
  if value == 7 then
    return "Trading Session Id: Holiday (7)"
  end
  if value == 0xFF then
    return "Trading Session Id: No Value"
  end

  return "Trading Session Id: Unknown("..value..")"
end

-- Dissect: Trading Session Id
eex_eexderivatives_eobi_fbe_v14_1.trading_session_id.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.trading_session_id.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.trading_session_id.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.trading_session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trading_session_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Session Sub Id

eex_eexderivatives_eobi_fbe_v14_1.trading_session_sub_id = {}

-- Size: Trading Session Sub Id
eex_eexderivatives_eobi_fbe_v14_1.trading_session_sub_id.size = 1

-- Parse: Trading Session Sub Id
eex_eexderivatives_eobi_fbe_v14_1.trading_session_sub_id.parse = TvbRange.uint

-- Display: Trading Session Sub Id
eex_eexderivatives_eobi_fbe_v14_1.trading_session_sub_id.display = function(value)
  if value == 1 then
    return "Trading Session Sub Id: Pre Trading (1)"
  end
  if value == 3 then
    return "Trading Session Sub Id: Continuous (3)"
  end
  if value == 4 then
    return "Trading Session Sub Id: Closing (4)"
  end
  if value == 5 then
    return "Trading Session Sub Id: Post Trading (5)"
  end
  if value == 7 then
    return "Trading Session Sub Id: Quiescent (7)"
  end
  if value == 10 then
    return "Trading Session Sub Id: Out Of Main Session Trading (10)"
  end
  if value == 0xFF then
    return "Trading Session Sub Id: No Value"
  end

  return "Trading Session Sub Id: Unknown("..value..")"
end

-- Dissect: Trading Session Sub Id
eex_eexderivatives_eobi_fbe_v14_1.trading_session_sub_id.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.trading_session_sub_id.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.trading_session_sub_id.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.trading_session_sub_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trading_session_sub_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Style

eex_eexderivatives_eobi_fbe_v14_1.trading_style = {}

-- Size: Trading Style
eex_eexderivatives_eobi_fbe_v14_1.trading_style.size = 1

-- Parse: Trading Style
eex_eexderivatives_eobi_fbe_v14_1.trading_style.parse = TvbRange.uint

-- Display: Trading Style
eex_eexderivatives_eobi_fbe_v14_1.trading_style.display = function(value)
  if value == 1 then
    return "Trading Style: Regular (1)"
  end
  if value == 2 then
    return "Trading Style: Trftac (2)"
  end
  if value == 3 then
    return "Trading Style: Trftam (3)"
  end
  if value == 4 then
    return "Trading Style: Moc (4)"
  end
  if value == 0xFF then
    return "Trading Style: No Value"
  end

  return "Trading Style: Unknown("..value..")"
end

-- Dissect: Trading Style
eex_eexderivatives_eobi_fbe_v14_1.trading_style.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.trading_style.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.trading_style.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.trading_style.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trading_style, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trans Bkd Time

eex_eexderivatives_eobi_fbe_v14_1.trans_bkd_time = {}

-- Size: Trans Bkd Time
eex_eexderivatives_eobi_fbe_v14_1.trans_bkd_time.size = 8

-- Parse: Trans Bkd Time
eex_eexderivatives_eobi_fbe_v14_1.trans_bkd_time.parse = TvbRange.le_uint64

-- Dissect: Trans Bkd Time
eex_eexderivatives_eobi_fbe_v14_1.trans_bkd_time.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.trans_bkd_time.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.trans_bkd_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trans_bkd_time
  if eex_eexderivatives_eobi_fbe_v14_1.timestamp_format == 3 then field = omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trans_bkd_time_utc end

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

-- ***********************************************************************
-- Transact Time: Matching-engine transaction time in nanoseconds since Unix epoch

eex_eexderivatives_eobi_fbe_v14_1.transact_time = {}

-- Size: Transact Time
eex_eexderivatives_eobi_fbe_v14_1.transact_time.size = 8

-- Parse: Transact Time
eex_eexderivatives_eobi_fbe_v14_1.transact_time.parse = TvbRange.le_uint64

-- Dissect: Transact Time
eex_eexderivatives_eobi_fbe_v14_1.transact_time.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.transact_time.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.transact_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eex_eexderivatives_eobi_fbe_v14_1.fields.transact_time
  if eex_eexderivatives_eobi_fbe_v14_1.timestamp_format == 3 then field = omi_eex_eexderivatives_eobi_fbe_v14_1.fields.transact_time_utc end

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

-- ***********************************************************************
-- Trd Match Id

eex_eexderivatives_eobi_fbe_v14_1.trd_match_id = {}

-- Size: Trd Match Id
eex_eexderivatives_eobi_fbe_v14_1.trd_match_id.size = 4

-- Parse: Trd Match Id
eex_eexderivatives_eobi_fbe_v14_1.trd_match_id.parse = TvbRange.le_uint

-- Display: Trd Match Id
eex_eexderivatives_eobi_fbe_v14_1.trd_match_id.display = function(value)
  -- Check if field has value
  if value == 0xFFFFFFFF then
    return "Trd Match Id: No Value"
  end

  return "Trd Match Id: "..value
end

-- Dissect: Trd Match Id
eex_eexderivatives_eobi_fbe_v14_1.trd_match_id.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.trd_match_id.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.trd_match_id.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.trd_match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trd_match_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trd Reg Ts Execution Time

eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_execution_time = {}

-- Size: Trd Reg Ts Execution Time
eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_execution_time.size = 8

-- Parse: Trd Reg Ts Execution Time
eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_execution_time.parse = TvbRange.le_uint64

-- Dissect: Trd Reg Ts Execution Time
eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_execution_time.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_execution_time.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_execution_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trd_reg_ts_execution_time
  if eex_eexderivatives_eobi_fbe_v14_1.timestamp_format == 3 then field = omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trd_reg_ts_execution_time_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Trd Reg Ts Execution Time: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trd Reg Ts Prev Time Priority

eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_prev_time_priority = {}

-- Size: Trd Reg Ts Prev Time Priority
eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_prev_time_priority.size = 8

-- Parse: Trd Reg Ts Prev Time Priority
eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_prev_time_priority.parse = TvbRange.le_uint64

-- Dissect: Trd Reg Ts Prev Time Priority
eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_prev_time_priority.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_prev_time_priority.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_prev_time_priority.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trd_reg_ts_prev_time_priority
  if eex_eexderivatives_eobi_fbe_v14_1.timestamp_format == 3 then field = omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trd_reg_ts_prev_time_priority_utc end

  if value == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Trd Reg Ts Prev Time Priority: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trd Reg Ts Time Priority

eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_time_priority = {}

-- Size: Trd Reg Ts Time Priority
eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_time_priority.size = 8

-- Parse: Trd Reg Ts Time Priority
eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_time_priority.parse = TvbRange.le_uint64

-- Dissect: Trd Reg Ts Time Priority
eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_time_priority.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_time_priority.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_time_priority.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trd_reg_ts_time_priority
  if eex_eexderivatives_eobi_fbe_v14_1.timestamp_format == 3 then field = omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trd_reg_ts_time_priority_utc end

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

-- ***********************************************************************
-- Trd Type

eex_eexderivatives_eobi_fbe_v14_1.trd_type = {}

-- Size: Trd Type
eex_eexderivatives_eobi_fbe_v14_1.trd_type.size = 2

-- Parse: Trd Type
eex_eexderivatives_eobi_fbe_v14_1.trd_type.parse = TvbRange.le_uint

-- Display: Trd Type
eex_eexderivatives_eobi_fbe_v14_1.trd_type.display = function(value)
  if value == 1 then
    return "Trd Type: Block Trade (1)"
  end
  if value == 2 then
    return "Trd Type: Efp (2)"
  end
  if value == 12 then
    return "Trd Type: Efs (12)"
  end
  if value == 54 then
    return "Trd Type: Otc (54)"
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
    return "Trd Type: Block Trade At Market (1004)"
  end
  if value == 1006 then
    return "Trd Type: Xetra Eurex Enlight Triggered Trade (1006)"
  end
  if value == 1007 then
    return "Trd Type: Block Qtpip Trade (1007)"
  end
  if value == 0xFFFF then
    return "Trd Type: No Value"
  end

  return "Trd Type: Unknown("..value..")"
end

-- Dissect: Trd Type
eex_eexderivatives_eobi_fbe_v14_1.trd_type.dissect = function(buffer, offset, packet, parent)
  local length = eex_eexderivatives_eobi_fbe_v14_1.trd_type.size
  local range = buffer(offset, length)
  local value = eex_eexderivatives_eobi_fbe_v14_1.trd_type.parse(range)
  local display = eex_eexderivatives_eobi_fbe_v14_1.trd_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trd_type, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Eex EexDerivatives Eobi Fbe 14.1
-----------------------------------------------------------------------

-- ***********************************************************************
-- Md Trade Entry Grp Comp

eex_eexderivatives_eobi_fbe_v14_1.md_trade_entry_grp_comp = {}

-- Size: Md Trade Entry Grp Comp
eex_eexderivatives_eobi_fbe_v14_1.md_trade_entry_grp_comp.size =
  eex_eexderivatives_eobi_fbe_v14_1.md_entry_px.size + 
  eex_eexderivatives_eobi_fbe_v14_1.md_entry_size.size + 
  eex_eexderivatives_eobi_fbe_v14_1.md_entry_type.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad7.size

-- Display: Md Trade Entry Grp Comp
eex_eexderivatives_eobi_fbe_v14_1.md_trade_entry_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Trade Entry Grp Comp
eex_eexderivatives_eobi_fbe_v14_1.md_trade_entry_grp_comp.fields = function(buffer, offset, packet, parent, md_trade_entry_grp_comp_index)
  local index = offset

  -- Implicit Md Trade Entry Grp Comp Index
  if md_trade_entry_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.md_trade_entry_grp_comp_index, md_trade_entry_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Entries beyond No Md Entries are filler the record carries
  if md_trade_entry_grp_comp_index ~= nil and md_trade_entry_grp_comp_index > no_md_entries then
    local unused = tree.add(parent, "Unused: beyond No Md Entries")
    tree.set_generated(unused)
  end

  -- Md Entry Px: PriceType
  index, md_entry_px = eex_eexderivatives_eobi_fbe_v14_1.md_entry_px.dissect(buffer, index, packet, parent)

  -- Md Entry Size: QuantityType
  index, md_entry_size = eex_eexderivatives_eobi_fbe_v14_1.md_entry_size.dissect(buffer, index, packet, parent)

  -- Md Entry Type: int
  index, md_entry_type = eex_eexderivatives_eobi_fbe_v14_1.md_entry_type.dissect(buffer, index, packet, parent)

  -- Pad7: String
  if show.padding then
    index, pad7 = eex_eexderivatives_eobi_fbe_v14_1.pad7.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad7.size
  end

  return index
end

-- Dissect: Md Trade Entry Grp Comp
eex_eexderivatives_eobi_fbe_v14_1.md_trade_entry_grp_comp.dissect = function(buffer, offset, packet, parent, md_trade_entry_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.md_trade_entry_grp_comp, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.md_trade_entry_grp_comp.fields(buffer, offset, packet, parent, md_trade_entry_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.md_trade_entry_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.md_trade_entry_grp_comp.fields(buffer, offset, packet, parent, md_trade_entry_grp_comp_index)
  end
end

-- ***********************************************************************
-- Trade Reversal

eex_eexderivatives_eobi_fbe_v14_1.trade_reversal = {}

-- Size: Trade Reversal
eex_eexderivatives_eobi_fbe_v14_1.trade_reversal.size =
  eex_eexderivatives_eobi_fbe_v14_1.security_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.transact_time.size + 
  eex_eexderivatives_eobi_fbe_v14_1.last_qty.size + 
  eex_eexderivatives_eobi_fbe_v14_1.last_px.size + 
  eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_execution_time.size + 
  eex_eexderivatives_eobi_fbe_v14_1.trd_match_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.trade_condition.size + 
  eex_eexderivatives_eobi_fbe_v14_1.md_origin_type.size + 
  eex_eexderivatives_eobi_fbe_v14_1.no_md_entries.size + 
  18 * eex_eexderivatives_eobi_fbe_v14_1.md_trade_entry_grp_comp.size

-- Display: Trade Reversal
eex_eexderivatives_eobi_fbe_v14_1.trade_reversal.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Reversal
eex_eexderivatives_eobi_fbe_v14_1.trade_reversal.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Id: int
  index, security_id = eex_eexderivatives_eobi_fbe_v14_1.security_id.dissect(buffer, index, packet, parent)

  -- Transact Time: 8 Byte Unsigned Fixed Width Integer Nullable
  index, transact_time = eex_eexderivatives_eobi_fbe_v14_1.transact_time.dissect(buffer, index, packet, parent)

  -- Last Qty: QuantityType
  index, last_qty = eex_eexderivatives_eobi_fbe_v14_1.last_qty.dissect(buffer, index, packet, parent)

  -- Last Px: PriceType
  index, last_px = eex_eexderivatives_eobi_fbe_v14_1.last_px.dissect(buffer, index, packet, parent)

  -- Trd Reg Ts Execution Time: UTCTimestamp
  index, trd_reg_ts_execution_time = eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_execution_time.dissect(buffer, index, packet, parent)

  -- Trd Match Id: int
  index, trd_match_id = eex_eexderivatives_eobi_fbe_v14_1.trd_match_id.dissect(buffer, index, packet, parent)

  -- Trade Condition: int
  index, trade_condition = eex_eexderivatives_eobi_fbe_v14_1.trade_condition.dissect(buffer, index, packet, parent)

  -- Md Origin Type: int
  index, md_origin_type = eex_eexderivatives_eobi_fbe_v14_1.md_origin_type.dissect(buffer, index, packet, parent)

  -- No Md Entries: Counter
  index, no_md_entries = eex_eexderivatives_eobi_fbe_v14_1.no_md_entries.dissect(buffer, index, packet, parent)

  -- Array Of: Md Trade Entry Grp Comp
  for md_trade_entry_grp_comp_index = 1, 18 do
    index, md_trade_entry_grp_comp = eex_eexderivatives_eobi_fbe_v14_1.md_trade_entry_grp_comp.dissect(buffer, index, packet, parent, md_trade_entry_grp_comp_index)
  end

  return index
end

-- Dissect: Trade Reversal
eex_eexderivatives_eobi_fbe_v14_1.trade_reversal.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trade_reversal, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.trade_reversal.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.trade_reversal.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.trade_reversal.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Report

eex_eexderivatives_eobi_fbe_v14_1.trade_report = {}

-- Size: Trade Report
eex_eexderivatives_eobi_fbe_v14_1.trade_report.size =
  eex_eexderivatives_eobi_fbe_v14_1.security_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.transact_time.size + 
  eex_eexderivatives_eobi_fbe_v14_1.last_qty.size + 
  eex_eexderivatives_eobi_fbe_v14_1.last_px.size + 
  eex_eexderivatives_eobi_fbe_v14_1.trd_match_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.match_type.size + 
  eex_eexderivatives_eobi_fbe_v14_1.match_sub_type.size + 
  eex_eexderivatives_eobi_fbe_v14_1.algorithmic_trade_indicator.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad1.size + 
  eex_eexderivatives_eobi_fbe_v14_1.trade_condition.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad6.size

-- Display: Trade Report
eex_eexderivatives_eobi_fbe_v14_1.trade_report.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Report
eex_eexderivatives_eobi_fbe_v14_1.trade_report.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Id: int
  index, security_id = eex_eexderivatives_eobi_fbe_v14_1.security_id.dissect(buffer, index, packet, parent)

  -- Transact Time: 8 Byte Unsigned Fixed Width Integer Nullable
  index, transact_time = eex_eexderivatives_eobi_fbe_v14_1.transact_time.dissect(buffer, index, packet, parent)

  -- Last Qty: QuantityType
  index, last_qty = eex_eexderivatives_eobi_fbe_v14_1.last_qty.dissect(buffer, index, packet, parent)

  -- Last Px: PriceType
  index, last_px = eex_eexderivatives_eobi_fbe_v14_1.last_px.dissect(buffer, index, packet, parent)

  -- Trd Match Id: int
  index, trd_match_id = eex_eexderivatives_eobi_fbe_v14_1.trd_match_id.dissect(buffer, index, packet, parent)

  -- Match Type: int
  index, match_type = eex_eexderivatives_eobi_fbe_v14_1.match_type.dissect(buffer, index, packet, parent)

  -- Match Sub Type: int
  index, match_sub_type = eex_eexderivatives_eobi_fbe_v14_1.match_sub_type.dissect(buffer, index, packet, parent)

  -- Algorithmic Trade Indicator: int
  index, algorithmic_trade_indicator = eex_eexderivatives_eobi_fbe_v14_1.algorithmic_trade_indicator.dissect(buffer, index, packet, parent)

  -- Pad1: String
  if show.padding then
    index, pad1 = eex_eexderivatives_eobi_fbe_v14_1.pad1.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad1.size
  end

  -- Trade Condition: int
  index, trade_condition = eex_eexderivatives_eobi_fbe_v14_1.trade_condition.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eex_eexderivatives_eobi_fbe_v14_1.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad6.size
  end

  return index
end

-- Dissect: Trade Report
eex_eexderivatives_eobi_fbe_v14_1.trade_report.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.trade_report, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.trade_report.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.trade_report.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.trade_report.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Top Of Book

eex_eexderivatives_eobi_fbe_v14_1.top_of_book = {}

-- Size: Top Of Book
eex_eexderivatives_eobi_fbe_v14_1.top_of_book.size =
  eex_eexderivatives_eobi_fbe_v14_1.transact_time.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.bid_px.size + 
  eex_eexderivatives_eobi_fbe_v14_1.offer_px.size + 
  eex_eexderivatives_eobi_fbe_v14_1.bid_size.size + 
  eex_eexderivatives_eobi_fbe_v14_1.offer_size.size + 
  eex_eexderivatives_eobi_fbe_v14_1.number_of_buy_orders.size + 
  eex_eexderivatives_eobi_fbe_v14_1.number_of_sell_orders.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad4.size

-- Display: Top Of Book
eex_eexderivatives_eobi_fbe_v14_1.top_of_book.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Top Of Book
eex_eexderivatives_eobi_fbe_v14_1.top_of_book.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: 8 Byte Unsigned Fixed Width Integer Nullable
  index, transact_time = eex_eexderivatives_eobi_fbe_v14_1.transact_time.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eex_eexderivatives_eobi_fbe_v14_1.security_id.dissect(buffer, index, packet, parent)

  -- Bid Px: PriceType
  index, bid_px = eex_eexderivatives_eobi_fbe_v14_1.bid_px.dissect(buffer, index, packet, parent)

  -- Offer Px: PriceType
  index, offer_px = eex_eexderivatives_eobi_fbe_v14_1.offer_px.dissect(buffer, index, packet, parent)

  -- Bid Size: QuantityType
  index, bid_size = eex_eexderivatives_eobi_fbe_v14_1.bid_size.dissect(buffer, index, packet, parent)

  -- Offer Size: QuantityType
  index, offer_size = eex_eexderivatives_eobi_fbe_v14_1.offer_size.dissect(buffer, index, packet, parent)

  -- Number Of Buy Orders: int
  index, number_of_buy_orders = eex_eexderivatives_eobi_fbe_v14_1.number_of_buy_orders.dissect(buffer, index, packet, parent)

  -- Number Of Sell Orders: int
  index, number_of_sell_orders = eex_eexderivatives_eobi_fbe_v14_1.number_of_sell_orders.dissect(buffer, index, packet, parent)

  -- Pad4: 4 Byte
  if show.padding then
    index, pad4 = eex_eexderivatives_eobi_fbe_v14_1.pad4.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad4.size
  end

  return index
end

-- Dissect: Top Of Book
eex_eexderivatives_eobi_fbe_v14_1.top_of_book.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.top_of_book, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.top_of_book.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.top_of_book.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.top_of_book.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Tes Trade Report

eex_eexderivatives_eobi_fbe_v14_1.tes_trade_report = {}

-- Size: Tes Trade Report
eex_eexderivatives_eobi_fbe_v14_1.tes_trade_report.size =
  eex_eexderivatives_eobi_fbe_v14_1.security_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.transact_time.size + 
  eex_eexderivatives_eobi_fbe_v14_1.last_qty.size + 
  eex_eexderivatives_eobi_fbe_v14_1.last_px.size + 
  eex_eexderivatives_eobi_fbe_v14_1.trd_match_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.trd_type.size + 
  eex_eexderivatives_eobi_fbe_v14_1.trade_condition.size + 
  eex_eexderivatives_eobi_fbe_v14_1.multi_leg_reporting_type.size + 
  eex_eexderivatives_eobi_fbe_v14_1.multi_leg_price_model.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad6.size + 
  eex_eexderivatives_eobi_fbe_v14_1.non_disclosed_trade_volume.size + 
  eex_eexderivatives_eobi_fbe_v14_1.trans_bkd_time.size + 
  eex_eexderivatives_eobi_fbe_v14_1.number_of_buy_sides.size + 
  eex_eexderivatives_eobi_fbe_v14_1.number_of_sell_sides.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad4.size

-- Display: Tes Trade Report
eex_eexderivatives_eobi_fbe_v14_1.tes_trade_report.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tes Trade Report
eex_eexderivatives_eobi_fbe_v14_1.tes_trade_report.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Id: int
  index, security_id = eex_eexderivatives_eobi_fbe_v14_1.security_id.dissect(buffer, index, packet, parent)

  -- Transact Time: 8 Byte Unsigned Fixed Width Integer Nullable
  index, transact_time = eex_eexderivatives_eobi_fbe_v14_1.transact_time.dissect(buffer, index, packet, parent)

  -- Last Qty: QuantityType
  index, last_qty = eex_eexderivatives_eobi_fbe_v14_1.last_qty.dissect(buffer, index, packet, parent)

  -- Last Px: PriceType
  index, last_px = eex_eexderivatives_eobi_fbe_v14_1.last_px.dissect(buffer, index, packet, parent)

  -- Trd Match Id: int
  index, trd_match_id = eex_eexderivatives_eobi_fbe_v14_1.trd_match_id.dissect(buffer, index, packet, parent)

  -- Trd Type: int
  index, trd_type = eex_eexderivatives_eobi_fbe_v14_1.trd_type.dissect(buffer, index, packet, parent)

  -- Trade Condition: int
  index, trade_condition = eex_eexderivatives_eobi_fbe_v14_1.trade_condition.dissect(buffer, index, packet, parent)

  -- Multi Leg Reporting Type: int
  index, multi_leg_reporting_type = eex_eexderivatives_eobi_fbe_v14_1.multi_leg_reporting_type.dissect(buffer, index, packet, parent)

  -- Multi Leg Price Model: int
  index, multi_leg_price_model = eex_eexderivatives_eobi_fbe_v14_1.multi_leg_price_model.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eex_eexderivatives_eobi_fbe_v14_1.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad6.size
  end

  -- Non Disclosed Trade Volume: QuantityType
  index, non_disclosed_trade_volume = eex_eexderivatives_eobi_fbe_v14_1.non_disclosed_trade_volume.dissect(buffer, index, packet, parent)

  -- Trans Bkd Time: UTCTimestamp
  index, trans_bkd_time = eex_eexderivatives_eobi_fbe_v14_1.trans_bkd_time.dissect(buffer, index, packet, parent)

  -- Number Of Buy Sides: int
  index, number_of_buy_sides = eex_eexderivatives_eobi_fbe_v14_1.number_of_buy_sides.dissect(buffer, index, packet, parent)

  -- Number Of Sell Sides: int
  index, number_of_sell_sides = eex_eexderivatives_eobi_fbe_v14_1.number_of_sell_sides.dissect(buffer, index, packet, parent)

  -- Pad4: 4 Byte
  if show.padding then
    index, pad4 = eex_eexderivatives_eobi_fbe_v14_1.pad4.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad4.size
  end

  return index
end

-- Dissect: Tes Trade Report
eex_eexderivatives_eobi_fbe_v14_1.tes_trade_report.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.tes_trade_report, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.tes_trade_report.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.tes_trade_report.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.tes_trade_report.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Details Comp

eex_eexderivatives_eobi_fbe_v14_1.order_details_comp = {}

-- Size: Order Details Comp
eex_eexderivatives_eobi_fbe_v14_1.order_details_comp.size =
  eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_time_priority.size + 
  eex_eexderivatives_eobi_fbe_v14_1.display_qty.size + 
  eex_eexderivatives_eobi_fbe_v14_1.side.size + 
  eex_eexderivatives_eobi_fbe_v14_1.ord_type.size + 
  eex_eexderivatives_eobi_fbe_v14_1.hhi_indicator.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad5.size + 
  eex_eexderivatives_eobi_fbe_v14_1.price.size

-- Display: Order Details Comp
eex_eexderivatives_eobi_fbe_v14_1.order_details_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Details Comp
eex_eexderivatives_eobi_fbe_v14_1.order_details_comp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trd Reg Ts Time Priority: UTCTimestamp
  index, trd_reg_ts_time_priority = eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_time_priority.dissect(buffer, index, packet, parent)

  -- Display Qty: QuantityType
  index, display_qty = eex_eexderivatives_eobi_fbe_v14_1.display_qty.dissect(buffer, index, packet, parent)

  -- Side: int
  index, side = eex_eexderivatives_eobi_fbe_v14_1.side.dissect(buffer, index, packet, parent)

  -- Ord Type: int
  index, ord_type = eex_eexderivatives_eobi_fbe_v14_1.ord_type.dissect(buffer, index, packet, parent)

  -- Hhi Indicator: int
  index, hhi_indicator = eex_eexderivatives_eobi_fbe_v14_1.hhi_indicator.dissect(buffer, index, packet, parent)

  -- Pad5: String
  if show.padding then
    index, pad5 = eex_eexderivatives_eobi_fbe_v14_1.pad5.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad5.size
  end

  -- Price: PriceType
  index, price = eex_eexderivatives_eobi_fbe_v14_1.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Details Comp
eex_eexderivatives_eobi_fbe_v14_1.order_details_comp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.order_details_comp, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.order_details_comp.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.order_details_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.order_details_comp.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Order

eex_eexderivatives_eobi_fbe_v14_1.snapshot_order = {}

-- Size: Snapshot Order
eex_eexderivatives_eobi_fbe_v14_1.snapshot_order.size =
  eex_eexderivatives_eobi_fbe_v14_1.order_details_comp.size

-- Display: Snapshot Order
eex_eexderivatives_eobi_fbe_v14_1.snapshot_order.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Order
eex_eexderivatives_eobi_fbe_v14_1.snapshot_order.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Details Comp: Struct of 7 fields
  index, order_details_comp = eex_eexderivatives_eobi_fbe_v14_1.order_details_comp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Order
eex_eexderivatives_eobi_fbe_v14_1.snapshot_order.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.snapshot_order, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.snapshot_order.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.snapshot_order.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.snapshot_order.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Request

eex_eexderivatives_eobi_fbe_v14_1.quote_request = {}

-- Size: Quote Request
eex_eexderivatives_eobi_fbe_v14_1.quote_request.size =
  eex_eexderivatives_eobi_fbe_v14_1.security_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.last_qty.size + 
  eex_eexderivatives_eobi_fbe_v14_1.side.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad7.size + 
  eex_eexderivatives_eobi_fbe_v14_1.transact_time.size

-- Display: Quote Request
eex_eexderivatives_eobi_fbe_v14_1.quote_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Request
eex_eexderivatives_eobi_fbe_v14_1.quote_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Id: int
  index, security_id = eex_eexderivatives_eobi_fbe_v14_1.security_id.dissect(buffer, index, packet, parent)

  -- Last Qty: QuantityType
  index, last_qty = eex_eexderivatives_eobi_fbe_v14_1.last_qty.dissect(buffer, index, packet, parent)

  -- Side: int
  index, side = eex_eexderivatives_eobi_fbe_v14_1.side.dissect(buffer, index, packet, parent)

  -- Pad7: String
  if show.padding then
    index, pad7 = eex_eexderivatives_eobi_fbe_v14_1.pad7.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad7.size
  end

  -- Transact Time: 8 Byte Unsigned Fixed Width Integer Nullable
  index, transact_time = eex_eexderivatives_eobi_fbe_v14_1.transact_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Request
eex_eexderivatives_eobi_fbe_v14_1.quote_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.quote_request, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.quote_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.quote_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.quote_request.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Product Summary

eex_eexderivatives_eobi_fbe_v14_1.product_summary = {}

-- Size: Product Summary
eex_eexderivatives_eobi_fbe_v14_1.product_summary.size =
  eex_eexderivatives_eobi_fbe_v14_1.last_msg_seq_num_processed.size + 
  eex_eexderivatives_eobi_fbe_v14_1.trading_session_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.trading_session_sub_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.trad_ses_status.size + 
  eex_eexderivatives_eobi_fbe_v14_1.market_condition.size + 
  eex_eexderivatives_eobi_fbe_v14_1.fast_market_indicator.size + 
  eex_eexderivatives_eobi_fbe_v14_1.tes_trad_ses_status.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad6.size

-- Display: Product Summary
eex_eexderivatives_eobi_fbe_v14_1.product_summary.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Product Summary
eex_eexderivatives_eobi_fbe_v14_1.product_summary.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Msg Seq Num Processed: int
  index, last_msg_seq_num_processed = eex_eexderivatives_eobi_fbe_v14_1.last_msg_seq_num_processed.dissect(buffer, index, packet, parent)

  -- Trading Session Id: int
  index, trading_session_id = eex_eexderivatives_eobi_fbe_v14_1.trading_session_id.dissect(buffer, index, packet, parent)

  -- Trading Session Sub Id: int
  index, trading_session_sub_id = eex_eexderivatives_eobi_fbe_v14_1.trading_session_sub_id.dissect(buffer, index, packet, parent)

  -- Trad Ses Status: int
  index, trad_ses_status = eex_eexderivatives_eobi_fbe_v14_1.trad_ses_status.dissect(buffer, index, packet, parent)

  -- Market Condition: int
  index, market_condition = eex_eexderivatives_eobi_fbe_v14_1.market_condition.dissect(buffer, index, packet, parent)

  -- Fast Market Indicator: int
  index, fast_market_indicator = eex_eexderivatives_eobi_fbe_v14_1.fast_market_indicator.dissect(buffer, index, packet, parent)

  -- Tes Trad Ses Status: int
  index, tes_trad_ses_status = eex_eexderivatives_eobi_fbe_v14_1.tes_trad_ses_status.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eex_eexderivatives_eobi_fbe_v14_1.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad6.size
  end

  return index
end

-- Dissect: Product Summary
eex_eexderivatives_eobi_fbe_v14_1.product_summary.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.product_summary, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.product_summary.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.product_summary.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.product_summary.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Product State Change

eex_eexderivatives_eobi_fbe_v14_1.product_state_change = {}

-- Size: Product State Change
eex_eexderivatives_eobi_fbe_v14_1.product_state_change.size =
  eex_eexderivatives_eobi_fbe_v14_1.trading_session_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.trading_session_sub_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.trad_ses_status.size + 
  eex_eexderivatives_eobi_fbe_v14_1.market_condition.size + 
  eex_eexderivatives_eobi_fbe_v14_1.fast_market_indicator.size + 
  eex_eexderivatives_eobi_fbe_v14_1.tes_trad_ses_status.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad2.size + 
  eex_eexderivatives_eobi_fbe_v14_1.transact_time.size

-- Display: Product State Change
eex_eexderivatives_eobi_fbe_v14_1.product_state_change.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Product State Change
eex_eexderivatives_eobi_fbe_v14_1.product_state_change.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trading Session Id: int
  index, trading_session_id = eex_eexderivatives_eobi_fbe_v14_1.trading_session_id.dissect(buffer, index, packet, parent)

  -- Trading Session Sub Id: int
  index, trading_session_sub_id = eex_eexderivatives_eobi_fbe_v14_1.trading_session_sub_id.dissect(buffer, index, packet, parent)

  -- Trad Ses Status: int
  index, trad_ses_status = eex_eexderivatives_eobi_fbe_v14_1.trad_ses_status.dissect(buffer, index, packet, parent)

  -- Market Condition: int
  index, market_condition = eex_eexderivatives_eobi_fbe_v14_1.market_condition.dissect(buffer, index, packet, parent)

  -- Fast Market Indicator: int
  index, fast_market_indicator = eex_eexderivatives_eobi_fbe_v14_1.fast_market_indicator.dissect(buffer, index, packet, parent)

  -- Tes Trad Ses Status: int
  index, tes_trad_ses_status = eex_eexderivatives_eobi_fbe_v14_1.tes_trad_ses_status.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eex_eexderivatives_eobi_fbe_v14_1.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad2.size
  end

  -- Transact Time: 8 Byte Unsigned Fixed Width Integer Nullable
  index, transact_time = eex_eexderivatives_eobi_fbe_v14_1.transact_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Product State Change
eex_eexderivatives_eobi_fbe_v14_1.product_state_change.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.product_state_change, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.product_state_change.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.product_state_change.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.product_state_change.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Partial Order Execution

eex_eexderivatives_eobi_fbe_v14_1.partial_order_execution = {}

-- Size: Partial Order Execution
eex_eexderivatives_eobi_fbe_v14_1.partial_order_execution.size =
  eex_eexderivatives_eobi_fbe_v14_1.side.size + 
  eex_eexderivatives_eobi_fbe_v14_1.ord_type.size + 
  eex_eexderivatives_eobi_fbe_v14_1.algorithmic_trade_indicator.size + 
  eex_eexderivatives_eobi_fbe_v14_1.hhi_indicator.size + 
  eex_eexderivatives_eobi_fbe_v14_1.trd_match_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.price.size + 
  eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_time_priority.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.last_qty.size + 
  eex_eexderivatives_eobi_fbe_v14_1.last_px.size

-- Display: Partial Order Execution
eex_eexderivatives_eobi_fbe_v14_1.partial_order_execution.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Partial Order Execution
eex_eexderivatives_eobi_fbe_v14_1.partial_order_execution.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Side: int
  index, side = eex_eexderivatives_eobi_fbe_v14_1.side.dissect(buffer, index, packet, parent)

  -- Ord Type: int
  index, ord_type = eex_eexderivatives_eobi_fbe_v14_1.ord_type.dissect(buffer, index, packet, parent)

  -- Algorithmic Trade Indicator: int
  index, algorithmic_trade_indicator = eex_eexderivatives_eobi_fbe_v14_1.algorithmic_trade_indicator.dissect(buffer, index, packet, parent)

  -- Hhi Indicator: int
  index, hhi_indicator = eex_eexderivatives_eobi_fbe_v14_1.hhi_indicator.dissect(buffer, index, packet, parent)

  -- Trd Match Id: int
  index, trd_match_id = eex_eexderivatives_eobi_fbe_v14_1.trd_match_id.dissect(buffer, index, packet, parent)

  -- Price: PriceType
  index, price = eex_eexderivatives_eobi_fbe_v14_1.price.dissect(buffer, index, packet, parent)

  -- Trd Reg Ts Time Priority: UTCTimestamp
  index, trd_reg_ts_time_priority = eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_time_priority.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eex_eexderivatives_eobi_fbe_v14_1.security_id.dissect(buffer, index, packet, parent)

  -- Last Qty: QuantityType
  index, last_qty = eex_eexderivatives_eobi_fbe_v14_1.last_qty.dissect(buffer, index, packet, parent)

  -- Last Px: PriceType
  index, last_px = eex_eexderivatives_eobi_fbe_v14_1.last_px.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Partial Order Execution
eex_eexderivatives_eobi_fbe_v14_1.partial_order_execution.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.partial_order_execution, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.partial_order_execution.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.partial_order_execution.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.partial_order_execution.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Modify Same Prio

eex_eexderivatives_eobi_fbe_v14_1.order_modify_same_prio = {}

-- Size: Order Modify Same Prio
eex_eexderivatives_eobi_fbe_v14_1.order_modify_same_prio.size =
  eex_eexderivatives_eobi_fbe_v14_1.request_time.size + 
  eex_eexderivatives_eobi_fbe_v14_1.transact_time.size + 
  eex_eexderivatives_eobi_fbe_v14_1.prev_display_qty.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.order_details_comp.size

-- Display: Order Modify Same Prio
eex_eexderivatives_eobi_fbe_v14_1.order_modify_same_prio.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modify Same Prio
eex_eexderivatives_eobi_fbe_v14_1.order_modify_same_prio.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Time: UTCTimestamp
  index, request_time = eex_eexderivatives_eobi_fbe_v14_1.request_time.dissect(buffer, index, packet, parent)

  -- Transact Time: 8 Byte Unsigned Fixed Width Integer Nullable
  index, transact_time = eex_eexderivatives_eobi_fbe_v14_1.transact_time.dissect(buffer, index, packet, parent)

  -- Prev Display Qty: QuantityType
  index, prev_display_qty = eex_eexderivatives_eobi_fbe_v14_1.prev_display_qty.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eex_eexderivatives_eobi_fbe_v14_1.security_id.dissect(buffer, index, packet, parent)

  -- Order Details Comp: Struct of 7 fields
  index, order_details_comp = eex_eexderivatives_eobi_fbe_v14_1.order_details_comp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Modify Same Prio
eex_eexderivatives_eobi_fbe_v14_1.order_modify_same_prio.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.order_modify_same_prio, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.order_modify_same_prio.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.order_modify_same_prio.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.order_modify_same_prio.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Modify

eex_eexderivatives_eobi_fbe_v14_1.order_modify = {}

-- Size: Order Modify
eex_eexderivatives_eobi_fbe_v14_1.order_modify.size =
  eex_eexderivatives_eobi_fbe_v14_1.request_time.size + 
  eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_prev_time_priority.size + 
  eex_eexderivatives_eobi_fbe_v14_1.prev_price.size + 
  eex_eexderivatives_eobi_fbe_v14_1.prev_display_qty.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.order_details_comp.size + 
  eex_eexderivatives_eobi_fbe_v14_1.prev_price_hhi_indicator.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad7.size

-- Display: Order Modify
eex_eexderivatives_eobi_fbe_v14_1.order_modify.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modify
eex_eexderivatives_eobi_fbe_v14_1.order_modify.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Time: UTCTimestamp
  index, request_time = eex_eexderivatives_eobi_fbe_v14_1.request_time.dissect(buffer, index, packet, parent)

  -- Trd Reg Ts Prev Time Priority: UTCTimestamp
  index, trd_reg_ts_prev_time_priority = eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_prev_time_priority.dissect(buffer, index, packet, parent)

  -- Prev Price: PriceType
  index, prev_price = eex_eexderivatives_eobi_fbe_v14_1.prev_price.dissect(buffer, index, packet, parent)

  -- Prev Display Qty: QuantityType
  index, prev_display_qty = eex_eexderivatives_eobi_fbe_v14_1.prev_display_qty.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eex_eexderivatives_eobi_fbe_v14_1.security_id.dissect(buffer, index, packet, parent)

  -- Order Details Comp: Struct of 7 fields
  index, order_details_comp = eex_eexderivatives_eobi_fbe_v14_1.order_details_comp.dissect(buffer, index, packet, parent)

  -- Prev Price Hhi Indicator: int
  index, prev_price_hhi_indicator = eex_eexderivatives_eobi_fbe_v14_1.prev_price_hhi_indicator.dissect(buffer, index, packet, parent)

  -- Pad7: String
  if show.padding then
    index, pad7 = eex_eexderivatives_eobi_fbe_v14_1.pad7.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad7.size
  end

  return index
end

-- Dissect: Order Modify
eex_eexderivatives_eobi_fbe_v14_1.order_modify.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.order_modify, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.order_modify.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.order_modify.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.order_modify.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Mass Delete

eex_eexderivatives_eobi_fbe_v14_1.order_mass_delete = {}

-- Size: Order Mass Delete
eex_eexderivatives_eobi_fbe_v14_1.order_mass_delete.size =
  eex_eexderivatives_eobi_fbe_v14_1.security_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.transact_time.size

-- Display: Order Mass Delete
eex_eexderivatives_eobi_fbe_v14_1.order_mass_delete.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Mass Delete
eex_eexderivatives_eobi_fbe_v14_1.order_mass_delete.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Id: int
  index, security_id = eex_eexderivatives_eobi_fbe_v14_1.security_id.dissect(buffer, index, packet, parent)

  -- Transact Time: 8 Byte Unsigned Fixed Width Integer Nullable
  index, transact_time = eex_eexderivatives_eobi_fbe_v14_1.transact_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Mass Delete
eex_eexderivatives_eobi_fbe_v14_1.order_mass_delete.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.order_mass_delete, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.order_mass_delete.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.order_mass_delete.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.order_mass_delete.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Delete

eex_eexderivatives_eobi_fbe_v14_1.order_delete = {}

-- Size: Order Delete
eex_eexderivatives_eobi_fbe_v14_1.order_delete.size =
  eex_eexderivatives_eobi_fbe_v14_1.request_time.size + 
  eex_eexderivatives_eobi_fbe_v14_1.transact_time.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.order_details_comp.size

-- Display: Order Delete
eex_eexderivatives_eobi_fbe_v14_1.order_delete.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Delete
eex_eexderivatives_eobi_fbe_v14_1.order_delete.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Time: UTCTimestamp
  index, request_time = eex_eexderivatives_eobi_fbe_v14_1.request_time.dissect(buffer, index, packet, parent)

  -- Transact Time: 8 Byte Unsigned Fixed Width Integer Nullable
  index, transact_time = eex_eexderivatives_eobi_fbe_v14_1.transact_time.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eex_eexderivatives_eobi_fbe_v14_1.security_id.dissect(buffer, index, packet, parent)

  -- Order Details Comp: Struct of 7 fields
  index, order_details_comp = eex_eexderivatives_eobi_fbe_v14_1.order_details_comp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Delete
eex_eexderivatives_eobi_fbe_v14_1.order_delete.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.order_delete, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.order_delete.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.order_delete.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.order_delete.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Add

eex_eexderivatives_eobi_fbe_v14_1.order_add = {}

-- Size: Order Add
eex_eexderivatives_eobi_fbe_v14_1.order_add.size =
  eex_eexderivatives_eobi_fbe_v14_1.request_time.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.order_details_comp.size

-- Display: Order Add
eex_eexderivatives_eobi_fbe_v14_1.order_add.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Add
eex_eexderivatives_eobi_fbe_v14_1.order_add.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Request Time: UTCTimestamp
  index, request_time = eex_eexderivatives_eobi_fbe_v14_1.request_time.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eex_eexderivatives_eobi_fbe_v14_1.security_id.dissect(buffer, index, packet, parent)

  -- Order Details Comp: Struct of 7 fields
  index, order_details_comp = eex_eexderivatives_eobi_fbe_v14_1.order_details_comp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Add
eex_eexderivatives_eobi_fbe_v14_1.order_add.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.order_add, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.order_add.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.order_add.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.order_add.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sec Mass Stat Grp Comp

eex_eexderivatives_eobi_fbe_v14_1.sec_mass_stat_grp_comp = {}

-- Size: Sec Mass Stat Grp Comp
eex_eexderivatives_eobi_fbe_v14_1.sec_mass_stat_grp_comp.size =
  eex_eexderivatives_eobi_fbe_v14_1.security_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.high_px.size + 
  eex_eexderivatives_eobi_fbe_v14_1.low_px.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_status.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_trading_status.size + 
  eex_eexderivatives_eobi_fbe_v14_1.market_condition.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_trading_event.size + 
  eex_eexderivatives_eobi_fbe_v14_1.sold_out_indicator.size + 
  eex_eexderivatives_eobi_fbe_v14_1.tes_security_status.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad2.size

-- Display: Sec Mass Stat Grp Comp
eex_eexderivatives_eobi_fbe_v14_1.sec_mass_stat_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sec Mass Stat Grp Comp
eex_eexderivatives_eobi_fbe_v14_1.sec_mass_stat_grp_comp.fields = function(buffer, offset, packet, parent, sec_mass_stat_grp_comp_index)
  local index = offset

  -- Implicit Sec Mass Stat Grp Comp Index
  if sec_mass_stat_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.sec_mass_stat_grp_comp_index, sec_mass_stat_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Entries beyond No Related Sym are filler the record carries
  if sec_mass_stat_grp_comp_index ~= nil and sec_mass_stat_grp_comp_index > no_related_sym then
    local unused = tree.add(parent, "Unused: beyond No Related Sym")
    tree.set_generated(unused)
  end

  -- Security Id: int
  index, security_id = eex_eexderivatives_eobi_fbe_v14_1.security_id.dissect(buffer, index, packet, parent)

  -- High Px: PriceType
  index, high_px = eex_eexderivatives_eobi_fbe_v14_1.high_px.dissect(buffer, index, packet, parent)

  -- Low Px: PriceType
  index, low_px = eex_eexderivatives_eobi_fbe_v14_1.low_px.dissect(buffer, index, packet, parent)

  -- Security Status: int
  index, security_status = eex_eexderivatives_eobi_fbe_v14_1.security_status.dissect(buffer, index, packet, parent)

  -- Security Trading Status: int
  index, security_trading_status = eex_eexderivatives_eobi_fbe_v14_1.security_trading_status.dissect(buffer, index, packet, parent)

  -- Market Condition: int
  index, market_condition = eex_eexderivatives_eobi_fbe_v14_1.market_condition.dissect(buffer, index, packet, parent)

  -- Security Trading Event: int
  index, security_trading_event = eex_eexderivatives_eobi_fbe_v14_1.security_trading_event.dissect(buffer, index, packet, parent)

  -- Sold Out Indicator: int
  index, sold_out_indicator = eex_eexderivatives_eobi_fbe_v14_1.sold_out_indicator.dissect(buffer, index, packet, parent)

  -- Tes Security Status: int
  index, tes_security_status = eex_eexderivatives_eobi_fbe_v14_1.tes_security_status.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eex_eexderivatives_eobi_fbe_v14_1.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad2.size
  end

  return index
end

-- Dissect: Sec Mass Stat Grp Comp
eex_eexderivatives_eobi_fbe_v14_1.sec_mass_stat_grp_comp.dissect = function(buffer, offset, packet, parent, sec_mass_stat_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.sec_mass_stat_grp_comp, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.sec_mass_stat_grp_comp.fields(buffer, offset, packet, parent, sec_mass_stat_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.sec_mass_stat_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.sec_mass_stat_grp_comp.fields(buffer, offset, packet, parent, sec_mass_stat_grp_comp_index)
  end
end

-- ***********************************************************************
-- Mass Instrument State Change

eex_eexderivatives_eobi_fbe_v14_1.mass_instrument_state_change = {}

-- Size: Mass Instrument State Change
eex_eexderivatives_eobi_fbe_v14_1.mass_instrument_state_change.size =
  eex_eexderivatives_eobi_fbe_v14_1.instrument_scope_product_complex.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_mass_status.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_mass_trading_status.size + 
  eex_eexderivatives_eobi_fbe_v14_1.mass_market_condition.size + 
  eex_eexderivatives_eobi_fbe_v14_1.fast_market_indicator.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_mass_trading_event.size + 
  eex_eexderivatives_eobi_fbe_v14_1.mass_sold_out_indicator.size + 
  eex_eexderivatives_eobi_fbe_v14_1.tes_security_mass_status.size + 
  eex_eexderivatives_eobi_fbe_v14_1.transact_time.size + 
  eex_eexderivatives_eobi_fbe_v14_1.last_fragment.size + 
  eex_eexderivatives_eobi_fbe_v14_1.no_related_sym.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad6.size + 
  24 * eex_eexderivatives_eobi_fbe_v14_1.sec_mass_stat_grp_comp.size

-- Display: Mass Instrument State Change
eex_eexderivatives_eobi_fbe_v14_1.mass_instrument_state_change.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mass Instrument State Change
eex_eexderivatives_eobi_fbe_v14_1.mass_instrument_state_change.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Scope Product Complex: int
  index, instrument_scope_product_complex = eex_eexderivatives_eobi_fbe_v14_1.instrument_scope_product_complex.dissect(buffer, index, packet, parent)

  -- Security Mass Status: int
  index, security_mass_status = eex_eexderivatives_eobi_fbe_v14_1.security_mass_status.dissect(buffer, index, packet, parent)

  -- Security Mass Trading Status: int
  index, security_mass_trading_status = eex_eexderivatives_eobi_fbe_v14_1.security_mass_trading_status.dissect(buffer, index, packet, parent)

  -- Mass Market Condition: int
  index, mass_market_condition = eex_eexderivatives_eobi_fbe_v14_1.mass_market_condition.dissect(buffer, index, packet, parent)

  -- Fast Market Indicator: int
  index, fast_market_indicator = eex_eexderivatives_eobi_fbe_v14_1.fast_market_indicator.dissect(buffer, index, packet, parent)

  -- Security Mass Trading Event: int
  index, security_mass_trading_event = eex_eexderivatives_eobi_fbe_v14_1.security_mass_trading_event.dissect(buffer, index, packet, parent)

  -- Mass Sold Out Indicator: int
  index, mass_sold_out_indicator = eex_eexderivatives_eobi_fbe_v14_1.mass_sold_out_indicator.dissect(buffer, index, packet, parent)

  -- Tes Security Mass Status: int
  index, tes_security_mass_status = eex_eexderivatives_eobi_fbe_v14_1.tes_security_mass_status.dissect(buffer, index, packet, parent)

  -- Transact Time: 8 Byte Unsigned Fixed Width Integer Nullable
  index, transact_time = eex_eexderivatives_eobi_fbe_v14_1.transact_time.dissect(buffer, index, packet, parent)

  -- Last Fragment: int
  index, last_fragment = eex_eexderivatives_eobi_fbe_v14_1.last_fragment.dissect(buffer, index, packet, parent)

  -- No Related Sym: Counter
  index, no_related_sym = eex_eexderivatives_eobi_fbe_v14_1.no_related_sym.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eex_eexderivatives_eobi_fbe_v14_1.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad6.size
  end

  -- Array Of: Sec Mass Stat Grp Comp
  for sec_mass_stat_grp_comp_index = 1, 24 do
    index, sec_mass_stat_grp_comp = eex_eexderivatives_eobi_fbe_v14_1.sec_mass_stat_grp_comp.dissect(buffer, index, packet, parent, sec_mass_stat_grp_comp_index)
  end

  return index
end

-- Dissect: Mass Instrument State Change
eex_eexderivatives_eobi_fbe_v14_1.mass_instrument_state_change.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.mass_instrument_state_change, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.mass_instrument_state_change.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.mass_instrument_state_change.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.mass_instrument_state_change.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Instrument Entry Grp Comp

eex_eexderivatives_eobi_fbe_v14_1.md_instrument_entry_grp_comp = {}

-- Size: Md Instrument Entry Grp Comp
eex_eexderivatives_eobi_fbe_v14_1.md_instrument_entry_grp_comp.size =
  eex_eexderivatives_eobi_fbe_v14_1.md_entry_px.size + 
  eex_eexderivatives_eobi_fbe_v14_1.md_entry_size.size + 
  eex_eexderivatives_eobi_fbe_v14_1.md_origin_type.size + 
  eex_eexderivatives_eobi_fbe_v14_1.md_entry_type.size + 
  eex_eexderivatives_eobi_fbe_v14_1.trade_condition.size + 
  eex_eexderivatives_eobi_fbe_v14_1.trd_type.size + 
  eex_eexderivatives_eobi_fbe_v14_1.multi_leg_reporting_type.size + 
  eex_eexderivatives_eobi_fbe_v14_1.multi_leg_price_model.size + 
  eex_eexderivatives_eobi_fbe_v14_1.non_disclosed_trade_volume.size

-- Display: Md Instrument Entry Grp Comp
eex_eexderivatives_eobi_fbe_v14_1.md_instrument_entry_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Instrument Entry Grp Comp
eex_eexderivatives_eobi_fbe_v14_1.md_instrument_entry_grp_comp.fields = function(buffer, offset, packet, parent, md_instrument_entry_grp_comp_index)
  local index = offset

  -- Implicit Md Instrument Entry Grp Comp Index
  if md_instrument_entry_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.md_instrument_entry_grp_comp_index, md_instrument_entry_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Entries beyond No Md Entries are filler the record carries
  if md_instrument_entry_grp_comp_index ~= nil and md_instrument_entry_grp_comp_index > no_md_entries then
    local unused = tree.add(parent, "Unused: beyond No Md Entries")
    tree.set_generated(unused)
  end

  -- Md Entry Px: PriceType
  index, md_entry_px = eex_eexderivatives_eobi_fbe_v14_1.md_entry_px.dissect(buffer, index, packet, parent)

  -- Md Entry Size: QuantityType
  index, md_entry_size = eex_eexderivatives_eobi_fbe_v14_1.md_entry_size.dissect(buffer, index, packet, parent)

  -- Md Origin Type: int
  index, md_origin_type = eex_eexderivatives_eobi_fbe_v14_1.md_origin_type.dissect(buffer, index, packet, parent)

  -- Md Entry Type: int
  index, md_entry_type = eex_eexderivatives_eobi_fbe_v14_1.md_entry_type.dissect(buffer, index, packet, parent)

  -- Trade Condition: int
  index, trade_condition = eex_eexderivatives_eobi_fbe_v14_1.trade_condition.dissect(buffer, index, packet, parent)

  -- Trd Type: int
  index, trd_type = eex_eexderivatives_eobi_fbe_v14_1.trd_type.dissect(buffer, index, packet, parent)

  -- Multi Leg Reporting Type: int
  index, multi_leg_reporting_type = eex_eexderivatives_eobi_fbe_v14_1.multi_leg_reporting_type.dissect(buffer, index, packet, parent)

  -- Multi Leg Price Model: int
  index, multi_leg_price_model = eex_eexderivatives_eobi_fbe_v14_1.multi_leg_price_model.dissect(buffer, index, packet, parent)

  -- Non Disclosed Trade Volume: QuantityType
  index, non_disclosed_trade_volume = eex_eexderivatives_eobi_fbe_v14_1.non_disclosed_trade_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Instrument Entry Grp Comp
eex_eexderivatives_eobi_fbe_v14_1.md_instrument_entry_grp_comp.dissect = function(buffer, offset, packet, parent, md_instrument_entry_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.md_instrument_entry_grp_comp, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.md_instrument_entry_grp_comp.fields(buffer, offset, packet, parent, md_instrument_entry_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.md_instrument_entry_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.md_instrument_entry_grp_comp.fields(buffer, offset, packet, parent, md_instrument_entry_grp_comp_index)
  end
end

-- ***********************************************************************
-- Instrument Summary

eex_eexderivatives_eobi_fbe_v14_1.instrument_summary = {}

-- Size: Instrument Summary
eex_eexderivatives_eobi_fbe_v14_1.instrument_summary.size =
  eex_eexderivatives_eobi_fbe_v14_1.security_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.last_update_time.size + 
  eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_execution_time.size + 
  eex_eexderivatives_eobi_fbe_v14_1.tot_no_orders.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_status.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_trading_status.size + 
  eex_eexderivatives_eobi_fbe_v14_1.market_condition.size + 
  eex_eexderivatives_eobi_fbe_v14_1.fast_market_indicator.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_trading_event.size + 
  eex_eexderivatives_eobi_fbe_v14_1.sold_out_indicator.size + 
  eex_eexderivatives_eobi_fbe_v14_1.high_px.size + 
  eex_eexderivatives_eobi_fbe_v14_1.low_px.size + 
  eex_eexderivatives_eobi_fbe_v14_1.product_complex.size + 
  eex_eexderivatives_eobi_fbe_v14_1.no_md_entries.size + 
  eex_eexderivatives_eobi_fbe_v14_1.tes_security_status.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad5.size + 
  18 * eex_eexderivatives_eobi_fbe_v14_1.md_instrument_entry_grp_comp.size

-- Display: Instrument Summary
eex_eexderivatives_eobi_fbe_v14_1.instrument_summary.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Summary
eex_eexderivatives_eobi_fbe_v14_1.instrument_summary.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Id: int
  index, security_id = eex_eexderivatives_eobi_fbe_v14_1.security_id.dissect(buffer, index, packet, parent)

  -- Last Update Time: UTCTimestamp
  index, last_update_time = eex_eexderivatives_eobi_fbe_v14_1.last_update_time.dissect(buffer, index, packet, parent)

  -- Trd Reg Ts Execution Time: UTCTimestamp
  index, trd_reg_ts_execution_time = eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_execution_time.dissect(buffer, index, packet, parent)

  -- Tot No Orders: Counter
  index, tot_no_orders = eex_eexderivatives_eobi_fbe_v14_1.tot_no_orders.dissect(buffer, index, packet, parent)

  -- Security Status: int
  index, security_status = eex_eexderivatives_eobi_fbe_v14_1.security_status.dissect(buffer, index, packet, parent)

  -- Security Trading Status: int
  index, security_trading_status = eex_eexderivatives_eobi_fbe_v14_1.security_trading_status.dissect(buffer, index, packet, parent)

  -- Market Condition: int
  index, market_condition = eex_eexderivatives_eobi_fbe_v14_1.market_condition.dissect(buffer, index, packet, parent)

  -- Fast Market Indicator: int
  index, fast_market_indicator = eex_eexderivatives_eobi_fbe_v14_1.fast_market_indicator.dissect(buffer, index, packet, parent)

  -- Security Trading Event: int
  index, security_trading_event = eex_eexderivatives_eobi_fbe_v14_1.security_trading_event.dissect(buffer, index, packet, parent)

  -- Sold Out Indicator: int
  index, sold_out_indicator = eex_eexderivatives_eobi_fbe_v14_1.sold_out_indicator.dissect(buffer, index, packet, parent)

  -- High Px: PriceType
  index, high_px = eex_eexderivatives_eobi_fbe_v14_1.high_px.dissect(buffer, index, packet, parent)

  -- Low Px: PriceType
  index, low_px = eex_eexderivatives_eobi_fbe_v14_1.low_px.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eex_eexderivatives_eobi_fbe_v14_1.product_complex.dissect(buffer, index, packet, parent)

  -- No Md Entries: Counter
  index, no_md_entries = eex_eexderivatives_eobi_fbe_v14_1.no_md_entries.dissect(buffer, index, packet, parent)

  -- Tes Security Status: int
  index, tes_security_status = eex_eexderivatives_eobi_fbe_v14_1.tes_security_status.dissect(buffer, index, packet, parent)

  -- Pad5: String
  if show.padding then
    index, pad5 = eex_eexderivatives_eobi_fbe_v14_1.pad5.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad5.size
  end

  -- Array Of: Md Instrument Entry Grp Comp
  for md_instrument_entry_grp_comp_index = 1, 18 do
    index, md_instrument_entry_grp_comp = eex_eexderivatives_eobi_fbe_v14_1.md_instrument_entry_grp_comp.dissect(buffer, index, packet, parent, md_instrument_entry_grp_comp_index)
  end

  return index
end

-- Dissect: Instrument Summary
eex_eexderivatives_eobi_fbe_v14_1.instrument_summary.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.instrument_summary, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.instrument_summary.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.instrument_summary.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.instrument_summary.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument State Change

eex_eexderivatives_eobi_fbe_v14_1.instrument_state_change = {}

-- Size: Instrument State Change
eex_eexderivatives_eobi_fbe_v14_1.instrument_state_change.size =
  eex_eexderivatives_eobi_fbe_v14_1.security_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_status.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_trading_status.size + 
  eex_eexderivatives_eobi_fbe_v14_1.market_condition.size + 
  eex_eexderivatives_eobi_fbe_v14_1.fast_market_indicator.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_trading_event.size + 
  eex_eexderivatives_eobi_fbe_v14_1.sold_out_indicator.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad2.size + 
  eex_eexderivatives_eobi_fbe_v14_1.high_px.size + 
  eex_eexderivatives_eobi_fbe_v14_1.low_px.size + 
  eex_eexderivatives_eobi_fbe_v14_1.transact_time.size + 
  eex_eexderivatives_eobi_fbe_v14_1.tes_security_status.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad7.size

-- Display: Instrument State Change
eex_eexderivatives_eobi_fbe_v14_1.instrument_state_change.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument State Change
eex_eexderivatives_eobi_fbe_v14_1.instrument_state_change.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Id: int
  index, security_id = eex_eexderivatives_eobi_fbe_v14_1.security_id.dissect(buffer, index, packet, parent)

  -- Security Status: int
  index, security_status = eex_eexderivatives_eobi_fbe_v14_1.security_status.dissect(buffer, index, packet, parent)

  -- Security Trading Status: int
  index, security_trading_status = eex_eexderivatives_eobi_fbe_v14_1.security_trading_status.dissect(buffer, index, packet, parent)

  -- Market Condition: int
  index, market_condition = eex_eexderivatives_eobi_fbe_v14_1.market_condition.dissect(buffer, index, packet, parent)

  -- Fast Market Indicator: int
  index, fast_market_indicator = eex_eexderivatives_eobi_fbe_v14_1.fast_market_indicator.dissect(buffer, index, packet, parent)

  -- Security Trading Event: int
  index, security_trading_event = eex_eexderivatives_eobi_fbe_v14_1.security_trading_event.dissect(buffer, index, packet, parent)

  -- Sold Out Indicator: int
  index, sold_out_indicator = eex_eexderivatives_eobi_fbe_v14_1.sold_out_indicator.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eex_eexderivatives_eobi_fbe_v14_1.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad2.size
  end

  -- High Px: PriceType
  index, high_px = eex_eexderivatives_eobi_fbe_v14_1.high_px.dissect(buffer, index, packet, parent)

  -- Low Px: PriceType
  index, low_px = eex_eexderivatives_eobi_fbe_v14_1.low_px.dissect(buffer, index, packet, parent)

  -- Transact Time: 8 Byte Unsigned Fixed Width Integer Nullable
  index, transact_time = eex_eexderivatives_eobi_fbe_v14_1.transact_time.dissect(buffer, index, packet, parent)

  -- Tes Security Status: int
  index, tes_security_status = eex_eexderivatives_eobi_fbe_v14_1.tes_security_status.dissect(buffer, index, packet, parent)

  -- Pad7: String
  if show.padding then
    index, pad7 = eex_eexderivatives_eobi_fbe_v14_1.pad7.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad7.size
  end

  return index
end

-- Dissect: Instrument State Change
eex_eexderivatives_eobi_fbe_v14_1.instrument_state_change.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.instrument_state_change, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.instrument_state_change.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.instrument_state_change.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.instrument_state_change.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Heartbeat

eex_eexderivatives_eobi_fbe_v14_1.heartbeat = {}

-- Size: Heartbeat
eex_eexderivatives_eobi_fbe_v14_1.heartbeat.size =
  eex_eexderivatives_eobi_fbe_v14_1.last_msg_seq_num_processed.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad4.size

-- Display: Heartbeat
eex_eexderivatives_eobi_fbe_v14_1.heartbeat.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat
eex_eexderivatives_eobi_fbe_v14_1.heartbeat.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Msg Seq Num Processed: int
  index, last_msg_seq_num_processed = eex_eexderivatives_eobi_fbe_v14_1.last_msg_seq_num_processed.dissect(buffer, index, packet, parent)

  -- Pad4: 4 Byte
  if show.padding then
    index, pad4 = eex_eexderivatives_eobi_fbe_v14_1.pad4.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad4.size
  end

  return index
end

-- Dissect: Heartbeat
eex_eexderivatives_eobi_fbe_v14_1.heartbeat.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.heartbeat, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.heartbeat.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.heartbeat.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.heartbeat.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Full Order Execution

eex_eexderivatives_eobi_fbe_v14_1.full_order_execution = {}

-- Size: Full Order Execution
eex_eexderivatives_eobi_fbe_v14_1.full_order_execution.size =
  eex_eexderivatives_eobi_fbe_v14_1.side.size + 
  eex_eexderivatives_eobi_fbe_v14_1.ord_type.size + 
  eex_eexderivatives_eobi_fbe_v14_1.algorithmic_trade_indicator.size + 
  eex_eexderivatives_eobi_fbe_v14_1.hhi_indicator.size + 
  eex_eexderivatives_eobi_fbe_v14_1.trd_match_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.price.size + 
  eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_time_priority.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.last_qty.size + 
  eex_eexderivatives_eobi_fbe_v14_1.last_px.size

-- Display: Full Order Execution
eex_eexderivatives_eobi_fbe_v14_1.full_order_execution.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Full Order Execution
eex_eexderivatives_eobi_fbe_v14_1.full_order_execution.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Side: int
  index, side = eex_eexderivatives_eobi_fbe_v14_1.side.dissect(buffer, index, packet, parent)

  -- Ord Type: int
  index, ord_type = eex_eexderivatives_eobi_fbe_v14_1.ord_type.dissect(buffer, index, packet, parent)

  -- Algorithmic Trade Indicator: int
  index, algorithmic_trade_indicator = eex_eexderivatives_eobi_fbe_v14_1.algorithmic_trade_indicator.dissect(buffer, index, packet, parent)

  -- Hhi Indicator: int
  index, hhi_indicator = eex_eexderivatives_eobi_fbe_v14_1.hhi_indicator.dissect(buffer, index, packet, parent)

  -- Trd Match Id: int
  index, trd_match_id = eex_eexderivatives_eobi_fbe_v14_1.trd_match_id.dissect(buffer, index, packet, parent)

  -- Price: PriceType
  index, price = eex_eexderivatives_eobi_fbe_v14_1.price.dissect(buffer, index, packet, parent)

  -- Trd Reg Ts Time Priority: UTCTimestamp
  index, trd_reg_ts_time_priority = eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_time_priority.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eex_eexderivatives_eobi_fbe_v14_1.security_id.dissect(buffer, index, packet, parent)

  -- Last Qty: QuantityType
  index, last_qty = eex_eexderivatives_eobi_fbe_v14_1.last_qty.dissect(buffer, index, packet, parent)

  -- Last Px: PriceType
  index, last_px = eex_eexderivatives_eobi_fbe_v14_1.last_px.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Full Order Execution
eex_eexderivatives_eobi_fbe_v14_1.full_order_execution.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.full_order_execution, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.full_order_execution.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.full_order_execution.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.full_order_execution.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Remaining Order Details Comp

eex_eexderivatives_eobi_fbe_v14_1.remaining_order_details_comp = {}

-- Size: Remaining Order Details Comp
eex_eexderivatives_eobi_fbe_v14_1.remaining_order_details_comp.size =
  eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_prev_time_priority.size + 
  eex_eexderivatives_eobi_fbe_v14_1.display_qty.size + 
  eex_eexderivatives_eobi_fbe_v14_1.price.size

-- Display: Remaining Order Details Comp
eex_eexderivatives_eobi_fbe_v14_1.remaining_order_details_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Remaining Order Details Comp
eex_eexderivatives_eobi_fbe_v14_1.remaining_order_details_comp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trd Reg Ts Prev Time Priority: UTCTimestamp
  index, trd_reg_ts_prev_time_priority = eex_eexderivatives_eobi_fbe_v14_1.trd_reg_ts_prev_time_priority.dissect(buffer, index, packet, parent)

  -- Display Qty: QuantityType
  index, display_qty = eex_eexderivatives_eobi_fbe_v14_1.display_qty.dissect(buffer, index, packet, parent)

  -- Price: PriceType
  index, price = eex_eexderivatives_eobi_fbe_v14_1.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Remaining Order Details Comp
eex_eexderivatives_eobi_fbe_v14_1.remaining_order_details_comp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.remaining_order_details_comp, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.remaining_order_details_comp.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.remaining_order_details_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.remaining_order_details_comp.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Execution Summary

eex_eexderivatives_eobi_fbe_v14_1.execution_summary = {}

-- Size: Execution Summary
eex_eexderivatives_eobi_fbe_v14_1.execution_summary.size =
  eex_eexderivatives_eobi_fbe_v14_1.security_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.request_time.size + 
  eex_eexderivatives_eobi_fbe_v14_1.exec_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.last_qty.size + 
  eex_eexderivatives_eobi_fbe_v14_1.aggressor_side.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad1.size + 
  eex_eexderivatives_eobi_fbe_v14_1.trade_condition.size + 
  eex_eexderivatives_eobi_fbe_v14_1.trading_hhi_indicator.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad3.size + 
  eex_eexderivatives_eobi_fbe_v14_1.last_px.size + 
  eex_eexderivatives_eobi_fbe_v14_1.remaining_order_details_comp.size + 
  eex_eexderivatives_eobi_fbe_v14_1.resting_hidden_qty.size + 
  eex_eexderivatives_eobi_fbe_v14_1.resting_cxl_qty.size + 
  eex_eexderivatives_eobi_fbe_v14_1.aggressor_time.size

-- Display: Execution Summary
eex_eexderivatives_eobi_fbe_v14_1.execution_summary.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Summary
eex_eexderivatives_eobi_fbe_v14_1.execution_summary.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Id: int
  index, security_id = eex_eexderivatives_eobi_fbe_v14_1.security_id.dissect(buffer, index, packet, parent)

  -- Request Time: UTCTimestamp
  index, request_time = eex_eexderivatives_eobi_fbe_v14_1.request_time.dissect(buffer, index, packet, parent)

  -- Exec Id: UTCTimestamp
  index, exec_id = eex_eexderivatives_eobi_fbe_v14_1.exec_id.dissect(buffer, index, packet, parent)

  -- Last Qty: QuantityType
  index, last_qty = eex_eexderivatives_eobi_fbe_v14_1.last_qty.dissect(buffer, index, packet, parent)

  -- Aggressor Side: int
  index, aggressor_side = eex_eexderivatives_eobi_fbe_v14_1.aggressor_side.dissect(buffer, index, packet, parent)

  -- Pad1: String
  if show.padding then
    index, pad1 = eex_eexderivatives_eobi_fbe_v14_1.pad1.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad1.size
  end

  -- Trade Condition: int
  index, trade_condition = eex_eexderivatives_eobi_fbe_v14_1.trade_condition.dissect(buffer, index, packet, parent)

  -- Trading Hhi Indicator: int
  index, trading_hhi_indicator = eex_eexderivatives_eobi_fbe_v14_1.trading_hhi_indicator.dissect(buffer, index, packet, parent)

  -- Pad3: String
  if show.padding then
    index, pad3 = eex_eexderivatives_eobi_fbe_v14_1.pad3.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad3.size
  end

  -- Last Px: PriceType
  index, last_px = eex_eexderivatives_eobi_fbe_v14_1.last_px.dissect(buffer, index, packet, parent)

  -- Remaining Order Details Comp: Struct of 3 fields
  index, remaining_order_details_comp = eex_eexderivatives_eobi_fbe_v14_1.remaining_order_details_comp.dissect(buffer, index, packet, parent)

  -- Resting Hidden Qty: QuantityType
  index, resting_hidden_qty = eex_eexderivatives_eobi_fbe_v14_1.resting_hidden_qty.dissect(buffer, index, packet, parent)

  -- Resting Cxl Qty: QuantityType
  index, resting_cxl_qty = eex_eexderivatives_eobi_fbe_v14_1.resting_cxl_qty.dissect(buffer, index, packet, parent)

  -- Aggressor Time: UTCTimestamp
  index, aggressor_time = eex_eexderivatives_eobi_fbe_v14_1.aggressor_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Summary
eex_eexderivatives_eobi_fbe_v14_1.execution_summary.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.execution_summary, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.execution_summary.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.execution_summary.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.execution_summary.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cross Request

eex_eexderivatives_eobi_fbe_v14_1.cross_request = {}

-- Size: Cross Request
eex_eexderivatives_eobi_fbe_v14_1.cross_request.size =
  eex_eexderivatives_eobi_fbe_v14_1.security_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.last_px.size + 
  eex_eexderivatives_eobi_fbe_v14_1.last_qty.size + 
  eex_eexderivatives_eobi_fbe_v14_1.side.size + 
  eex_eexderivatives_eobi_fbe_v14_1.cross_request_type.size + 
  eex_eexderivatives_eobi_fbe_v14_1.input_source.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad5.size + 
  eex_eexderivatives_eobi_fbe_v14_1.transact_time.size

-- Display: Cross Request
eex_eexderivatives_eobi_fbe_v14_1.cross_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cross Request
eex_eexderivatives_eobi_fbe_v14_1.cross_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Id: int
  index, security_id = eex_eexderivatives_eobi_fbe_v14_1.security_id.dissect(buffer, index, packet, parent)

  -- Last Px: PriceType
  index, last_px = eex_eexderivatives_eobi_fbe_v14_1.last_px.dissect(buffer, index, packet, parent)

  -- Last Qty: QuantityType
  index, last_qty = eex_eexderivatives_eobi_fbe_v14_1.last_qty.dissect(buffer, index, packet, parent)

  -- Side: int
  index, side = eex_eexderivatives_eobi_fbe_v14_1.side.dissect(buffer, index, packet, parent)

  -- Cross Request Type: int
  index, cross_request_type = eex_eexderivatives_eobi_fbe_v14_1.cross_request_type.dissect(buffer, index, packet, parent)

  -- Input Source: int
  index, input_source = eex_eexderivatives_eobi_fbe_v14_1.input_source.dissect(buffer, index, packet, parent)

  -- Pad5: String
  if show.padding then
    index, pad5 = eex_eexderivatives_eobi_fbe_v14_1.pad5.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad5.size
  end

  -- Transact Time: 8 Byte Unsigned Fixed Width Integer Nullable
  index, transact_time = eex_eexderivatives_eobi_fbe_v14_1.transact_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Cross Request
eex_eexderivatives_eobi_fbe_v14_1.cross_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.cross_request, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.cross_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.cross_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.cross_request.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Clearing Price

eex_eexderivatives_eobi_fbe_v14_1.auction_clearing_price = {}

-- Size: Auction Clearing Price
eex_eexderivatives_eobi_fbe_v14_1.auction_clearing_price.size =
  eex_eexderivatives_eobi_fbe_v14_1.transact_time.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.last_px.size + 
  eex_eexderivatives_eobi_fbe_v14_1.last_qty.size + 
  eex_eexderivatives_eobi_fbe_v14_1.imbalance_qty.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_trading_status.size + 
  eex_eexderivatives_eobi_fbe_v14_1.potential_security_trading_event.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad6.size

-- Display: Auction Clearing Price
eex_eexderivatives_eobi_fbe_v14_1.auction_clearing_price.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Clearing Price
eex_eexderivatives_eobi_fbe_v14_1.auction_clearing_price.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: 8 Byte Unsigned Fixed Width Integer Nullable
  index, transact_time = eex_eexderivatives_eobi_fbe_v14_1.transact_time.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eex_eexderivatives_eobi_fbe_v14_1.security_id.dissect(buffer, index, packet, parent)

  -- Last Px: PriceType
  index, last_px = eex_eexderivatives_eobi_fbe_v14_1.last_px.dissect(buffer, index, packet, parent)

  -- Last Qty: QuantityType
  index, last_qty = eex_eexderivatives_eobi_fbe_v14_1.last_qty.dissect(buffer, index, packet, parent)

  -- Imbalance Qty: QuantityType
  index, imbalance_qty = eex_eexderivatives_eobi_fbe_v14_1.imbalance_qty.dissect(buffer, index, packet, parent)

  -- Security Trading Status: int
  index, security_trading_status = eex_eexderivatives_eobi_fbe_v14_1.security_trading_status.dissect(buffer, index, packet, parent)

  -- Potential Security Trading Event: int
  index, potential_security_trading_event = eex_eexderivatives_eobi_fbe_v14_1.potential_security_trading_event.dissect(buffer, index, packet, parent)

  -- Pad6: String
  if show.padding then
    index, pad6 = eex_eexderivatives_eobi_fbe_v14_1.pad6.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad6.size
  end

  return index
end

-- Dissect: Auction Clearing Price
eex_eexderivatives_eobi_fbe_v14_1.auction_clearing_price.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.auction_clearing_price, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.auction_clearing_price.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.auction_clearing_price.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.auction_clearing_price.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Bbo

eex_eexderivatives_eobi_fbe_v14_1.auction_bbo = {}

-- Size: Auction Bbo
eex_eexderivatives_eobi_fbe_v14_1.auction_bbo.size =
  eex_eexderivatives_eobi_fbe_v14_1.transact_time.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.bid_px.size + 
  eex_eexderivatives_eobi_fbe_v14_1.offer_px.size + 
  eex_eexderivatives_eobi_fbe_v14_1.bid_size.size + 
  eex_eexderivatives_eobi_fbe_v14_1.offer_size.size + 
  eex_eexderivatives_eobi_fbe_v14_1.potential_security_trading_event.size + 
  eex_eexderivatives_eobi_fbe_v14_1.bid_ord_type.size + 
  eex_eexderivatives_eobi_fbe_v14_1.offer_ord_type.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad5.size

-- Display: Auction Bbo
eex_eexderivatives_eobi_fbe_v14_1.auction_bbo.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Bbo
eex_eexderivatives_eobi_fbe_v14_1.auction_bbo.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transact Time: 8 Byte Unsigned Fixed Width Integer Nullable
  index, transact_time = eex_eexderivatives_eobi_fbe_v14_1.transact_time.dissect(buffer, index, packet, parent)

  -- Security Id: int
  index, security_id = eex_eexderivatives_eobi_fbe_v14_1.security_id.dissect(buffer, index, packet, parent)

  -- Bid Px: PriceType
  index, bid_px = eex_eexderivatives_eobi_fbe_v14_1.bid_px.dissect(buffer, index, packet, parent)

  -- Offer Px: PriceType
  index, offer_px = eex_eexderivatives_eobi_fbe_v14_1.offer_px.dissect(buffer, index, packet, parent)

  -- Bid Size: QuantityType
  index, bid_size = eex_eexderivatives_eobi_fbe_v14_1.bid_size.dissect(buffer, index, packet, parent)

  -- Offer Size: QuantityType
  index, offer_size = eex_eexderivatives_eobi_fbe_v14_1.offer_size.dissect(buffer, index, packet, parent)

  -- Potential Security Trading Event: int
  index, potential_security_trading_event = eex_eexderivatives_eobi_fbe_v14_1.potential_security_trading_event.dissect(buffer, index, packet, parent)

  -- Bid Ord Type: int
  index, bid_ord_type = eex_eexderivatives_eobi_fbe_v14_1.bid_ord_type.dissect(buffer, index, packet, parent)

  -- Offer Ord Type: int
  index, offer_ord_type = eex_eexderivatives_eobi_fbe_v14_1.offer_ord_type.dissect(buffer, index, packet, parent)

  -- Pad5: String
  if show.padding then
    index, pad5 = eex_eexderivatives_eobi_fbe_v14_1.pad5.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad5.size
  end

  return index
end

-- Dissect: Auction Bbo
eex_eexderivatives_eobi_fbe_v14_1.auction_bbo.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.auction_bbo, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.auction_bbo.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.auction_bbo.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.auction_bbo.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Related Instrument Grp Comp

eex_eexderivatives_eobi_fbe_v14_1.related_instrument_grp_comp = {}

-- Size: Related Instrument Grp Comp
eex_eexderivatives_eobi_fbe_v14_1.related_instrument_grp_comp.size =
  eex_eexderivatives_eobi_fbe_v14_1.related_security_id.size

-- Display: Related Instrument Grp Comp
eex_eexderivatives_eobi_fbe_v14_1.related_instrument_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Related Instrument Grp Comp
eex_eexderivatives_eobi_fbe_v14_1.related_instrument_grp_comp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Related Security Id: int
  index, related_security_id = eex_eexderivatives_eobi_fbe_v14_1.related_security_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Related Instrument Grp Comp
eex_eexderivatives_eobi_fbe_v14_1.related_instrument_grp_comp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.related_instrument_grp_comp, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.related_instrument_grp_comp.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.related_instrument_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.related_instrument_grp_comp.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Scaled Simple Instrument

eex_eexderivatives_eobi_fbe_v14_1.add_scaled_simple_instrument = {}

-- Size: Add Scaled Simple Instrument
eex_eexderivatives_eobi_fbe_v14_1.add_scaled_simple_instrument.size =
  eex_eexderivatives_eobi_fbe_v14_1.security_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.transact_time.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_desc.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_type.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad1.size + 
  eex_eexderivatives_eobi_fbe_v14_1.quantity_scaling_factor.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad4.size + 
  eex_eexderivatives_eobi_fbe_v14_1.related_instrument_grp_comp.size

-- Display: Add Scaled Simple Instrument
eex_eexderivatives_eobi_fbe_v14_1.add_scaled_simple_instrument.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Scaled Simple Instrument
eex_eexderivatives_eobi_fbe_v14_1.add_scaled_simple_instrument.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Id: int
  index, security_id = eex_eexderivatives_eobi_fbe_v14_1.security_id.dissect(buffer, index, packet, parent)

  -- Transact Time: 8 Byte Unsigned Fixed Width Integer Nullable
  index, transact_time = eex_eexderivatives_eobi_fbe_v14_1.transact_time.dissect(buffer, index, packet, parent)

  -- Security Desc: String
  index, security_desc = eex_eexderivatives_eobi_fbe_v14_1.security_desc.dissect(buffer, index, packet, parent)

  -- Security Type: int
  index, security_type = eex_eexderivatives_eobi_fbe_v14_1.security_type.dissect(buffer, index, packet, parent)

  -- Pad1: String
  if show.padding then
    index, pad1 = eex_eexderivatives_eobi_fbe_v14_1.pad1.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad1.size
  end

  -- Quantity Scaling Factor: int
  index, quantity_scaling_factor = eex_eexderivatives_eobi_fbe_v14_1.quantity_scaling_factor.dissect(buffer, index, packet, parent)

  -- Pad4: 4 Byte
  if show.padding then
    index, pad4 = eex_eexderivatives_eobi_fbe_v14_1.pad4.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad4.size
  end

  -- Related Instrument Grp Comp: Struct of 1 fields
  index, related_instrument_grp_comp = eex_eexderivatives_eobi_fbe_v14_1.related_instrument_grp_comp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Scaled Simple Instrument
eex_eexderivatives_eobi_fbe_v14_1.add_scaled_simple_instrument.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.add_scaled_simple_instrument, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.add_scaled_simple_instrument.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.add_scaled_simple_instrument.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.add_scaled_simple_instrument.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Flexible Instrument

eex_eexderivatives_eobi_fbe_v14_1.add_flexible_instrument = {}

-- Size: Add Flexible Instrument
eex_eexderivatives_eobi_fbe_v14_1.add_flexible_instrument.size =
  eex_eexderivatives_eobi_fbe_v14_1.security_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.transact_time.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_desc.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_type.size + 
  eex_eexderivatives_eobi_fbe_v14_1.put_or_call.size + 
  eex_eexderivatives_eobi_fbe_v14_1.exercise_style.size + 
  eex_eexderivatives_eobi_fbe_v14_1.settl_method.size + 
  eex_eexderivatives_eobi_fbe_v14_1.maturity_date.size + 
  eex_eexderivatives_eobi_fbe_v14_1.strike_price.size + 
  eex_eexderivatives_eobi_fbe_v14_1.opt_attribute.size + 
  eex_eexderivatives_eobi_fbe_v14_1.contract_date.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_reference_data_supplement.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad4.size

-- Display: Add Flexible Instrument
eex_eexderivatives_eobi_fbe_v14_1.add_flexible_instrument.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Flexible Instrument
eex_eexderivatives_eobi_fbe_v14_1.add_flexible_instrument.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Id: int
  index, security_id = eex_eexderivatives_eobi_fbe_v14_1.security_id.dissect(buffer, index, packet, parent)

  -- Transact Time: 8 Byte Unsigned Fixed Width Integer Nullable
  index, transact_time = eex_eexderivatives_eobi_fbe_v14_1.transact_time.dissect(buffer, index, packet, parent)

  -- Security Desc: String
  index, security_desc = eex_eexderivatives_eobi_fbe_v14_1.security_desc.dissect(buffer, index, packet, parent)

  -- Security Type: int
  index, security_type = eex_eexderivatives_eobi_fbe_v14_1.security_type.dissect(buffer, index, packet, parent)

  -- Put Or Call: int
  index, put_or_call = eex_eexderivatives_eobi_fbe_v14_1.put_or_call.dissect(buffer, index, packet, parent)

  -- Exercise Style: int
  index, exercise_style = eex_eexderivatives_eobi_fbe_v14_1.exercise_style.dissect(buffer, index, packet, parent)

  -- Settl Method: int
  index, settl_method = eex_eexderivatives_eobi_fbe_v14_1.settl_method.dissect(buffer, index, packet, parent)

  -- Maturity Date: int
  index, maturity_date = eex_eexderivatives_eobi_fbe_v14_1.maturity_date.dissect(buffer, index, packet, parent)

  -- Strike Price: PriceType
  index, strike_price = eex_eexderivatives_eobi_fbe_v14_1.strike_price.dissect(buffer, index, packet, parent)

  -- Opt Attribute: int
  index, opt_attribute = eex_eexderivatives_eobi_fbe_v14_1.opt_attribute.dissect(buffer, index, packet, parent)

  -- Contract Date: int
  index, contract_date = eex_eexderivatives_eobi_fbe_v14_1.contract_date.dissect(buffer, index, packet, parent)

  -- Security Reference Data Supplement: int
  index, security_reference_data_supplement = eex_eexderivatives_eobi_fbe_v14_1.security_reference_data_supplement.dissect(buffer, index, packet, parent)

  -- Pad4: 4 Byte
  if show.padding then
    index, pad4 = eex_eexderivatives_eobi_fbe_v14_1.pad4.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad4.size
  end

  return index
end

-- Dissect: Add Flexible Instrument
eex_eexderivatives_eobi_fbe_v14_1.add_flexible_instrument.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.add_flexible_instrument, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.add_flexible_instrument.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.add_flexible_instrument.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.add_flexible_instrument.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrmt Leg Grp Comp

eex_eexderivatives_eobi_fbe_v14_1.instrmt_leg_grp_comp = {}

-- Size: Instrmt Leg Grp Comp
eex_eexderivatives_eobi_fbe_v14_1.instrmt_leg_grp_comp.size =
  eex_eexderivatives_eobi_fbe_v14_1.leg_symbol.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad4.size + 
  eex_eexderivatives_eobi_fbe_v14_1.leg_security_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.leg_price.size + 
  eex_eexderivatives_eobi_fbe_v14_1.leg_ratio_qty.size + 
  eex_eexderivatives_eobi_fbe_v14_1.leg_security_type.size + 
  eex_eexderivatives_eobi_fbe_v14_1.leg_side.size + 
  eex_eexderivatives_eobi_fbe_v14_1.related_price_type.size + 
  eex_eexderivatives_eobi_fbe_v14_1.trading_style.size + 
  eex_eexderivatives_eobi_fbe_v14_1.related_price.size

-- Display: Instrmt Leg Grp Comp
eex_eexderivatives_eobi_fbe_v14_1.instrmt_leg_grp_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrmt Leg Grp Comp
eex_eexderivatives_eobi_fbe_v14_1.instrmt_leg_grp_comp.fields = function(buffer, offset, packet, parent, instrmt_leg_grp_comp_index)
  local index = offset

  -- Implicit Instrmt Leg Grp Comp Index
  if instrmt_leg_grp_comp_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.instrmt_leg_grp_comp_index, instrmt_leg_grp_comp_index)
    tree.set_generated(iteration)
  end

  -- Entries beyond No Legs are filler the record carries
  if instrmt_leg_grp_comp_index ~= nil and instrmt_leg_grp_comp_index > no_legs then
    local unused = tree.add(parent, "Unused: beyond No Legs")
    tree.set_generated(unused)
  end

  -- Leg Symbol: int
  index, leg_symbol = eex_eexderivatives_eobi_fbe_v14_1.leg_symbol.dissect(buffer, index, packet, parent)

  -- Pad4: 4 Byte
  if show.padding then
    index, pad4 = eex_eexderivatives_eobi_fbe_v14_1.pad4.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad4.size
  end

  -- Leg Security Id: int
  index, leg_security_id = eex_eexderivatives_eobi_fbe_v14_1.leg_security_id.dissect(buffer, index, packet, parent)

  -- Leg Price: PriceType
  index, leg_price = eex_eexderivatives_eobi_fbe_v14_1.leg_price.dissect(buffer, index, packet, parent)

  -- Leg Ratio Qty: int
  index, leg_ratio_qty = eex_eexderivatives_eobi_fbe_v14_1.leg_ratio_qty.dissect(buffer, index, packet, parent)

  -- Leg Security Type: int
  index, leg_security_type = eex_eexderivatives_eobi_fbe_v14_1.leg_security_type.dissect(buffer, index, packet, parent)

  -- Leg Side: int
  index, leg_side = eex_eexderivatives_eobi_fbe_v14_1.leg_side.dissect(buffer, index, packet, parent)

  -- Related Price Type: int
  index, related_price_type = eex_eexderivatives_eobi_fbe_v14_1.related_price_type.dissect(buffer, index, packet, parent)

  -- Trading Style: int
  index, trading_style = eex_eexderivatives_eobi_fbe_v14_1.trading_style.dissect(buffer, index, packet, parent)

  -- Related Price: PriceType
  index, related_price = eex_eexderivatives_eobi_fbe_v14_1.related_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrmt Leg Grp Comp
eex_eexderivatives_eobi_fbe_v14_1.instrmt_leg_grp_comp.dissect = function(buffer, offset, packet, parent, instrmt_leg_grp_comp_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.instrmt_leg_grp_comp, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.instrmt_leg_grp_comp.fields(buffer, offset, packet, parent, instrmt_leg_grp_comp_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.instrmt_leg_grp_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.instrmt_leg_grp_comp.fields(buffer, offset, packet, parent, instrmt_leg_grp_comp_index)
  end
end

-- ***********************************************************************
-- Add Complex Instrument

eex_eexderivatives_eobi_fbe_v14_1.add_complex_instrument = {}

-- Size: Add Complex Instrument
eex_eexderivatives_eobi_fbe_v14_1.add_complex_instrument.size =
  eex_eexderivatives_eobi_fbe_v14_1.security_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.transact_time.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_desc.size + 
  eex_eexderivatives_eobi_fbe_v14_1.security_sub_type.size + 
  eex_eexderivatives_eobi_fbe_v14_1.product_complex.size + 
  eex_eexderivatives_eobi_fbe_v14_1.implied_market_indicator.size + 
  eex_eexderivatives_eobi_fbe_v14_1.quantity_scaling_factor.size + 
  eex_eexderivatives_eobi_fbe_v14_1.leg_ratio_multiplier.size + 
  eex_eexderivatives_eobi_fbe_v14_1.no_legs.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad2.size + 
  eex_eexderivatives_eobi_fbe_v14_1.last_fragment.size + 
  20 * eex_eexderivatives_eobi_fbe_v14_1.instrmt_leg_grp_comp.size

-- Display: Add Complex Instrument
eex_eexderivatives_eobi_fbe_v14_1.add_complex_instrument.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Complex Instrument
eex_eexderivatives_eobi_fbe_v14_1.add_complex_instrument.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Id: int
  index, security_id = eex_eexderivatives_eobi_fbe_v14_1.security_id.dissect(buffer, index, packet, parent)

  -- Transact Time: 8 Byte Unsigned Fixed Width Integer Nullable
  index, transact_time = eex_eexderivatives_eobi_fbe_v14_1.transact_time.dissect(buffer, index, packet, parent)

  -- Security Desc: String
  index, security_desc = eex_eexderivatives_eobi_fbe_v14_1.security_desc.dissect(buffer, index, packet, parent)

  -- Security Sub Type: int
  index, security_sub_type = eex_eexderivatives_eobi_fbe_v14_1.security_sub_type.dissect(buffer, index, packet, parent)

  -- Product Complex: int
  index, product_complex = eex_eexderivatives_eobi_fbe_v14_1.product_complex.dissect(buffer, index, packet, parent)

  -- Implied Market Indicator: int
  index, implied_market_indicator = eex_eexderivatives_eobi_fbe_v14_1.implied_market_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Scaling Factor: int
  index, quantity_scaling_factor = eex_eexderivatives_eobi_fbe_v14_1.quantity_scaling_factor.dissect(buffer, index, packet, parent)

  -- Leg Ratio Multiplier: int
  index, leg_ratio_multiplier = eex_eexderivatives_eobi_fbe_v14_1.leg_ratio_multiplier.dissect(buffer, index, packet, parent)

  -- No Legs: Counter
  index, no_legs = eex_eexderivatives_eobi_fbe_v14_1.no_legs.dissect(buffer, index, packet, parent)

  -- Pad2: String
  if show.padding then
    index, pad2 = eex_eexderivatives_eobi_fbe_v14_1.pad2.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad2.size
  end

  -- Last Fragment: int
  index, last_fragment = eex_eexderivatives_eobi_fbe_v14_1.last_fragment.dissect(buffer, index, packet, parent)

  -- Array Of: Instrmt Leg Grp Comp
  for instrmt_leg_grp_comp_index = 1, 20 do
    index, instrmt_leg_grp_comp = eex_eexderivatives_eobi_fbe_v14_1.instrmt_leg_grp_comp.dissect(buffer, index, packet, parent, instrmt_leg_grp_comp_index)
  end

  return index
end

-- Dissect: Add Complex Instrument
eex_eexderivatives_eobi_fbe_v14_1.add_complex_instrument.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.add_complex_instrument, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.add_complex_instrument.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.add_complex_instrument.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.add_complex_instrument.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

eex_eexderivatives_eobi_fbe_v14_1.payload = {}

-- Dispatch: Payload
eex_eexderivatives_eobi_fbe_v14_1.payload.dispatch = {
  [13400] = eex_eexderivatives_eobi_fbe_v14_1.add_complex_instrument.dissect,
  [13401] = eex_eexderivatives_eobi_fbe_v14_1.add_flexible_instrument.dissect,
  [13402] = eex_eexderivatives_eobi_fbe_v14_1.add_scaled_simple_instrument.dissect,
  [13500] = eex_eexderivatives_eobi_fbe_v14_1.auction_bbo.dissect,
  [13501] = eex_eexderivatives_eobi_fbe_v14_1.auction_clearing_price.dissect,
  [13502] = eex_eexderivatives_eobi_fbe_v14_1.cross_request.dissect,
  [13202] = eex_eexderivatives_eobi_fbe_v14_1.execution_summary.dissect,
  [13104] = eex_eexderivatives_eobi_fbe_v14_1.full_order_execution.dissect,
  [13001] = eex_eexderivatives_eobi_fbe_v14_1.heartbeat.dissect,
  [13301] = eex_eexderivatives_eobi_fbe_v14_1.instrument_state_change.dissect,
  [13601] = eex_eexderivatives_eobi_fbe_v14_1.instrument_summary.dissect,
  [13302] = eex_eexderivatives_eobi_fbe_v14_1.mass_instrument_state_change.dissect,
  [13100] = eex_eexderivatives_eobi_fbe_v14_1.order_add.dissect,
  [13102] = eex_eexderivatives_eobi_fbe_v14_1.order_delete.dissect,
  [13103] = eex_eexderivatives_eobi_fbe_v14_1.order_mass_delete.dissect,
  [13101] = eex_eexderivatives_eobi_fbe_v14_1.order_modify.dissect,
  [13106] = eex_eexderivatives_eobi_fbe_v14_1.order_modify_same_prio.dissect,
  [13105] = eex_eexderivatives_eobi_fbe_v14_1.partial_order_execution.dissect,
  [13300] = eex_eexderivatives_eobi_fbe_v14_1.product_state_change.dissect,
  [13600] = eex_eexderivatives_eobi_fbe_v14_1.product_summary.dissect,
  [13503] = eex_eexderivatives_eobi_fbe_v14_1.quote_request.dissect,
  [13602] = eex_eexderivatives_eobi_fbe_v14_1.snapshot_order.dissect,
  [13203] = eex_eexderivatives_eobi_fbe_v14_1.tes_trade_report.dissect,
  [13504] = eex_eexderivatives_eobi_fbe_v14_1.top_of_book.dissect,
  [13201] = eex_eexderivatives_eobi_fbe_v14_1.trade_report.dissect,
  [13200] = eex_eexderivatives_eobi_fbe_v14_1.trade_reversal.dissect,
}

-- Dissect: Payload
eex_eexderivatives_eobi_fbe_v14_1.payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = eex_eexderivatives_eobi_fbe_v14_1.payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header Comp

eex_eexderivatives_eobi_fbe_v14_1.message_header_comp = {}

-- Size: Message Header Comp
eex_eexderivatives_eobi_fbe_v14_1.message_header_comp.size =
  eex_eexderivatives_eobi_fbe_v14_1.body_len.size + 
  eex_eexderivatives_eobi_fbe_v14_1.template_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.msg_seq_num.size

-- Display: Message Header Comp
eex_eexderivatives_eobi_fbe_v14_1.message_header_comp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header Comp
eex_eexderivatives_eobi_fbe_v14_1.message_header_comp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Body Len: 2 Byte Unsigned Fixed Width Integer Nullable
  index, body_len = eex_eexderivatives_eobi_fbe_v14_1.body_len.dissect(buffer, index, packet, parent)

  -- Template Id: 2 Byte Unsigned Fixed Width Integer Enum with 28 values
  index, template_id = eex_eexderivatives_eobi_fbe_v14_1.template_id.dissect(buffer, index, packet, parent)

  -- Msg Seq Num: 4 Byte Unsigned Fixed Width Integer Nullable
  index, msg_seq_num = eex_eexderivatives_eobi_fbe_v14_1.msg_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header Comp
eex_eexderivatives_eobi_fbe_v14_1.message_header_comp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.message_header_comp, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.message_header_comp.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.message_header_comp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.message_header_comp.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Eurex Eobi Message

eex_eexderivatives_eobi_fbe_v14_1.message = {}

-- Display: Message
eex_eexderivatives_eobi_fbe_v14_1.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
eex_eexderivatives_eobi_fbe_v14_1.message.fields = function(buffer, offset, packet, parent, size_of_message)
  local index = offset

  -- Message Header Comp: Struct of 3 fields
  index, message_header_comp = eex_eexderivatives_eobi_fbe_v14_1.message_header_comp.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 6, 2):le_uint()

  -- Payload: Runtime Type with 26 branches
  index = eex_eexderivatives_eobi_fbe_v14_1.payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Message
eex_eexderivatives_eobi_fbe_v14_1.message.dissect = function(buffer, offset, packet, parent, size_of_message)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(eex_eexderivatives_eobi_fbe_v14_1.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_eex_eexderivatives_eobi_fbe_v14_1.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_eex_eexderivatives_eobi_fbe_v14_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = eex_eexderivatives_eobi_fbe_v14_1.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(eex_eexderivatives_eobi_fbe_v14_1.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_eex_eexderivatives_eobi_fbe_v14_1.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_eex_eexderivatives_eobi_fbe_v14_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Eobi Header: EOBI PacketHeader MessageHeaderComp (BodyLen + TemplateID + MsgSeqNum) — first 8
-- bytes of every Eurex T7 EOBI packet.

eex_eexderivatives_eobi_fbe_v14_1.eobi_header = {}

-- Size: Eobi Header
eex_eexderivatives_eobi_fbe_v14_1.eobi_header.size =
  eex_eexderivatives_eobi_fbe_v14_1.body_len.size + 
  eex_eexderivatives_eobi_fbe_v14_1.template_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.msg_seq_num.size

-- Display: Eobi Header
eex_eexderivatives_eobi_fbe_v14_1.eobi_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Eobi Header
eex_eexderivatives_eobi_fbe_v14_1.eobi_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Body Len: 2 Byte Unsigned Fixed Width Integer Nullable
  index, body_len = eex_eexderivatives_eobi_fbe_v14_1.body_len.dissect(buffer, index, packet, parent)

  -- Template Id: 2 Byte Unsigned Fixed Width Integer Enum with 28 values
  index, template_id = eex_eexderivatives_eobi_fbe_v14_1.template_id.dissect(buffer, index, packet, parent)

  -- Msg Seq Num: 4 Byte Unsigned Fixed Width Integer Nullable
  index, msg_seq_num = eex_eexderivatives_eobi_fbe_v14_1.msg_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Eobi Header
eex_eexderivatives_eobi_fbe_v14_1.eobi_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.eobi_header, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.eobi_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.eobi_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.eobi_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet Header: Eurex Eobi Packet Header

eex_eexderivatives_eobi_fbe_v14_1.packet_header = {}

-- Size: Packet Header
eex_eexderivatives_eobi_fbe_v14_1.packet_header.size =
  eex_eexderivatives_eobi_fbe_v14_1.eobi_header.size + 
  eex_eexderivatives_eobi_fbe_v14_1.appl_seq_num.size + 
  eex_eexderivatives_eobi_fbe_v14_1.market_segment_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.partition_id.size + 
  eex_eexderivatives_eobi_fbe_v14_1.completion_indicator.size + 
  eex_eexderivatives_eobi_fbe_v14_1.appl_seq_reset_indicator.size + 
  eex_eexderivatives_eobi_fbe_v14_1.dscp.size + 
  eex_eexderivatives_eobi_fbe_v14_1.pad4.size + 
  eex_eexderivatives_eobi_fbe_v14_1.transact_time.size

-- Display: Packet Header
eex_eexderivatives_eobi_fbe_v14_1.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
eex_eexderivatives_eobi_fbe_v14_1.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Eobi Header: Struct of 3 fields
  index, eobi_header = eex_eexderivatives_eobi_fbe_v14_1.eobi_header.dissect(buffer, index, packet, parent)

  -- Appl Seq Num: 4 Byte Unsigned Fixed Width Integer Nullable
  index, appl_seq_num = eex_eexderivatives_eobi_fbe_v14_1.appl_seq_num.dissect(buffer, index, packet, parent)

  -- Market Segment Id: 4 Byte Signed Fixed Width Integer Nullable
  index, market_segment_id = eex_eexderivatives_eobi_fbe_v14_1.market_segment_id.dissect(buffer, index, packet, parent)

  -- Partition Id: 1 Byte Unsigned Fixed Width Integer Nullable
  index, partition_id = eex_eexderivatives_eobi_fbe_v14_1.partition_id.dissect(buffer, index, packet, parent)

  -- Completion Indicator: 1 Byte Unsigned Fixed Width Integer Enum with 3 values
  index, completion_indicator = eex_eexderivatives_eobi_fbe_v14_1.completion_indicator.dissect(buffer, index, packet, parent)

  -- Appl Seq Reset Indicator: 1 Byte Unsigned Fixed Width Integer Enum with 3 values
  index, appl_seq_reset_indicator = eex_eexderivatives_eobi_fbe_v14_1.appl_seq_reset_indicator.dissect(buffer, index, packet, parent)

  -- DSCP: 1 Byte Unsigned Fixed Width Integer Nullable
  index, dscp = eex_eexderivatives_eobi_fbe_v14_1.dscp.dissect(buffer, index, packet, parent)

  -- Pad4: 4 Byte
  if show.padding then
    index, pad4 = eex_eexderivatives_eobi_fbe_v14_1.pad4.dissect(buffer, index, packet, parent)
  else
    index = index + eex_eexderivatives_eobi_fbe_v14_1.pad4.size
  end

  -- Transact Time: 8 Byte Unsigned Fixed Width Integer Nullable
  index, transact_time = eex_eexderivatives_eobi_fbe_v14_1.transact_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
eex_eexderivatives_eobi_fbe_v14_1.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1.fields.packet_header, buffer(offset, 0))
    local index = eex_eexderivatives_eobi_fbe_v14_1.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = eex_eexderivatives_eobi_fbe_v14_1.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return eex_eexderivatives_eobi_fbe_v14_1.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Eurex Eobi Packet

eex_eexderivatives_eobi_fbe_v14_1.packet = {}

-- Verify required size of Udp packet
eex_eexderivatives_eobi_fbe_v14_1.packet.requiredsize = function(buffer)
  return buffer:len() >= eex_eexderivatives_eobi_fbe_v14_1.packet_header.size + eex_eexderivatives_eobi_fbe_v14_1.message_header_comp.size
end

-- Dissect Packet
eex_eexderivatives_eobi_fbe_v14_1.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 9 fields
  index, packet_header = eex_eexderivatives_eobi_fbe_v14_1.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_eex_eexderivatives_eobi_fbe_v14_1.experts.undecoded, "Body Len runs past the end of the payload")
      break
    end

    -- Dependency element: Body Len
    local body_len = buffer(index, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if body_len < 8 then
      parent:add_proto_expert_info(omi_eex_eexderivatives_eobi_fbe_v14_1.experts.body_len_too_small, "Message of "..body_len.." bytes ends inside its Message Header Comp")
      break
    end

    -- Runtime Size Of: Message
    index, message = eex_eexderivatives_eobi_fbe_v14_1.message.dissect(buffer, index, packet, parent, body_len)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_eex_eexderivatives_eobi_fbe_v14_1.init()
end

-- Dissector for Eex EexDerivatives Eobi Fbe 14.1
function omi_eex_eexderivatives_eobi_fbe_v14_1.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_eex_eexderivatives_eobi_fbe_v14_1.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_eex_eexderivatives_eobi_fbe_v14_1, buffer(), omi_eex_eexderivatives_eobi_fbe_v14_1.description, "("..buffer:len().." Bytes)")
  return eex_eexderivatives_eobi_fbe_v14_1.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
eex_eexderivatives_eobi_fbe_v14_1.packet.fingerprint = function(buffer)
  if buffer:len() < 36 then
    return false
  end

  local template_id = buffer(34, 2):le_uint()

  -- Add Complex Instrument
  if template_id == 13400 then
    return true
  end

  -- Add Flexible Instrument
  if template_id == 13401 then
    return true
  end

  -- Add Scaled Simple Instrument
  if template_id == 13402 then
    return true
  end

  -- Auction Bbo
  if template_id == 13500 then
    return true
  end

  -- Auction Clearing Price
  if template_id == 13501 then
    return true
  end

  -- Cross Request
  if template_id == 13502 then
    return true
  end

  -- Execution Summary
  if template_id == 13202 then
    return true
  end

  -- Full Order Execution
  if template_id == 13104 then
    return true
  end

  -- Heartbeat
  if template_id == 13001 then
    return true
  end

  -- Instrument State Change
  if template_id == 13301 then
    return true
  end

  -- Instrument Summary
  if template_id == 13601 then
    return true
  end

  -- Mass Instrument State Change
  if template_id == 13302 then
    return true
  end

  -- Order Add
  if template_id == 13100 then
    return true
  end

  -- Order Delete
  if template_id == 13102 then
    return true
  end

  -- Order Mass Delete
  if template_id == 13103 then
    return true
  end

  -- Order Modify
  if template_id == 13101 then
    return true
  end

  -- Order Modify Same Prio
  if template_id == 13106 then
    return true
  end

  -- Partial Order Execution
  if template_id == 13105 then
    return true
  end

  -- Product State Change
  if template_id == 13300 then
    return true
  end

  -- Product Summary
  if template_id == 13600 then
    return true
  end

  -- Quote Request
  if template_id == 13503 then
    return true
  end

  -- Snapshot Order
  if template_id == 13602 then
    return true
  end

  -- Tes Trade Report
  if template_id == 13203 then
    return true
  end

  -- Top Of Book
  if template_id == 13504 then
    return true
  end

  -- Trade Report
  if template_id == 13201 then
    return true
  end

  -- Trade Reversal
  if template_id == 13200 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Eex EexDerivatives Eobi Fbe 14.1 (Udp)
local function omi_eex_eexderivatives_eobi_fbe_v14_1_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not eex_eexderivatives_eobi_fbe_v14_1.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not eex_eexderivatives_eobi_fbe_v14_1.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_eex_eexderivatives_eobi_fbe_v14_1
  omi_eex_eexderivatives_eobi_fbe_v14_1.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Eex EexDerivatives Eobi Fbe 14.1
omi_eex_eexderivatives_eobi_fbe_v14_1:register_heuristic("udp", omi_eex_eexderivatives_eobi_fbe_v14_1_udp_heuristic)

-- Register Eex EexDerivatives Eobi Fbe 14.1 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_eex_eexderivatives_eobi_fbe_v14_1)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: European Energy Exchange
--   Version: 14.1
--   Date: Friday, March 20, 2026
--   Specification: 20260323_EEX_Customer_Information_-_T7_14.1_Final_Release_Notes.pdf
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
